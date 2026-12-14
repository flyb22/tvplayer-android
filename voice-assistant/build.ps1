# 遥控语音助手 —— 无 Gradle 的最小构建脚本（javac + d8 + aapt2 + apksigner）
#
# 用法：
#   .\build.ps1                                   # 只出未签名包 voice-assistant-unsigned.apk
#   .\build.ps1 -Keystore D:\key\my.jks -KsAlias my -KsPass ***

param(
    [string]$Sdk        = $(if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { "$env:LOCALAPPDATA\Android\Sdk" }),
    [string]$OutDir     = $PSScriptRoot,
    [string]$Keystore,
    [string]$KsAlias,
    [string]$KsPass     = $env:KS_PASS,
    [string]$KeyPass    = $env:KEY_PASS
)
$ErrorActionPreference = 'Stop'
$W = $PSScriptRoot
$BT = Join-Path $Sdk 'build-tools\34.0.0'
$AJ = Join-Path $Sdk 'platforms\android-34\android.jar'
if (-not (Test-Path $AJ)) { throw "找不到 android.jar：$AJ（请装 SDK Platform 34）" }

# JDK：优先 JAVA_HOME，其次 PATH 里的 javac
$javac = (Get-Command javac.exe -ErrorAction SilentlyContinue).Source
if (-not $javac -and $env:JAVA_HOME) { $javac = Join-Path $env:JAVA_HOME 'bin\javac.exe' }
if (-not $javac) { throw '找不到 javac.exe，请装 JDK 8+ 或设置 JAVA_HOME' }
$jar = Join-Path (Split-Path $javac) 'jar.exe'

$out = Join-Path $W 'build-classes'
$dex = Join-Path $W 'build-dex'
foreach ($d in @($out, $dex)) {
    if (Test-Path $d) { Remove-Item -Recurse -Force $d }
    New-Item -ItemType Directory -Path $d | Out-Null
}

& $javac -source 8 -target 8 -bootclasspath $AJ -encoding UTF-8 -nowarn -d $out (Get-ChildItem (Join-Path $W 'src\com\doubao\usbprobe\*.java')).FullName
if ($LASTEXITCODE -ne 0) { throw 'javac 失败' }

$tmpJar = Join-Path $W 'build-app.jar'
& $jar cf $tmpJar -C $out .
& (Join-Path $BT 'd8.bat') --lib $AJ --min-api 21 --output $dex $tmpJar
if ($LASTEXITCODE -ne 0) { throw 'd8 失败' }

$baseApk = Join-Path $W 'build-base.apk'
& (Join-Path $BT 'aapt2.exe') link -o $baseApk -I $AJ --manifest (Join-Path $W 'AndroidManifest.xml')
if ($LASTEXITCODE -ne 0) { throw 'aapt2 失败' }

Add-Type -AssemblyName System.IO.Compression.FileSystem
$work = Join-Path $W 'build-work.apk'
Copy-Item $baseApk $work -Force
$zip = [System.IO.Compression.ZipFile]::Open($work, 'Update')
$e = $zip.GetEntry('classes.dex'); if ($e) { $e.Delete() }
[System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Join-Path $dex 'classes.dex'), 'classes.dex',
    [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
$zip.Dispose()

$aligned = Join-Path $W 'build-aligned.apk'
& (Join-Path $BT 'zipalign.exe') -f 4 $work $aligned

if ($Keystore) {
    if (-not $KsAlias) { throw '给了 Keystore 就必须同时给 -KsAlias' }
    if (-not $KsPass)  { $KsPass = Read-Host 'Keystore 口令' -AsSecureString }
    $plain = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
        [Runtime.InteropServices.Marshal]::SecureStringToBSTR($KsPass))
    if (-not $KeyPass) { $KeyPass = $plain }
    $outFile = Join-Path $OutDir 'voice-assistant.apk'
    & (Join-Path $BT 'apksigner.bat') sign --ks $Keystore --ks-pass "pass:$plain" --ks-key-alias $KsAlias --key-pass "pass:$KeyPass" --out $outFile $aligned
    if ($LASTEXITCODE -ne 0) { throw '签名失败' }
} else {
    $outFile = Join-Path $OutDir 'voice-assistant-unsigned.apk'
    Copy-Item $aligned $outFile -Force
    Write-Host '未指定 -Keystore，输出为未签名包（装不进系统，仅供调试签名前检查）'
}

Get-Item $outFile | Select-Object Name, Length, LastWriteTime
