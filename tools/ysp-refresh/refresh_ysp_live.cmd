@echo off
setlocal
chcp 65001 >nul
set "PS=pwsh.exe"
where pwsh.exe >nul 2>nul || set "PS=powershell.exe"
"%PS%" -NoProfile -ExecutionPolicy Bypass -File "%~dp0refresh_ysp_live.ps1" %*
echo.
echo [结束 code=%errorlevel%] 按任意键关闭窗口
pause >nul
