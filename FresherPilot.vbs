' Starts FresherPilot hidden (no console window). Double-click to start it now.
' To start it with Windows on any PC, run install_autostart.bat instead (it writes the right path).
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
sh.Run """" & dir & "\run_background.bat""", 0, False
