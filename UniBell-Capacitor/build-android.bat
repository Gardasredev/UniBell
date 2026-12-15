@echo off
setlocal
echo === UniBell Android build ===
where node >nul 2>nul || (echo Install Node.js LTS first: https://nodejs.org/ & pause & exit /b 1)
where npm >nul 2>nul || (echo npm not found. Reinstall Node.js LTS. & pause & exit /b 1)
echo [1/4] Installing project dependencies...
call npm install || goto :error
if not exist android (
  echo [2/4] Creating Android project...
  call npx cap add android || goto :error
) else (
  echo [2/4] Android project already exists.
)
echo [3/4] Syncing UniBell files...
call npx cap sync android || goto :error
echo [4/4] Opening Android Studio...
call npx cap open android
echo.
echo In Android Studio: Build ^> Build Bundle(s) / APK(s) ^> Build APK(s)
pause
exit /b 0
:error
echo.
echo Build preparation failed. Check the message above.
pause
exit /b 1
