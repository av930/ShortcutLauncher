### ShortcutLauncher
#map program-shortcut by unified abbreviation


This program support program shortcuts by unified way
1. Mainly support abbreviation through small popup (`Win+Q`).
2. Secondly support keyboard shortcuts for commonly definable keys.

Requires AutoHotkey v2.0. Run `__ShortcutLauncher.ahk`, or build `ShortcutLauncher.exe` with `releasetoEXE.bat`.

Supported Program List
# Editor
* IntelliJ
* Android Studio
* Eclipse
* SourceInsight
* Notepad++
* SublimeText
* VSCode

# Browser & Office & OS
* Chrome, Vivaldi
* Slimjet
* MS PowerPoint
* Windows

# Terminal
* Windows Terminal (command palette actions use Korean UI names)

# Add a program
1. Copy a `ProgramScripts\Launcher_for*.ahk` file and define a map with `name`, `win` (WinTitle, RegEx match mode), `file`.
2. Add abbreviations as `MAP["abbr"] := [action, "tag"]`.
   action: hotkey string `"^s"`, key sequence `_OSKeys.Bind("!f", 300, "o")` (number = sleep ms), or any function object.
3. `#Include` the file and add the map to `Programs` in `__ShortcutLauncher.ahk`.
