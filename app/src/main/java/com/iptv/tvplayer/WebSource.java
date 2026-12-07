package com.iptv.tvplayer;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 官网直播页源。
 *
 * 「我的電視·一」之所以稳，不是内核强，而是它压根不播 m3u8 直链：
 * 它把 WebView 指向电视台官网的直播页（例如 tv.cctv.com/live/cctv1/），
 * 由官网自己的 H5 播放器去拉流、带 token、选 CDN 节点，解码与鉴权都由官网播放器负责。
 * 流断了也是官网播放器自己重连，App 完全不管，所以永远不会出现我们那种
 * "播放失败就躺平" 的观感。
 *
 * 这里只做一件很轻的事：把台名映射到官网直播页地址，交给 WebView 加载，
 * 再注入一段脚本把页面里的 <video> 拉成全屏，隐藏掉网页的导航、广告、
 * 台标等干扰元素。
 *
 * 目前覆盖央视全套（官网结构统一、验证过可播）。卫视官网各站结构不同、
 * 部分有地区限制，后续按台逐条补充，不一次性铺开。
 */
final class WebSource {

    private WebSource() {
    }

    private static final Pattern CCTV = Pattern.compile("(?i)CCTV[\\s\\-_]*?(\\d{1,2})\\s*(\\+|PLUS)?");

    /**
     * 可远程覆盖的官网页地址表（一行一条）：
     *
     *   台名关键字=首选地址|备选地址
     *   CCTV1综合=https://www.yangshipin.cn/tv/home?pid=600001859|https://tv.cctv.com/live/cctv1/
     *   CCTV6=-                      （"-" 表示这个台不要官网页，直接走 m3u）
     *   /CCTV1[0-9]/=https://…|…    （用 /…/ 包起来就是正则）
     *
     * 电视台改版、换域名、换 pid 的时候，改这张表就行，不用重新装 APK。
     * 表的来源：手机扫码页里直接粘贴，或者给一个 http 地址让盒子自己去拉。
     */
    private static volatile java.util.List<String[]> MAP = java.util.Collections.emptyList();

    static void loadMap(String text) {
        java.util.List<String[]> list = new java.util.ArrayList<>();
        if (text != null) {
            for (String raw : text.split("\\r?\\n")) {
                String line = raw.trim();
                if (line.isEmpty() || line.startsWith("#") || line.startsWith("//")) continue;
                int eq = line.indexOf('=');
                if (eq <= 0) continue;
                String key = line.substring(0, eq).trim();
                String rest = line.substring(eq + 1).trim();
                if (key.isEmpty()) continue;
                String p = "", a = "";
                if (!rest.equals("-")) {
                    String[] u = rest.split("\\|");
                    p = u.length > 0 ? u[0].trim() : "";
                    a = u.length > 1 ? u[1].trim() : "";
                }
                if (p.isEmpty() && a.isEmpty()) {
                    p = "-";   // 禁用这个台的官网页
                }
                list.add(new String[]{key, p, a});
            }
        }
        MAP = list;
        android.util.Log.i("PLAY", "官网页表：载入 " + list.size() + " 条");
    }

    static int mapSize() {
        return MAP.size();
    }

    private static boolean keyHit(String key, String n) {
        if (key.length() > 2 && key.startsWith("/") && key.endsWith("/")) {
            try {
                return Pattern.compile(key.substring(1, key.length() - 1),
                        Pattern.CASE_INSENSITIVE).matcher(n).find();
            } catch (Throwable e) {
                return false;
            }
        }
        String k = key.replace(" ", "").replace("　", "").toUpperCase();
        return !k.isEmpty() && n.contains(k);
    }

    /** @return null = 表里没这条，按内置规则走；"" = 明确禁用；其它 = 用这条地址 */
    private static String mapPage(String n, int slot) {
        for (String[] e : MAP) {
            if (keyHit(e[0], n)) {
                String u = slot == 0 ? e[1] : e[2];
                if ("-".equals(u)) return "";
                if (!u.isEmpty()) return u;
                return null;   // 这条只给了另一套，本档按内置走
            }
        }
        return null;
    }

    /**
     * 央视各台在「央视频」里的频道号。
     * 这是从「我的電視·一」正在播的页面地址里一条条读出来的（它给央视每台都挂了
     * 两套官网页：央视网一套、央视频一套，界面上就是用户说的「甲 / 乙」）。
     * 实测央视频这套在盒子上真能出画面，央视网那套经常只给个拿不到流的播放器。
     */
    private static final String YSP = "https://www.yangshipin.cn/tv/home?pid=";

    private static String yspPid(int i, boolean plus) {
        if (plus) return i == 5 ? "600001817" : null;
        switch (i) {
            case 1:  return "600001859";
            case 2:  return "600001800";
            case 3:  return "600001801";
            case 4:  return "600001814";
            case 5:  return "600001818";
            case 6:  return "600108442";
            case 7:  return "600004092";
            case 8:  return "600001803";
            case 9:  return "600004078";
            case 10: return "600001805";
            case 11: return "600001806";
            case 12: return "600001807";
            case 13: return "600001811";
            case 14: return "600001809";
            case 15: return "600001815";
            case 16: return "600098637";
            case 17: return "600001810";
            default: return null;
        }
    }

    /**
     * 台名 → 官网直播页地址，没有对应官网页返回 null。
     * 央视优先走央视频（乙），央视频这条不行再由 altPageFor() 给央视网（甲）兜底。
     */
    static String pageFor(String name) {
        if (name == null) return null;
        String n = name.replace(" ", "").replace("　", "").toUpperCase();

        // 先看可远程覆盖的表：电视台改版/换域名时改表即可，不用重装
        String ov = mapPage(n, 0);
        if (ov != null) return ov.isEmpty() ? null : ov;

        if (n.contains("CCTV")) {
            // 4K 没有央视网直播页（/live/cctv4k/ 是 404），但央视频里有
            if (n.contains("4K") || n.contains("超高清")) return YSP + "600002264";
            Matcher m = CCTV.matcher(n);
            if (m.find()) {
                boolean plus = m.group(2) != null;
                try {
                    int i = Integer.parseInt(m.group(1));
                    String pid = yspPid(i, plus);
                    if (pid != null) return YSP + pid;
                } catch (NumberFormatException ignored) {
                }
            }
            // CGTN 那一组央视频也有，央视网没有对应直播页
            if (n.contains("CGTN")) return YSP + "600014550";
        }
        return extra(n);
    }

    /**
     * 同一个台的「另一套官网页」——用来在首选那套播不出来时换一套再试。
     * 央视：首选央视频，备选央视网（老的那套）。
     */
    static String altPageFor(String name) {
        if (name == null) return null;
        String n = name.replace(" ", "").replace("　", "").toUpperCase();
        String ov = mapPage(n, 1);
        if (ov != null) return ov.isEmpty() ? null : ov;
        if (!n.contains("CCTV") || n.contains("4K") || n.contains("超高清") || n.contains("CGTN")) {
            return null;
        }
        Matcher m = CCTV.matcher(n);
        if (!m.find()) return null;
        boolean plus = m.group(2) != null;
        try {
            int i = Integer.parseInt(m.group(1));
            if (plus) return i == 5 ? "https://tv.cctv.com/live/cctv5plus/" : null;
            // 9 和 14 在央视网上不叫 cctv9/cctv14（一个 403 一个 404），目录名是 cctvjilu / cctvchild
            if (i == 9) return "https://tv.cctv.com/live/cctvjilu/";
            if (i == 14) return "https://tv.cctv.com/live/cctvchild/";
            if (i >= 1 && i <= 17) return "https://tv.cctv.com/live/cctv" + i + "/";
        } catch (NumberFormatException ignored) {
        }
        return null;
    }

    /**
     * 少量卫视官网直播页，结构相对稳定、不带强地区限制的才放进来。
     */
    private static String extra(String n) {
        // 东方卫视的 kankanews 直播页实测永远拿不到 video（西瓜播放器不上 video 标签），
        // 挂在这里只会让每次播放白等 6 秒再回落。它的 m3u 线路（bestv.cn）直接能播，
        // 所以不映射，交给档位走本地解码。
        //
        // 卫视各站官网结构不一、还普遍有地区限制，但「央视频」里每个卫视都有直播页，
        // 这是卫视网页档唯一能走通的一条路（pid 表从同名聚合 App 的选台数据里逐条读出来的）。
        for (String[] s : SATELLITE) {
            if (n.contains(s[0])) return YSP + s[1];
        }
        return null;
    }

    /** 卫视 → 央视频频道号。台名用 contains 匹配，写短名即可覆盖「湖南卫视高清」这类变体 */
    private static final String[][] SATELLITE = {
            {"北京卫视", "600002309"},
            {"江苏卫视", "600002521"},
            {"东方卫视", "600002483"},
            {"浙江卫视", "600002520"},
            {"湖南卫视", "600002475"},
            {"湖北卫视", "600002508"},
            {"广东卫视", "600002485"},
            {"广西卫视", "600002509"},
            {"黑龙江卫视", "600002498"},
            {"海南卫视", "600002506"},
            {"重庆卫视", "600002531"},
            {"深圳卫视", "600002481"},
            {"四川卫视", "600002516"},
            {"河南卫视", "600002525"},
            {"东南卫视", "600002484"},
            {"贵州卫视", "600002490"},
            {"江西卫视", "600002503"},
            {"辽宁卫视", "600002505"},
            {"安徽卫视", "600002532"},
            {"河北卫视", "600002493"},
            {"山东卫视", "600002513"},
            {"天津卫视", "600152137"},
            {"吉林卫视", "600190405"},
            {"陕西卫视", "600190400"},
            {"甘肃卫视", "600190408"},
            {"宁夏卫视", "600190737"},
            {"内蒙古卫视", "600190401"},
            {"云南卫视", "600190402"},
            {"山西卫视", "600190407"},
            {"青海卫视", "600190406"},
            {"西藏卫视", "600190403"},
            {"新疆卫视", "600152138"},
            {"中国教育1", "600171827"},
            {"教育卫视", "600171827"},
    };

    /**
     * 注入脚本：把官网页面里的 video 拉成全屏置顶，屏蔽遮罩层，保证自动播放。
     * 用定时器反复拉正，因为官网播放器会自己改样式、插广告层。
     */
    static final String CLEAN_JS =
            "(function(){"
                    + "if(window.__tvpl)return;window.__tvpl=1;"
                    + "var got=false,hasV=false;"
                    // 先盖一层黑幕，免得加载过程中露出官网的导航、推荐位；
                    // video 的 z-index 比它高一级，出画面后自然把它压住
                    + "function mask(){"
                    + "try{"
                    // 已经出画面了就别再盖黑幕：黑幕一盖，video 只要有一点可见性问题就是纯黑
                    + "if(got){var old=document.getElementById('__tvplmask');"
                    + "if(old&&old.parentNode)old.parentNode.removeChild(old);return;}"
                    + "if(document.getElementById('__tvplmask'))return;"
                    + "var root=document.documentElement||document.body;if(!root)return;"
                    + "var d=document.createElement('div');d.id='__tvplmask';"
                    + "d.style.cssText='position:fixed;left:0;top:0;width:100vw;height:100vh;"
                    + "background:#000;z-index:2147482999;pointer-events:none;';"
                    + "root.appendChild(d);}catch(e){}}"
                    + "mask();setInterval(mask,1000);"
                    // 只有「页面里压根没有 video 元素」才快速判死（CCTV6、东方卫视那种）。
                    // 有 video 但还没起播是常态：央视官网页经常要七八秒才出第一帧，
                    // 按 6 秒一刀切会把能播的台误杀，那种情况交给上层 15 秒的首帧超时
                    + "setTimeout(function(){if(!got&&!hasV){try{ANDROID.webNoVideo();}catch(e){}}},8000);"
                    + "function css(){"
                    + "if(!document.getElementById('__tvplcss')){"
                    + "var s=document.createElement('style');s.id='__tvplcss';"
                    + "s.innerHTML='video{position:fixed!important;left:0!important;top:0!important;"
                    + "width:100vw!important;height:100vh!important;object-fit:contain!important;"
                    + "z-index:2147483000!important;background:#000!important;"
                    // visibility 是继承属性：hideRest 藏掉某个祖先时，video 会跟着一起不可见，
                    // 表现就是"时间轴在走、屏幕全黑"。这里强行顶回来，怎么藏都看得见
                    + "visibility:visible!important;opacity:1!important;}';"
                    + "(document.head||document.documentElement).appendChild(s);}}"
                    // 拿到 video 后把页面其它内容（导航、广告、推荐位）藏掉，只留画面
                    + "function hideRest(v){"
                    + "if(window.__tvplhid)return;window.__tvplhid=1;"
                    + "var body=document.body;if(!body)return;"
                    + "var kids=body.children;"
                    + "for(var i=0;i<kids.length;i++){var k=kids[i];"
                    + "try{if(k!==v&&!k.contains(v))k.style.visibility='hidden';}catch(e){}}"
                    + "try{document.documentElement.style.background='#000';}catch(e){}"
                    + "}"
                    + "function fix(){"
                    + "css();"
                    + "var vs=document.querySelectorAll('video');"
                    + "if(vs.length)hasV=true;"
                    + "for(var i=0;i<vs.length;i++){var v=vs[i];"
                    + "if(!v.__tvplb){v.__tvplb=1;}"
                    // 只有真的在走时间轴才算出画面，光有 video 元素不算
                    + "if(v.currentTime>0.3&&v.readyState>=2)got=true;"
                    + "if(got&&!window.__tvplp){window.__tvplp=1;try{ANDROID.webPlaying();}catch(e){}}"
                    // 出画面后回传一次页面身份：URL + 标题 + 正文前 700 字。
                    // 官网把无效频道号退回首页时，画面照样在动，只能靠这个判断是不是那个台
                    + "if(got&&!window.__tvplid){window.__tvplid=1;try{"
                    + "var t=document.title||'';"
                    + "var b=(document.body&&document.body.innerText||'').replace(/\\s+/g,' ').slice(0,700);"
                    // 播放器自己标的台名：各家 DOM 不一，这里把最像的几个位置都抓出来，
                    // 判断「有画面但播的是别的台」主要靠这一串
                    + "var cn=[];"
                    + "var sels=['[class*=channelName]','[class*=channel-name]','[class*=tvName]',"
                    + "'[class*=tv-name]','[class*=chname]','[class*=ch-name]','[class*=player-title]','h1'];"
                    + "for(var si=0;si<sels.length;si++){var es=document.querySelectorAll(sels[si]);"
                    + "for(var ei=0;ei<es.length&&ei<3;ei++){var tx=(es[ei].innerText||'').replace(/\\s+/g,' ').trim();"
                    + "if(tx&&tx.length<=24&&cn.indexOf(tx)<0)cn.push(tx);}}"
                    + "ANDROID.webIdent((location.href||'')+' || '+t+' || NAME:'+cn.slice(0,6).join(' / ')+' || '+b);"
                    + "}catch(e){}}"
                    + "if(got)hideRest(v);"
                    + "if(v.hasAttribute('controls'))v.removeAttribute('controls');"
                    + "try{v.muted=false;}catch(e){}"
                    + "if(v.paused){try{var p=v.play();if(p&&p.catch)p.catch(function(){});}catch(e){}}"
                    // 央视这类播放器有时会盖一层「海报/大播放按钮」，video 存在但要有人点一下才起播。
                    // 一直停在第 0 秒时，每 2 秒替用户点一次（video 本身 + 可能的播放按钮）
                    + "if(v.paused&&v.currentTime<0.3){try{"
                    + "var now=Date.now();"
                    + "if(!v.__tvplk||now-v.__tvplk>2000){v.__tvplk=now;"
                    + "v.dispatchEvent(new MouseEvent('click',{bubbles:true}));"
                    + "var pb=document.querySelector('[class*=poster],[class*=play-btn],[class*=playBtn],"
                    + "[class*=cover-play],[class*=btnPlay],[class*=PlayBtn]');"
                    + "if(pb&&pb.click)pb.click();}}catch(e){}}"
                    + "}"
                    + "var ov=document.querySelectorAll('[class*=mask],[class*=Mask],[class*=cover],[class*=Cover],[class*=advert],[id*=advert]');"
                    + "for(var j=0;j<ov.length;j++){try{ov[j].style.pointerEvents='none';}catch(e){}}"
                    + "}"
                    + "setInterval(fix,700);fix();"
                    // 每 4 秒把 video 的真实状态回传一次：黑屏时看 currentTime 停在哪、
                    // readyState 是不是掉回 0、error 是什么码，比看画面猜有用。
                    // 顺手做「卡住」判定：官网页出画面后播放器自己不动了（央视频偶尔会这样），
                    // Chromium 不会报 error，只能靠时间轴不走来发现
                    + "var __lastT={},__lastAt=0;"
                    + "setInterval(function(){"
                    + "try{"
                    + "var vs=document.querySelectorAll('video');"
                    + "if(!vs.length){ANDROID.webLog('无video');return;}"
                    + "var v=vs[0];"
                    + "ANDROID.webLog('t='+v.currentTime.toFixed(1)+' rs='+v.readyState"
                    + "+' ns='+v.networkState+' paused='+v.paused"
                    + "+(v.error?(' err='+v.error.code):'')"
                    + "+' src='+(v.currentSrc||'').slice(0,60));"
                    // 页面里可能同时挂着广告、预告片好几个 video：只要有一个在走时间轴就不算卡。
                    // 注意不能因为 readyState < 2 就把这个 video 跳过——流断掉时 readyState
                    // 正好会掉到 0，那样就永远判不出"卡住"了
                    + "if(!got)return;"
                    + "var now=Date.now(),moved=false,alive=0;"
                    + "for(var i=0;i<vs.length;i++){var w=vs[i];"
                    + "if(w.ended)continue;alive++;"
                    + "var prev=__lastT[i];"
                    + "if(prev===undefined){__lastT[i]=w.currentTime;moved=true;continue;}"
                    + "if(w.currentTime>prev+0.2)moved=true;"
                    + "__lastT[i]=w.currentTime;}"
                    + "if(moved&&alive){__lastAt=now;return;}"
                    + "if(!__lastAt){__lastAt=now;return;}"
                    + "if(now-__lastAt>4000){__lastAt=now;try{ANDROID.webPageStall();}catch(e){}}"
                    + "}catch(e){}"
                    + "},2000);"
                    + "})();";
}
