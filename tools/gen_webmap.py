# -*- coding: utf-8 -*-
"""一条命令生成「官网直播页映射表」（央视 + 卫视），探一遍，然后直接推到盒子上。

用法：
  python gen_webmap.py               只生成（webmap.txt + report.txt），不动盒子
  python gen_webmap.py --push        生成完用 adb 推到盒子，App 下次启动自动生效
  python gen_webmap.py --push --no-probe
                                     跳过 53 条网址探测，只改表 + 推送（几秒钟）
  python gen_webmap.py --copy-to \\\\192.168.2.1\\nginx
                                     顺便复制一份到别的目录（比如路由器的 nginx 根）

输出（都在本文件同目录）：
  webmap.txt   台名=首选|备选   —— App 侧读这份
  report.txt   每条探测结果 + 结论（哪条能确认、哪条只能确认页面存在）

说明：
  · 央视：首选央视频（盒子上实测能出画面），备选央视网（真实页面，标题能对上台名）
  · 卫视：只有央视频一路，pid 来自官方频道表；DEAD_WEB 里的台实测放不出来，写 "-"
  · 央视频 tv/home?pid= 是纯前端壳（不管 pid 对不对，都返回同一份 9249 字节 HTML），
    所以 HTTP 探测只能证明「页面在」，证明不了「这个 pid 有画面」，真死活得上盒子实播。
"""
import argparse
import os
import re
import shutil
import ssl
import subprocess
import sys
import urllib.request

BOX_FILE = "/sdcard/Android/data/com.iptv.tvplayer/files/webmap.txt"
DEFAULT_DEV = "192.168.2.220:5555"
ADB_HINTS = [
    r"C:\Users\flyb1\AppData\Local\Android\Sdk\platform-tools\adb.exe",
    r"%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe",
]

YSP = "https://www.yangshipin.cn/tv/home?pid="
CTV = "https://tv.cctv.com/live/"

# 台名, 央视频 pid, 央视网目录名（None = 央视网没有这个台的直播页）
CCTV = [
    ("CCTV1综合", "600001859", "cctv1"),
    ("CCTV2财经", "600001800", "cctv2"),
    ("CCTV3综艺", "600001801", "cctv3"),
    ("CCTV4中文国际", "600001814", "cctv4"),
    ("CCTV5体育", "600001818", "cctv5"),
    ("CCTV5+体育赛事", "600001817", "cctv5plus"),
    ("CCTV6电影", "600108442", "cctv6"),
    ("CCTV7国防军事", "600004092", "cctv7"),
    ("CCTV8电视剧", "600001803", "cctv8"),
    ("CCTV9纪录", "600004078", "cctvjilu"),
    ("CCTV10科教", "600001805", "cctv10"),
    ("CCTV11戏曲", "600001806", "cctv11"),
    ("CCTV12社会与法", "600001807", "cctv12"),
    ("CCTV13新闻", "600001811", "cctv13"),
    ("CCTV14少儿", "600001809", "cctvchild"),
    ("CCTV15音乐", "600001815", "cctv15"),
    ("CCTV16奥林匹克", "600098637", "cctv16"),
    ("CCTV17农业农村", "600001810", "cctv17"),
    ("CCTV4K", "600002264", None),
    ("CGTN", "600014550", None),
]

# 卫视：全部走央视频
SAT = [
    ("北京卫视", "600002309"), ("江苏卫视", "600002521"),
    ("东方卫视", "600002483"), ("浙江卫视", "600002520"),
    ("湖南卫视", "600002475"), ("湖北卫视", "600002508"),
    ("广东卫视", "600002485"), ("广西卫视", "600002509"),
    ("黑龙江卫视", "600002498"), ("海南卫视", "600002506"),
    ("重庆卫视", "600002531"), ("深圳卫视", "600002481"),
    ("四川卫视", "600002516"), ("河南卫视", "600002525"),
    ("东南卫视", "600002484"), ("贵州卫视", "600002490"),
    ("江西卫视", "600002503"), ("辽宁卫视", "600002505"),
    ("安徽卫视", "600002532"), ("河北卫视", "600002493"),
    ("山东卫视", "600002513"), ("天津卫视", "600152137"),
    ("吉林卫视", "600190405"), ("陕西卫视", "600190400"),
    ("甘肃卫视", "600190408"), ("宁夏卫视", "600190737"),
    ("内蒙古卫视", "600190401"), ("云南卫视", "600190402"),
    ("山西卫视", "600190407"), ("青海卫视", "600190406"),
    ("西藏卫视", "600190403"), ("新疆卫视", "600152138"),
    ("中国教育1", "600171827"),
]

# 2026-12-07 盒子实播验证：官网页起不了 video（点了只对着一片黑等十来秒）
# 这些台在表里写 "-"，让 App 直接走 m3u 直链
DEAD_WEB = {
    "甘肃卫视", "宁夏卫视", "山西卫视", "青海卫视",
    "吉林卫视", "陕西卫视", "内蒙古卫视", "云南卫视", "西藏卫视",
}

UA = ("Mozilla/5.0 (Linux; Android 11; W152D) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36")

ctx = ssl.create_default_context()
ctx.check_hostname = False
ctx.verify_mode = ssl.CERT_NONE

SHELL_LEN = 9249   # 央视频壳页面固定长度，用来识别「只是壳」


def probe(url):
    """返回 (状态码, 字节数, 标题, 是否是真页面)"""
    req = urllib.request.Request(url, headers={"User-Agent": UA,
                                               "Accept-Language": "zh-CN,zh;q=0.9"})
    try:
        with urllib.request.urlopen(req, timeout=12, context=ctx) as r:
            body = r.read(200000).decode("utf-8", "ignore")
            title = ""
            m = re.search(r"<title>(.*?)</title>", body, re.S | re.I)
            if m:
                title = m.group(1).strip()[:40]
            return r.status, len(body), title
    except Exception as e:  # noqa: BLE001
        return 0, 0, "ERR " + str(e)[:50]


def ysp_verdict(st, ln):
    if st != 200:
        return "页面打不开"
    if ln == SHELL_LEN:
        return "只是外壳（pid 无法校验）"
    return "非标准壳，需人工看一眼"


def ctv_verdict(st, ln, title, name):
    if st != 200:
        return "无此页"
    # 央视网直播页标题形如「CCTV-1综合频道高清直播_CCTV节目官网_央视网」
    num = re.search(r"(\d{1,2})", name)
    if "CCTV" in title.upper() and (num is None or num.group(1) in title):
        return "真页面（标题对得上）"
    if "CCTV" in title.upper():
        return "真页面（标题台号待核）"
    return "页面异常"


def find_adb():
    for h in ADB_HINTS:
        p = os.path.expandvars(h)
        if os.path.exists(p):
            return p
    return shutil.which("adb") or "adb"


# ---------------- 推路由器（8082 那份，别的设备/兜底用） ----------------
ROUTER_WWW = "/www/webmap.txt"          # OpenWrt 的 uhttpd 根，nginx 的 /webmap.txt 反代到它
ROUTER_CFG = "router.cfg"                # 一行：host user password


def router_creds(args):
    host = args.router_host or os.environ.get("ROUTER_HOST", "")
    user = args.router_user or os.environ.get("ROUTER_USER", "")
    pw = args.router_pass or os.environ.get("ROUTER_PASS", "")
    cfg = os.path.join(os.path.dirname(os.path.abspath(__file__)), ROUTER_CFG)
    if (not host or not pw) and os.path.exists(cfg):
        try:
            parts = open(cfg, encoding="utf-8").read().split()
            if len(parts) >= 3:
                host, user, pw = parts[0], parts[1], parts[2]
        except Exception:  # noqa: BLE001
            pass
    return host, user or "root", pw


def find_tool(name):
    for d in (r"D:\Program Files (x86)\putty", r"D:\Program Files\putty",
              r"C:\Program Files\PuTTY", r"C:\Program Files (x86)\Putty"):
        p = os.path.join(d, name + ".exe")
        if os.path.exists(p):
            return p
    return shutil.which(name) or ""


def push_to_router(local_path, host, user, pw):
    """走 SSH 传上去：端口 8082 的 nginx 把 /webmap.txt 反代到 uhttpd 的 /www/webmap.txt"""
    pscp, plink = find_tool("pscp"), find_tool("plink")
    if not pscp or not plink:
        print("[路由器] 没找到 pscp/plink（PuTTY），跳过")
        return False
    target = "%s@%s" % (user, host)
    print("\n[路由器] 上传到 %s" % host)
    try:
        r = subprocess.run([pscp, "-batch", "-pw", pw, local_path, target + ":/tmp/webmap.txt"],
                           capture_output=True, text=True, timeout=60)
        if r.returncode != 0:
            print("[路由器] 上传失败：" + ((r.stdout or "") + (r.stderr or "")).strip())
            return False
        cmd = ("cp -f /tmp/webmap.txt %s && chmod 644 %s && rm -f /tmp/webmap.txt && wc -c %s"
               % (ROUTER_WWW, ROUTER_WWW, ROUTER_WWW))
        r2 = subprocess.run([plink, "-ssh", "-batch", "-pw", pw, target, cmd],
                            capture_output=True, text=True, timeout=40)
        out = ((r2.stdout or "") + (r2.stderr or "")).strip()
        if r2.returncode != 0:
            print("[路由器] 落盘失败：" + out)
            return False
        want = os.path.getsize(local_path)
        got = out.split()[0] if out.split() else "?"
        print("[路由器] 已写入 %s（%s 字节，本地 %d）" % (ROUTER_WWW, got, want))
        # HTTP 回读，确认外面看到的就是这份
        try:
            with urllib.request.urlopen("http://%s:8082/webmap.txt" % host, timeout=8,
                                        context=ctx) as r3:
                body = r3.read().decode("utf-8", "ignore")
            n_off = body.count("=-")
            print("[路由器] http://%s:8082/webmap.txt 回读 %d 字节，禁用项 %d 个"
                  % (host, len(body.encode("utf-8")), n_off))
        except Exception as e:  # noqa: BLE001
            print("[路由器] HTTP 回读失败（不影响已写入）：" + str(e))
        return True
    except Exception as e:  # noqa: BLE001
        print("[路由器] 异常：" + str(e))
        return False


def push_to_box(local_path, dev):
    """生成完直接推到盒子。App 每次启动都会重读这个文件，不用重装、不用重启。"""
    adb = find_adb()
    print("\n[推送] adb = %s" % adb)
    try:
        subprocess.run([adb, "connect", dev], capture_output=True, text=True, timeout=20)
        r = subprocess.run([adb, "-s", dev, "push", local_path, BOX_FILE],
                           capture_output=True, text=True, timeout=60)
        out = (r.stdout or "") + (r.stderr or "")
        if r.returncode != 0 or "1 file pushed" not in out:
            print("[推送] 失败：" + out.strip())
            return False
        print("[推送] 已到盒子 " + BOX_FILE)
        # 回读确认字节数一致
        sz = subprocess.run([adb, "-s", dev, "shell", "wc -c < " + BOX_FILE],
                            capture_output=True, text=True, timeout=20)
        remote = (sz.stdout or "").strip().splitlines()
        print("[推送] 盒子上的大小：%s 字节（本地 %d）" % (
            remote[-1] if remote else "?", os.path.getsize(local_path)))
        return True
    except Exception as e:  # noqa: BLE001
        print("[推送] 异常：" + str(e))
        return False


def main():
    ap = argparse.ArgumentParser(description="生成官网直播页映射表，可选直接推到盒子")
    ap.add_argument("--push", action="store_true", help="生成后用 adb 推到盒子")
    ap.add_argument("--no-probe", action="store_true", help="不探测网址，只生成+推送")
    ap.add_argument("--device", default=DEFAULT_DEV, help="盒子 adb 地址，默认 %s" % DEFAULT_DEV)
    ap.add_argument("--copy-to", default="", help="再把 webmap.txt 复制到这个目录")
    ap.add_argument("--router", action="store_true", help="顺便更新路由器 8082 上那份（SSH）")
    ap.add_argument("--router-host", default="", help="路由器地址，默认读 router.cfg")
    ap.add_argument("--router-user", default="", help="SSH 用户名，默认 root")
    ap.add_argument("--router-pass", default="", help="SSH 密码，默认读 router.cfg / 环境变量 ROUTER_PASS")
    args = ap.parse_args()
    here = os.path.dirname(os.path.abspath(__file__))
    os.chdir(here)

    lines = ["# 央视 + 卫视 官网直播页映射表（gen_webmap.py 自动生成）",
             "# 格式：台名关键字=首选|备选      \"-\"=禁用官网页      /正则/=按正则匹配"]
    report = []
    ok_ysp = ok_ctv = n_probe = 0
    for name, pid, ctv in CCTV:
        page = YSP + pid
        st, ln, title = (200, SHELL_LEN, "央视频") if args.no_probe else probe(page)
        v1 = ysp_verdict(st, ln)
        n_probe += 1
        if st == 200:
            ok_ysp += 1
        alt = (CTV + ctv + "/") if ctv else ""
        v2 = "—"
        t2 = ""
        if alt:
            if args.no_probe:
                st2, ln2, t2 = 200, 0, ""
                v2 = "未探测"
            else:
                st2, ln2, t2 = probe(alt)
                v2 = ctv_verdict(st2, ln2, t2, name)
                if v2.startswith("真页面"):
                    ok_ctv += 1
                if not v2.startswith("真页面"):
                    alt = ""   # 备选不可用就不写进表
        lines.append("%s=%s%s" % (name, page, ("|" + alt) if alt else ""))
        report.append("%-15s %-3s %5d %-22s %s | 央视网 %-22s %s" % (
            name, st, ln, v1, title[:8], v2, (t2[:24] if alt else "")))
    for name, pid in SAT:
        page = YSP + pid
        if name in DEAD_WEB:
            lines.append("%s=-" % name)
            report.append("%-15s 实播验证：官网页起不了画面 → 表里禁用，直走 m3u   (pid %s)" % (name, pid))
            continue
        st, ln, title = (200, SHELL_LEN, "央视频") if args.no_probe else probe(page)
        v1 = ysp_verdict(st, ln)
        n_probe += 1
        if st == 200:
            ok_ysp += 1
        lines.append("%s=%s" % (name, page))
        report.append("%-15s %-3s %5d %-22s %s" % (name, st, ln, v1, title[:8]))

    head = ["# 生成时间 %s" % __import__("datetime").datetime.now().strftime("%Y-%m-%d %H:%M"),
            "# 共 %d 条：央视 %d + 卫视 %d" % (len(CCTV) + len(SAT), len(CCTV), len(SAT)),
            ("# 本次未做网址探测（--no-probe）" if args.no_probe else
             "# 央视频页面可达 %d/%d（%d 台已禁用未探），央视网真页面 %d/%d" % (
                 ok_ysp, n_probe, len(CCTV) + len(SAT) - n_probe, ok_ctv, len(CCTV))),
            ""]
    with open("webmap.txt", "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(head + lines) + "\n")
    with open("report.txt", "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(head + report) + "\n")
    print("\n".join(report))
    print("\n".join(head[1:3]))
    print("共 %d 条 → webmap.txt / report.txt" % (len(lines) - 2))

    if args.copy_to:
        try:
            dst = os.path.join(args.copy_to, "webmap.txt")
            shutil.copyfile("webmap.txt", dst)
            print("[复制] 已复制到 " + dst)
        except Exception as e:  # noqa: BLE001
            print("[复制] 失败：" + str(e))

    if args.push:
        push_to_box(os.path.join(here, "webmap.txt"), args.device)

    if args.router:
        host, user, pw = router_creds(args)
        if not host or not pw:
            print("\n[路由器] 缺账号：在 router.cfg 里写一行 `192.168.2.1 root 密码`，"
                  "或用 --router-host/--router-user/--router-pass")
        else:
            push_to_router(os.path.join(here, "webmap.txt"), host, user, pw)


if __name__ == "__main__":
    main()


