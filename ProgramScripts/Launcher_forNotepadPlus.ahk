NP := Map()
NP["name"] := "Notepad++"
NP["win"]  := "ahk_class Notepad\+\+"
NP["file"] := "NotepadPlus"

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; unique action list
;;;; run a menu command by its id (menuCmdID.h): works regardless of menu language and shortcut settings
_NPCommand(Id) {
    PostMessage(0x111, Id, 0, , "A") ;;WM_COMMAND to the active Notepad++ window (multiple instances possible)
}


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; basic rule of shortcuts
;;;; length of abbreviation should be under 2~5 char.
;;;; basic sequence of chars (object - action - target) or (object - sub object)
;;;; count functionality ends with ~c (means count)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Example
;; SI["fa"]             := ["^s"                                                                            ,"hotkey"]
;; SI["fb"]             := [_OSKeys.Bind("^+a", 500, "{text}Close All")                ,"key sequence, number = sleep ms"]
;; SI["fc"]             := [_OSPopupAction.Bind( "^+a", 500, "{text}File Encoding" )                ,"function call"]
;; SI["fd"]             := SI["fa"]                                                                          ,alias


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; abbreviation definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;; program
NP["pset"]               := [_NPCommand.Bind(48011)                                                ,"Program:Settings"]
NP["pkey"]               := [_NPCommand.Bind(48009)                                    ,"Program:Key.Shortcut.Setting"]


;;;;;;;; file
NP["fo"]                 := ["^o"                                                                         ,"File:Open"]
NP["fr"]                 := ["^r"                                                               ,"File:Reload.or.Sync"]
NP["fc"]                 := ["^w"                                                                        ,"File:Close"]
NP["fca"]                := ["^+w"                                                                   ,"File:All.Close"]
NP["fsa"]                := ["^+s"                                                                    ,"File:All.Save"]

NP["fencode"]            := ["!n"                                                  ,"File:Open.as.Encoding(Encoding menu)"]


;;;;;;;; symbol search
NP["sf"]                 := ["^+f"                                                     ,"Symbol:String.Find.inProject"]
NP["sr"]                 := ["^h"                                                   ,"Symbol:String.Replace.inProject"]
NP["cfo"]                := ["!+0"                                                                    ,"Coding:Unfold"]
NP["cfc"]                := ["!0"                                                                       ,"Coding:Fold"]

;;;;;;;; windows (docked panels)
NP["wfull"]              := ["{F11}"                                                       ,"Window:FullScreen.Toggle"]
NP["wlist"]              := [_NPCommand.Bind(44109)                                            ,"Window:List.toSwitch"]
NP["wedit"]              := ["{ESC}{ESC}{ESC}"                                                 ,"Window:Backto.Editor"]
NP["wdir"]               := [_NPCommand.Bind(44107)                                           ,"Window:Directory.View"]
NP["wlayout"]            := [_NPCommand.Bind(44108)                                            ,"Window:Symbol.Layout"]

;;;; tool
;;;; path of the active tab is read from the window title: "[*]full path - Notepad++" (unsaved "new N" tab has no path)
;;;; the file itself may not exist on disk (named tab not saved yet), its folder must
_NPActivePath() {
    if RegExMatch(WinGetTitle("A"), "^\*?(.+) - Notepad\+\+(?: \[Administrator\])?$", &M)
        return _OSExistingPath(M[1])
    return ""
}

NP["tpath"]              := [_OSPathTool.Bind(_NPActivePath, "copy")                       ,"Tool:FullPath.Copy"]
NP["tt"]                 := [_OSPathTool.Bind(_NPActivePath, "explorer")                   ,"Tool:Explorer.Launch"]
NP["tcmd"]               := [_OSPathTool.Bind(_NPActivePath, "terminal")                   ,"Tool:WindowsTerminal.Launch"]
NP["tedit"]              := [_OSPathTool.Bind(_NPActivePath, "editor")                     ,"Tool:OpenWith.ExternalEditor"]


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; shortcut keymap definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


HotIfWinActive(NP["win"])
;;;; move, edit functionality must be defined in shortcut not abbreviation for convenience
;;;;;;;; move
;;;; Notepad++ has no cursor position history (no Navigate Backward/Forward), so Alt+Left/Right is not remapped
Hotkey("$!+Right",        (*) => _NPCommand(43067))       ;;next modified location (Change History)
Hotkey("$!+Left",         (*) => _NPCommand(43068))       ;;previous modified location (Change History)
Hotkey("$^\",             (*) => SendInput("^b"))         ;;goto matching brace toggle


;;;;;;;;;; edit
Hotkey("$^+d",            (*) => SendInput("^+l"))        ;;delete line
Hotkey("$^/",             _OSSendToggle("^k", "^+k"))     ;;comment / uncomment with line-comment
Hotkey("$^+/",            _OSSendToggle("^+q", ""))       ;;comment with block-comment (every 2nd press does nothing)
;;;;;;;;
HotIfWinActive()
