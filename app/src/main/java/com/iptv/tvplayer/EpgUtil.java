package com.iptv.tvplayer;

import android.content.Context;
import android.util.Xml;

import org.xmlpull.v1.XmlPullParser;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * XMLTV 节目单读取。
 *
 * 只关心一件事：每个频道「现在播什么 / 下一档播什么」。
 * 用 XmlPullParser 流式扫，9MB 的全国节目单也只占几 MB 内存；
 * 下载结果缓存在 filesDir，6 小时内不再重复下载（XMLTV 一天只更新一次）。
 */
public class EpgUtil {

    public static class Now {
        public String cur;
        public String next;
    }

    /** 缓存有效期：6 小时 */
    private static final long CACHE_TTL = 6L * 60L * 60L * 1000L;
    /** 单次下载上限 30MB，够全国节目单 */
    private static final long MAX_BYTES = 30L * 1024 * 1024;

    public static Map<String, Now> load(Context ctx, String url) {
        Map<String, Now> out = new HashMap<>();
        if (url == null || url.trim().isEmpty()) {
            return out;
        }
        File dir = ctx.getFilesDir();
        // 一个地址一份缓存：主 EPG 和备用 EPG 各有各的，不会互相顶掉
        String key = Integer.toHexString(url.trim().hashCode());
        File cache = new File(dir, "epg_cache_" + key + ".xml");
        boolean fresh = cache.exists()
                && System.currentTimeMillis() - cache.lastModified() < CACHE_TTL;
        if (!fresh) {
            File tmp = new File(dir, "epg_cache_" + key + ".tmp");
            try {
                download(url, tmp);
                if (tmp.length() > 1024) {
                    if (cache.exists()) {
                        cache.delete();
                    }
                    tmp.renameTo(cache);
                } else {
                    tmp.delete();
                }
            } catch (Throwable t) {
                // 下不下来就先用旧缓存，实在没有就算了
                if (!cache.exists()) {
                    return out;
                }
            }
        }
        if (!cache.exists()) {
            return out;
        }
        try {
            parse(cache, out);
        } catch (Throwable ignored) {
        }
        return out;
    }

    private static void download(String url, File target) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(60000);
        c.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android) TVPlayer");
        c.setInstanceFollowRedirects(true);
        c.connect();
        InputStream in = c.getInputStream();
        FileOutputStream fo = new FileOutputStream(target);
        byte[] buf = new byte[32768];
        long total = 0;
        int n;
        while ((n = in.read(buf)) > 0) {
            fo.write(buf, 0, n);
            total += n;
            if (total >= MAX_BYTES) {
                break;
            }
        }
        fo.flush();
        fo.close();
        in.close();
        c.disconnect();
    }

    private static void parse(File f, Map<String, Now> out) throws Exception {
        XmlPullParser p = Xml.newPullParser();
        p.setInput(new BufferedInputStream(new FileInputStream(f), 32768), "UTF-8");

        Map<String, String> idName = new HashMap<>();
        Map<String, long[]> nextStart = new HashMap<>();
        Map<String, String> nextTitle = new HashMap<>();
        long now = System.currentTimeMillis();

        String channelId = null;
        String progChannel = null;
        String progTitle = null;
        long progStart = 0;
        long progStop = 0;

        int ev = p.getEventType();
        while (ev != XmlPullParser.END_DOCUMENT) {
            if (ev == XmlPullParser.START_TAG) {
                String name = p.getName();
                if ("channel".equals(name)) {
                    channelId = p.getAttributeValue(null, "id");
                } else if ("display-name".equals(name) && channelId != null) {
                    String dn = safe(p.nextText());
                    if (!dn.isEmpty() && !idName.containsKey(channelId)) {
                        idName.put(channelId, dn);
                    }
                } else if ("programme".equals(name)) {
                    progChannel = p.getAttributeValue(null, "channel");
                    progStart = parseTime(p.getAttributeValue(null, "start"));
                    progStop = parseTime(p.getAttributeValue(null, "stop"));
                    progTitle = null;
                } else if ("title".equals(name) && progChannel != null && progTitle == null) {
                    progTitle = safe(p.nextText());
                }
            } else if (ev == XmlPullParser.END_TAG) {
                String name = p.getName();
                if ("channel".equals(name)) {
                    channelId = null;
                } else if ("programme".equals(name)) {
                    if (progChannel != null && progTitle != null && !progTitle.isEmpty()
                            && progStart > 0) {
                        String display = idName.get(progChannel);
                        if (display == null || display.isEmpty()) {
                            display = progChannel;
                        }
                        record(out, display, progTitle, progStart, progStop,
                                now, nextStart, nextTitle);
                    }
                    progChannel = null;
                    progTitle = null;
                }
            }
            ev = p.next();
        }

        for (Map.Entry<String, String> e : nextTitle.entrySet()) {
            Now n = out.get(e.getKey());
            if (n != null) {
                n.next = e.getValue();
            }
        }
    }

    private static void record(Map<String, Now> out, String display, String title,
                               long start, long stop, long now,
                               Map<String, long[]> nextStart, Map<String, String> nextTitle) {
        Now n = out.get(display);
        if (n == null) {
            n = new Now();
            out.put(display, n);
        }
        if (stop > 0 && start <= now && now < stop) {
            n.cur = title;
        } else if (start > now) {
            long[] best = nextStart.get(display);
            if (best == null || start < best[0]) {
                nextStart.put(display, new long[]{start});
                nextTitle.put(display, title);
            }
        }
    }

    private static String safe(String s) {
        return s == null ? "" : s.trim();
    }

    /** XMLTV 时间：20261201143000 +0800 */
    private static long parseTime(String s) {
        if (s == null || s.length() < 14) {
            return -1;
        }
        try {
            String t = s.trim();
            String zone = "";
            int sp = t.indexOf(' ');
            if (sp > 0) {
                zone = t.substring(sp + 1).trim();
                t = t.substring(0, sp);
            }
            SimpleDateFormat f = new SimpleDateFormat("yyyyMMddHHmmss", Locale.US);
            f.setLenient(false);
            java.util.Date d = f.parse(t.substring(0, 14));
            if (d == null) {
                return -1;
            }
            long ms = d.getTime();
            if (zone.length() == 5) {
                int sign = zone.startsWith("-") ? -1 : 1;
                int hh = Integer.parseInt(zone.substring(1, 3));
                int mm = Integer.parseInt(zone.substring(3, 5));
                long off = sign * (hh * 60L + mm) * 60L * 1000L;
                long localOff = Calendar.getInstance().getTimeZone().getOffset(ms);
                ms = ms - localOff + off;
            }
            return ms;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** 调试用：把缓存删掉，下次强制重下 */
    public static void clearCache(Context ctx) {
        try {
            new File(ctx.getFilesDir(), "epg_cache.xml").delete();
        } catch (Throwable ignored) {
        }
    }
}
