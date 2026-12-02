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


;;;; execute program as administrator
_OSAdmin(RunList*) {
    for RunItem in RunList
        try Run("*RunAs " RunItem)
}

_OSWARN(Msg) {
    MsgBox(Msg, "Warning", 0x30)
}


;;;; copy text to clipboard
_OSCopyText(CopyText) {
    A_Clipboard := CopyText
    TrayTip(CopyText . " copied to clipboard", "Launcher")
}


;;;; PathCmd copies full path of current file in the program, then run Tool with it
;;;; Tool: "copy"(path stays in clipboard), "explorer", "cmd", "shell", "editor"
_OSRunTool(PathCmd, Tool) {
    A_Clipboard := ""
    Send(PathCmd)
    if !ClipWait(1) {
        SoundPlay("*-1")
        return
    }
    fullName := A_Clipboard
    SplitPath(fullName, , &dir)

    switch Tool {
    case "explorer":
        Run('"' dir '"')
    case "cmd":
        if (_OSTerminal = "")
            Run('cmd.exe /K cd /d "' dir '"')
        else
            Run('"' _OSTerminal '" -reuse /dir "' dir '"')
    case "shell":
        if (SubStr(dir, -1) = ":") ;;drive root: "C:" would mean drive's current dir, and "C:\" would escape the closing quote
            dir .= "\\"
        Run('"' EnvGet("LOCALAPPDATA") '\Microsoft\WindowsApps\wt.exe" -d "' dir '"') ;;wt.exe is an app execution alias, Run() cannot find it by name only
    case "editor":
        _OSOpenInEditor(fullName)
    }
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


;;;; empty trash can
_OSEmptyRecycleBin() {
    ;; SHQUERYRBINFO {DWORD cbSize; __int64 i64Size; __int64 i64NumItems}: 8-byte aligned on x64, packed on x86
    buf := Buffer(A_PtrSize = 8 ? 24 : 20, 0)
    NumPut("UInt", buf.Size, buf)
    if DllCall("Shell32\SHQueryRecycleBinW", "Ptr", 0, "Ptr", buf) != 0
        return
    if NumGet(buf, A_PtrSize = 8 ? 16 : 12, "Int64") {
        FileRecycleEmpty()
        SoundPlay(A_WinDir "\media\recycle.wav")
    }
}


;;;; send FirstKey and SecondKey alternately on every call
_OSSendToggle(FirstKey, SecondKey) {
    state := false
    return (*) => SendInput((state := !state) ? FirstKey : SecondKey)
}


;;;; explorer exit & restart
_OSRestartExplorer(WaitTime := 100) {
    PostMessage(0x12, 0, 0, , "ahk_exe explorer.exe") ; WM_Quit
    Sleep(WaitTime)
    PostMessage(0x12, 0, 0, , "ahk_exe explorer.exe") ; WM_Quit
    Sleep(WaitTime)
    Run(A_WinDir . "\explorer.exe")
}
