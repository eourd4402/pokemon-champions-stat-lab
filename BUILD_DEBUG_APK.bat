@echo off
cd /d "%~dp0"
call npm ci
if errorlevel 1 goto :failed
call npx --no-install cap sync android
if errorlevel 1 goto :failed
if not defined JAVA_HOME (
  for /d %%J in ("%USERPROFILE%\.jdks\*21*") do if exist "%%~fJ\bin\java.exe" set "JAVA_HOME=%%~fJ"
)
cd android
call gradlew.bat assembleDebug
if errorlevel 1 goto :failed
echo.
echo APK: android\app\build\outputs\apk\debug\app-debug.apk
pause
exit /b 0
:failed
echo Build failed. Check Node 22+, JDK 21, Android SDK 36 and the error above.
pause
exit /b 1
