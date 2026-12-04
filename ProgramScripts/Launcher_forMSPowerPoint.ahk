;;MS PowerPoint, Outlook
PP := Map()
PP["name"] := "MS PowerPoint"
PP["win"]  := "ahk_class PPTFrameClass"
PP["file"] := "MSPowerPoint"


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; basic rule of shortcuts
;;;; length of abbreviation should be under 2~5 char.
;;;; basic sequence of chars (object - action - target) or (object - sub object)
;;;; count functionality ends with ~c (means count)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Example
;; PP["fa"]             := ["^s"                                                                            ,"hotkey"]
;; PP["fb"]             := [_OSKeys.Bind("^+a", 500, "{text}Close All")                ,"key sequence, number = sleep ms"]
;; PP["fc"]             := [_OSPopupAction.Bind( "^+a", 500, "{text}File Encoding" )                ,"function call"]
;; PP["fd"]             := PP["fa"]                                                                          ,alias


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; abbreviation definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;; program
PP["tt"]                 := [_OSKeys.Bind("!f", 300, "iu1")                                       ,"File:Open.FileDir"]

;;;; full path of the active presentation (COM), "" when it is not saved yet or PowerPoint is not reachable
_PPActivePath() {
    try return _OSExistingPath(ComObjActive("PowerPoint.Application").ActivePresentation.FullName)
    return ""
}
PP["tpath"]              := [_OSPathTool.Bind(_PPActivePath, "copy")                                          ,"Tool:FullPath.Copy"]
PP["tcmd"]               := [_OSPathTool.Bind(_PPActivePath, "terminal")                                      ,"Tool:WindowsTerminal.Launch"]

PP["pset"]               := [_OSKeys.Bind("!f", 300, "t")                                          ,"Program:Settings"]
;;;;;;;; file
PP["fo"]                 := [_OSKeys.Bind("!f", 300, "o")                                                 ,"File:Open"]
PP["frecent"]            := [_OSKeys.Bind("!f", 300, "or")                                         ,"File:Open.Recent"]
PP["fc"]                 := [_OSKeys.Bind("!f", 300, "c")                                                ,"File:Close"]
;;;;;;;; symbol search
PP["sfind"]              := ["^f"                                                     ,"Symbol:String.Find.inProject"]
PP["sreplace"]           := ["^h"                                                   ,"Symbol:String.Replace.inProject"]
;;;;;;;; windows & view
PP["wfull"]              := ["+{F5}"                                                      ,"Window:FullScreen.Current"]
PP["wmatrixline"]        := ["+{F9}"                                                        ,"Window:view.line.matrix"]
PP["wguidline"]          := ["!{F9}"                                                         ,"Window:view.line.guide"]
PP["wruler"]             := ["!+{F9}"                                                        ,"Window:view.line.ruler"]
;;;;;;;; MS office Common Key
PP["ribbon"]             := ["^{F1}"                                                  ,"Window:Menu.Toggle.RibbonMenu"]
PP["dupw"]               := [_OSKeys.Bind("!w", 300, "n")                                   ,"Window:Window.Duplicate"]

;;;;;;;; edit
PP["newf"]               := ["^n"                                                                 ,"File:Add.NewFile"]
PP["newp"]               := ["^m"                                                                  ,"File:Add.NewPage"]
PP["dup"]                := ["^d"                                                        ,"File:Duplicate.Page&Object"]



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; shortcut keymap definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;PowerPoint
GroupAdd("OfficeGroup", "ahk_class PPTFrameClass")
;;Outlook (RegEx title match mode)
GroupAdd("OfficeGroup", "ahk_class rctrl_renwnd")

HotIfWinActive("ahk_group OfficeGroup")
;;;; move, edit functionality must be defined in shortcut not abbreviation for convenience
;;;;;;;; move
Hotkey("$tab",             (*) => SendInput("!+{Right}"))                     ;;indent block
Hotkey("$+tab",            (*) => SendInput("!+{Left}"))                      ;;outdent block


;;;;;;;;;;; edit
;;;^d is not mapped: conflict with duplicate objects
Hotkey("$^+d",             (*) => SendInput("{HOME}+{END}{Del}{Del}"))        ;;delete line
Hotkey("$^+u",             (*) => SendInput("+{F3}"))                         ;;toggle upper or lower case
Hotkey("$^.",              (*) => SendInput("!hu"))                           ;;bullet-list
Hotkey("$^/",              (*) => SendInput("!hn"))                           ;;number-list


;;;;;;;;
HotIfWinActive()
