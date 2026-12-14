# 央视频直播源一键刷新
#   抓官方直链 -> 生成 ysp_live.m3u -> 可选上传路由器 -> 可选重启盒子里的播放器
#
# 用法：.\refresh_ysp_live.ps1 [-NoPush] [-NoBox] [-Box "192.168.0.50:5555"]
#   -NoPush   只抓取、生成，不上传路由器
#   -NoBox    上传后不重启盒子 App
#   -Box      盒子的 adb 地址；不填则读环境变量 BOX_ADB，两者都没有就跳过重启
#
# 依赖：Node.js、Chrome、adbd（可选）、putty 的 pscp/plink（可选，上传路由器用）
param(
    [switch]$NoPush,
    [switch]$NoBox,
    [string]$Box = $env:BOX_ADB
)
$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path

# 只刷新常规频道，跳过付费/高清衍生台
$pids = (Get-Content -LiteralPath (Join-Path $dir 'live_meta.json') -Raw -Encoding UTF8 | ConvertFrom-Json |
  Where-Object { $_.name -notmatch 'CCTV风云|CCTV第一剧场|CCTV怀旧|CCTV世界地理|CCTV女性|CCTV央视|CCTV电视指南|CCTV卫生|CCTV兵器|CCTV高尔夫|CCTV16\(4K|CCTV4K|CCTV8K|CGTN' } |
  ForEach-Object { $_.pid })

# --- 找 node ---
$node = $null
$c = Get-Command node -ErrorAction SilentlyContinue
if ($c) { $node = $c.Source }
if (-not $node -and (Test-Path 'C:\Program Files\nodejs\node.exe')) { $node = 'C:\Program Files\nodejs\node.exe' }
if (-not $node) { throw '找不到 node.exe，请先安装 Node.js' }

# --- 找 chrome ---
$chrome = $null
foreach ($p in @("$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe",
                 'C:\Program Files\Google\Chrome\Application\chrome.exe',
                 'C:\Program Files (x86)\Google\Chrome\Application\chrome.exe')) {
  if (Test-Path $p) { $chrome = $p; break }
}
if (-not $chrome) { throw '找不到 Chrome' }

# --- 确保调试端口（用临时目录放浏览器配置，不污染仓库、也不带个人登录态）---
$ok = $false
try { $ok = (Invoke-WebRequest 'http://127.0.0.1:9222/json/version' -UseBasicParsing -TimeoutSec 5).StatusCode -eq 200 } catch { $ok = $false }
if (-not $ok) {
  $prof = Join-Path $env:TEMP 'ysp-chrome-prof'
  Start-Process -FilePath $chrome -ArgumentList @('--remote-debugging-port=9222', "--user-data-dir=$prof", '--no-first-run', '--no-default-browser-check', 'about:blank') | Out-Null
  for ($i = 0; $i -lt 20; $i++) {
    Start-Sleep -Milliseconds 500
    try { if ((Invoke-WebRequest 'http://127.0.0.1:9222/json/version' -UseBasicParsing -TimeoutSec 3).StatusCode -eq 200) { $ok = $true; break } } catch {}
  }
}
if (-not $ok) { throw '调试 Chrome 启动失败（9222 端口没起来）' }

# --- 抓取 ---
Write-Output "开始抓取 $($pids.Count) 个频道（约 $([math]::Ceiling($pids.Count * 8 / 60)) 分钟）..."
& $node (Join-Path $dir 'grab.js') ($pids | ConvertTo-Json -Compress) 8000 (Join-Path $dir 'refresh.json')
if ($LASTEXITCODE -ne 0) { throw "抓取失败 exit=$LASTEXITCODE" }

# --- 生成 m3u ---
& $node (Join-Path $dir 'build_m3u.js')
if ($LASTEXITCODE -ne 0) { throw "生成 m3u 失败 exit=$LASTEXITCODE" }
Write-Output ('输出：' + (Join-Path $dir 'ysp_live.m3u'))

# --- 上传路由器（播放器启动时自己来拉，内外网都能取）---
$m3u = Join-Path $dir 'ysp_live.m3u'
if (-not $NoPush) {
  $push = Join-Path $dir 'push_ysp_m3u.ps1'
  if (Test-Path -LiteralPath $push) {
    Write-Output '--- 上传到路由器 ---'
    & $push -File $m3u
  } else {
    Write-Output '跳过上传：没找到 push_ysp_m3u.ps1'
  }
}

# --- 让盒子立刻生效：重启 App，启动时会自动拉新台单 ---
if (-not $NoBox -and $Box) {
  $adb = $null
  $c = Get-Command adb -ErrorAction SilentlyContinue
  if ($c) { $adb = $c.Source }
  if (-not $adb -and $env:ANDROID_HOME) {
    $p = Join-Path $env:ANDROID_HOME 'platform-tools\adb.exe'
    if (Test-Path $p) { $adb = $p }
  }
  if ($adb -and (Test-Path -LiteralPath $adb)) {
    $online = (& $adb devices) -join "`n" | Select-String ([regex]::Escape($Box) + '\s+device')
    if ($online) {
      & $adb -s $Box shell am force-stop com.iptv.tvplayer | Out-Null
      & $adb -s $Box shell am start -n com.iptv.tvplayer/.MainActivity | Out-Null
      Write-Output "--- 已重启盒子 App（$Box），台单自动拉取 ---"
    } else {
      Write-Output "--- 盒子不在线，跳过重启（下次开 App 会自动拉） ---"
    }
  }
}
