SI := Map()
SI["name"] := "SourceInsight v4.0"
SI["win"]  := "ahk_class si4_Frame"
SI["file"] := "SourceInsight"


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
SI["plist"]              := [_OSKeys.Bind("!p", 300, "o")                                            ,"Project:Listup"]
SI["pexit"]              := ["!+W"                                                                    ,"Project:Close"]
SI["pset"]               := [_OSKeys.Bind("!o", 300, "p")                                          ,"Program:Settings"]

SI["pkey"]               := [_OSKeys.Bind("!h", 300, "c")                              ,"Program:Key.Shortcut.Setting"]
SI["pconf"]              := [_OSKeys.Bind("!p", 300, "i")                                     ,"Project:Configuration"]
SI["psync"]              := ["!+s"                                                            ,"Project:Database.Sync"]



;;;;;;;; file
SI["fo"]                 := ["^o"                                                                         ,"File:Open"]
SI["fr"]                 := ["^+o"                                                              ,"File:Reload.or.Sync"]
SI["frecent"]            := [_OSKeys.Bind("!f", 300, "f")                                          ,"File:Open.Recent"]
SI["fc"]                 := ["^w"                                                                        ,"File:Close"]
SI["fca"]                := ["^+w"                                                                   ,"File:All.Close"]
SI["fsa"]                := ["^!a"                                                                    ,"File:All.Save"]
SI["fencode"]            := ["!+e"                                                      ,"File:Changes.Show, NEED2MAP"]
SI["fchange"]            := ["!{NumpadAdd}"                                                       ,"File:Changes.Show"]

;;;;;;;; symbol search
SI["sfind"]              := ["^+f"                                                    ,"Symbol:String.Find.inProject"]
SI["sreplace"]           := ["^+h"                                                  ,"Symbol:String.Replace.inProject"]
SI["sref"]               := ["^/"                                                                 ,"Symbol:Usage.Find"]
SI["slistgl"]            := ["{f7}"                                                           ,"Symbol:List.inProject"]
SI["slistlo"]            := ["{f8}"                                                              ,"Symbol:List.inFile"]

SI["ssearch"]            := ["^i"                                                                 ,"Symbol:Search.All"]
SI["srename"]            := ["^'"                                                             ,"Symbol:Rename.Smartly"]
SI["ssample"]            := ["^!w"                                                   ,"Symbol:Samplecode.Search.inWEB"]

SI["spre"]               := ["^["                                                         ,"Symbol:Definition.Preview"]
SI["sjump"]              := ["^="                                                            ,"Symbol:Definition.Jump"]
SI["stype"]              := ["!0"                                                                  ,"Symbol:Type.Jump"]

SI["shighlight"]         := ["+{F8}",                                                              "Symbol:Highlight"]
SI["sbook"]              := ["^+m"                                                          ,"Symbol,Manage.Bookmarks"]
SI["sb"]                 := ["^m"                                                            ,"Symbol,Toggle.Bookmark"]



;;;;;;;; coding
SI["cc"]                 := ["^e"                                                       ,"coding:Symbol.Auto.Complete"]
SI["ct"]                 := ["^!s"                                                      ,"Coding:Generation.BySnippet"]
SI["cfo"]                := ["^+="                                                                    ,"Coding:UnFold"]
SI["cfc"]                := ["^+-"                                                                      ,"Coding:Fold"]
SI["cindent"]            := ["^!i"                                                              ,"Coding:Indent.Block"]



;;;;;;;; windows
SI["wfull"]              := ["{F11}"                                                       ,"Window:FullScreen.Toggle"]
SI["wlist"]              := [_OSKeys.Bind("!v", 300, "p")                                               ,"Window:List"]
SI["wedit"]              := ["{ESC}"                                                           ,"Window:Backto.Editor"]
SI["wdir"]               := ["^p"                                                             ,"Window:Directory.View"]
SI["wlayout"]            := ["^]"                                                              ,"Window:Symbol.Layout"]
SI["whier"]              := ["!+h"                                                  ,"Window:Call.Hierarchy, NEED2MAP"]
SI["wcall"]              := ["^``"                                                                 ,"Window:Call.find"]
SI["wplug"]              := ["!k"                                                             ,"Window:Plugin.Manager"]

;;;;;;;; tool
SI["tpath"]              := [_OSRunTool.Bind("^+c", "copy")                           ,"Tool:FullPath.Copy, NEED2MAP"]
SI["tex"]                := [_OSRunTool.Bind("^+c", "explorer")                               ,"Tool:Explorer.Launch"]
SI["tt"]                 := SI["tex"]
SI["tcmd"]               := [_OSRunTool.Bind("^+c", "terminal")                         ,"Tool:WindowsTerminal.Launch, NEED2MAP"]
SI["tedit"]              := [_OSRunTool.Bind("^+c", "editor")                         ,"Tool:OpenWith.ExternalEditor"]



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
HotIfWinActive(SI["win"])
;;;; move, edit functionality must be defined in shortcut not abbreviation for convenience
;;;;;;;; move
Hotkey("$!Right",         (*) => SendInput("!."))                 ;;move next position
Hotkey("$!Left",          (*) => SendInput("!,"))                 ;;move previous position
Hotkey("$!+Up",           (*) => SendInput(SI["spre"][1]))        ;;preview definition & type
Hotkey("$!+Down",         (*) => SendInput("^="))                 ;;jump to definition
Hotkey("$^+t",            (*) => _OSKeys("!f", 300, "f"))         ;;reopen recent closed tab or file
Hotkey("$^\",             _OSSendToggle("^+[", "^+]"))            ;;goto matching brace toggle
Hotkey("$^F3",            (*) => SendInput("!f"))                 ;;find word at current cursor

;;;;;;;;;;; edit
Hotkey("$^y",             (*) => SendInput("^+z"))                ;;redo
Hotkey("$^d",             (*) => SendInput("{HOME}+{END}^c{END}{Enter}^v"))  ;;duplicate line
Hotkey("$^+d",            (*) => SendInput("{HOME}+{END}{Del}{Del}"))        ;;delete line
Hotkey("$^+u",            _OSSendToggle("^+u", "^u"))             ;;toggle upper or lower case

;;;;;;;;
HotIfWinActive()
