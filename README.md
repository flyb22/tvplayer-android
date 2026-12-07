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

## 目录结构

```
app/src/main/java/com/iptv/tvplayer/
├── MainActivity.java      主界面、线路逻辑、多源合并、换台与卡片
├── SettingsActivity.java  设置页（主源/备用源/订阅列表）
├── MenuOverlay.java       侧栏与设置面板
├── M3UParser.java         M3U / TXT 解析
├── EpgUtil.java           XMLTV 节目单加载与缓存
├── HttpUtil.java          OkHttp 封装（IPv4 优先、媒体放宽证书）
├── OfflineAsr.java        sherpa-onnx 离线关键词识别
├── VoiceCommand.java      语音指令解析
└── ...
app/src/main/assets/kws/  离线识别模型与词表
```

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
