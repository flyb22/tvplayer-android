# 遥控语音助手（voice-assistant）

一个**无界面**的小 App，专门解决"盒子遥控器上的语音键不工作"这件事。

它不弹界面、不进多任务列表，开机自己起，在后台守着遥控器的 USB 音频通道；你按下语音键，它把音频解出来喂给盒子上的「夏杰语音」，识别结果由夏杰照常处理。

## 为什么需要它

运营商盒子的语音键通常被「夏杰语音」（`com.peasun.aispeech`）接管，但夏杰只认系统输入栈送来的 `KEYCODE_ASSIST`。不少盒子的遥控语音键根本不产生这个键值，或者被桌面壳的广播接收器吞掉（实测当贝桌面 lite 的 `HomeRecevier` 会收走并丢弃 `assist`），结果就是：按了没反应、红灯也不亮。

这个 App 换了一条路：不依赖系统按键事件，直接占住遥控器的 USB 音频接口，按官方遥控协议走自己的通道。

## 它是怎么工作的

遥控器（讯飞互动 `0416:0602`）在 USB 上暴露 5 个接口：

```
接口 1 / 2 / 4 → usbhid 驱动 → event2/3/4（普通按键、音量等，进系统输入栈）
接口 3         → 音频 + 语音键报文（自定义协议，App 直接 claim）
```

App 做的事：

1. 找到 `0416:0602` 设备，`claimInterface(3, force=true)` 把接口 3 从内核驱动手里拿过来
2. 一直 `bulkTransfer` 读端点 `0x84`，等遥控器发 `01 82 03 xx ...`（语音键按下）
3. 收到后按协议回 `01 01 01 00`（开始录音），遥控器红灯亮、开始上传 G722.1 音频
4. 解码成 16-bit PCM（`G7221Decoder`），边收边通过 UDP `127.0.0.1:50860` 推给夏杰的 `AIMicService`
5. 键释放（`01 82 03` 且 payload 为 0）或静音超时，发 `01 01 00 00` 停录并收尾

识别本身完全由夏杰完成，本 App 不联网、不上传音频。

## 编译

没有用 Gradle，仓库里带一个最小构建脚本（javac + d8 + aapt2 + apksigner）：

```powershell
# 需要 JDK（javac 在 PATH 或设 JAVA_HOME）和 Android SDK Platform 34
.\build.ps1
```

只出未签名包。要出可安装的包，自己指定签名：

```powershell
.\build.ps1 -Keystore D:\key\my.jks -KsAlias my -KsPass ***
```

口令优先取参数，其次取环境变量 `KS_PASS` / `KEY_PASS`，都没有就交互输入。**仓库里不放任何 keystore，也不放口令。**

SDK 路径按 `ANDROID_HOME` 找，没有就退回 `%LOCALAPPDATA%\Android\Sdk`。

## USB 授权（重点）

Android 的 USB 权限有两个坑：

1. **重启就失效**。`/data/system/users/0/usb_device_manager.xml` 里就算有"始终允许"的记录，不少盒子开机后 `UsbManager.hasPermission()` 仍然返回 false。
2. **授权框会被播放器盖住**。`UsbPermissionActivity` 是个普通 Activity，开机时直播 App 若已全屏自启，它会被压到栈底——用户看不见、`uiautomator dump` 也抓不到节点，自动点击全线失败。

所以 App 在申请权限前会先做一步：`am force-stop` 掉播放器，让授权框浮到最上层，再自动勾"始终允许"、点"确定"，拿到权限后立刻把播放器拉回前台。实测日志：

```
requesting permission
AUTOUSB tapped ok (try 0)
permission granted=true
restore player
claim force=true -> true
```

授权成功后写回 `usb_device_manager.xml`，正常情况下下次开机不会再弹框；万一换了遥控或记录被清，下次开机也会自动走一遍上面的流程。

**这些自动化依赖 root**（`su` 可用）：`am force-stop`、写 sysfs、`uiautomator` 点击都要 root。

## 免打扰细节

- Activity 用 `Theme.Translucent.NoTitleBar` + `excludeFromRecents`，启动时不会闪白屏，也不出现在最近任务
- 启动 120 ms 后自己 `moveTaskToBack`，把屏幕留给直播画面
- `KeepService` 是前台服务，只为了不让进程被系统回收（通知栏会有一条"语音遥控 按键监听运行中"）

## 日志

```
/storage/emulated/0/Android/data/com.doubao.usbprobe/files/usbprobe.log
```

每次启动覆盖写。排查顺序：

| 日志 | 含义 |
| --- | --- |
| `dev 416:602 ifaces=5` | 找到遥控器了 |
| `already has permission` | 直接可用；出现 `requesting permission` 说明要先授权 |
| `claim force=true -> true` | 音频接口抢到了；`CLAIM FAILED` 表示被别的进程占着 |
| `keepalive started` | 后台守候中，正常状态 |
| `VOICE-KEY-DOWN` | 收到语音键，已回开录指令（遥控红灯应亮） |
| `audio arrived -> streaming` + `frame#N rms=...` | 音频在进来，rms 有数值说明真有人在说话 |
| `RT pipeline armed` | 已把 PCM 推给夏杰 |

## 已知限制

- 设备 VID/PID 写死 `0416:0602`，换遥控型号要改 `onCreate` 里的匹配
- 接口编号写死 3，遇到别的固件要按 `getInterfaceCount()` 实测
- 必须装「夏杰语音」（`com.peasun.aispeech`）并且它愿意监听 50860；没有它，音频推出去没人收
- 需要 root 才能完成授权自动化和 sysfs 解绑；纯无 root 环境只能靠手动点授权框
- 空闲 3.5 小时会自动关机（可在 `IDLE_LIMIT_MS` 调），这是按盒子的"电视使用习惯"加的，不需要可以删掉 `IdleWatch`

## 许可证

与主仓库一致，GPL-3.0。
