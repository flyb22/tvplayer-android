# tvplayer-android

一个面向 Android TV / 电视盒子的 IPTV 直播播放器，支持遥控器操作、离线语音换台、多线路自动切换和 EPG 节目单。

本项目**只是播放器**，不内置、不提供、不分发任何频道列表、播放地址或节目内容。你需要自己准备合法的 M3U / TXT 播放列表。

## 截图

| 播放 | 设置 |
| --- | --- |
| ![播放界面](docs/player.jpg) | ![设置页](docs/settings.jpg) |

## 功能

- **播放列表**：支持 M3U 与 TXT 两种格式，可填主源、备用源、备用源 2，前一个拉不到时自动降级
- **订阅列表**：一行一个地址，加载时把多份清单合并成一张频道表，同名台的多条来源自动变成左右键可切的线路
- **频道管理**：按 `group-title` 分组、分组栏切换、频道搜索、同名频道线路合并与线路计数
- **遥控器操作**：上下键切台，数字键直接输入频道序号，左右键时移（可开关）
- **换台提示**：数字输入和语音换台都在屏幕中央弹出大字号卡片，显示序号、完整频道名和预测结果
- **离线语音换台**：基于 sherpa-onnx 的关键词识别，模型内置在 APK 里，不联网、不上传音频
- **EPG**：支持 XMLTV 节目单，主备两个地址，缓存按地址分开存放
- **播放器**：AndroidX Media3 / ExoPlayer，可选系统、原生、软解、智能四种解码方式，支持画面比例和窗口模式
- **官网直播页直出（网页档）**：把电视台官网的直播页交给 WebView 播，流断了由官网播放器自己重连，比 m3u8 直链稳
- **官网页映射表**：台名到官网页地址的映射可远程更新，改表不用重装 APK，支持填多个地址逐个回退
- **检测升级**：支持 apk 直链、`version.json`、GitHub Releases 三种地址，可加国内镜像前缀
- **其他**：台标加载、线路记忆、超时自动换源、开机自启、深色电视 UI

## 安装

从 [Releases](../../releases) 下载 APK 安装，最低支持 Android 5.0（API 21），适配 armeabi-v7a 与 arm64-v8a。

首次启动会直接进入设置页，填入播放列表地址后返回即可加载。设置页「选择预设源」可以探测当前网关并拼出常用的 `http://网关:8082/...` 地址，也可以直接手动填写完整 URL；「订阅列表（多源合并）」可以一次填多个地址。

## 构建

环境要求：

- JDK 17 或更高（本项目在 JDK 21 上验证）
- Android SDK Platform 34、Build-Tools 34.0.0
- Gradle 8.7（仓库带 wrapper，可直接用 `./gradlew`）

```bash
./gradlew assembleRelease
```

`local.properties` 里只需要一行 SDK 路径：

```properties
sdk.dir=/path/to/Android/Sdk
```

如果要打正式签名包，再补四个键（**不要提交这个文件**）：

```properties
RELEASE_STORE_FILE=/absolute/path/to/release.jks
RELEASE_STORE_PASSWORD=******
RELEASE_KEY_ALIAS=******
RELEASE_KEY_PASSWORD=******
```

缺少这些键时会自动回退到 debug 签名，方便直接编译调试。

## 官网直播页直出（网页档）

IPTV 的 m3u8 直链最怕两件事：CDN 节点换了、token 过期了，播放器只能干等或者报错。而电视台自己的官网直播页不会——流是官网的 H5 播放器在拉，掉线它自己重连，token 它自己续。所以这个 App 多给了一档：**把官网直播页塞进 WebView，让官网自己去播**。

也就是左右键切线路时，排在最前面的那一档（日志里叫「官网」）并不是 m3u，而是一个网页地址。

> **这一档是「有能力播网页」，不是「一定能播」。**
>
> 能不能出画面，取决于你选的这个官网地址本身给不给流。同一个台往往有好几套官网：央视频的 `tv/home?pid=…`、央视网的 `tv.cctv.com/live/…`、卫视自己的站，表现可能完全不同——有的稳定出画面，有的播放器里压根没有 `<video>` 元素，有的有 video 但拿不到流，有的会退回首页对着别的台播。表里某个台实测放不出来，正确做法是在映射表里写成 `-`，让它直接走 m3u，省掉每次十几秒的空等。
>
> 所以「网页播放」的可用范围由你的映射表决定，App 只负责把页面加载起来、把 video 拉成全屏、判定到底有没有出画面、不对就回落。

**工作方式**

1. 按台名查映射表，得到这个台的官网直播页地址（央视和卫视都走央视频 `www.yangshipin.cn/tv/home?pid=…`）
2. WebView 加载页面，注入一段脚本：把 `<video>` 拉成全屏置顶、藏掉导航和广告层、解除 `controls`、页面停在 0 秒时替用户点播放、每 2 秒把播放器状态回传一次
3. 判定「出画面」的标准是 `currentTime > 0.3` 且 `readyState >= 2`——光有 `video` 元素不算
4. 出画面后回传页面身份（URL、标题、页面里的台名字段），App 拿来核对是不是这个台
5. 8 秒内页面里连 `video` 都没有，直接判死回落；页面卡住（时间轴 4 秒不动）也回落

**台标核对**：官网有时会把无效频道号退回首页，画面照样在动，看着像在播其实不是那个台。所以出画面后要把页面里的台名和当前台名对一遍，不符就判「官网页台标不符」并切回 m3u 线路。页面里压根没写台名的不判，避免误杀。

**时间与失败记忆**

- 正常等 45 秒（页面加载 + 播放器初始化 + 拿 token 都比直链慢）
- 某个台失败一次就记一笔，**10 分钟内**再进这个台不再等官网页面，直接用 m3u 线路，日志是「官网页这台 X 分钟前失败过，冷静期内直接走线路 N」
- 冷却到期自动再试；官网页真出过一次画面，计数清零
- 手动按左右键切到「官网」那一档，不受冷静期限制，照样给满 45 秒

**什么机器上不能用**

- **Android 7 及以下**：系统 WebView 是 Chromium 5x 的老内核，解析不了央视频那套页面，直接不建 WebView，网页档停用
- **阉掉 WebView 的运营商盒子**：`WebView.getCurrentWebViewPackage()` 返回 null 时不启用，日志「系统没有可用 WebView，网页档这次不用」
- 剩下的一律回落 m3u，功能不受影响，只是少一档最稳的线路

## 官网页映射表 webmap.txt

映射表就是「台名 → 官网直播页地址」。它不编进 APK，运行时可以随时更新，所以电视台改版、换域名、换 pid 时改表就行，不用重新装机。

**格式**

```
# 注释以 # 或 // 开头
# 台名关键字=首选地址|备选地址

CCTV1综合=https://www.yangshipin.cn/tv/home?pid=600001859|https://tv.cctv.com/live/cctv1/
湖南卫视=600002475
吉林卫视=-
/CCTV1[0-9]/=https://www.yangshipin.cn/tv/home?pid=600001801
```

规则：

- 一行一条，`=` 左边是台名关键字，右边是「首选地址|备选地址」，只写首选也行
- 关键字按「去掉空格、转大写、包含即命中」匹配，写短名就能覆盖「湖南卫视高清」这类变体
- 关键字用 `/…/` 包起来就是正则，适合一批台一起处理
- 右边写 `-` 表示**这个台不要官网页**，直接走 m3u（那些官网确实放不出来的台应该这么写，省掉每次十几秒的等待）
- 只写 pid 或裸地址也行，程序自己拼；`#`、`//` 开头是注释
- 从上往下匹配，**先命中的生效**，所以具体台名放在笼统规则前面

**表从哪来**

设置页 →「官网页映射表地址」，两种填法：

| 填法 | 说明 |
| --- | --- |
| 留空 | 自动取主源同目录下的 `webmap.txt`，例如主源是 `http://192.168.0.1:8082/txt` 就去拉 `http://192.168.0.1:8082/webmap.txt` |
| http 地址 | 盒子启动时自己去拉，例如 `http://192.168.0.1:8082/webmap.txt` |
| 盒子本地路径 | `/sdcard/Android/data/com.iptv.tvplayer/files/webmap.txt`，或 `file:///…`；不需要架服务器，也不用联网 |
| 多个地址 | 用 `\|` 隔开，按顺序试，第一个成功就用 |

多地址的典型写法（内网走本地文件，外网走域名，两边都不通用上次那份）：

```
/sdcard/Android/data/com.iptv.tvplayer/files/webmap.txt|http://你的域名:8082/webmap.txt
```

三个地址全失败也不会把表弄丢，日志打一行「全部地址都没取到，沿用上次那份」，频道照常播。

**怎么生成**

`tools/gen_webmap.py` 是配套脚本，把央视 20 个频道 + 33 个卫视的 pid 拼成表，逐条探一遍 HTTP，再输出 `webmap.txt` 和 `report.txt`：

```bash
python gen_webmap.py                      # 只生成
python gen_webmap.py --push               # 生成后 adb 推到盒子
python gen_webmap.py --push --router      # 再顺手更新路由器上那份
python gen_webmap.py --no-probe           # 跳过探测，几秒完成
```

`--push` 推到 `/sdcard/Android/data/com.iptv.tvplayer/files/webmap.txt` 并回读字节数核对；`--router` 走 SSH + pscp 写到路由器 `/www/webmap.txt`（账号读同目录 `router.cfg` 或环境变量 `ROUTER_HOST/ROUTER_USER/ROUTER_PASS`）。

**注意**：央视频的 `tv/home?pid=` 是纯前端壳，**所有 pid 都返回同一份 HTML**，所以 HTTP 探测只能证明页面在，证不明确实有画面。真要验一个 pid 有没有台，只能在盒子上实播看日志：出现「官网直播页出画面」才算通，「官网页台标不符」是播错台，「没起 video」是起不来。

## 怎么给一个台加官网直播页

整个流程就是四步：**找页面 → 先看看能不能播 → 写进表 → 实播确认**。不需要改代码、也不用重装 APK。

### 第一步：找到这个台的直播页地址

三种来源，按你手上的台类型挑：

**央视频（覆盖最广，央视和绝大多数卫视都有）**

浏览器打开 `https://www.yangshipin.cn`，顶部进「电视」，在频道墙上点开你要的台，地址栏会变成：

```
https://www.yangshipin.cn/tv/home?pid=600002475
```

末尾那串数字就是 pid，**整条地址直接可用**，也可以只写 pid，程序自己拼。卫视、地方台上架情况以下面页面上的实际列表为准。

**央视网（央视专用，老的那套）**

`https://tv.cctv.com/live/` 后面接目录名：

| 台 | 目录 |
| --- | --- |
| CCTV1–CCTV17 | `cctv1/` … `cctv17/`，但有两个例外 |
| CCTV9 纪录 | `cctvjilu/`（不是 cctv9） |
| CCTV14 少儿 | `cctvchild/`（不是 cctv14） |
| CCTV5+ | `cctv5plus/` |
| CCTV4K | 没有，`cctv4k/` 是 404，只能走央视频 |

例：`https://tv.cctv.com/live/cctvjilu/`

**电视台自己的站 / 地方融媒体页**

任何打开就能播的 H5 直播页都行，不限于央视频和央视网。判断标准只有一条：页面里真的有视频在走，而不是海报、不是「该节目暂不可看」、不是只加载个播放器壳。

### 第二步：先在电脑上开一眼

同一个地址在电脑浏览器里能正常播，盒子上才有戏。三种情况直接放弃，别往表里加：

- 页面只有封面图和播放按钮，点了没反应
- 提示地区限制、需要登录、需要下载客户端
- 播放器是 `iframe` 套 `iframe`，视频层扒不出来（App 的注入脚本只处理页面顶层的 `video`）

### 第三步：写进映射表

两种改法，改完都不用重装：

**电视上直接改**：设置页 →「官网页映射表内容」→ 加一行，保存即生效

```
湖南卫视=https://www.yangshipin.cn/tv/home?pid=600002475
```

**改文件**：编辑 `webmap.txt` 再推上去，`gen_webmap.py --push` 会推到盒子、`--push --router` 顺带更新路由器那份

写法要点：

- 左边写短名就行，「湖南卫视」能匹配「湖南卫视高清」「湖南卫视4K」
- 同一个台的第二套页面写在 `|` 后面，首选不行自动换备选
- 已经有同名行的话，新行要放在**它上面**，表是从上往下匹配的
- 只是临时试一下，试完记得删掉，否则会一直优先用你这条

### 第四步：实播确认

电视上切到这个台，按右键切到「官网」那一档，同时开着日志看：

```bash
adb logcat -s PLAY:*
```

对号入座：

| 日志 | 含义 | 下一步 |
| --- | --- | --- |
| `官网直播页出画面` | 成了 | 保留 |
| `官网直播页没起 video，回落直链` | 页面里压根没有 video 元素 | 换地址，或写 `-` |
| `官网页台标不符：期望 → 实际` | 有画面但播的是别的台（pid 无效被退回首页） | 换 pid，或写 `-` |
| `官网页表：这台 X 分钟前失败过` | 在 10 分钟冷静期内，没真正去试 | 等 10 分钟再试，或清掉 `webfail_台名` |
| `官网页表：载入 N 条` 没变化 | 表没加载上 | 检查 `webmapUrl` 指哪，以及文件路径 |

试之前先确认这个台不在冷静期内——否则你看到的「起不来」其实是压根没去试：日志里有没有那句「这台 X 分钟前失败过」就是判据。

### 第五步（可选）：让它进自动生成的表

自己加的台想长期保留，就别只改盒子上那份——改 `tools/gen_webmap.py` 里的 `SATELLITE` 表（台名 → pid），下次 `--push` 生成时自动带上。实测放不出来的台加进 `DEAD_WEB` 集合，生成时会写成 `-`。

## 检测升级

设置页「操作」区里有「检测升级」，点进去可以改检查地址，三种都支持：

| 填法 | 例 |
| --- | --- |
| apk 直链 | `http://192.168.0.1:8082/tvplayer.apk` |
| 版本描述文件 | `http://192.168.0.1:8082/version.json`，内容 `{"versionCode":322,"versionName":"28.31","url":"…apk","changelog":"…"}` |
| GitHub 仓库 | `https://github.com/用户名/仓库`，自动走 `api.github.com/repos/…/releases/latest` |

国内直连 GitHub 慢的话加镜像前缀：

```
https://ghfast.top/https://github.com/用户名/仓库
```

检查到新版本会弹窗显示版本号和更新说明，确认后下载到 `cache/upd/` 并调起系统安装器（需要 `REQUEST_INSTALL_PACKAGES`，首次会跳一次「允许安装未知应用」）。

**自己发版**：把 `build.gradle` 里的 `versionCode` 加一、`versionName` 改掉，编译出 apk，然后在仓库建一个 Release（tag 用版本号，附上 apk）——之后所有装了本 App 的盒子点「检测升级」就能拿到。

## 盒子要求与流畅度取舍

### 系统要求

| 能力 | 要求 | 不满足时 |
| --- | --- | --- |
| 网页档（官网直播页） | **Android 8.0（API 26）及以上** | Android 7 及以下不建 WebView，日志打「Android 7 及以下不启用 WebView 网页档」，全部走本地解码，其他功能不受影响 |
| 网页档的内核 | 系统里得有一个可用的 WebView | 运营商盒子把 WebView 阉掉的会自动停用，日志「系统没有可用 WebView，网页档这次不用」 |
| 长按连走 | root，且 `/dev/input/*` 是 0666 | 长按退化成普通单次点击，其他功能正常 |
| 本地语音 | 麦克风 | 语音入口不可用，其余不受影响 |
| 夏杰语音换台 | 系统里装了 `com.peasun.aispeech` | 只能走 App 内本地识别 |

自查一下自己这台：

```bash
adb shell getprop ro.build.version.sdk        # 26 以下就没有网页档
adb shell dumpsys webviewupdate | head -20    # 看当前 WebView 包名和版本，为空说明被阉了
```

### 想要流畅，就把「官网直播页」关掉

网页档本质是 Chromium 里的 HTML5 视频，吃 CPU、吃内存，换台还得等页面加载。同一台机器上，m3u 直链走系统硬解（MediaCodec）明显更省资源、换台更快。所以：

- 侧栏齿轮进设置面板，「官网直播页」默认是 **✓**，想流畅优先就点成 **✕**——网页档不再加载官网页面，直接播线路地址
- 想彻底不吃 WebView，把「解码器」切成**系统**或**原生**，走硬解
- 实测参考：开发用的盒子是中兴 W152D（Amlogic S905L4、2G 内存、Android 11、32 位 userspace），跑 1080p 的官网页面没问题，换台约一两秒；4K 台和高码率会掉帧；1G 内存的老盒子建议直接关掉网页档

代价要说清楚：关掉官网页面后，流断了不会自己重连，就是普通 m3u 播放器的表现。换来的是换台快、CPU 占用低。如果你常看的某个台直链总掉，把它开回来更省心。

## 遥控与输入

运营商盒子的遥控器大多把「长按」压成几十毫秒的瞬时点击对（`repeat` 恒为 0），App 层根本收不到长按事件。所以长按连走是直接读 `evdev` 输入节点（`/dev/input/eventN`）实现的：按住不放就按固定节奏连续移动。

- 侧栏频道列表：200ms 一格
- 播放界面换台：700ms 一台

需要 root 把 `/dev/input/*` 放成 0666。没有 root 的机器上长按就是普通单次点击，其他功能不受影响。

**焦点**：侧栏第一个频道再按上键、分组栏第一项再按上键，焦点都会跳到右上角齿轮，不会卡住出不去；齿轮按右键到麦克风，再按下回到列表首条。

## 语音遥控

语音换台有两条路，都不联网、不上传音频。

**一、用盒子遥控器的语音键（走系统语音助手）**

运营商盒子的语音键基本都被「夏杰语音」（`com.peasun.aispeech`）接管：按键 → 它录音识别 → 把结果 `startService` 发给登记过的应用。App 里 `LiveVoiceService` 就是这座桥：

1. 启动时向夏杰发一条登记意图，表明自己能处理「直播」这一类指令（`category = 0x4`，一次登记一位，多值登记会互相覆盖，这是踩过的坑）
2. 自己声明一个 Service，`intent-filter` 接 `com.peasun.aispeech.action.live`
3. 夏杰识别完发过来，`common=search` 带 `keyword=湖南卫视`，或 `common=control` 带 `action=next`

这样不用自己录音，遥控器上那个语音键说台名就能换台。

**二、点 App 里的麦克风（走本地离线识别）**

这台机器没有麦克风也能用手机 App 那套；有麦克风的机器上，点右上角麦克风图标直接说话：

- 识别用 sherpa-onnx 的关键词检测（KWS），模型 5MB 烘进 APK，**边说边命中**，不用等一句话说完
- 关键词表由你当前的频道名动态生成，所以「说台名换台」永远和你的列表一致，新增台不用改代码
- 不会出现整句识别后猜台名的同音字串台问题

**能听懂什么**

| 说法 | 动作 |
| --- | --- |
| 台名，如「湖南卫视」「CCTV5」「天津台」 | 切到该台 |
| 下一个 / 下一台 / 换台 / 换一个 | 下一台 |
| 上一个 / 上一台 / 前一个 | 上一台 |
| 暂停 / 停一下 / 继续 / 播放 | 暂停、继续 |
| 大声 / 大点声 / 调大 / 音量大 | 音量加 |
| 小声 / 小点声 / 调小 | 音量减 |
| 静音 / 闭麦 / 关声音 | 静音 |
| 刷新 / 更新频道 / 重新加载 | 重新拉播放列表 |
| 第 N 台 | 按序号切台 |

识别成同音字也能对上：内置一张拼音表（`assets/pinyin.txt`），「湖南为视」这种会被还原成「湖南卫视」再匹配。

**前提与限制**

- 需要麦克风权限；不给权限时语音入口直接不可用，其他功能不受影响
- 走夏杰那条路要求盒子上装了 `com.peasun.aispeech`，且它愿意把指令转发过来；没装就走第二条路
- KWS 只认频道名，说别的话不会触发；控制类指令靠上面的规则表匹配，说法不在表里也不会执行

## 遥控语音助手（voice-assistant）

有些人盒子的遥控语音键走不通：`KEYCODE_ASSIST` 全系统找不到处理者，或者被桌面壳的广播接收器吞掉（实测当贝桌面 lite 的 `HomeRecevier` 收到 `assist` 后直接丢弃），表现就是按了没反应、灯也不亮。

`voice-assistant/` 是一个**无界面**的独立 App，绕开系统按键事件，直接占住遥控器的 USB 音频接口（讯飞互动 `0416:0602` 的接口 3），按协议收语音键报文、开录音、解 G722.1，再把 PCM 经 UDP `50860` 喂给「夏杰语音」识别。

- 开机自启，`Theme.Translucent.NoTitleBar` + `excludeFromRecents`，不闪白屏、不进最近任务
- 首次 USB 授权会自动完成：先 `am force-stop` 掉播放器让授权框浮上来，自动勾"始终允许"，再播放器拉回前台（这一步依赖盒子有 root）
- 详细原理、构建方式和日志排查表见 [voice-assistant/README.md](voice-assistant/README.md)

## 央视频源刷新工具（tools/ysp-refresh）

把央视频官网直播页播放器拿到的直链抓下来，生成 `ysp_live.m3u` 给本项目的「自有源」用。

- `refresh_ysp_live.cmd` 一键跑：起调试 Chrome → `grab.js` 逐台抓 `get_live_info` → `build_m3u.js` 拼台单 → 可选上传路由器 / 重启盒子
- 直链里的 `vkey` 是一次性令牌，第二次请求就 403，属于正常现象，所以是"定时刷新"而不是一次生成永久可用
- `router.cfg`（路由器 host/user/password）与 `chrome-prof/`、`*.log` 都不入库
- 完整用法见 [tools/ysp-refresh/README.md](tools/ysp-refresh/README.md)
## 目录结构

```
app/src/main/java/com/iptv/tvplayer/
├── MainActivity.java      主界面、线路逻辑、多源合并、换台与卡片、网页档调度
├── SettingsActivity.java  设置页（主源/备用源/订阅列表/映射表/检测升级）
├── MenuOverlay.java       侧栏与设置面板
├── M3UParser.java         M3U / TXT 解析
├── WebSource.java         台名 → 官网直播页地址，映射表解析与页面注入脚本
├── UpdateChecker.java     检测升级（apk 直链 / version.json / GitHub Releases）
├── EpgUtil.java           XMLTV 节目单加载与缓存
├── HttpUtil.java          OkHttp 封装（IPv4 优先、媒体放宽证书）
├── OfflineAsr.java        sherpa-onnx 离线关键词识别
├── VoiceCommand.java      语音指令解析
└── ...
app/src/main/assets/kws/  离线识别模型与词表
tools/gen_webmap.py       官网页映射表生成 / 探测 / 推送脚本
voice-assistant/          遥控语音助手（无界面独立 App，源码 + build.ps1）
tools/ysp-refresh/        央视频直链抓取 / 台单生成 / 推送
patch/smali-v29.19/       盒子上这版用的 smali 改动集（手动锁线路 / 节流 10s / IPv4 优先）
```

## 外网访问：先把盒子的 IPv6 打开

想在外面也能用（主源、EPG、映射表都指向家里的域名），盒子得先有公网地址。很多运营商盒子出厂就把 Wi-Fi 的 IPv6 关了，表现为只有 `fe80::`，域名只有 AAAA 记录时直接 `UnknownHostException`。

查一下：

```bash
adb shell cat /proc/sys/net/ipv6/conf/wlan0/disable_ipv6   # 1 = 被关了
adb shell ip -6 addr show wlan0                            # 只有 fe80:: 就是没拿到公网地址
```

手动打开（要 root）：

```bash
adb root
adb shell 'echo 0 > /proc/sys/net/ipv6/conf/wlan0/disable_ipv6
echo 1 > /proc/sys/net/ipv6/conf/wlan0/accept_ra
echo 1 > /proc/sys/net/ipv6/conf/wlan0/autoconf'
```

**问题是重启就失效**——netd 会在开机时重新关掉它。想一劳永逸，只能丢一个开机脚本进 `/system`：

```bash
adb root && adb remount
adb push tools/box/ipv6wlan.sh /system/etc/ipv6wlan.sh
adb push tools/box/zz-ipv6wlan.rc /system/etc/init/zz-ipv6wlan.rc
adb shell 'chmod 755 /system/etc/ipv6wlan.sh; chmod 644 /system/etc/init/zz-ipv6wlan.rc; restorecon /system/etc/ipv6wlan.sh /system/etc/init/zz-ipv6wlan.rc'
adb reboot
```

开机后自检：

```bash
adb shell getprop init.svc.ipv6wlan     # running
adb shell ip -6 addr show wlan0 | grep 2409   # 有公网地址就成
```

脚本每 5 秒兜一次、持续 10 分钟，覆盖 wlan 连上和 netd 重置的时间窗，之后自己退出。想撤销就删掉这两个文件再重启。注意这会改系统分区，亏电/中断有风险，`/` 最好是已验证可写（`adb remount` 成功过）再动。

## 常见问题

**换了台一直黑屏十几秒才出画面？**
那是这一档在等官网直播页。确认这台在映射表里是不是应该写 `-`：官网确实放不出来的台（部分后期上线的卫视 pid）留着只会白等，写 `-` 直接走 m3u 就快了。

**官网那档显示「台标不符」？**
央视频对无效 pid 会退回首页，画面还在动但播的不是这个台。表里把这个 pid 改掉，或者写 `-`。

**设置页改了映射表地址，为什么重启后又变回去了？**
地址存在 `webmap` / `webmapUrl` 两个偏好里，如果同时用 adb 传过 `--es webmap`，会被启动时的自动刷新覆盖。调试时想固定用自己那份，把 `webmapUrl` 指向一个本地路径即可。

**映射表放哪儿？**
不一定要服务器。盒子自己能读的位置就行：`/sdcard/Android/data/com.iptv.tvplayer/files/`（这个目录 App 可读写，`/sdcard/Download/` 在 Android 11 上是写不进去的）。

**外网能用吗？**
m3u 主源、EPG、映射表都走 http，盒子在外网只要有 IPv6 或域名可达就能用；运营商盒子默认可能把 Wi-Fi 的 IPv6 关了（`/proc/sys/net/ipv6/conf/wlan0/disable_ipv6=1`），这种情况需要 root 打开。

## 隐私

- 麦克风权限仅用于本地关键词识别，音频不离开设备
- 没有统计、埋点、广告 SDK
- 应用只访问你填写的播放列表、EPG 和其中包含的媒体地址

## 免责声明

本项目仅提供播放能力，不附带任何内容源。使用者需自行确保所使用播放列表的合法性，并遵守当地法律法规。因使用本软件产生的任何版权或合规问题由使用者自行承担。

## 第三方组件

| 组件 | 许可 |
| --- | --- |
| AndroidX Media3 / ExoPlayer | Apache-2.0 |
| OkHttp | Apache-2.0 |
| Glide | BSD / MIT / Apache-2.0 |
| sherpa-onnx | Apache-2.0 |

`sherpa-onnx` 的识别模型来自 k2-fsa 的公开模型，许可为 Apache-2.0。

## 许可证

[GPL-3.0](LICENSE)
