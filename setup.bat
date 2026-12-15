@echo off
title avelio - Setup
color 0A

echo =============================================
echo   avelio - Project Setup
echo =============================================
echo.

:: Check Node.js
node -v >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    color 0C
    echo [ERROR] Node.js is not installed!
    echo Please download and install it from: https://nodejs.org
    echo Make sure to install version 18 or higher.
    echo.
    pause
    exit /b 1
)

echo [OK] Node.js found:
node -v
echo.

:: Navigate to project root
cd /d "%~dp0"

:: Install root + all workspace dependencies
echo [INSTALLING] Running npm install (installs client + server together)...
echo This may take a few minutes...
echo.
npm install

IF %ERRORLEVEL% NEQ 0 (
    color 0C
    echo.
    echo [ERROR] npm install failed. Check the errors above.
    pause
    exit /b 1
)

echo.
echo =============================================
echo   Setup Complete!
echo =============================================
echo.
echo NEXT STEPS:
echo.
echo 1. Set up client environment:
echo    - Copy client\.env.example  to  client\.env
echo    - Fill in VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY
echo.
echo 2. Set up server environment:
echo    - Copy server\.env.example  to  server\.env
echo    - Fill in SUPABASE_URL, SUPABASE_ANON_KEY, SUPABASE_SERVICE_ROLE_KEY
echo.
echo 3. Get your Supabase keys from:
echo    https://supabase.com -> Your Project -> Settings -> API
echo.
echo 4. Start the development server:
echo    npm run dev
echo.
echo    Frontend: http://localhost:5173
echo    Backend:  http://localhost:4000
echo.
pause
