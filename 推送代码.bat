@echo off
chcp 65001 >nul
title push tvplayer-android to GitHub
set "GIT=E:\doubao\tools\PortableGit\cmd\git.exe"
set "REPO=C:\Users\flyb1\Projects\tvplayer-android"
if not exist "%GIT%" (
  echo [ERR] git not found: %GIT%
  pause
  exit /b 1
)
pushd "%REPO%"
if "%~1"=="" (set "MSG=update %date% %time%") else (set "MSG=%~1")
for /f %%i in ('""%GIT%" status --porcelain"') do set CHANGED=1
if defined CHANGED (
  echo === commit: %MSG% ===
  "%GIT%" add -A
  "%GIT%" commit -m "%MSG%"
) else (
  echo === no local change, skip commit ===
)
echo === push origin main ===
"%GIT%" push origin main
echo.
"%GIT%" log --oneline -2
"%GIT%" status -sb
popd
pause