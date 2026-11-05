@echo off
rem Makes FresherPilot start hidden every time you sign in to Windows (this PC, this folder).
rem Undo: delete FresherPilot.vbs from the Startup folder (Win+R -> shell:startup).
set "VBS=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\FresherPilot.vbs"
> "%VBS%" echo Set sh = CreateObject("WScript.Shell")
>> "%VBS%" echo sh.Run """%~dp0run_background.bat""", 0, False
echo Auto-start installed: %VBS%
echo Starting FresherPilot now in the background...
wscript.exe "%VBS%"
echo Open http://localhost:8000 in a few seconds.
pause
