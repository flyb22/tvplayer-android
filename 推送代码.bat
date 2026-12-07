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
set "MSG=%~1"
if "%MSG%"=="" set "MSG=update %date% %time:~0,5%"
"%GIT%" add -A
"%GIT%" diff --cached --quiet
if errorlevel 1 (
  echo === commit: %MSG% ===
  "%GIT%" commit -m "%MSG%"
) else (
  echo === no local change, skip commit ===
)
echo === push origin main ===
"%GIT%" push origin main
echo.
"%GIT%" log --oneline -3
"%GIT%" status -sb
popd
echo.
echo Done.
pause