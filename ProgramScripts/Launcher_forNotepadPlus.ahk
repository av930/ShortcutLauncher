NP := Map()
NP["name"] := "Notepad++ v7.5"
NP["win"]  := "ahk_class Notepad\+\+"
NP["file"] := "NotepadPlus"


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
NP["pset"]               := [_OSKeys.Bind("!t", "p")                                               ,"Program:Settings"]
NP["pkey"]               := [_OSKeys.Bind("!t", "{down}{down}{enter}")                 ,"Program:Key.Shortcut.Setting"]


;;;;;;;; file
NP["fo"]                 := ["^o"                                                                         ,"File:Open"]
NP["fr"]                 := [_OSKeys.Bind("!f", "l")                                            ,"File:Reload.or.Sync"]
NP["fc"]                 := ["^w"                                                                        ,"File:Close"]
NP["fca"]                := ["^+w"                                                                   ,"File:All.Close"]
NP["fsa"]                := ["^+s"                                                                    ,"File:All.Save"]

NP["fencode"]            := ["!+e"                                                  ,"File:Open.as.Encoding, NEED2MAP"]


;;;;;;;; symbol search
NP["sf"]                 := ["^+f"                                                     ,"Symbol:String.Find.inProject"]
NP["sr"]                 := ["^h"                                                   ,"Symbol:String.Replace.inProject"]
NP["cfo"]                := ["!+0"                                                                    ,"Coding:Unfold"]
NP["cfc"]                := ["!0"                                                                       ,"Coding:Fold"]

;;;;;;;; windows, need to install Explorer plugin
NP["wfull"]              := ["{F11}"                                                       ,"Window:FullScreen.Toggle"]
NP["wlist"]              := [SoundPlay.Bind("*-1")                                             ,"Window:List.toSwitch"]
NP["wedit"]              := ["{ESC}{ESC}{ESC}"                                                 ,"Window:Backto.Editor"]
NP["wdir"]               := ["^!+e"                                                           ,"Window:Directory.View"]
NP["wlayout"]            := ["!s"                                                              ,"Window:Symbol.Layout"]

;;;; tool 
;; need to install startexplorer
NP["tpath"]              := [_OSRunTool.Bind("^+c", "copy")                           ,"Tool:FullPath.Copy, NEED2MAP"]
NP["tt"]                 := [_OSRunTool.Bind("^+c", "explorer")                               ,"Tool:Explorer.Launch"]
NP["tcmd"]               := [_OSRunTool.Bind("^+c", "cmd")                              ,"Tool:CommandLine.Interface"]
NP["tedit"]              := [_OSRunTool.Bind("^+c", "editor")                         ,"Tool:OpenWith.ExternalEditor"]


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; shortcut keymap definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


HotIfWinActive(NP["win"])
;;;; move, edit functionality must be defined in shortcut not abbreviation for convenience
;;;;;;;; move
Hotkey("$!Right",         (*) => SendInput("^+-"))        ;;next cursor position
Hotkey("$!Left",          (*) => SendInput("^-"))         ;;previous cursor position
Hotkey("$!+Right",        (*) => SendInput("^!y"))        ;;next modified location
Hotkey("$!+Left",         (*) => SendInput("^!z"))        ;;previous modified location
Hotkey("$^\",             (*) => SendInput("^b"))         ;;goto matching brace toggle


;;;;;;;;;; edit
Hotkey("$^+d",            (*) => SendInput("^+l"))        ;;delete line
Hotkey("$^/",             _OSSendToggle("^k", "^+k"))     ;;comment / uncomment with line-comment
Hotkey("$^+/",            _OSSendToggle("^+q", ""))       ;;comment with block-comment (every 2nd press does nothing)
;;;;;;;;
HotIfWinActive()
