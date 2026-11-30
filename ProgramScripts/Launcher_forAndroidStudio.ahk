ADS := IJ.Clone()   ;;inherits IntelliJ abbreviations, IntelliJ hotkeys apply to ahk_class SunAwtFrame
ADS["name"] := "AndroidStudio v3.0"
ADS["win"]  := "ahk_class SunAwtFrame ahk_exe studio64\.exe"
ADS["file"] := "AndroidStudio"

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

ADS["bb"]                := [_OSPopupAction.Bind( "^+a", 500, "{text}Build Apk(s)")               ,"Build: Current.APK"]
