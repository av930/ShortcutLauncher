SCH := BW.Clone()   ;;inherits browser abbreviations (pset, play, ...)
SCH["name"] := "Slimjet"
SCH["win"]  := "ahk_class Slimjet(64)?_WidgetWin_1"   ;;32bit: Slimjet_WidgetWin_1, 64bit: Slimjet64_WidgetWin_1
SCH["file"] := "Slimjet"


HotIfWinActive(SCH["win"])
;;;;;;;;;; opengrok utilities
Hotkey("$^.",             (*) => SendInput("^+b"))             ;;Confluence edit-mode, bullet-list
Hotkey("$^/",             (*) => SendInput("{HOME}1.{space}")) ;;Confluence edit-mode, number-list (^+n conflicts with chrome incognito)
Hotkey("$^q",             (*) => SendInput("!{left}"))         ;;move back
;;;;;;;;
HotIfWinActive()
