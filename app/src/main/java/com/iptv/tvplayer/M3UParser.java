package com.iptv.tvplayer;

import java.net.URI;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 播放列表解析：同时支持 m3u/m3u8 与 txt（频道名,地址 / 分组,#genre# 两种写法）
 */
public class M3UParser {

    private static final Pattern P_LOGO = Pattern.compile("tvg-logo=\"([^\"]*)\"");
    private static final Pattern P_GROUP = Pattern.compile("group-title=\"([^\"]*)\"");
    private static final Pattern P_ID = Pattern.compile("tvg-id=\"([^\"]*)\"");

    public static List<Channel> parse(String text, String baseUrl) {
        if (text == null || text.isEmpty()) {
            return new ArrayList<>();
        }
        if (text.contains("#EXTINF") || text.startsWith("#EXTM3U")) {
            return parseM3U(text, baseUrl);
        }
        return parseTxt(text, baseUrl);
    }

    /* ---------------- m3u / m3u8 ---------------- */

    private static List<Channel> parseM3U(String text, String baseUrl) {
        List<Channel> out = new ArrayList<>();
        String name = null;
        String logo = "";
        String group = "";
        String id = "";

        for (String raw : text.split("\\r?\\n")) {
            String line = raw.trim();
            if (line.isEmpty()) {
                continue;
            }
            if (line.startsWith("#EXTINF")) {
                int comma = line.lastIndexOf(',');
                name = comma >= 0 ? line.substring(comma + 1).trim() : "";
                logo = find(P_LOGO, line);
                group = find(P_GROUP, line);
                id = find(P_ID, line);
                if (name.isEmpty()) {
                    name = id;
                }
            } else if (line.startsWith("#")) {
                continue;
            } else if (name != null) {
                String url = resolve(line, baseUrl);
                if (url.startsWith("http")) {
                    out.add(new Channel(name, logo, group, url));
                }
                name = null;
                logo = "";
                group = "";
                id = "";
            }
        }
        return out;
    }

    /* ---------------- txt ---------------- */

    private static List<Channel> parseTxt(String text, String baseUrl) {
        List<Channel> out = new ArrayList<>();
        String group = "其他";

        for (String raw : text.split("\\r?\\n")) {
            String line = raw.trim();
            if (line.isEmpty() || line.startsWith("//") || line.startsWith("###")) {
                continue;
            }
            // 分组行：央视,#genre#
            if (line.contains("#genre#")) {
                String g = line.substring(0, line.indexOf("#genre#"));
                g = g.replaceAll("[,，\\s]+$", "").trim();
                group = g.isEmpty() ? "其他" : g;
                continue;
            }
            if (line.startsWith("#")) {
                continue;
            }

            String name;
            String url;
            int comma = line.indexOf(',');
            if (comma > 0) {
                name = line.substring(0, comma).trim();
                url = line.substring(comma + 1).trim();
            } else if (line.startsWith("http")) {
                url = line;
                name = guessName(line);
            } else {
                continue;
            }

            // 某些源用 $ 或 # 分隔多个备用地址，只取第一个
            int cut = indexOfAny(url, '$', '#');
            if (cut > 0) {
                url = url.substring(0, cut).trim();
            }

            url = resolve(url, baseUrl);
            if (!url.startsWith("http")) {
                continue;
            }
            if (name.isEmpty()) {
                name = guessName(url);
            }
            out.add(new Channel(name, "", group, url));
        }
        return out;
    }

    private static int indexOfAny(String s, char a, char b) {
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == a || c == b) {
                return i;
            }
        }
        return -1;
    }

    private static String guessName(String url) {
        String s = url;
        int q = s.indexOf('?');
        if (q > 0) {
            s = s.substring(0, q);
        }
        int slash = s.lastIndexOf('/');
        if (slash >= 0) {
            s = s.substring(slash + 1);
        }
        int dot = s.lastIndexOf('.');
        if (dot > 0) {
            s = s.substring(0, dot);
        }
        return s.isEmpty() ? url : s;
    }

    /* ---------------- 公共 ---------------- */

    private static String find(Pattern p, String src) {
        Matcher m = p.matcher(src);
        return m.find() ? m.group(1) : "";
    }

    private static String resolve(String url, String base) {
        if (url.startsWith("http://") || url.startsWith("https://")) {
            return url;
        }
        if (base == null || base.isEmpty()) {
            return url;
        }
        try {
            return new URI(base).resolve(url).toString();
        } catch (Exception e) {
            return url;
        }
    }
}
