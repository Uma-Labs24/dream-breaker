@echo off
title Dream Breaker - Install (run only once)
cd /d "%~dp0"
echo ==============================================
echo   Dream Breaker - one time installer
echo ==============================================
python --version >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Python not found. Install Python 3.10 or newer from python.org and tick "Add to PATH".
  pause
  exit /b 1
)
node --version >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Node.js not found. Install the LTS version from nodejs.org.
  pause
  exit /b 1
)
echo.
echo [1/2] Installing BACKEND (Python packages)...
cd backend
if not exist venv\Scripts\python.exe python -m venv venv
venv\Scripts\python.exe -m pip install --upgrade pip
venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 (
  echo [ERROR] Backend install failed. Read the message above.
  pause
  exit /b 1
)
cd ..
echo.
echo [2/2] Installing FRONTEND (npm packages)... this can take 1-3 minutes
cd frontend
call npm install
if errorlevel 1 (
  echo [ERROR] npm install failed. Check your internet connection and try again.
  pause
  exit /b 1
)
cd ..
echo.
echo ==============================================
echo   DONE!  1) Start MySQL in XAMPP   2) Double-click start.bat
echo ==============================================
pause
