# 央视频（央视频 CNS/央视频直播）源刷新工具

把央视频官网直播页里播放器拿到的直链抓下来，生成一份 `ysp_live.m3u` 台单，供 `tvplayer-android` 的「自有源」使用。

> 直链里的 `vkey` 是一次性令牌：同一条地址第二次请求就 403，通常几十分钟内失效。所以这套工具是"定时刷新"用的，不是一次生成永久有效。

## 目录里有什么

| 文件 | 作用 |
| --- | --- |
| `refresh_ysp_live.cmd` | 一键入口（双击即可），内部调同名 ps1 |
| `refresh_ysp_live.ps1` | 主流程：起调试 Chrome → 抓 → 生成 m3u → 可选上传路由器 → 可选重启盒子 |
| `grab.js` | 用 Chrome DevTools 协议打开 `yangshipin.cn` 各台直播页，hook XHR 里的 `get_live_info` 抓 `playurl` |
| `build_m3u.js` | 把抓到的结果按 `channels.json` 的顺序拼成 m3u，台名尽量沿用 App 内置台单全名 |
| `push_ysp_m3u.ps1` | 通过 pscp/plink 把台单传到 OpenWrt 的 `/www/ysp_builtin.m3u`，并回读校验 |
| `channels.json` | 台名与 `pid` 对照表（决定输出顺序和台名） |
| `live_meta.json` | 上次生成的台单元数据（`name/group/pid/cnlid/defn/url`） |
| `refresh.json` / `part1..3.json` / `weishi1..2.json` | 抓取结果样本（`ok=true` 才进 m3u），可当格式参考 |
| `test1.json` | 单台调试样本 |
| `ysp_live.m3u` | 上次生成的成品台单 |
| `router.cfg.example` | 路由器连接信息模板，复制成 `router.cfg` 填真实值（该文件已在 `.gitignore` 里） |

`chrome-prof/`、`*.log`、`*.err` 都是运行时产物，不入库。

## 环境要求

- Windows + PowerShell 7（没有就退回 PowerShell 5.1，脚本兼容）
- Node.js 18+（要 `fetch` 和 `WebSocket`，Node 18 起自带）
- Chrome（脚本按常见安装路径查找）
- 可选：PuTTY 的 `pscp.exe` / `plink.exe`（要上传路由器才需要）
- 可选：`adb`（要自动重启盒子才需要，在 PATH 里或设 `ANDROID_HOME`）

## 用法

**1. 只抓取、只生成（最常用）**

双击 `refresh_ysp_live.cmd`，或：

```powershell
.\refresh_ysp_live.ps1 -NoPush -NoBox
```

产物是同目录的 `ysp_live.m3u` 和 `live_meta.json`。全程约 `频道数 × 8 秒`，40 来个台大概 5 分钟。

**2. 抓 + 上传路由器**

先把 `router.cfg.example` 复制成 `router.cfg`，一行写三个字段：

```
192.168.0.1 root 你的密码
```

然后：

```powershell
.\refresh_ysp_live.ps1              # 抓 + 上传
```

上传后播放器启动时会从 `http://<路由器>/ysp_builtin.m3u` 自动拉取。

**3. 抓 + 上传 + 让盒子立刻生效**

```powershell
.\refresh_ysp_live.ps1 -Box 192.168.0.50:5555
```

脚本会 `am force-stop` 再 `am start` 播放器，让它重拉台单。

**4. 只重新打包已有抓取结果**

改完 `channels.json` 的台名或顺序后，不必重抓：

```powershell
node build_m3u.js
```

## 抓取是怎么做的

`grab.js` 不起无头浏览器，而是走调试端口：

1. 连 `http://127.0.0.1:9222`，取当前页面
2. 注入 hook：接管 `XMLHttpRequest.open/send`，把 URL 里带 `get_live_info` 的响应全部存进 `window.__res`
3. 逐个 `Page.navigate` 到 `https://www.yangshipin.cn/tv/home?pid=<pid>`，等 8 秒
4. 从 `window.__res` 里挑 `code === 0 && data.playurl` 的那条，拼上 `extended_param` 存进结果

所以只要央视频网页版能播，这套就能抓到；页面改版、参数改名时会断，需要改 `grab.js` 里的匹配条件。

## 判断结果好不好

`live_meta.json` 里每条的 `url` 是最终直链。想看某条还活着没有：

```powershell
curl.exe -s -o NUL -w "%{http_code} %{size_download}`n" "<url>"
```

第一次请求应该是 `200` 加一个几百字节的清单；立刻再来一次会是 `403`——这是正常的，说明 vkey 一次性，不是抓错了。

## 注意

- 台单里只有公开的央视/卫视直播直链，仅供个人自用；分发或商用请自行确认合规
- 刷新频率别太高，`vkey` 由官方接口签发，过密请求可能被限
- `channels.json` 里的台名要与 App 内置台单一致，否则「记忆多源」按台名记忆的线路会对不上
