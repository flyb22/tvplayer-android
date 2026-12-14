# 把本地台单上传到 OpenWrt 路由器的 /www/ysp_builtin.m3u，播放器启动时自己来拉
#
# 用法：.\push_ysp_m3u.ps1 [-File .\ysp_live.m3u] [-Cfg .\router.cfg]
#   router.cfg 放在脚本同目录，内容一行三个字段：host user password
#   该文件含路由器口令，已加入 .gitignore，不要把真实值提交到仓库
#
# 依赖：PuTTY 的 pscp.exe / plink.exe（在 PATH 里或设 PSCP_DIR 环境变量指向 PuTTY 目录）
param(
    [string]$File = (Join-Path $PSScriptRoot 'ysp_live.m3u'),
    [string]$Cfg  = (Join-Path $PSScriptRoot 'router.cfg')
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $File)) { Write-Host "本地文件不存在：$File"; exit 1 }
if (-not (Test-Path -LiteralPath $Cfg))  { Write-Host "找不到 $Cfg（一行：host user password，可从 router.cfg.example 复制）"; exit 1 }

$parts = ((Get-Content -LiteralPath $Cfg -Raw).Trim() -split '\s+')
if ($parts.Count -lt 3) { Write-Host "$Cfg 格式不对，需要 host user password"; exit 1 }
$hostName = $parts[0]; $user = $parts[1]; $pw = $parts[2]

function Find-Tool([string]$name) {
    $c = Get-Command $name -ErrorAction SilentlyContinue
    if ($c) { return $c.Source }
    if ($env:PSCP_DIR) {
        $p = Join-Path $env:PSCP_DIR $name
        if (Test-Path $p) { return $p }
    }
    foreach ($base in @('C:\Program Files\PuTTY', 'C:\Program Files (x86)\PuTTY')) {
        $p = Join-Path $base $name
        if (Test-Path $p) { return $p }
    }
    return $null
}
$pscp = Find-Tool 'pscp.exe'
$plink = Find-Tool 'plink.exe'
if (-not $pscp -or -not $plink) { Write-Host '没找到 pscp/plink，请安装 PuTTY 或设置 PSCP_DIR'; exit 1 }

$target = "$user@$hostName"
$size = (Get-Item -LiteralPath $File).Length
Write-Host "[上传] $File ($size 字节) -> ${target}:/tmp/ysp_builtin.m3u"
& $pscp -batch -pw $pw $File "${target}:/tmp/ysp_builtin.m3u"
if ($LASTEXITCODE -ne 0) { Write-Host '[上传] pscp 失败'; exit 1 }

& $plink -ssh -batch -pw $pw $target "cp -f /tmp/ysp_builtin.m3u /www/ysp_builtin.m3u && chmod 644 /www/ysp_builtin.m3u && rm -f /tmp/ysp_builtin.m3u && wc -c /www/ysp_builtin.m3u"
if ($LASTEXITCODE -ne 0) { Write-Host '[上传] 落盘失败'; exit 1 }

$url = "http://$hostName/ysp_builtin.m3u"
$code = & curl.exe -s -m 8 -o NUL -w "%{http_code} %{size_download}" $url
Write-Host "[校验] $url => $code（本地 $size）"
$head = (& curl.exe -s -m 8 $url) -split "`n" | Select-Object -First 1
if ($head -notmatch 'EXTM3U') { Write-Host '[校验] 回读内容不像 m3u 台单，检查上一步'; exit 1 }
Write-Host '[完成] 盒子上重开 App 即可自动拉取'
