#Requires AutoHotkey v2.0
#SingleInstance Force           ; No dialog when restarting

;; ShortcutLauncher ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

SetTitleMatchMode("RegEx")
SendMode("Input")               ; Faster keystrokes
SetWorkingDir(A_ScriptDir)      ; Ensures a consistent starting directory
TraySetIcon(A_ScriptDir "\AT.ico", , true)

#Include Launcher_DefAction.ahk



;;default for OS
;;add_script
#Include ProgramScripts\Launcher_forWindows.ahk
;;Program Editor or IDE 
#Include ProgramScripts\Launcher_forBrowser.ahk
#Include ProgramScripts\Launcher_forSlimjet.ahk
#Include ProgramScripts\Launcher_forIntelliJ.ahk
#Include ProgramScripts\Launcher_forAndroidStudio.ahk
#Include ProgramScripts\Launcher_forEclipse.ahk
#Include ProgramScripts\Launcher_forSourceInsight.ahk
#Include ProgramScripts\Launcher_forNotepadPlus.ahk
#Include ProgramScripts\Launcher_forSublimeText.ahk
#Include ProgramScripts\Launcher_forVScode.ahk
;;MSOffice & Document Common 
#Include ProgramScripts\Launcher_forMSPowerPoint.ahk
;;Terminal
#Include ProgramScripts\Launcher_forCMD.ahk

;;add_script
;; program maps checked in order against map["win"] (first active match wins), OS is the fallback
Programs := [IJ, ADS, EC, NP, SI, ST, VS, BW, SCH, PP, CMD]


OnMessage(0x218, LauncherPowerBroadcast)

LauncherPowerBroadcast(event, *) {
    if (event = 6 || event = 7 || event = 18)
        SetTimer(LauncherRestoreHotkeys, -2000)
}

LauncherRestoreHotkeys() {
    if A_IsSuspended
        return
    InstallKeybdHook(true, true)
    HotIf()
    Hotkey("#q", "Off")
    Hotkey("#q", "On")
}


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Common logic ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; returns the program map of the active window
ProgramSelect() {
    for ProgramMap in Programs
        if WinActive(ProgramMap["win"])
            return ProgramMap
    return OS
}


;; run ProgramKey[Command] action, false when Command is not an abbreviation of ProgramKey
ProgramKeyMapper(ProgramKey, Command) {
    if !ProgramKey.Has(Command) || !(ProgramKey[Command] is Array) ;;skip meta entries (name/win/file)
        return false

    Action := ProgramKey[Command][1]
    if HasMethod(Action)
        Action.Call()
    else ;;;; is hotkey
        Send(Action)
    return true ;; no-more run next step
}


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Launcher popup ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
class Launcher {
    static LastQuery := "h"
    static CurMap := ""
    static Keys := []       ;; abbreviations of CurMap
    static Labels := []     ;; "key      : tag" rows, same order as Keys
    static Shown := []      ;; abbreviations currently listed in ListBox, same order as rows
    static Gui := ""
    static QueryEdit := ""
    static ListBox := ""

    static Show() {
        this.Close()
        this.CurMap := ProgramSelect()

        this.Keys := [], this.Labels := []
        for Key, Value in this.CurMap {
            if !(Value is Array) ;;skip meta entries (name/win/file)
                continue
            this.Keys.Push(Key)
            this.Labels.Push(Format("{:-10}: {:-10}", Key, Value[2]))
        }
        this.Shown := this.Keys.Clone()

        this.Gui := Gui("+AlwaysOnTop", "Launcher - " this.CurMap["name"])
        this.Gui.SetFont("s12", "Consolas")
        this.QueryEdit := this.Gui.Add("Edit", "x5 y5 w600 h25", this.LastQuery)
        this.QueryEdit.OnEvent("Change", (*) => this.Filter())
        this.ListBox := this.Gui.Add("ListBox", "x5 y40 w628 r20", this.Labels)
        this.ListBox.OnEvent("DoubleClick", (*) => this.Go())
        this.Gui.Add("Button", "x610 y5 w25 h25 +Default", "G").OnEvent("Click", (*) => this.Go())
        this.Gui.OnEvent("Close", (*) => this.Close())
        this.Gui.OnEvent("Escape", (*) => this.Close())

        ;;Move GUI to Current Monitor, when windows, force to locate (600, 400)
        WPosX := 600, WPosY := 400
        if (this.CurMap != OS) {
            try {
                WinGetPos(&X, &Y, &Width, &Height, "A")
                WPosX := X + Width // 3
                WPosY := Y + Height // 3
            }
        }
        this.Gui.Show("x" WPosX " y" WPosY)
    }

    static Close() {
        if this.Gui {
            this.Gui.Destroy()
            this.Gui := ""
        }
    }

    ;; starts-with matches first, then matches anywhere in the row
    static Filter() {
        Query := this.QueryEdit.Value
        Prefix := [], Labels := [], Inner := [], InnerLabels := []

        for Index, Label in this.Labels {
            if (SubStr(Label, 1, StrLen(Query)) = Query)
                Prefix.Push(this.Keys[Index]), Labels.Push(Label)
            else if InStr(Label, Query)
                Inner.Push(this.Keys[Index]), InnerLabels.Push(Label)
        }
        Prefix.Push(Inner*), Labels.Push(InnerLabels*)
        this.Shown := Prefix

        this.ListBox.Delete()
        if Labels.Length {
            this.ListBox.Add(Labels)
            this.ListBox.Choose(1) ;; focus the best (starts-with) match
        }
    }

    static Go() {
        Query := Trim(this.QueryEdit.Value)
        Index := this.ListBox.Value
        ;; sync-up command from editor & list control
        if Index
            Query := this.Shown[Index]
        CurMap := this.CurMap
        this.Close()

        this.LastQuery := Query
        ;; Mouse double-click is not working, need some delay
        Sleep(200)

        if !ProgramKeyMapper(CurMap, Query)
            if !ProgramKeyMapper(OS, Query) ;;;; nothing matched
                SoundPlay("*-1")
    }
}


;; Abbreviation Trigger
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
#q::Launcher.Show()


;;;;static hotkey define
#HotIf WinActive("^Launcher - ")
$Up::ControlSend("{Up}", Launcher.ListBox)
$Down::ControlSend("{Down}", Launcher.ListBox)
#HotIf
