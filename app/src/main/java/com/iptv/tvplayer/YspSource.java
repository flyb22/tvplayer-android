package com.iptv.tvplayer;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.IOException;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.URLEncoder;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import okhttp3.Dns;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/**
 * 央视频 1080p 直连取流。
 * <p>
 * 流程：台名 → pid（复用 WebSource 那套官网页映射，台名匹配口径和网页档完全一致）
 * → 查表得 cnlid/sid → 本地算 cKey → 请求 bkliveinfo 拿到 playurl/backurl
 * → 逐条验证 m3u8 真能打开（带 UA qqlive + Referer）→ 交给 ExoPlayer 硬解。
 * <p>
 * 拿到的流是明文 TS 分片（约 3.2Mbps，无 #EXT-X-KEY），所以不需要任何解密。
 */
public final class YspSource {

    private static final String API = "https://bkliveinfo.ysp.cctv.cn/?";
    /** 拉 m3u8/分片必须带这两个头，否则 CDN 回 403 */
    static final String UA = "qqlive";
    static final String REFERER = "https://live.cctv.cn/";

    /**
     * 央视频频道表：{livepid, cnlid, defn}。
     * 来源于上游 ysp-live 的 DEFAULT_CHANNELS（央视 30 路 + 卫视 34 路 + 剧场/CETV/国学），
     * 这里只留取流要用的三样。
     */
    private static final String[][] T = {
            // 央视（CCTV-1..17 / 5+ / 4K / 8K / CGTN 各语种）
            {"600001859", "2024078201", "fhd"},
            {"600001800", "2024075401", "fhd"},
            {"600001801", "2024068501", "fhd"},
            {"600001814", "2029797101", "fhd"},
            {"600001818", "2024078401", "fhd"},
            {"600001817", "2024078001", "fhd"},
            {"600108442", "2013693901", "fhd"},
            {"600004092", "2024072001", "fhd"},
            {"600001803", "2029793001", "fhd"},
            {"600004078", "2024078601", "fhd"},
            {"600001805", "2024078701", "fhd"},
            {"600001806", "2027248701", "fhd"},
            {"600001807", "2027248801", "fhd"},
            {"600001811", "2029797201", "fhd"},
            {"600001809", "2027248901", "fhd"},
            {"600001815", "2027249001", "fhd"},
            {"600098637", "2027249101", "fhd"},
            {"600099502", "2027249301", "fhd"},
            {"600001810", "2027249401", "fhd"},
            {"600002264", "2029810301", "fhd"},
            {"600156816", "2026774101", "fhd"},
            {"600014550", "2024181701", "fhd"},
            {"600084704", "2024181801", "fhd"},
            {"600084758", "2024181901", "fhd"},
            {"600084782", "2024182001", "fhd"},
            {"600084744", "2024182101", "fhd"},
            {"600084781", "2024182301", "fhd"},
            {"600099658", "2025637102", "shd"},   // 风云剧场
            {"600099655", "2026874202", "shd"},   // 第一剧场
            {"600099620", "2026874302", "shd"},   // 怀旧剧场
            {"600171827", "2022823801", "fhd"},   // CETV-1
            {"600213139", "2029360403", "fhd"},   // 国学
            // 卫视
            {"600002309", "2024052703", "fhd"}, {"600002521", "2024171103", "fhd"},
            {"600002483", "2024054503", "fhd"}, {"600002520", "2024054703", "fhd"},
            {"600002475", "2024054803", "fhd"}, {"600002508", "2024171203", "fhd"},
            {"600002485", "2024060903", "fhd"}, {"600002509", "2024060703", "fhd"},
            {"600002498", "2029797003", "fhd"}, {"600002506", "2024055603", "fhd"},
            {"600002531", "2024061103", "fhd"}, {"600002481", "2024061303", "fhd"},
            {"600002516", "2024061403", "fhd"}, {"600002525", "2029797303", "fhd"},
            {"600002484", "2024061503", "fhd"}, {"600002490", "2024061603", "fhd"},
            {"600002503", "2024061703", "fhd"}, {"600002505", "2024171303", "fhd"},
            {"600002532", "2024171403", "fhd"}, {"600002493", "2024171503", "fhd"},
            {"600002513", "2029787903", "fhd"}, {"600152137", "2019927003", "fhd"},
            {"600190405", "2025561503", "fhd"}, {"600190400", "2029795103", "fhd"},
            {"600190737", "2025608503", "fhd"}, {"600190401", "2025561203", "fhd"},
            {"600190402", "2025561303", "fhd"}, {"600190407", "2025560803", "fhd"},
            {"600190408", "2025561703", "fhd"}, {"600190406", "2025559103", "fhd"},
            {"600190403", "2025558003", "fhd"}, {"600152138", "2050898603", "fhd"},
    };

    private YspSource() {
    }

    /** 这个台能不能走直连（拿得到 spec 就行，真能不能播还得看签名结果） */
    static boolean has(String name) {
        return spec(name) != null;
    }

    /**
     * 台名 → "ysp://&lt;sid&gt;/&lt;pid&gt;/&lt;defn&gt;"，没有对应频道返回 null。
     * 用这种伪协议当占位，只在本进程里解析，不会写进清单、不会外传。
     */
    static String spec(String name) {
        String pid = pidFor(name);
        if (pid == null) {
            return null;
        }
        for (String[] e : T) {
            if (e[0].equals(pid)) {
                return "ysp://" + e[1] + "/" + e[0] + "/" + e[2];
            }
        }
        return null;
    }

    /** 台名 → livepid：优先复用官网页那套映射，剩下剧场/CETV/国学 之类单独认 */
    private static String pidFor(String name) {
        if (name == null) {
            return null;
        }
        String page = WebSource.pageFor(name);
        if (page != null) {
            int k = page.lastIndexOf("pid=");
            if (k >= 0) {
                String pid = page.substring(k + 4);
                int amp = pid.indexOf('&');
                if (amp > 0) {
                    pid = pid.substring(0, amp);
                }
                if (pid.matches("[0-9]{6,}")) {
                    return pid;
                }
            }
            return null;   // 有官网页但不是央视频那种带 pid 的地址
        }
        String n = name.replace(" ", "").replace("　", "").toUpperCase(Locale.US);
        if (n.contains("CETV")) return "600171827";
        if (n.contains("国学")) return "600213139";
        if (n.contains("风云剧场")) return "600099658";
        if (n.contains("第一剧场")) return "600099655";
        if (n.contains("怀旧剧场")) return "600099620";
        return null;
    }

    /**
     * 签一次名，只取第一条地址（不预检——这个 CDN 的地址一次有效，预检会把唯一那次用掉）。
     * 供本地转发层每次刷新清单时调用。
     */
    static String freshUrl(String sid, String pid, String defn) throws IOException {
        List<String> urls = playUrls(sid, pid, defn);
        if (urls.isEmpty()) {
            throw new IOException("签名成功但没有地址");
        }
        return urls.get(0);
    }

    /**
     * 取清单。实测这条 CDN 对「清单」和「分片」的地址族要求是反的：
     * 清单必须走 IPv6（IPv4 一律 403），分片必须走 IPv4（IPv6 一律 403 的 Invalid Request 页）。
     * 所以两边互为备用，先走对的那族，失败再试另一族。
     */
    static String fetchText(String url) throws IOException {
        IOException last = null;
        for (boolean v6 : new boolean[]{true, false}) {
            try {
                byte[] d = fetchBytesInner(url, "application/vnd.apple.mpegurl,application/json,*/*", v6);
                return new String(d, "UTF-8");
            } catch (IOException e) {
                last = e;
                android.util.Log.i("PLAY", "取清单 " + (v6 ? "IPv6" : "IPv4") + " 失败：" + e.getMessage());
            }
        }
        throw last;
    }

    /** 取分片：先 IPv4，失败退 IPv6 */
    static byte[] fetchBytes(String url) throws IOException {
        IOException last = null;
        for (boolean v6 : new boolean[]{false, true}) {
            try {
                return fetchBytesInner(url, "*/*", v6);
            } catch (IOException e) {
                last = e;
            }
        }
        throw last;
    }

    /**
     * 打开分片流（不整段读进内存）：2.5MB 一片，等整片下完再给播放器会直接黑屏十几秒。
     * 调用方负责关闭。
     */
    static Response openStream(String url, boolean v6) throws IOException {
        Request req = new Request.Builder().url(url)
                .header("User-Agent", UA)
                .header("Referer", REFERER)
                .header("Accept", "*/*")
                .header("Accept-Language", "zh-CN,zh;q=0.9")
                .header("Origin", "https://live.cctv.cn")
                .build();
        Response resp = client(v6).newCall(req).execute();
        if (!resp.isSuccessful() || resp.body() == null) {
            String body = "";
            try {
                byte[] d = resp.body() == null ? new byte[0] : resp.body().bytes();
                body = head(new String(d, "UTF-8"));
            } catch (Throwable ignored) {
            }
            resp.close();
            throw new IOException("HTTP " + resp.code() + " " + body);
        }
        return resp;
    }

    private static byte[] fetchBytesInner(String url, String accept, boolean v6) throws IOException {
        Request req = new Request.Builder().url(url)
                .header("User-Agent", UA)
                .header("Referer", REFERER)
                .header("Accept", accept)
                .header("Accept-Language", "zh-CN,zh;q=0.9")
                .header("Origin", "https://live.cctv.cn")
                .build();
        Response resp = null;
        try {
            resp = client(v6).newCall(req).execute();
            ResponseBody body = resp.body();
            byte[] data = body == null ? new byte[0] : body.bytes();
            if (!resp.isSuccessful() || data.length == 0) {
                throw new IOException("HTTP " + resp.code() + " len=" + data.length
                        + " body=" + head(new String(data, "UTF-8")));
            }
            return data;
        } finally {
            if (resp != null) {
                resp.close();
            }
        }
    }

    private static OkHttpClient client(boolean v6) {
        if (v6) {
            if (c6 == null) {
                c6 = clientFor(DNS6);
            }
            return c6;
        }
        if (c4 == null) {
            c4 = clientFor(DNS4);
        }
        return c4;
    }

    private static OkHttpClient clientFor(Dns dns) {
        return HttpUtil.mediaClient().newBuilder()
                .dns(dns)
                // 学 ysp-live：上游探测 5 秒超时，别在死地址上干等（分片读超时给宽一点）
                .connectTimeout(5, java.util.concurrent.TimeUnit.SECONDS)
                .readTimeout(12, java.util.concurrent.TimeUnit.SECONDS)
                .build();
    }

    /** 请求 bkliveinfo，拿 playurl + backurl_list */
    private static List<String> playUrls(String sid, String pid, String defn) throws IOException {
        YspKey.Ticket t = YspKey.ckey(sid);
        Map<String, String> q = new LinkedHashMap<>();
        q.put("atime", "120");
        q.put("livepid", pid);
        q.put("cnlid", sid);
        q.put("appVer", YspKey.APPVER);
        q.put("app_version", "300090");
        q.put("caplv", "1");
        q.put("cmd", "2");
        q.put("defn", defn);
        q.put("device", "iPhone");
        q.put("encryptVer", "4.2");
        q.put("getpreviewinfo", "0");
        q.put("hevclv", "0");
        q.put("lang", "zh-Hans_CN");
        q.put("livequeue", "0");
        q.put("logintype", "1");
        q.put("nettype", "1");
        q.put("newnettype", "1");
        q.put("newplatform", String.valueOf(YspKey.PLATFORM));
        q.put("platform", String.valueOf(YspKey.PLATFORM));
        q.put("sdtfrom", "v3021");
        q.put("spacode", "23");
        q.put("spaudio", "1");
        q.put("spdemuxer", "6");
        q.put("spdrm", "2");
        q.put("spdynamicrange", "1");
        q.put("spflv", "1");
        q.put("spflvaudio", "1");
        q.put("sphdrfps", "60");
        q.put("sphttps", "1");
        q.put("spvcode", YspKey.SPVCODE);
        q.put("spvideo", "4");
        q.put("stream", "1");
        q.put("system", "1");
        q.put("sysver", "ios18.2.1");
        q.put("uhd_flag", "0");
        q.put("cKey", t.cKey);
        q.put("guid", t.guid);
        q.put("fntick", String.valueOf(t.ts));
        q.put("flowid", t.flowId);
        q.put("playbacktime", "0");

        StringBuilder sb = new StringBuilder(API);
        boolean first = true;
        for (Map.Entry<String, String> e : q.entrySet()) {
            if (!first) {
                sb.append('&');
            }
            first = false;
            sb.append(e.getKey()).append('=').append(URLEncoder.encode(e.getValue(), "UTF-8"));
        }

        // 签名这一步也要跟着地址族走：list 只吃 IPv6 的 token，
        // 用 IPv4 签出来的地址拿到清单上就是 403（实测盒子签的地址 PC 取也 403）
        String json = null;
        IOException lastErr = null;
        for (boolean v6 : new boolean[]{true, false}) {
            try {
                json = get(sb.toString(), "application/json", "取流接口", v6);
                break;
            } catch (IOException e) {
                lastErr = e;
                android.util.Log.i("PLAY", "接口 " + (v6 ? "IPv6" : "IPv4") + " 失败：" + e.getMessage());
            }
        }
        if (json == null) {
            throw lastErr != null ? lastErr : new IOException("接口没有返回");
        }
        android.util.Log.i("PLAY", "直连接口返回 " + json.substring(0, Math.min(1200, json.length())));
        JSONObject o;
        try {
            o = new JSONObject(json);
        } catch (org.json.JSONException e) {
            throw new IOException("返回的不是 JSON：" + head(json));
        }
        int code = o.optInt("iretcode", -1);
        if (code != 0) {
            throw new IOException("iretcode=" + code + " " + o.optString("errinfo"));
        }

        List<String> urls = new ArrayList<>();
        String main = o.optString("playurl", "");
        if (!main.isEmpty()) {
            urls.add(main);
        }
        Object bu = o.opt("backurl_list");
        if (bu == null) {
            bu = o.opt("backurlList");
        }
        if (bu == null) {
            bu = o.opt("backurl");
        }
        if (bu instanceof JSONArray) {
            JSONArray arr = (JSONArray) bu;
            for (int i = 0; i < arr.length(); i++) {
                Object it = arr.opt(i);
                if (it instanceof String) {
                    urls.add((String) it);
                } else if (it instanceof JSONObject) {
                    JSONObject j = (JSONObject) it;
                    String u = j.optString("url", "");
                    if (u.isEmpty()) {
                        u = j.optString("playurl", "");
                    }
                    if (!u.isEmpty()) {
                        urls.add(u);
                    }
                }
            }
        } else if (bu instanceof String) {
            // 有的版本是 "url1;url2" 一串
            for (String s : ((String) bu).split("[;,\\n]")) {
                String u = s.trim();
                if (u.startsWith("http")) {
                    urls.add(u);
                }
            }
        }

        // 去重，保持顺序
        List<String> out = new ArrayList<>();
        for (String u : urls) {
            if (u != null && u.startsWith("http") && !out.contains(u)) {
                out.add(u);
            }
        }
        if (out.isEmpty()) {
            throw new IOException("iretcode=0 但没给地址");
        }
        android.util.Log.i("PLAY", "直连候选 " + out.size() + " 条（首条 " + head(out.get(0)) + "）");
        return out;
    }

    /**
     * 验证地址真能当 HLS 播：200 + m3u8 头 + 没有 #EXT-X-KEY（加密的我们解不了）。
     * 返回跟随跳转后的最终地址，省得播放器再跳一次。
     */
    /** 调试期：取到地址后先停一会儿，方便外部拿这个地址去 PC 交叉验证；0 = 正常 */
    static final int HOLD_SEC = 0;

    /** 地址一次取用一次有效（第二次 GET 就 403），调试期先不预检，直接交给播放器 */
    static final boolean SKIP_PROBE = true;

    private static String probe(String url) throws IOException {
        if (SKIP_PROBE) {
            return url;
        }
        Request req = new Request.Builder().url(url)
                .header("User-Agent", UA)
                .header("Referer", REFERER)
                .header("Accept", "application/vnd.apple.mpegurl,application/json,*/*")
                .build();
        Response resp = null;
        try {
            resp = h1().newCall(req).execute();
            if (!resp.isSuccessful()) {
                throw new IOException("m3u8 HTTP " + resp.code() + " proto=" + resp.protocol()
                        + " " + head(safeBody(resp)));
            }
            ResponseBody body = resp.body();
            if (body == null) {
                throw new IOException("空响应");
            }
            String text = body.string();
            if (text.isEmpty() || !text.contains("#EXTM3U")) {
                throw new IOException("不是 m3u8：" + head(text));
            }
            if (text.contains("#EXT-X-KEY")) {
                throw new IOException("流是加密的，直连不支持");
            }
            return resp.request().url().toString();
        } finally {
            if (resp != null) {
                resp.close();
            }
        }
    }

    private static OkHttpClient h1Client;
    private static OkHttpClient c4;
    private static OkHttpClient c6;

    /** 只走 IPv4 的解析器 / 只走 IPv6 的解析器：这条 CDN 对清单和分片挑地址族 */
    private static final Dns DNS4 = new Dns() {
        @Override
        public List<InetAddress> lookup(String host) throws UnknownHostException {
            return pick(host, false);
        }
    };
    private static final Dns DNS6 = new Dns() {
        @Override
        public List<InetAddress> lookup(String host) throws UnknownHostException {
            return pick(host, true);
        }
    };

    private static List<InetAddress> pick(String host, boolean v6) throws UnknownHostException {
        List<InetAddress> out = new ArrayList<>();
        for (InetAddress a : InetAddress.getAllByName(host)) {
            if (v6 ? (a instanceof Inet6Address) : (a instanceof Inet4Address)) {
                out.add(a);
            }
        }
        if (out.isEmpty()) {
            throw new UnknownHostException(host + (v6 ? " 没有 IPv6 地址" : " 没有 IPv4 地址"));
        }
        return out;
    }

    /**
     * 央视频这个 CDN 的 nginx 前面挂了 WAF：HTTP/2 上去会被直接回 403（HTML 错误页），
     * 同一地址用 HTTP/1.1 就是 200。这里单独走一条 HTTP/1.1 的连接。
     */
    private static OkHttpClient h1() {
        if (h1Client == null) {
            h1Client = HttpUtil.mediaClient().newBuilder()
                    .protocols(java.util.Collections.singletonList(okhttp3.Protocol.HTTP_1_1))
                    .build();
        }
        return h1Client;
    }

    /** 调试用：把 /sdcard/ysp_probe.txt 里的地址抓一次，看本机是不是被 CDN 拦 */
    public static void probeFile() {
        final java.io.File f = new java.io.File("/sdcard/ysp_probe.txt");
        if (!f.exists()) {
            return;
        }
        new Thread(() -> {
            try {
                java.io.BufferedReader br = new java.io.BufferedReader(
                        new java.io.InputStreamReader(new java.io.FileInputStream(f), "UTF-8"));
                String u = br.readLine();
                br.close();
                if (u == null) {
                    android.util.Log.i("PLAY", "自检地址为空");
                    return;
                }
                if (u.startsWith("sign:")) {
                    // 只签名不取：把签名出来的地址交给外部（PC）去交叉验证
                    String[] p = u.substring(5).split("/");
                    String su = freshUrl(p[0], p.length > 1 ? p[1] : "", p.length > 2 ? p[2] : "fhd");
                    android.util.Log.i("PLAY", "签名only " + su);
                    return;
                }
                for (boolean v6 : new boolean[]{true, false}) {
                    try {
                        byte[] d = fetchBytesInner(u.trim(),
                                "application/vnd.apple.mpegurl,application/json,*/*", v6);
                        android.util.Log.i("PLAY", "自检 " + (v6 ? "IPv6" : "IPv4")
                                + " 200 len=" + d.length + " 头=" + head(new String(d, "UTF-8")));
                    } catch (Throwable t) {
                        android.util.Log.i("PLAY", "自检 " + (v6 ? "IPv6" : "IPv4") + " 失败 " + t);
                    }
                }
            } catch (Throwable t) {
                android.util.Log.i("PLAY", "自检失败 " + t);
            }
        }, "ysp-selftest").start();
    }

    private static String get(String url, String accept, String what, boolean v6) throws IOException {
        Request req = new Request.Builder().url(url)
                .header("User-Agent", UA)
                .header("Accept", accept)
                .build();
        Response resp = null;
        try {
            resp = client(v6).newCall(req).execute();
            if (!resp.isSuccessful()) {
                throw new IOException(what + " HTTP " + resp.code() + " " + head(safeBody(resp)));
            }
            ResponseBody body = resp.body();
            if (body == null) {
                throw new IOException("空响应");
            }
            return body.string();
        } finally {
            if (resp != null) {
                resp.close();
            }
        }
    }

    /** 出错时把响应体前几十个字节带上，403 时一眼能看出是 CDN 拦了还是签名不对 */
    private static String safeBody(Response resp) {
        try {
            ResponseBody b = resp.body();
            return b == null ? "" : b.string();
        } catch (Throwable t) {
            return "";
        }
    }

    private static String head(String s) {
        if (s == null) {
            return "";
        }
        String one = s.replace('\r', ' ').replace('\n', ' ').trim();
        return one.length() > 120 ? one.substring(0, 120) : one;
    }
}
