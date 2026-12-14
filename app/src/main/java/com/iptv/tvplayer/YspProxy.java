package com.iptv.tvplayer;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URI;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * 央视频直连的本地转发。
 *
 * 为什么需要它：那个 CDN（华为云那套）有三条规矩，直接把地址丢给 ExoPlayer 是播不起来的——
 *  1) 清单地址一次有效：第一次 GET 200，第二次一定 403，必须重新签名再调一次接口换新地址；
 *  2) IPv6 会被判成盗链（403 Invalid Request），只能走 IPv4；
 *  3) UA 必须是 qqlive、Referer 必须是 https://live.cctv.cn/。
 * 直播清单每 9 秒要刷一次，于是「签一次播到底」根本不可能。这里起一个 127.0.0.1 的小服务：
 * Exo 连本地，每次要清单我们都重新签一次名去上游取，分片也由本地代取并留一点缓存。
 */
public final class YspProxy {

    private static ServerSocket server;
    private static int port;
    private static String sid = "";
    private static String pid = "";
    private static String defn = "fhd";
    private static String cachedM3u8;
    /** 上一次真正签成功的清单：上游临时 403 时拿它顶着，别一失败就把整条路判死 */
    private static String lastGood;
    /** 被 CDN 403 挡过一次之后的一段时间内不再签名（毫秒时间戳） */
    private static volatile long blockUntil;
    /** 连续失败次数，用于把冷却时间 60s 起逐次翻倍到 900s */
    private static int failStreak;
    /** 清单里 #EXT-X-MEDIA-SEQUENCE 推进到哪个号了，用来判断"上游还在不在动" */
    private static int lastSeq = -1;
    /** 清单最后一次真正推进的时间：超过 30 秒没动就直接报错交回上层回落 */
    private static long lastAdvanceAt;
    /** 上次签名拿到的清单地址，一分钟内先试着复用，能刷动就不用重新签名 */
    private static String curUrl;
    private static long curUrlAt;
    private static boolean currentUrlUsable;
    /** 同一时刻只让一个线程去上游要清单 */
    private static final Object REFRESH_LOCK = new Object();
    private static long cachedTs;
    private static int proxySeq;
    /** 当前绑定的是哪个台（"ysp://sid/pid/defn"），用于换台判断 */
    private static String boundSpec;
    /** 上一次真正去签名的时间：接口有频率限制，签太密整段 IP 会被 403 */
    private static long lastSignAt;
    /**
     * 签名接口的最小间隔（毫秒）。上游按 IP 限流，压到 12 秒实测会被 CDN 判盗链
     * （取清单直接回 403 错误页），所以老实用回 45 秒。
     * 播放中不靠频繁重签：同一条清单地址在 60 秒内能反复 fetch，靠它刷新；
     * 真到必须重签时，有旧清单就先顶着，没有就由上层决定等待还是回落。
     */
    private static final long SIGN_MIN_GAP = 45000L;

    /** 分片缓存：Exo 迟到重试同一片时别再打上游（每片 5~8 秒，留十来片就行） */
    private static final LinkedHashMap<String, byte[]> SEG =
            new LinkedHashMap<String, byte[]>(16, 0.75f, true) {
                @Override
                protected boolean removeEldestEntry(Map.Entry<String, byte[]> e) {
                    return size() > 12;
                }
            };

    /** 起服务（只起一次），返回给播放器用的本地清单地址 */
    static synchronized String start() throws IOException {
        if (server == null) {
            server = new ServerSocket(0, 8, InetAddress.getByName("127.0.0.1"));
            port = server.getLocalPort();
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    acceptLoop();
                }
            }, "ysp-proxy");
            t.setDaemon(true);
            t.start();
        }
        return "http://127.0.0.1:" + port + "/live.m3u8";
    }

    /** 换台时把频道信息挂到转发上："ysp://&lt;sid&gt;/&lt;pid&gt;/&lt;defn&gt;" */
    static void setChannel(String spec) {
        int p = spec.indexOf("//");
        String[] parts = (p >= 0 ? spec.substring(p + 2) : spec).split("/");
        sid = parts.length > 0 ? parts[0] : "";
        pid = parts.length > 1 ? parts[1] : "";
        defn = parts.length > 2 && !parts[2].isEmpty() ? parts[2] : "fhd";
        boundSpec = spec;
        android.util.Log.i("PLAY", "转发层换台 " + spec);
        synchronized (YspProxy.class) {
            cachedM3u8 = null;
            cachedTs = 0;
            lastGood = null;
            // 注意：blockUntil / failStreak 是「出口 IP 级」的状态，换台不清零。
            // 否则每换一次台就把退避重置，扫台几下又把 IP 打热，冷却永远等不到恢复
            lastSeq = -1;
            lastAdvanceAt = System.currentTimeMillis();
            curUrl = null;
            curUrlAt = 0;
            currentUrlUsable = false;
            SEG.clear();
        }
    }

    /** 预取一次清单：签名/防盗链有问题时立刻抛出来，别等 Exo 报一堆错再回落 */
    static void warmup() throws IOException {
        buildPlaylist();
    }

    /**
     * 用一条后台预签好的 playurl 起转发层：不再向签名接口要地址，
     * 直接拿这条现成地址刷清单、转分片。地址失效（拉不到/403）会自然走重签。
     */
    static void pin(String url) {
        synchronized (YspProxy.class) {
            curUrl = url;
            curUrlAt = System.currentTimeMillis();
            currentUrlUsable = true;
        }
    }

    /** 距下一次被允许签名还要多久（毫秒）：本地最小间隔和失败退避取较大者。0 = 现在就能签 */
    static long waitNeeded() {
        synchronized (YspProxy.class) {
            long left = 0;
            if (lastSignAt != 0) {
                long gap = SIGN_MIN_GAP - (System.currentTimeMillis() - lastSignAt);
                if (gap > left) {
                    left = gap;
                }
            }
            long block = blockUntil - System.currentTimeMillis();
            if (block > left) {
                left = block;
            }
            return left > 0 ? left : 0;
        }
    }

    /**
     * 切过去之前的自检：本地清单拿得到、第一片真能拉起来，才算“可以切”。
     * 有这一步就不会出现“先切到自有源、黑一下、再退回路由”的来回闪——
     * 验不过就原地继续播路由，等下一轮再试。
     */
    static boolean precheck() throws IOException {
        int p;
        synchronized (YspProxy.class) {
            if (server == null || port <= 0) {
                return false;
            }
            p = port;
        }
        String m3u8 = buildPlaylist();      // 清单没到手会抛 IOException，直接算没通过
        String seg = null;
        for (String line : m3u8.split("\n")) {
            line = line.trim();
            if (line.startsWith("http://127.0.0.1:")) {
                seg = line;
                break;
            }
        }
        if (seg == null) {
            return false;
        }
        java.net.HttpURLConnection c = null;
        try {
            c = (java.net.HttpURLConnection) new java.net.URL(seg).openConnection();
            c.setConnectTimeout(6000);
            c.setReadTimeout(12000);
            c.setRequestProperty("User-Agent", YspSource.UA);
            c.setRequestProperty("Range", "bytes=0-131071");
            int code = c.getResponseCode();
            if (code != 200 && code != 206) {
                android.util.Log.i("PLAY", "自有源自检：首片 HTTP " + code);
                return false;
            }
            java.io.InputStream in = c.getInputStream();
            byte[] buf = new byte[4096];
            int n = in.read(buf);
            in.close();
            if (n <= 0) {
                android.util.Log.i("PLAY", "自有源自检：首片没数据");
                return false;
            }
            android.util.Log.i("PLAY", "自有源自检通过：首片读到 " + n + " 字节");
            return true;
        } catch (IOException e) {
            android.util.Log.i("PLAY", "自有源自检失败：" + e.getMessage());
            return false;
        } finally {
            if (c != null) {
                c.disconnect();
            }
        }
    }

    /**
     * 同一个台的重连：转发层还活着、手里还有能刷动的清单，就别再重启、也别再签名。
     * 之前每次后台重连都重建代理 + 重新签名，10 秒签一次，几分钟就把签名接口打成 403。
     */
    static String reuse(String spec) {
        synchronized (YspProxy.class) {
            if (server != null && boundSpec != null && boundSpec.equals(spec) && lastGood != null
                    && System.currentTimeMillis() - lastAdvanceAt < 30000) {
                return "http://127.0.0.1:" + port + "/live.m3u8";
            }
        }
        return null;
    }

    private static void acceptLoop() {
        while (true) {
            Socket s = null;
            try {
                s = server.accept();
            } catch (Throwable t) {
                return;
            }
            final Socket sock = s;
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    handle(sock);
                }
            }, "ysp-proxy-conn");
            t.setDaemon(true);
            t.start();
        }
    }

    private static void handle(Socket sock) {
        try {
            sock.setSoTimeout(15000);
            BufferedReader in = new BufferedReader(new InputStreamReader(sock.getInputStream(), "UTF-8"));
            String line = in.readLine();
            if (line == null) {
                sock.close();
                return;
            }
            // 只要请求行，请求头读掉即可（我们不需要里面的东西，上游请求头由自己补）
            while (true) {
                String h = in.readLine();
                if (h == null || h.isEmpty()) {
                    break;
                }
            }
            String[] parts = line.split(" ");
            String target = parts.length > 1 ? parts[1] : "/";
            android.util.Log.i("PLAY", "转发请求 " + target.substring(0, Math.min(90, target.length())));
            if (target.startsWith("/live.m3u8")) {
                servePlaylist(sock);
            } else if (target.startsWith("/seg")) {
                serveSegment(sock, target);
            } else {
                writeText(sock, 404, "not found", "text/plain");
            }
        } catch (Throwable t) {
            android.util.Log.i("PLAY", "转发处理异常：" + t);
            try {
                sock.close();
            } catch (Throwable ignored) {
            }
        }
    }

    private static void servePlaylist(Socket sock) throws IOException {
        String cached;
        long lastAdv;
        synchronized (YspProxy.class) {
            cached = lastGood;
            lastAdv = lastAdvanceAt;
        }
        if (cached != null && System.currentTimeMillis() < blockUntil) {
            // 处于冷却期：不再签名，拿上一版清单顶着
            if (System.currentTimeMillis() - lastAdv > 45000) {
                // 45 秒都没推进过，说明上游真断了：直接报错让播放器回落官网页，别让画面僵在那儿
                android.util.Log.i("PLAY", "直连转发 清单 30 秒没推进，交还给上层回落");
                writeText(sock, 503, "stalled", "text/plain");
                return;
            }
            writeData(sock, 200, cached.getBytes("UTF-8"), "application/vnd.apple.mpegurl");
            return;
        }
        try {
            String text = buildPlaylist();
            writeData(sock, 200, text.getBytes("UTF-8"), "application/vnd.apple.mpegurl");
        } catch (Throwable t) {
            android.util.Log.i("PLAY", "直连转发取清单失败：" + t);
            noteFailure();
            String last;
            synchronized (YspProxy.class) {
                last = lastGood;
            }
            if (last != null) {
                writeData(sock, 200, last.getBytes("UTF-8"), "application/vnd.apple.mpegurl");
                return;
            }
            writeText(sock, 502, "upstream fail", "text/plain");
        }
    }

    /**
     * 失败退避：45s → 90s → 180s → 300s（封顶）。
     * 上游按出口 IP 判盗链，撞得越勤封得越久；原来固定 45 秒一撞，
     * 等于一直在把冷却往上顶，永远等不到恢复。
     */
    private static void noteFailure() {
        failStreak = Math.min(failStreak + 1, 4);
        long wait = 45000L * (1L << (failStreak - 1));
        if (wait > 300000L) {
            wait = 300000L;
        }
        blockUntil = System.currentTimeMillis() + wait;
        android.util.Log.i("PLAY", "直连转发 失败 " + failStreak + " 次，退避 " + (wait / 1000) + " 秒");
    }

    /** 同一时刻只放一个线程去上游（Exo 会并发要清单，别一次打三枪） */
    private static String buildPlaylist() throws IOException {
        synchronized (REFRESH_LOCK) {
            synchronized (YspProxy.class) {
                if (cachedM3u8 != null && System.currentTimeMillis() - cachedTs < 5000) {
                    android.util.Log.i("PLAY", "清单 缓存命中 " + (System.currentTimeMillis() - cachedTs) + "ms");
                    return cachedM3u8;      // 刚取过，别的连接已经刷好了
                }
                android.util.Log.i("PLAY", "清单 缓存未命中 cached=" + (cachedM3u8 != null)
                        + " age=" + (cachedM3u8 == null ? -1 : System.currentTimeMillis() - cachedTs));
            }
            int tries = lastGood != null ? 1 : 2;
            IOException lastErr = null;
            for (int attempt = 0; attempt < tries; attempt++) {
                try {
                    return buildPlaylistOnce();
                } catch (IOException e) {
                    lastErr = e;
                    android.util.Log.i("PLAY", "清单第 " + (attempt + 1) + " 次失败：" + e.getMessage());
                    String msg = e.getMessage() == null ? "" : e.getMessage();
                    if (!msg.startsWith("签名节流")) {
                        // 403/上游清单无效这类才算上游拒绝，要指数退避；
                        // 本地最小间隔撞的"签名节流"不是上游的错，不能跟着加倍
                        noteFailure();
                    }
                    try {
                        Thread.sleep(600);
                    } catch (InterruptedException ignored) {
                    }
                }
            }
            throw lastErr != null ? lastErr : new IOException("清单取不到");
        }
    }

    private static String buildPlaylistOnce() throws IOException {
        long now = System.currentTimeMillis();
        String up = null;
        synchronized (YspProxy.class) {
            if (curUrl != null && now - curUrlAt < 1800000 && currentUrlUsable) {
                up = curUrl;           // vkey 有效期 4 小时（vkey_renew_interval=14400），
                                       // 完全不用一分钟就重签一次；之前 60 秒一签，一天几百次，
                                       // 这才是把出口 IP 打进 403 的根因
            }
        }
        String text = null;
        if (up != null) {
            try {
                text = YspSource.fetchText(up);
                if (text == null || !text.contains("#EXTM3U")) {
                    text = null;
                }
            } catch (IOException e) {
                android.util.Log.i("PLAY", "直连转发 复用地址失效，重新签名：" + e.getMessage());
                text = null;
                currentUrlUsable = false;
            }
        }
        if (text == null) {
            // 签名接口按 IP 限流。撞到窗口时不抛错：抛错会让播放器报错，连失败 5 次
            // 就把整台冷却 15 分钟（黑屏、怎么换台都不出画）。这里等够窗口再签，
            // 播放中的清单请求由旧清单顶着，换台最多排一个窗口
            long needWait = 0;
            synchronized (YspProxy.class) {
                if (lastSignAt != 0 && now - lastSignAt < SIGN_MIN_GAP) {
                    needWait = SIGN_MIN_GAP - (now - lastSignAt);
                } else {
                    lastSignAt = now;
                }
            }
            if (needWait > 0) {
                // 手里有上一版清单就直接顶着返回，别让播放器干等（等太久它会判加载失败）
                String stale;
                synchronized (YspProxy.class) {
                    stale = cachedM3u8;
                }
                if (stale != null) {
                    android.util.Log.i("PLAY", "签名节流中，先返回旧清单（还需 "
                            + needWait + "ms 才能重签）");
                    return stale;
                }
                android.util.Log.i("PLAY", "签名节流，等 " + needWait + "ms 再签");
                if (needWait > 3000L) {
                    // 手里没有旧清单，硬等会让播放器卡在“加载中”直到超时（10 秒），
                    // 还顺带把失败计数刷上去。这里直接退出，让上层立刻回落到原地址，
                    // 等签名窗口到了由 yspRetryWin 再切回来
                    throw new IOException("签名节流 " + (needWait / 1000L) + " 秒");
                }
                try {
                    Thread.sleep(needWait);
                } catch (InterruptedException ignored) {
                }
                now = System.currentTimeMillis();
                synchronized (YspProxy.class) {
                    lastSignAt = now;
                }
            }
            String fresh = YspSource.freshUrl(sid, pid, defn);
            text = YspSource.fetchText(fresh);
            if (text == null || !text.contains("#EXTM3U")) {
                throw new IOException("上游返回的不是 m3u8");
            }
            synchronized (YspProxy.class) {
                curUrl = fresh;
                curUrlAt = now;
                currentUrlUsable = true;
            }
            up = fresh;
        }
        String out = rewrite(text, up);
        int seq = parseSeq(text);
        synchronized (YspProxy.class) {
            cachedM3u8 = out;
            cachedTs = now;
            if (!out.equals(lastGood)) {
                lastGood = out;
                lastAdvanceAt = now;
            }
            if (seq >= 0 && seq != lastSeq) {
                lastSeq = seq;
                lastAdvanceAt = now;
            }
            failStreak = 0;
            blockUntil = 0;
        }
        proxySeq++;
        android.util.Log.i("PLAY", "直连转发 清单 #" + proxySeq + " " + out.length() + " 字节  seq=" + seq);
        return out;
    }

    /** 把上游清单里的相对分片地址改写成走本机 /seg?u= 的绝对地址 */
    private static String rewrite(String text, String up) {
        URI base = URI.create(up);
        StringBuilder sb = new StringBuilder(text.length() + 256);
        for (String raw : text.split("\n")) {
            String line = raw.trim();
            if (line.isEmpty()) {
                continue;
            }
            if (line.startsWith("#")) {
                sb.append(line).append('\n');
                continue;
            }
            String abs;
            try {
                abs = base.resolve(line).toString();
            } catch (Throwable t) {
                abs = line;
            }
            String enc;
            try {
                enc = URLEncoder.encode(abs, "UTF-8");
            } catch (java.io.UnsupportedEncodingException e) {
                enc = abs;
            }
            sb.append("http://127.0.0.1:").append(port).append("/seg?u=")
                    .append(enc).append('\n');
        }
        return sb.toString();
    }

    private static int parseSeq(String text) {
        int i = text.indexOf("#EXT-X-MEDIA-SEQUENCE:");
        if (i < 0) {
            return -1;
        }
        try {
            int j = i + 22;
            int e = text.indexOf('\n', j);
            String s = (e > j ? text.substring(j, e) : text.substring(j)).trim();
            return Integer.parseInt(s.replace("\r", "").trim());
        } catch (Throwable t) {
            return -1;
        }
    }

    /**
     * 分片边收边发（chunked）：一个 5 秒的 1080p 分片 2~3MB，
     * 等上游整段下载完再回给播放器，首帧起码晚好几秒。
     */
    private static void serveSegment(Socket sock, String target) throws IOException {
        int q = target.indexOf("?u=");
        if (q < 0) {
            writeText(sock, 400, "no url", "text/plain");
            return;
        }
        String u = URLDecoder.decode(target.substring(q + 3), "UTF-8");   // "?u=" 三位，别多切一个字符
        byte[] cached;
        synchronized (SEG) {
            cached = SEG.get(u);
        }
        if (cached != null) {
            writeData(sock, 200, cached, "video/mp2t");
            return;
        }
        okhttp3.Response resp = openBoth(u, false);
        String served = u;
        if (resp == null) {
            // 卫视那批 CDN 会「清单给 A 节点的 vkey、分片却落在 B 节点」，B 节点对 A 的 vkey 一律 403；
            // 半分钟前签的地址也可能刚好过期。这里强制重签一次，按同一片名在新 vkey 下再取一遍。
            android.util.Log.i("PLAY", "分片 403/失败，重签后换新地址取：" + tail(u));
            String alt = matchByFileName(u);
            if (alt != null && !alt.equals(u)) {
                resp = openBoth(alt, false);
                if (resp != null) {
                    served = alt;
                }
            }
        }
        if (resp == null) {
            android.util.Log.i("PLAY", "分片重签后仍取不到：" + tail(u));
            throw new IOException("分片打不开（重签后仍是 403）");
        }
        okhttp3.Response respF = resp;
        String servedF = served;
        try {
            android.util.Log.i("PLAY", "分片开流 " + respF.code() + " 长度=" + respF.body().contentLength());
            OutputStream os = sock.getOutputStream();
            os.write(("HTTP/1.1 200 OK\r\nContent-Type: video/mp2t\r\n"
                    + "Transfer-Encoding: chunked\r\nAccess-Control-Allow-Origin: *\r\n"
                    + "Connection: close\r\n\r\n").getBytes("UTF-8"));
            java.io.InputStream in = respF.body().byteStream();
            byte[] buf = new byte[16 * 1024];
            java.io.ByteArrayOutputStream acc = new java.io.ByteArrayOutputStream();
            int n;
            while ((n = in.read(buf)) > 0) {
                os.write(hexLen(n));
                os.write(buf, 0, n);
                os.write("\r\n".getBytes("UTF-8"));
                os.flush();
                if (acc.size() < 6 * 1024 * 1024) {
                    acc.write(buf, 0, n);
                }
            }
            os.write("0\r\n\r\n".getBytes("UTF-8"));
            os.flush();
            sock.close();
            if (acc.size() > 0) {
                byte[] data = acc.toByteArray();
                synchronized (SEG) {
                    SEG.put(u, data);
                    if (!servedF.equals(u)) {
                        SEG.put(servedF, data);
                    }
                }
            }
        } finally {
            respF.close();
            try {
                sock.close();
            } catch (Throwable ignored) {
            }
        }
    }

    /** 分片在两种地址族下都试一遍（IPv4 优先，失败换 IPv6）；两次都失败返回 null */
    private static okhttp3.Response openBoth(String u, boolean log) {
        IOException last = null;
        for (boolean v6 : new boolean[]{false, true}) {
            try {
                return YspSource.openStream(u, v6);
            } catch (IOException e) {
                last = e;
                if (log) {
                    android.util.Log.i("PLAY", "分片 " + (v6 ? "IPv6" : "IPv4") + " 失败：" + e.getMessage());
                }
            }
        }
        if (last != null) {
            android.util.Log.i("PLAY", "分片两族都失败：" + last.getMessage()
                    + " u=" + tail(u));
        }
        return null;
    }

    private static String tail(String u) {
        int i = u.lastIndexOf('/');
        String t = i >= 0 ? u.substring(i + 1) : u;
        return t.length() > 110 ? t.substring(0, 110) : t;
    }

    /**
     * 重签一次，在最新清单里找「同一个文件名」的分片，拿它的新地址。
     * CDN 换节点后 vkey 目录会变，但片名（如 2024052703-1786990726.ts）不变。
     */
    private static String matchByFileName(String u) {
        String name = tail(u);
        int qq = name.indexOf('?');
        if (qq >= 0) {
            name = name.substring(0, qq);
        }
        String pl;
        try {
            pl = buildPlaylistForce();
        } catch (IOException e) {
            android.util.Log.i("PLAY", "重签清单失败：" + e.getMessage());
            return null;
        }
        for (String line : pl.split("\n")) {
            int i = line.indexOf("/seg?u=");
            if (i < 0) {
                continue;
            }
            try {
                String cand = URLDecoder.decode(line.substring(i + 7).trim(), "UTF-8");
                String cname = tail(cand);
                int cq = cname.indexOf('?');
                if (cq >= 0) {
                    cname = cname.substring(0, cq);
                }
                if (cname.equals(name)) {
                    return cand;
                }
            } catch (Throwable ignored) {
            }
        }
        return null;
    }

    /** 强制重签（不走「一分钟内复用旧地址」那条捷径） */
    private static String buildPlaylistForce() throws IOException {
        synchronized (REFRESH_LOCK) {
            synchronized (YspProxy.class) {
                currentUrlUsable = false;
                cachedM3u8 = null;
                cachedTs = 0;
            }
            String fresh = YspSource.freshUrl(sid, pid, defn);
            String text = YspSource.fetchText(fresh);
            if (text == null || !text.contains("#EXTM3U")) {
                throw new IOException("重签后上游返回的不是 m3u8");
            }
            synchronized (YspProxy.class) {
                curUrl = fresh;
                curUrlAt = System.currentTimeMillis();
                currentUrlUsable = true;
            }
            return rewrite(text, fresh);
        }
    }

    private static byte[] hexLen(int n) {
        return (Integer.toHexString(n) + "\r\n").getBytes(java.nio.charset.StandardCharsets.US_ASCII);
    }

    private static void writeText(Socket sock, int code, String body, String type) throws IOException {
        writeData(sock, code, body.getBytes("UTF-8"), type);
    }

    private static void writeData(Socket sock, int code, byte[] body, String type) throws IOException {
        StringBuilder h = new StringBuilder();
        h.append("HTTP/1.1 ").append(code).append(" OK\r\n");
        h.append("Content-Type: ").append(type).append("\r\n");
        h.append("Content-Length: ").append(body.length).append("\r\n");
        h.append("Access-Control-Allow-Origin: *\r\n");
        h.append("Connection: close\r\n\r\n");
        OutputStream os = sock.getOutputStream();
        os.write(h.toString().getBytes("UTF-8"));
        os.write(body);
        os.flush();
        sock.close();
    }
}
