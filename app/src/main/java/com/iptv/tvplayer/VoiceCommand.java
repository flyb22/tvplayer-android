package com.iptv.tvplayer;

import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 把一句中文口令解析成可执行的指令。
 * 纯规则实现，不依赖任何在线服务。
 */
public class VoiceCommand {

    public static final int NONE = 0;
    public static final int CHANNEL = 1;
    public static final int NEXT = 2;
    public static final int PREV = 3;
    public static final int VOL_UP = 4;
    public static final int VOL_DOWN = 5;
    public static final int MUTE = 6;
    public static final int UNMUTE = 7;
    public static final int PLAY = 8;
    public static final int PAUSE = 9;
    public static final int REFRESH = 11;
    public static final int INDEX = 12;

    /* ---------- 拼音表：离线识别写错同音字时用它兜底 ---------- */

    private static java.util.Map<Character, String[]> PY;
    private static final java.util.Map<String, java.util.List<String>> PY_CACHE =
            new java.util.HashMap<>();

    /** 启动时在后台线程调一次，把拼音资源读进内存 */
    public static void initPinyin(android.content.Context ctx) {
        if (PY != null || ctx == null) {
            return;
        }
        java.util.HashMap<Character, String[]> m = new java.util.HashMap<>(24000);
        try (java.io.BufferedReader br = new java.io.BufferedReader(
                new java.io.InputStreamReader(ctx.getAssets().open("pinyin.txt"), "UTF-8"))) {
            String line;
            while ((line = br.readLine()) != null) {
                int sp = line.indexOf(' ');
                if (sp < 2) {
                    continue;
                }
                m.put(line.charAt(0), line.substring(sp + 1).split("/"));
            }
        } catch (Throwable ignored) {
            // 读不到就只是少一层容错，不影响其它功能
        }
        PY = m;
    }

    public static boolean pinyinReady() {
        return PY != null;
    }

    /** 汉字串转成拼音串的若干种可能（多音字各算一种，最多 8 种） */
    private static java.util.List<String> pinyinVariants(String s) {
        if (s == null || s.isEmpty()) {
            return java.util.Collections.emptyList();
        }
        java.util.List<String> cached = PY_CACHE.get(s);
        if (cached != null) {
            return cached;
        }
        java.util.List<String> out = new java.util.ArrayList<>();
        out.add("");
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            String[] syl = PY == null ? null : PY.get(ch);
            if (syl == null || syl.length == 0) {
                // 字母、数字、符号原样保留
                for (int k = 0; k < out.size(); k++) {
                    out.set(k, out.get(k) + ch);
                }
                continue;
            }
            java.util.List<String> next = new java.util.ArrayList<>();
            for (String pre : out) {
                for (String one : syl) {
                    next.add(pre + one);
                    if (next.size() >= 8) {
                        break;
                    }
                }
                if (next.size() >= 8) {
                    break;
                }
            }
            out = next;
        }
        if (PY_CACHE.size() > 2000) {
            PY_CACHE.clear();
        }
        PY_CACHE.put(s, out);
        return out;
    }

    /** 两串的最接近拼音距离，无法比较时返回很大的数 */
    private static int pinyinDistance(String a, String b) {
        if (PY == null) {
            return Integer.MAX_VALUE;
        }
        java.util.List<String> va = pinyinVariants(a);
        java.util.List<String> vb = pinyinVariants(b);
        if (va.isEmpty() || vb.isEmpty()) {
            return Integer.MAX_VALUE;
        }
        int best = Integer.MAX_VALUE;
        for (String x : va) {
            if (x.isEmpty()) {
                continue;
            }
            for (String y : vb) {
                if (y.isEmpty() || x.charAt(0) != y.charAt(0)) {
                    continue;   // 声母都不一样，没必要细算
                }
                int d = distance(x, y);
                if (d < best) {
                    best = d;
                }
            }
        }
        return best;
    }

    public int type = NONE;
    public Channel channel;
    public int index = -1;
    public String raw = "";

    private static final String[] CN_DIGITS = {"零", "一", "二", "三", "四", "五", "六", "七", "八", "九"};
    private static final Pattern SHI = Pattern.compile("([一二三四五六七八九两])?十([一二三四五六七八九两])?");
    private static final Pattern PURE_NUM = Pattern.compile("^(?:第)?(\\d{1,3})(?:台|频道)?$");
    private static final Pattern JUNK = Pattern.compile(
            "[\\s\\u3000,，。.!！?？、:：;；\"'“”‘’()（）\\[\\]【】《》\\-_]");
    private static final Pattern VERBS = Pattern.compile(
            "换个台|换个频道|换台|切换|切到|换到|换成|调到|转到|打开|播放|放|我要看|我想看|想看|看一下|看看|看|换|调");

    public static String normalize(String s) {
        if (s == null) {
            return "";
        }
        String t = s.toLowerCase();
        t = JUNK.matcher(t).replaceAll("");
        t = t.replaceAll("中央电视台|中央台|央视|中央", "cctv");
        t = t.replaceAll("中国环球电视网", "cgtn");
        t = cn2num(t);
        t = t.replaceAll("电视频道|频道|电视台|台|套", "");
        return t;
    }

    private static int digitOf(String c) {
        if (c == null || c.isEmpty()) {
            return -1;
        }
        if ("两".equals(c)) {
            return 2;
        }
        for (int i = 0; i < CN_DIGITS.length; i++) {
            if (CN_DIGITS[i].equals(c)) {
                return i;
            }
        }
        return -1;
    }

    private static String cn2num(String s) {
        if (s == null || s.isEmpty()) {
            return "";
        }
        Matcher m = SHI.matcher(s);
        StringBuffer sb = new StringBuffer();
        while (m.find()) {
            int tens = m.group(1) == null ? 1 : digitOf(m.group(1));
            int ones = m.group(2) == null ? 0 : digitOf(m.group(2));
            if (tens < 0) {
                tens = 1;
            }
            if (ones < 0) {
                ones = 0;
            }
            m.appendReplacement(sb, String.valueOf(tens * 10 + ones));
        }
        m.appendTail(sb);
        String r = sb.toString();
        for (int i = 0; i < CN_DIGITS.length; i++) {
            r = r.replace(CN_DIGITS[i], String.valueOf(i));
        }
        r = r.replace("两", "2").replace("〇", "0");
        return r;
    }

    /** 在频道表里找名字最贴近的一个（自动容忍识别错字，如「湖南位置」→湖南卫视） */
    public static Channel findChannel(List<Channel> list, String q) {
        String nq = normalize(q);
        if (nq.isEmpty() || list == null || list.isEmpty()) {
            return null;
        }
        Channel best = null;
        int bestScore = -1;
        Channel fuzzy = null;
        int fuzzyDist = Integer.MAX_VALUE;
        int fuzzyLen = 0;
        Channel sound = null;
        int soundDist = Integer.MAX_VALUE;
        int soundLen = 0;
        for (Channel ch : list) {
            String nn = normalize(ch.name);
            int sc = -1;
            if (nn.equals(nq)) {
                sc = 1000;
            } else if (nn.startsWith(nq)) {
                sc = 800 - (nn.length() - nq.length());
            } else if (nn.indexOf(nq) > 0) {
                sc = 600 - (nn.length() - nq.length());
            } else if (nq.contains(nn) && nn.length() >= 2) {
                sc = 400 - Math.abs(nq.length() - nn.length()) * 4;
            }
            if (sc > bestScore) {
                bestScore = sc;
                best = ch;
            }
            // 离线小模型常把同音字写错，按编辑距离兜一层
            if (nn.length() >= 2 && Math.abs(nn.length() - nq.length()) <= 2) {
                int d = distance(nn, nq);
                int allow = Math.max(1, Math.min(2, nn.length() / 3));
                boolean alike = nn.charAt(0) == nq.charAt(0)
                        || shared(nn, nq) * 2 >= nq.length();
                if (d <= allow && alike && (d < fuzzyDist
                        || (d == fuzzyDist && nn.length() > fuzzyLen))) {
                    fuzzyDist = d;
                    fuzzyLen = nn.length();
                    fuzzy = ch;
                }
            }
            // 拼音比对：「湖南位置」和「湖南卫视」汉字差两个，读音只差一点
            if (nn.length() >= 2 && nn.length() <= nq.length() + 2) {
                int pd = pinyinDistance(nn, nq);
                if (pd != Integer.MAX_VALUE) {
                    int len = Math.max(nn.length(), nq.length());
                    int allow = Math.max(2, len / 5);
                    if (pd <= allow && (pd < soundDist
                            || (pd == soundDist && nn.length() > soundLen))) {
                        soundDist = pd;
                        soundLen = nn.length();
                        sound = ch;
                    }
                }
            }
        }
        if (bestScore >= 0) {
            return best;
        }
        return fuzzy != null ? fuzzy : sound;
    }

    /** 两个词重合了几个字 */
    private static int shared(String a, String b) {
        int n = 0;
        for (int i = 0; i < b.length(); i++) {
            if (a.indexOf(b.charAt(i)) >= 0) {
                n++;
            }
        }
        return n;
    }

    /** 编辑距离，只用来纠识别错字，长度都不到 10，直接算 */
    private static int distance(String a, String b) {
        int n = a.length();
        int m = b.length();
        int[] prev = new int[m + 1];
        int[] cur = new int[m + 1];
        for (int j = 0; j <= m; j++) {
            prev[j] = j;
        }
        for (int i = 1; i <= n; i++) {
            cur[0] = i;
            char ca = a.charAt(i - 1);
            for (int j = 1; j <= m; j++) {
                int cost = ca == b.charAt(j - 1) ? 0 : 1;
                cur[j] = Math.min(Math.min(cur[j - 1] + 1, prev[j] + 1), prev[j - 1] + cost);
            }
            int[] tmp = prev;
            prev = cur;
            cur = tmp;
        }
        return prev[m];
    }

    private static Channel findNumberChannel(List<Channel> list, String num) {
        if (list == null) {
            return null;
        }
        Pattern p = Pattern.compile("cctv" + num + "(?!\\d)");
        for (Channel ch : list) {
            String nn = normalize(ch.name);
            if (nn.equals("cctv" + num) || p.matcher(nn).find()) {
                return ch;
            }
        }
        return null;
    }

    public static VoiceCommand parse(String raw, List<Channel> channels) {
        VoiceCommand c = new VoiceCommand();
        c.raw = raw == null ? "" : raw;
        String t = normalize(raw);
        if (t.isEmpty()) {
            return c;
        }

        if (containsAny(t, "取消静音", "解除静音", "打开声音", "开声音", "恢复声音")) {
            c.type = UNMUTE;
            return c;
        }
        if (containsAny(t, "静音", "闭麦", "关声音", "别出声")) {
            c.type = MUTE;
            return c;
        }
        if (matchesAny(t, "大声", "大点声", "大一点", "声音大", "音量大", "调大", "开大",
                "增大", "加音", "听不见", "太小声")) {
            c.type = VOL_UP;
            return c;
        }
        if (matchesAny(t, "小声", "小点声", "小一点", "声音小", "音量小", "调小", "减小",
                "轻点", "太吵")) {
            c.type = VOL_DOWN;
            return c;
        }
        if (matchesAny(t, "暂停", "停一下", "别播", "停下")) {
            c.type = PAUSE;
            return c;
        }
        if (matchesAny(t, "下一个", "下一台", "下个台", "下一个频道", "换台", "换一个",
                "换个台", "往下")) {
            c.type = NEXT;
            return c;
        }
        if (matchesAny(t, "上一个", "上一台", "上个台", "上一个频道", "前一个", "往前")) {
            c.type = PREV;
            return c;
        }
        if (matchesAny(t, "刷新", "更新频道", "重新加载", "重新获取")) {
            c.type = REFRESH;
            return c;
        }

        Matcher nm = PURE_NUM.matcher(t);
        if (nm.matches()) {
            String num = nm.group(1);
            Channel byNum = findNumberChannel(channels, num);
            if (byNum != null) {
                c.type = CHANNEL;
                c.channel = byNum;
                return c;
            }
            try {
                // index 现在存的是「全局台号」（从 1 开始），和列表左侧数字、数字键同一套
                int no = Integer.parseInt(num);
                if (no > 0) {
                    c.type = INDEX;
                    c.index = no;
                    return c;
                }
            } catch (NumberFormatException ignored) {
                // 忽略，继续往下匹配
            }
        }

        String q = VERBS.matcher(t).replaceAll("").trim();
        if (!q.isEmpty() && !q.equals(t)) {
            Channel hit = findChannel(channels, q);
            if (hit != null) {
                c.type = CHANNEL;
                c.channel = hit;
                return c;
            }
        }
        Channel hit2 = findChannel(channels, t);
        if (hit2 != null && t.length() >= 2) {
            c.type = CHANNEL;
            c.channel = hit2;
            return c;
        }
        if (matchesAny(t, "播放", "继续", "接着放")) {
            c.type = PLAY;
        }
        return c;
    }

    private static boolean containsAny(String s, String... keys) {
        for (String k : keys) {
            if (s.contains(k)) {
                return true;
            }
        }
        return false;
    }

    private static boolean matchesAny(String s, String... keys) {
        return containsAny(s, keys);
    }
}
