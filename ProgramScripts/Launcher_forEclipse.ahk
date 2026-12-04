EC := Map()
EC["name"] := "Eclipse Photon"
EC["win"]  := "ahk_class SWT_Window0"
EC["file"] := "Eclipse"

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; unique action list
;;;; Menu: focus editor, Sub: open quick access, Key: command to run
_ECAction(Menu, Sub, DelayMs, Key) {
    _OSKeys(Menu, Sub, DelayMs, Key, "{enter}")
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
EC["pexit"]              := [_OSKeys.Bind("!f", 300, "x")                                                  ,"Project:Close"]
EC["pset"]               := [_OSKeys.Bind("!w", 300, "p")                                               ,"Program:Settings"]
EC["pkey"]               := [_ECAction.Bind( "{F12}", "^3", 100, "Keys - General" )       ,"Program:Key.Shortcut.Setting"]
EC["pconf"]              := [_ECAction.Bind( "!p", "p", 300, "Java build path" )                 ,"Project:Configuration"]

EC["psync"]              := ["{F5}"                                                                ,"Project:Database.Sync"]
EC["pc"]                 := ["^3"                                                                 ,"Program:Search.Command"]


;;;;;;;; file
EC["fo"]                 := ["^+r"                                                                   ,"File:Open.inProject"]
EC["fr"]                 := ["{F5}"                                                                  ,"File:Reload.or.Sync"]
EC["frecent"]            := [_OSKeys.Bind("!f", 100, "{down}{down}{down}{Right}")                       ,"File:Open.Recent"]
EC["fc"]                 := ["^w"                                                                             ,"File:Close"]
EC["fca"]                := ["^+w"                                                                        ,"File:All.Close"]
EC["fsa"]                := ["^+s"                                                                        ,"File:All.Save"]
EC["fchange"]            := [_OSKeys.Bind("{F12}", "+{F10}", "e", "h")                                  ,"File:Changes.Show"]


;;;;;;;; symbol search
EC["sfind"]              := ["^!g"                                                          ,"Symbol:String.Find.inProject"]
EC["sreplace"]           := [_OSKeys.Bind("!a", 100, "f")                                ,"Symbol:String.Replace.inProject"]
EC["sref"]               := ["^+g"                                                                     ,"Symbol:Usage.Find"]
EC["slistg"]             := ["^+t"                                                                 ,"Symbol:List.inProject"]
EC["slistl"]             := ["^o"                                                                     ,"Symbol:List.inFile"]
EC["srename"]            := ["!+r"                                                                 ,"Symbol:Rename.Smartly"]
EC["simpl"]              := [_OSKeys.Bind("!n", 100, "p")                                      ,"Symbol:List.implementation.Method"]


;;;;;;;; symbol function
EC["spre"]               := [_OSKeys.Bind("!+q", 100, "d")                                     ,"Symbol:Definition.Preview"]
EC["sjump"]              := ["{F3}"                                                                 ,"Symbol:Definition.Jump"]
EC["stype"]              := ["^+b"                                                                      ,"Symbol:Type.Jump"]
EC["shelp"]              := ["{F2}"                                                                   ,"Symbol:Manual.Open"]
EC["shigh"]              := ["!+o"                                                                      ,"Symbol:Highlight"]
EC["sbook"]              := [_OSKeys.Bind("!e", 100, "k")                                            ,"Symbol:Bookmark.add"]


;;;;;;;; coding
EC["cc"]                 := ["^{space}"                                                       ,"Coding:Symbol.AutoComplete"]
EC["ci"]                 := ["^+o"                                                            ,"Coding:Import.AutoComplete"]
EC["ct"]                 := [_OSKeys.Bind("!s", 100, "v")                             ,"Coding:Override.Implement.Generate"]
EC["cfix"]               := ["^1"                                                                   ,"Coding:Error.AutoFix"]
EC["cerr"]               := ["{F2}"                                                                     ,"Coding:Error.Tip"]
EC["cfo"]                := ["^{NumpadDiv}"                                                                ,"Coding:UnFold"]
EC["cfc"]                := ["^{NumpadDiv}"                                                                  ,"Coding:Fold"]
EC["ceval"]              := ["^+d"                                                    ,"Coding:Expression.Evaluate.inDebug"]
EC["cindent"]            := ["^i"                                                                    ,"Coding:Indent.Block"]
EC["cformat"]            := ["^+f"                                                                    ,"Coding:Indent.File"]


;;;;;;;; build
EC["bl"]                 := ["!p"                                                                        ,"Build:List.Menu"]
EC["bb"]                 := ["^b"                                                                          ,"Build:Project"]
EC["bt"]                 := ["+{F9}"                                                                ,"Build:Current.Target"]
;;;; prerequite: autoscroll to source, autoscroll from source need to checked in prject view
EC["brun"]               := ["^{f11}"                                                                     ,"Build:Run.only"]
EC["bre"]                := ["{F9}"                                                                 ,"Build:Agagin.reBuild"]
EC["bc"]                 := [_OSKeys.Bind("!p", 300, "n")                                                    ,"Build:Clean"]
EC["bd"]                 := ["{F11}"                                                               ,"Build:and.Start.Debug"]


;;;;;;;; vcs
EC["vhis"]               := [_OSKeys.Bind("{F12}", "+{F10}", 300, "e")                     ,"VCS:Menu.History.Blame.ETC"]
EC["vlog"]               := [_ECAction.Bind( "{F12}", "^3", 100, "git reflog" )                                 ,"VCS:Log"]
EC["vs"]                 := [_ECAction.Bind( "{F12}", "^3", 100, "git staging" )                             ,"VCS:Status"]
EC["vc"]                 := [_ECAction.Bind( "{F12}", "^3", 100, "Commit..." )                               ,"VCS:Commit"]
EC["va"]                 := [_ECAction.Bind( "{F12}", "^3", 100, "Commit..." )                                  ,"VCS:Add"]
EC["vpush"]              := [_ECAction.Bind( "{F12}", "^3", 100, "Push Branch" )                               ,"VCS:Push"]
EC["vpull"]              := [_ECAction.Bind( "{F12}", "^3", 100, "Pul..." )                                    ,"VCS:Pull"]


;;;;;;;; windows
EC["wlist"]              := [_OSKeys.Bind("!+q", 100, "q")                                                   ,"Window:List"]
EC["wedit"]              := ["{F12}"                                                                ,"Window:Backto.Editor"]
EC["wdir"]               := [_OSKeys.Bind("!+q", 100, "p")                                  ,"Window:Directory.PackageView"]
EC["wlayout"]            := ["^o"                                                            ,"Window:Symbol.Layout.InFile"]
EC["whier"]              := ["{F4}"                                                               ,"Window:Class.Hierarchy"]
EC["wcall"]              := ["^!h"                                                                     ,"Window:Call.Graph"]
EC["wmsg"]               := [_OSKeys.Bind("!+q", 100, "c")                                          ,"Window:Build.Message"]
EC["wdebug"]             := [_ECAction.Bind( "{F12}", "^3", 100, "Debug (Debug)" )                    ,"Window:Debug.View"]
EC["wlog"]               := [_ECAction.Bind( "{F12}", "^3", 100, "Logcat (Android)" )           ,"Window:Runtime.Log.Message"]
EC["wplug"]              := [_OSKeys.Bind("!h", 300, "m")                                   ,"Window:Plugin.Market.Manager"]
EC["wfull"]              := ["^m"                                                               ,"Window:FullScreen.Toggle"]


;;;;;;;; tool
EC["tpath"]              := [_OSRunTool.Bind("^!c", "copy")                                          ,"Tool:FullPath.Copy"]
EC["tex"]                := [_OSRunTool.Bind("^!c", "explorer")                                    ,"Tool:Explorer.Launch"]
EC["tt"]                 := EC["tex"]
EC["tcmd"]               := [_OSRunTool.Bind("^!c", "terminal")                              ,"Tool:WindowsTerminal.Launch"]
EC["tedit"]              := [_OSRunTool.Bind("^!c", "editor")                              ,"Tool:OpenWith.ExternalEditor"]


;;;;;;;; windows
;;;; font size up/down should mapped with shortcut : ctrl + mouse up/down


;;;;;;;; debug
;;;; debug usually enough convenient or F-Key easily overlapped to other useful functionality
;;;; therefore not mapped
;; run                  ;;{F9}
;; stop                 ;;^{F2}
;; step over            ;;{F8}
;; step in              ;;{F7}
;; step out             ;;+{F8}
;; go till here         ;;!{F9}
;; toogle break         ;;^{F8}
;; break option         ;;^+{F8}



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; shortcut keymap definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

HotIfWinActive(EC["win"])
;;;; move, edit functionality must be defined in shortcut not abbreviation for convenience
;;;;;;;; move
Hotkey("$!+Up",            (*) => _OSKeys("!+q", 300, "d"))                    ;;preview definition & type
Hotkey("$!+Down",          (*) => SendInput("{F3}"))                           ;;jump to definition
Hotkey("$!+Right",         (*) => _OSKeys("^3", "{Text}Open Implementation", "{Enter}"))  ;;jump to Override Method
Hotkey("$^tab",            (*) => SendInput("^{PgDn}"))                        ;;next file or tab
Hotkey("$^+tab",           (*) => SendInput("^{PgUp}"))                        ;;previous file or tab
Hotkey("$^g",              (*) => SendInput("^l"))                             ;;goto line
Hotkey("$^\",              (*) => SendInput("^+p"))                            ;;goto matching brace toggle
Hotkey("$^F3",             _OSSendToggle("^k", "^+k"))                         ;;find word at current cursor (forward/backward)


Hotkey("$^d",              (*) => SendInput("^!{Up}"))                         ;;duplicate line
Hotkey("$^+d",             (*) => SendInput("^d"))                             ;;delete line
Hotkey("$^+u",             _OSSendToggle("^+y", "^+x"))                        ;;toggle upper or lower case
Hotkey("$^+i",             (*) => SendInput(EC["cindent"][1]))                 ;;indent block

;;;;;;;;
HotIfWinActive()
