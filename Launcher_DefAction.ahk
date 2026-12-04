;;;;;;;; list of functions ;;;;;;;;;
;;;; action value of a program map entry: [action, tag]
;;;;   action = "^s"                                     -> sent as hotkey string
;;;;   action = _OSKeys.Bind("!f", 300, "o")             -> key sequence (Integer = sleep ms)
;;;;   action = _OSPopupAction.Bind("^+a", 500, "{text}x") -> any callable object is called

;;;; send keys in order, Integer items are sleep times (ms)
_OSKeys(Steps*) {
    for Step in Steps
        (Step is Integer) ? Sleep(Step) : SendInput(Step)
}


;;;; open popup/dialog with Menu, wait DelayMs, then replace its input with Key
;;;; Enter: confirm after the popup has filtered its list (immediate Enter can pick a stale first item)
_OSPopupAction(Menu, DelayMs, Key, Enter := false) {
    SendInput(Menu)
    Sleep(DelayMs)
    SendInput("{delete}" Key)
    if Enter {
        Sleep(300)
        SendInput("{enter}")
    }
}


;;;; execute Runlist
_OSRunMore(RunList*) {
    for RunItem in RunList
        Run(RunItem)
}


;;;; send FirstKey and SecondKey alternately on every call
_OSSendToggle(FirstKey, SecondKey) {
    state := false
    return (*) => SendInput((state := !state) ? FirstKey : SecondKey)
}


;;;; copy text to clipboard
_OSCopyText(CopyText) {
    A_Clipboard := CopyText
    TrayTip(CopyText . " copied to clipboard", "Launcher")
}


;;;;;;;; common path tools ;;;;;;;;;
;;;; Path = full path of the file in the active tab (or a directory)
;;;; PathSource = callable returning the path ("" when there is none), e.g. _OSPathByKey.Bind("+!c")

;;;; path of the active file copied by the program's own "copy full path" hotkey, user's clipboard is restored
_OSPathByKey(CopyKey) {
    SavedClip := ClipboardAll()
    A_Clipboard := ""
    Send(CopyKey)
    Path := ClipWait(1) ? A_Clipboard : ""
    A_Clipboard := SavedClip
    return Path
}

;;;; Tool: "explorer"(file selected), "copy"(path to clipboard), "terminal"(Windows Terminal), "editor"(open the file)
_OSPathTool(PathSource, Tool) {
    Path := PathSource()
    if (Path = "") {
        SoundPlay("*-1")
        return
    }
    switch Tool {
    case "explorer":
        _OSPathExplorer(Path)
    case "copy":
        _OSCopyText(Path)
    case "terminal":
        _OSPathTerminal(Path)
    case "editor":
        _OSOpenInEditor(Path)
    }
}

;;;; PathCmd = the program's "copy full path" hotkey, then run Tool with that path
_OSRunTool(PathCmd, Tool) {
    _OSPathTool(_OSPathByKey.Bind(PathCmd), Tool)
}

;;;; the directory itself, or the directory of the file
_OSPathDir(Path) {
    if InStr(FileExist(Path), "D")
        return RTrim(Path, "\")
    SplitPath(Path, , &dir)
    return dir
}

;;;; Path when its folder exists (the file itself may not be saved yet), "" otherwise
_OSExistingPath(Path) {
    SplitPath(Path, , &dir)
    return DirExist(dir) ? Path : ""
}

;;;; existing file: opened with the file selected, otherwise (folder, or file not saved yet) its folder is opened
_OSPathExplorer(Path) {
    if (FileExist(Path) != "" && !InStr(FileExist(Path), "D"))
        Run('explorer.exe /select,"' Path '"')
    else if InStr(FileExist(Path), "D")
        Run('explorer.exe "' Path '"')
    else
        Run('explorer.exe "' _OSPathDir(Path) '"')
}

_OSPathTerminal(Path) {
    dir := _OSPathDir(Path)
    if (SubStr(dir, -1) = ":") ;;drive root: "C:" would mean drive's current dir, and "C:\" would escape the closing quote
        dir .= "\\"
    Run('"' EnvGet("LOCALAPPDATA") '\Microsoft\WindowsApps\wt.exe" -d "' dir '"') ;;wt.exe is an app execution alias, Run() cannot find it by name only
}


_OSOpenInEditor(FullPathName) {
    if (_OSEditor = "")
        Run('notepad.exe "' FullPathName '"')
    else
        Run('"' _OSEditor '" "' FullPathName '"')
}


_OSEditScript(FileName) {
    _OSOpenInEditor(A_ScriptDir "\ProgramScripts\Launcher_for" FileName ".ahk")
}
