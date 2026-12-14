# smali 补丁包（v29.19）

这组文件不是完整源码，而是**给官方 APK 打差异补丁用的最小 smali 文件集**：把它们覆盖到 apktool 反编译出来的
`smali_classes3/com/iptv/tvplayer/` 下，重新打包，就得到盒子上实际运行的那个改版。

之所以用 smali 而不是改 `app/` 里的 Java 源码，是因为当时拿不到官方类库的完整依赖，只能对成品 dex 做最小改动。

## 文件与对应改动

| 文件 | 涉及的行为 |
| --- | --- |
| `YspSource.smali` | 央视频接口签名取流：`bkliveinfo` 接口地址 / Referer / UA，取清单顺序改成 IPv4 优先（原版 IPv6 优先） |
| `YspProxy.smali` | 本机转发层：`SIGN_MIN_GAP` 签名节流窗口（10 秒），`openBoth` 的 IPv4/IPv6 并发与失败提示 |
| `MainActivity.smali` | `play()` 的快路径（URL 带 `ytime` 且未过期就直接用、不重签）、`manualPick` 手动锁线路、`firstFrameShown/forceSign` 复位 |
| `MainActivity_81.smali` | 自动换源回调 `$81`：`manualPick` 为真时**不自动跳线路**，改为提示「当前线路播不了，请在菜单里手动换线路」 |

（原文件名为 `MainActivity$81.smali`，这里为避免 `$` 在 URL 中的转义问题改名，覆盖时记得改回去。）

## 打包方式

```text
apktool d 官方.apk -o out/
# 覆盖上面 4 个文件到 out/smali_classes3/com/iptv/tvplayer/
apktool b out -o patched-unsigned.apk
apksigner sign --ks <你的 keystore> patched-unsigned.apk
```

本项目实际用的是 dexswap 方式（只替换 `classes3.dex`，其余资源与原版逐字节一致），好处是包结构和原版完全相同。

## 与 `app/` 目录的关系

`app/` 是同一套播放器的源码工程，但更新节奏不同：这里记录的是**在盒子上现场验证过的行为改动**，源码工程里对应逻辑尚未同步。
如果之后要把这些改动回灌进 Java 源码，以本目录的行为为准，而不是以 `app/` 里的旧实现为准。

## 不含什么

- 不含官方原始 smali（只含被改过的 4 个文件）
- 不含签名材料、APK 成品、dex 中间产物
- 不含任何账号、密钥、本机路径
