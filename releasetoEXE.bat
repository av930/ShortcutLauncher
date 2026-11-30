@echo off
echo "The ShortcutLauncher scripts will be converted to EXE (AutoHotkey v2)"
echo "Default compiler folder: %CD%\Compiler (Ahk2Exe.exe + AutoHotkey64.exe)"
echo "ex) releasetoEXE.bat c:\autohotkey\Compiler"

set CONVERT=%CD%\Compiler
if not "%~1"=="" set CONVERT=%~1
"%CONVERT%\Ahk2Exe.exe" /in __ShortcutLauncher.ahk /out ShortcutLauncher.exe /icon AT.ico /base "%CONVERT%\AutoHotkey64.exe"
