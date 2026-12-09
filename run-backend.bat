@echo off
title Dream Breaker - BACKEND (keep this window open)
cd /d "%~dp0backend"
venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port 8000
pause
