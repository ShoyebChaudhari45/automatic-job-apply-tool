@echo off
rem One-time setup on a new Windows PC: creates JobPilot\.venv and installs everything.
rem Needs Python 3.12 (python.org) on PATH. Safe to run again (it only installs what's missing).
cd /d "%~dp0JobPilot"

if not exist ".venv\Scripts\python.exe" (
  echo Creating virtual environment...
  py -3.12 -m venv .venv 2>nul || python -m venv .venv
)
if not exist ".venv\Scripts\python.exe" (
  echo Could not create the virtual environment. Install Python 3.12 from python.org and tick "Add to PATH".
  pause
  exit /b 1
)

".venv\Scripts\python.exe" -m pip install --upgrade pip
rem CPU build of torch first: newer builds are blocked by Windows Smart App Control
".venv\Scripts\python.exe" -m pip install torch==2.6.0 --index-url https://download.pytorch.org/whl/cpu
".venv\Scripts\python.exe" -m pip install -r requirements.txt

echo.
echo Checking the app loads...
".venv\Scripts\python.exe" -c "import main; print('OK: FresherPilot is ready. Run start.bat, or install_autostart.bat to start it with Windows.')"
pause
