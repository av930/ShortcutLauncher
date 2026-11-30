VS := Map()
VS["name"] := "VScode v1.70"
VS["win"]  := "ahk_class Chrome_WidgetWin_1 ahk_exe Code\.exe"
VS["file"] := "VScode"

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; unique action list
_VSAction(Menu, DelayMs, Key, Enter := false) {
    static FirstDelay := 50     ;;popup delay
    _OSPopupAction(Menu, DelayMs + FirstDelay, Key, Enter)
    FirstDelay := 0
}


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; basic rule of shortcuts
;;;; length of abbreviation should be under 2~5 char.
;;;; basic sequence of chars (object - action - target) or (object - sub object)
;;;; count functionality ends with ~c (means count)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Example
;; Command              := [shortcut key command                                                        ,"TAG string"]
;; SI["fa"]             := ["^s"                                                                            ,"hotkey"]
;; SI["fb"]             := [_OSKeys.Bind("^+a", 100, "{text}Close All")                ,"key sequence, number = sleep ms"]
;; SI["fc"]             := [_OSPopupAction.Bind( "^+a", 100, "{text}File Encoding" )                ,"function call"]
;; SI["fd"]             := SI["fa"]                                                                          ,alias


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; abbreviation definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;; program
VS["pset"]               := ["^,"                                                                             ,"Program: Settings"]
VS["pkey"]               := [_OSKeys.Bind("^k", "^s")                                             ,"Program: Key.Shortcut.Setting"]
VS["pc"]                 := ["^+p"                                                                      ,"Program: Search.Command"]
VS["project"]            := ["^r"                                                       ,"Project: List.Project(Workspace/Folder)"]
VS["pnew"]               := [_VSAction.Bind( "^+p", 100, "{text}add Folder to Workspace" ),                 "Project: New.Project"]
VS["pexit"]              := [_VSAction.Bind( "^+p", 100, "{text}close Workspace" ),             "Project(Workspace/Folder): Close"]
VS["pconf"]              := ["^+d"                                                                   ,"Project: Run Configuration"]
VS["preload"]            := [_VSAction.Bind( "^+p", 100, "{text}Reload Window" ),                 "Project: Reload Setting(reset)"]


;;;;;;;; file
VS["fo"]                 := ["^p"                                                                               ,"File: List.Open"]
VS["frecent"]            := ["^p"                                                                             ,"File: Open.Recent"]
VS["fc"]                 := ["^w"                                                                                   ,"File: Close"]
VS["fca"]                := [_OSKeys.Bind("^k", "^w")                                                           ,"File: All.Close"]
VS["fsa"]                := [_OSKeys.Bind("^k", "s")                                                             ,"File: All.Save"]
VS["fencode"]            := [_VSAction.Bind( "^+p", 100, "{text}Change File Encoding" )                  ,"File: Open.as.Encoding"]
VS["fchange"]            := [_VSAction.Bind( "^+p", 100, "{text}Open All change")                            ,"File: Changes.Show"]
VS["fclone"]             := ["^+s"                                                             ,"File: CloneCopy.SaveAs.Duplicate"]


;;;;;;;; symbol search
VS["sfind"]              := ["^+f"                                                                ,"Symbol: String.Find.inProject"]
VS["sreplace"]           := ["^+h"                                                             ,"Symbol: String.Replace.inProject"]
VS["sref"]               := ["+!{F12}"                                                        ,"Symbol: Usage.Reference.inProject"]
VS["sglobal"]            := ["^t"                                                                        ,"Symbol: List.inProject"]
VS["slocal"]             := ["^+o"                                                                          ,"Symbol: List.inFile"]
VS["srename"]            := ["{F2}"                                                                      ,"Symbol: Rename.Smartly"]
VS["ssample"]            := [SoundPlay.Bind("*-1")                                              ,"Symbol: Samplecode.Search.inWEB"]

;;;;;;;; symbol function
VS["spre"]               := ["{F12}"                                                           ,"Symbol: Definition.Quick.Preview"]
VS["sjump"]              := ["{F12}"                                                                    ,"Symbol: Definition.Jump"]
VS["stype"]              := [_VSAction.Bind( "^+p", 100, "{text}Go to Type Definition", true)                  ,"Symbol: Type.Jump"]
VS["shelp"]              := [_OSKeys.Bind("^k", "^i")                                                    ,"Symbol: ManualDoc.Open(Hover)"]
VS["shelpweb"]           := [SoundPlay.Bind("*-1")                                                 ,"Symbol: ManualDoc.Open.inWEB"]
VS["shigh"]              := ["{F7}"                                                                ,"Symbol: Highlight.Next"]

;;;; bookmark is not built-in VSCode (needs Bookmarks extension)
VS["sbook"]              := [SoundPlay.Bind("*-1")                                                       ,"Symbol: Bookmark.Manage"]
VS["sb"]                 := [SoundPlay.Bind("*-1")                                                       ,"Symbol: Bookmark.Toggle"]


;;;;;;;; code
VS["cc"]                 := ["^{space}"                                                               ,"Code: Symbol.AutoComplete"]
VS["cp"]                 := ["^+{space}"                                                           ,"Code: Parameter.AutoComplete"]
VS["ci"]                 := ["+!o"                                                                    ,"Code: Import.Organize"]
VS["cgen"]               := [_VSAction.Bind( "^+p", 100, "{text}Source Action...", true)    ,"Code: Override.Implement.Constructor.Generate"]
VS["cfix"]               := ["^."                                                                           ,"Code: Error.AutoFix"]
VS["cerr"]               := ["{F8}"                                                                         ,"Code: Error.Next"]
VS["cf"]                 := ["^+]"                                                                          ,"Code: UnFold,Expand"]
VS["cfc"]                := ["^+["                                                                             ,"Code: Fold,Close"]
VS["ceval"]              := [_VSAction.Bind( "^+p", 100, "{text}Evaluate in Debug Console", true)        ,"Code: Expression.Evaluate"]
VS["cindent"]            := ["^]"                                                                            ,"Code: Indent.Block"]
VS["cformat"]            := ["+!f"                                                                            ,"Code: Indent.File"]


;;;;;;;; build
VS["build"]              := [_VSAction.Bind( "^+p", 100, "{text}Tasks: Run Task")                                ,"Build: List.Cmd"]
VS["bb"]                 := ["^+b"                                                                               ,"Build: Project"]
VS["bt"]                 := VS["bb"]
VS["bc"]                 := [_VSAction.Bind( "^+p", 100, "{text}Tasks: Run Task")                             ,"Build: Clean(pick task)"]
VS["br"]                 := [_VSAction.Bind( "^+p", 100, "{text}Tasks: Rerun Last Task", true)                ,"Run: Again.reBuild"]
;;;; prerequite: autoscroll to source, autoscroll from source need to checked in prject view
VS["run"]                := ["^{f5}"                                                                          ,"Run: List.Cmd.Run"]
VS["rr"]                 := [_VSAction.Bind( "^+p", 50, "{text}Run Python File in Terminal", true)        ,"Run: Run.Current.File"]
VS["rdebug"]             := ["^{F5}"                                                                       ,"Run: and.Start.Debug"]


;;;;;;;; vcs
VS["ver"]                := [_VSAction.Bind( "^+p", 100, "{text}Git: ")                             ,"VCS: Menu.History.Blame.ETC"]
VS["vlog"]               := [_VSAction.Bind( "^+p", 100, "{text}Source Control Graph")                           ,"VCS: log,revert"]
VS["vs"]                 := ["^+g"                                                                                  ,"VCS: Status"]
VS["vc"]                 := [_VSAction.Bind( "^+p", 100, "{text}Git: Commit", true)                                 ,"VCS: Commit"]
VS["va"]                 := [_VSAction.Bind( "^+p", 100, "{text}Git: Stage Changes")                                  ,"VCS: Add"]
VS["vpush"]              := [_VSAction.Bind( "^+p", 100, "{text}Git: Push", true)                               ,"VCS: Push"]
VS["vpull"]              := [_VSAction.Bind( "^+p", 100, "{text}Git: Pull", true)                                     ,"VCS: Pull"]


;;;;;;;; layout
VS["lhori"]              := ["^k^\"                                                                       ,"layout: Horizen.Split"]
VS["lveti"]              := ["^\"                                                                        ,"layout: Vertical.Split"]


;;;;;;;; windows
VS["window"]             := [_VSAction.Bind( "^+p", 100, "{text}View: Open View")                                ,"Window: List.Menu"]
VS["wedit"]              := ["{ESC}"                                                                      ,"Window: Backto.Editor"]
VS["wdir"]               := ["^+e"                                                                       ,"Window: Directory.View"]
VS["wsymbol"]            := [_VSAction.Bind( "^+p", 100, "{text}Focus on Outline View", true)              ,"Window: Symbol.Layout"]
VS["whier"]              := [_VSAction.Bind( "^+p", 100, "{text}Peek Type Hierarchy", true)               ,"Window: Class.Hierarchy"]
VS["wcall"]              := ["+!h"                                                                           ,"Window: Call.Graph"]
VS["wmsg"]               := ["^+u"                                                                           ,"Window: Build.Log.Message(Output)"]
VS["wdebug"]             := ["^+d"                                                                            ,"Window: Debug.View"]
VS["wlog"]               := ["^+y"                                                            ,"Window: Runtime.Log.Debug.Message(Debug Console)"]
VS["wplug"]              := [_VSAction.Bind( "^+p", 100, "{text}Extensions: Show Installed Extensions", true) ,"Window: Plugin.Extension,Manager"]
VS["wfull"]              := [_VSAction.Bind( "^+p", 100, "{text}Toggle Maximized Panel", true)        ,"Window: FullScreen.Toggle"]



;;;;;;;; tool
VS["tpath"]              := ["+!c"                                                                          ,"Tool: FullPath.Copy"]
VS["tt"]                 := [_VSAction.Bind( "^+p", 100, "{text}Reveal in File Explorer", true)           ,"Tool: Explorer.Launch"]
VS["tcmd"]               := [_OSRunTool.Bind("+!c", "cmd")                                          ,"Tool: CommandLine.Interface"]
VS["tshell"]             := [_OSRunTool.Bind("+!c", "shell")                                         ,"Tool: ExtraShell.Interface"]
VS["tterm"]              := ["^+``"                                                                    ,"Tool: Terminal.Window.go"]
VS["tedit"]              := [_OSRunTool.Bind("+!c", "editor")                                     ,"Tool: OpenWith.ExternalEditor"]
VS["mark"]               := [_VSAction.Bind( "^+p", 100, "{text}Markdown: Open Preview")                   ,"Tool: Viewer.Markdown"]
VS["chat"]               := ["^!i"                                                                                 ,"Tool: ChatAI"]
VS["ada"]                := ["^!a"                                                                                ,"Tool: ChatADA"]
VS["chatextra"]          := [_VSAction.Bind( "^+p", 100, "{text}Chat: New Chat", true)                 ,"Tool: ChatAI.extraWindow"]
VS["chatclear"]          := [_VSAction.Bind( "^+p", 100, "{text}Chat: Delete All Local Workspace Chat Sessions", true)  ,"Tool: ChatAI.deleteclear.AllHistory"]
VS["chatexport"]         := [_VSAction.Bind( "^+p", 100, "{text}Chat: Export Chat...", true)             ,"Tool: ChatAI.exportLog"]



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

HotIfWinActive(VS["win"])
;;;; move, edit functionality must be defined in shortcut not abbreviation for convenience
;;;Hotkey("xxxxxxx"      ,Action to do (remapped here))   ;;Orinal Key assigned to each editor
;;;;;;;; move
Hotkey("$^!Right",         (*) => _OSPopupAction("{F1}", 100, "{text}Go Forward in Edit Locations", true))  ;;next modified location
Hotkey("$^!Left",          (*) => _OSPopupAction("{F1}", 100, "{text}Go Back in Edit Locations", true))     ;;previous modified location

Hotkey("$!+Up",            (*) => SendInput(VS["spre"][1]))      ;;preview definition & type
Hotkey("$!+Down",          (*) => SendInput(VS["sjump"][1]))     ;;jump to definition
Hotkey("$^+o",             (*) => SendInput(VS["sglobal"][1]))   ;;search all symbols (in workspace)
Hotkey("$^w",              (*) => SendInput(VS["fc"][1]))        ;;close current file
Hotkey("$^+t",             (*) => SendInput(VS["frecent"][1]))   ;;reopen recent closed tab or file
Hotkey("$+Space",          (*) => SendInput("{Right}"))          ;;jump out of matching brace


Hotkey("$^y",              (*) => SendInput("^+z"))              ;;redo
Hotkey("$^+d",             (*) => SendInput("^+k"))              ;;delete line
Hotkey("$^d",              (*) => SendInput("+!{Down}"))         ;;duplicate line
Hotkey("$^/",              (*) => SendInput("^/"))               ;;comment with line-comment
Hotkey("$^+/",             (*) => SendInput("+!a"))              ;;comment with block-comment

;;;;;;;;
HotIfWinActive()
