package com.iptv.tvplayer;

import android.content.Context;
import android.content.SharedPreferences;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.NetworkInterface;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URLDecoder;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 手机扫码改源用的迷你 HTTP 服务。
 *
 * 电视上用遥控器敲网址实在难受，这里在盒子本机起一个只讲几十行 HTTP 的小服务，
 * 电视上显示一个二维码，手机扫开就是个表单：主源 / 备用源 / 备用源 2 / EPG 全在里面，
 * 手机上改完点保存，盒子当场重读配置并重载频道列表。
 *
 * 只用局域网可达的私有地址，不做认证（家里内网，和「我的電視·一」那个 34568 一个思路）。
 */
final class RemoteConfig {

    static final int PORT = 38080;

    private static RemoteConfig inst;

    private final Context app;
    private ServerSocket server;
    private Thread thread;
    private volatile boolean running;

    private RemoteConfig(Context c) {
        app = c.getApplicationContext();
    }

    static synchronized RemoteConfig get(Context c) {
        if (inst == null) {
            inst = new RemoteConfig(c);
        }
        return inst;
    }

    synchronized void start() {
        if (running) {
            return;
        }
        try {
            server = new ServerSocket();
            server.setReuseAddress(true);
            server.bind(new InetSocketAddress(PORT));
        } catch (Throwable e) {
            android.util.Log.i("PLAY", "手机改源服务起不来：" + e);
            server = null;
            return;
        }
        running = true;
        thread = new Thread(new Runnable() {
            @Override
            public void run() {
                loop();
            }
        }, "remote-config");
        thread.setDaemon(true);
        thread.start();
        android.util.Log.i("PLAY", "手机改源服务已启动：" + url());
    }

    synchronized void stop() {
        running = false;
        try {
            if (server != null) {
                server.close();
            }
        } catch (Throwable ignored) {
        }
        server = null;
        thread = null;
    }

    boolean isRunning() {
        return running;
    }

    String url() {
        return "http://" + lanIp() + ":" + PORT + "/";
    }

    /** 局域网地址：优先 192.168/10./172.16-31 的 IPv4，跳过回环 */
    static String lanIp() {
        try {
            List<NetworkInterface> all = Collections.list(NetworkInterface.getNetworkInterfaces());
            String fallback = null;
            for (NetworkInterface ni : all) {
                if (!ni.isUp() || ni.isLoopback()) {
                    continue;
                }
                for (InetAddress a : Collections.list(ni.getInetAddresses())) {
                    if (!(a instanceof Inet4Address) || a.isLoopbackAddress()) {
                        continue;
                    }
                    String ip = a.getHostAddress();
                    if (ip.startsWith("192.168.") || ip.startsWith("10.")) {
                        return ip;
                    }
                    if (fallback == null && ip.startsWith("172.")) {
                        fallback = ip;
                    }
                }
            }
            if (fallback != null) {
                return fallback;
            }
        } catch (Throwable ignored) {
        }
        return "127.0.0.1";
    }

    private void loop() {
        while (running) {
            Socket s = null;
            try {
                s = server.accept();
                s.setSoTimeout(4000);
                handle(s);
            } catch (Throwable ignored) {
            } finally {
                try {
                    if (s != null) {
                        s.close();
                    }
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private void handle(Socket s) throws Exception {
        InputStream in = s.getInputStream();
        BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
        String requestLine = r.readLine();
        if (requestLine == null) {
            return;
        }
        int contentLength = 0;
        String line;
        while ((line = r.readLine()) != null && !line.isEmpty()) {
            int c = line.indexOf(':');
            if (c > 0 && line.substring(0, c).trim().equalsIgnoreCase("Content-Length")) {
                try {
                    contentLength = Integer.parseInt(line.substring(c + 1).trim());
                } catch (Throwable ignored) {
                }
            }
        }
        String body = "";
        if (contentLength > 0 && contentLength < 64 * 1024) {
            char[] buf = new char[contentLength];
            int got = 0;
            while (got < contentLength) {
                int n = r.read(buf, got, contentLength - got);
                if (n <= 0) {
                    break;
                }
                got += n;
            }
            body = new String(buf, 0, got);
        }

        String[] parts = requestLine.split(" ");
        String path = parts.length > 1 ? parts[1] : "/";
        String query = "";
        int q = path.indexOf('?');
        if (q >= 0) {
            query = path.substring(q + 1);
            path = path.substring(0, q);
        }

        Map<String, String> p = new HashMap<>();
        p.putAll(parse(query));
        if (!body.isEmpty()) {
            p.putAll(parse(body));
        }

        SharedPreferences sp = app.getSharedPreferences("iptv", Context.MODE_PRIVATE);

        if (path.equals("/save")) {
            SharedPreferences.Editor e = sp.edit();
            putIf(e, p, "src");
            putIf(e, p, "srcBak");
            putIf(e, p, "srcBak2");
            putIf(e, p, "epgUrl");
            putIf(e, p, "epgBak");
            putIf(e, p, "webmapUrl");
            putIf(e, p, "webmap");
            e.putInt("cfgVer", 2);
            e.apply();
            android.util.Log.i("PLAY", "手机改源：已保存 " + p.keySet());
            MainActivity.applyRemoteConfig();
            respond(s, page(sp, "已保存，盒子正在重新加载频道…"));
            return;
        }
        if (path.equals("/api/settings")) {
            StringBuilder sb = new StringBuilder("{");
            sb.append("\"src\":\"").append(esc(sp.getString("src", ""))).append("\",");
            sb.append("\"srcBak\":\"").append(esc(sp.getString("srcBak", ""))).append("\",");
            sb.append("\"srcBak2\":\"").append(esc(sp.getString("srcBak2", ""))).append("\",");
            sb.append("\"epgUrl\":\"").append(esc(sp.getString("epgUrl", ""))).append("\",");
            sb.append("\"epgBak\":\"").append(esc(sp.getString("epgBak", ""))).append("\",");
            sb.append("\"webmapUrl\":\"").append(esc(sp.getString("webmapUrl", ""))).append("\",");
            sb.append("\"webmap\":\"").append(esc(sp.getString("webmap", ""))).append("\"}");
            respondJson(s, sb.toString());
            return;
        }
        respond(s, page(sp, null));
    }

    private static void putIf(SharedPreferences.Editor e, Map<String, String> p, String key) {
        String v = p.get(key);
        if (v != null) {
            e.putString(key, v.trim());
        }
    }

    private static String esc(String s) {
        if (s == null) {
            return "";
        }
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }

    private static Map<String, String> parse(String s) {
        Map<String, String> m = new HashMap<>();
        if (s == null || s.isEmpty()) {
            return m;
        }
        for (String kv : s.split("&")) {
            if (kv.isEmpty()) {
                continue;
            }
            int i = kv.indexOf('=');
            try {
                if (i < 0) {
                    m.put(URLDecoder.decode(kv, "UTF-8"), "");
                } else {
                    m.put(URLDecoder.decode(kv.substring(0, i), "UTF-8"),
                            URLDecoder.decode(kv.substring(i + 1), "UTF-8"));
                }
            } catch (Throwable ignored) {
            }
        }
        return m;
    }

    private static String page(SharedPreferences sp, String notice) {
        String src = sp.getString("src", "");
        String bak = sp.getString("srcBak", "");
        String bak2 = sp.getString("srcBak2", "");
        String epg = sp.getString("epgUrl", "https://epg.pw/xmltv/epg_CN.xml");
        String epgBak = sp.getString("epgBak", "");
        String last = sp.getString("lastChannel", "");
        return "<!DOCTYPE html><html lang=\"zh-CN\"><head><meta charset=\"utf-8\">"
                + "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"
                + "<title>电视直播 · 改源</title><style>"
                + "body{font-family:-apple-system,'PingFang SC','Microsoft YaHei',sans-serif;"
                + "margin:0;padding:18px;background:#111;color:#eee}"
                + "h1{font-size:19px;margin:6px 0 16px}"
                + "label{display:block;font-size:13px;color:#9aa;margin:14px 0 6px}"
                + "input{width:100%;box-sizing:border-box;padding:11px 12px;font-size:15px;"
                + "border-radius:8px;border:1px solid #333;background:#1c1c1e;color:#eee}"
                + "textarea{width:100%;box-sizing:border-box;padding:11px 12px;font-size:13px;"
                + "font-family:ui-monospace,Menlo,Consolas,monospace;border-radius:8px;"
                + "border:1px solid #333;background:#1c1c1e;color:#eee}"
                + "button{width:100%;margin-top:22px;padding:14px;font-size:17px;border:0;"
                + "border-radius:10px;background:#3478f6;color:#fff}"
                + ".n{margin:0 0 14px;padding:10px 12px;border-radius:8px;background:#14361f;"
                + "color:#7ee2a8;font-size:14px}"
                + ".t{font-size:12px;color:#777;margin-top:18px;line-height:1.7}"
                + "</style></head><body>"
                + (notice == null ? "" : "<p class=\"n\">" + notice + "</p>")
                + "<h1>电视直播 · 改源</h1>"
                + form("主源", "src", src)
                + form("备用源", "srcBak", bak)
                + form("备用源 2", "srcBak2", bak2)
                + form("EPG 接口", "epgUrl", epg)
                + form("备用 EPG 接口", "epgBak", epgBak)
                + form("官网页映射表地址（留空＝自动找主源同目录 webmap.txt）", "webmapUrl",
                sp.getString("webmapUrl", ""))
                + "<label>官网页映射表（电视台改版时改这里，一行一条：台名=首选地址|备选地址）</label>"
                + "<textarea id=\"webmap\" rows=\"7\" placeholder=\"CCTV1综合=https://…|https://…\">"
                + attr(sp.getString("webmap", "")) + "</textarea>"
                + "<button onclick=\"save()\">保存并让电视重新加载</button>"
                + "<p class=\"t\">当前频道：" + (last.isEmpty() ? "—" : last)
                + "<br>支持 m3u 或 txt 地址；留空表示不用这一档。"
                + "<br>映射表里写 <b>-</b> 表示这个台不要官网页，直接走 m3u。"
                + "<br>保存后电视会自己重读源，不用重启 App。</p>"
                + "<script>function save(){var f=['src','srcBak','srcBak2','epgUrl','epgBak','webmapUrl','webmap'];"
                + "var b='';for(var i=0;i<f.length;i++){b+=f[i]+'='+encodeURIComponent("
                + "document.getElementById(f[i]).value)+'&';}"
                + "var x=new XMLHttpRequest();x.open('POST','/save',true);"
                + "x.setRequestHeader('Content-Type','application/x-www-form-urlencoded');"
                + "x.onload=function(){location.reload()};x.send(b);}</script>"
                + "</body></html>";
    }

    private static String form(String label, String id, String value) {
        return "<label>" + label + "</label><input id=\"" + id + "\" value=\"" + attr(value) + "\" "
                + "placeholder=\"http://…\">";
    }

    private static String attr(String s) {
        if (s == null) {
            return "";
        }
        return s.replace("&", "&amp;").replace("\"", "&quot;")
                .replace("<", "&lt;").replace(">", "&gt;");
    }

    private static void respond(Socket s, String html) throws Exception {
        byte[] b = html.getBytes("UTF-8");
        OutputStream o = s.getOutputStream();
        String head = "HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=utf-8\r\n"
                + "Cache-Control: no-store\r\nContent-Length: " + b.length + "\r\n"
                + "Connection: close\r\n\r\n";
        o.write(head.getBytes("UTF-8"));
        o.write(b);
        o.flush();
    }

    private static void respondJson(Socket s, String json) throws Exception {
        byte[] b = json.getBytes("UTF-8");
        OutputStream o = s.getOutputStream();
        String head = "HTTP/1.1 200 OK\r\nContent-Type: application/json; charset=utf-8\r\n"
                + "Content-Length: " + b.length + "\r\nConnection: close\r\n\r\n";
        o.write(head.getBytes("UTF-8"));
        o.write(b);
        o.flush();
    }
}
