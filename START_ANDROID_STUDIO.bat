@echo off
cd /d "%~dp0"
call npm ci
if errorlevel 1 (
  pause
  exit /b 1
)
call npx --no-install cap sync android
if errorlevel 1 (
  pause
  exit /b 1
)
call npx --no-install cap open android
