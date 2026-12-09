@echo off
cd /d "%~dp0"
if not exist backend\venv\Scripts\python.exe (
  echo Please run install.bat first!
  pause
  exit /b 1
)
echo Starting Dream Breaker... (remember to start MySQL in XAMPP first)
start "Dream Breaker BACKEND" "%~dp0run-backend.bat"
start "Dream Breaker FRONTEND" "%~dp0run-frontend.bat"
timeout /t 9 /nobreak >nul
start "" http://127.0.0.1:5173
