@echo off
rem Starts FresherPilot at http://localhost:8000 (keep this window open)
cd /d "%~dp0JobPilot"
set PYTHONIOENCODING=utf-8
start "" http://localhost:8000
".venv\Scripts\python.exe" main.py
pause
