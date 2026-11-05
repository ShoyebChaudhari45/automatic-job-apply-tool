@echo off
rem Runs FresherPilot in the background (no window). Started at Windows sign-in by
rem "FresherPilot.vbs" in the Startup folder. Output goes to server.log next to this file.
cd /d "%~dp0JobPilot"
set PYTHONIOENCODING=utf-8
".venv\Scripts\python.exe" main.py >> "%~dp0server.log" 2>&1
