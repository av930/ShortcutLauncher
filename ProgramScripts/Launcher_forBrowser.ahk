GroupAdd("BrowserGroup", "ahk_class Chrome_WidgetWin_1 ahk_exe chrome.exe")
GroupAdd("BrowserGroup", "ahk_class Chrome_WidgetWin_1 ahk_exe vivaldi.exe")
GroupAdd("BrowserGroup", "ahk_class Slimjet_WidgetWin_1")     ;;Slimjet 32bit
GroupAdd("BrowserGroup", "ahk_class Slimjet64_WidgetWin_1")   ;;Slimjet 64bit

BW := Map()
BW["name"] := "Browser"
BW["win"]  := "ahk_group BrowserGroup"
BW["file"] := "Browser"


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; unique action list
_BWAction(Menu) {
    _OSKeys("!d", 50, "{text}" Menu, 300, "{ENTER}")
}

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;; userdefined definitions
site_plugin := "https://chrome.google.com/webstore/category/extensions?hl=ko"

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
BW["pset"]              := [_OSKeys.Bind("!d", "{text}chrome://settings")                         ,"Program:Settings"]
BW["pkey"]              := [_OSKeys.Bind("!d", "{text}chrome://extensions/shortcuts")             ,"Program:Shotcuts"]
BW["pext"]              := [_OSKeys.Bind("!d", "{text}chrome://extensions")                ,"Program:Extension.Plugin"]
BW["task"]              := ["+{ESC}"                                                    ,"Program:Chrome.TaskManager"]
BW["sec"]               := ["^+n"                                                              ,"Program:Mode.Secret"]

;;;;;;;; site

BW["his"]               := ["^h"                                                                  ,"Site:URL.History"]
BW["play"]              := [_BWAction.Bind(site_plugin),                                          "Site:PlayStore.Go"]
BW["book"]              := ["^+o"                                                               ,"Site:Bookmark.View"]


HotIfWinActive(BW["win"])
;;;;;;;;;; opengrok utilities
Hotkey("$^.",             (*) => SendInput("^+b"))             ;;Confluence edit-mode, bullet-list
Hotkey("$^/",             (*) => SendInput("{HOME}1.{space}")) ;;Confluence edit-mode, number-list (^+n conflicts with chrome incognito)
;;;;;;;;
HotIfWinActive()

;;;;;;;;;; Slimjet only
HotIfWinActive("ahk_class Slimjet(64)?_WidgetWin_1")
Hotkey("$^q",             (*) => SendInput("!{left}"))         ;;move back
HotIfWinActive()
