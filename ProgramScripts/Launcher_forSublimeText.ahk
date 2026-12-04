ST := Map()
ST["name"] := "Sublime Text 3"
ST["win"]  := "ahk_class PX_WINDOW_CLASS"
ST["file"] := "SublimeText"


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
ST["plist"]              := [_OSKeys.Bind("!p", "o", "{Enter}")                                      ,"Project:Listup"]
ST["pexit"]              := [_OSKeys.Bind("!p", "c")                                                  ,"Project:Close"]
ST["pset"]               := [_OSKeys.Bind("!n", "s", "{Enter}")                                    ,"Program:Settings"]
ST["pkey"]               := [_OSKeys.Bind("!n", "k")                                   ,"Program:Key.Shortcut.Setting"]
ST["pconf"]              := [SoundPlay.Bind("*-1")                                            ,"Project:Configuration"]


;;;;;;;; file
ST["fo"]                 := ["^o"                                                                         ,"File:Open"]
ST["fr"]                 := [SoundPlay.Bind("*-1")                                              ,"File:Reload.or.Sync"]
ST["fc"]                 := ["^w"                                                                        ,"File:Close"]
ST["fca"]                := [SoundPlay.Bind("*-1")                                                   ,"File:All.Close"]
ST["fsa"]                := [_OSKeys.Bind("!f", "l")                                                  ,"File:All.Save"]

ST["fencode"]            := [SoundPlay.Bind("*-1")                                  ,"File:Open.as.Encoding, NEED2MAP"]


;;;;;;;; symbol search
ST["sf"]                 := ["^+f"                                                     ,"Symbol:String.Find.inProject"]
ST["sr"]                 := ["^+f"                                                  ,"Symbol:String.Replace.inProject"]
ST["cfo"]                := ["^+]"                                                                    ,"Coding:Unfold"]
ST["cfc"]                := ["^+["                                                                      ,"Coding:Fold"]

;;;;;;;; windows
ST["wfull"]              := ["{F11}"                                                       ,"Window:FullScreen.Toggle"]
ST["wlist"]              := [SoundPlay.Bind("*-1")                                             ,"Window:List.toSwitch"]
ST["wdir"]               := ["^k^b"                                                           ,"Window:Directory.View"]
ST["wlayout"]            := ["!s"                                                              ,"Window:Symbol.Layout"]

;;;; tool
;;;; path of the active tab is read from the window title: "full path [dirty mark] [(project)] - Sublime Text"
_STActivePath() {
    if RegExMatch(WinGetTitle("A"), "^(.+?)(?: [•●*])?(?: \([^()]*\))? - Sublime Text(?: \(UNREGISTERED\))?$", &M)
        return _OSExistingPath(M[1])
    return ""
}

ST["tpath"]              := [_OSPathTool.Bind(_STActivePath, "copy")                       ,"Tool:FullPath.Copy"]
ST["tex"]                := [_OSPathTool.Bind(_STActivePath, "explorer")                   ,"Tool:Explorer.Launch"]
ST["tt"]                 := ST["tex"]
ST["tcmd"]               := [_OSPathTool.Bind(_STActivePath, "terminal")                   ,"Tool:WindowsTerminal.Launch"]
ST["tedit"]              := [_OSPathTool.Bind(_STActivePath, "editor")                     ,"Tool:OpenWith.ExternalEditor"]


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; shortcut keymap definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


HotIfWinActive(ST["win"])
;;;; move, edit functionality must be defined in shortcut not abbreviation for convenience
;;;;;;;;;; edit
Hotkey("$^d",              (*) => SendInput("^+D"))       ;;duplicate line
Hotkey("$^+d",             (*) => SendInput("^+K"))       ;;delete line
;;;;;;;;
HotIfWinActive()
