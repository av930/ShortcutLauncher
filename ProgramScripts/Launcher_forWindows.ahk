OS := Map()
OS["name"] := "Windows OS"
OS["file"] := "Windows"
;; no OS["win"]: OS map is the fallback of ProgramSelect()



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; abbreviation definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;refer: https://www.autohotkey.com/docs/v2/Variables.htm#os

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;; userdefined definitions
_OSEditor               := "D:\.gradle\OneDrive\_MyProgram\_IDEditor\Notepad++\Notepad++.exe"
_OSTerminal             := "D:\.gradle\OneDrive\_MyProgram\_Shell\_ConEmu\ConEmu64.exe"
_OSExplorer             := "D:\.gradle\OneDrive\_MyProgram\_FileBrowser\_Q-Dir_portable\Q-Dir.exe"
_OSFTP                  := "D:\.gradle\OneDrive\_MyProgram\_WebComm\_winscp\winscp.exe"
_OSIMG                  := "D:\.gradle\OneDrive\_MyProgram\_MultiMedia\IrfanView\i_view32.exe"

;;;;;;;; userdefined actions
OS["ex"]                := [Run.Bind(_OSExplorer)                                                        ,"Program:FileBrowser"]
OS["ftp"]               := [Run.Bind(_OSFTP)                                                                  ,"Program:WinSCP"]
OS["img"]               := [Run.Bind(_OSIMG)                                                             ,"Program:imageviewer"]
OS["term"]              := ["!{delete}"                                                                     ,"Program:Terminal"]


;;;;;;;; Autohotkey        
OS["hotkey"]            := [ListHotkeys                                                      ,"Autohotkey:list.AssignedHotkeys"]


;;;;;;;; goto Windows Tools
OS["control"]           := [Run.Bind("control")                                                          ,"Window:ControlPanel"]
OS["install"]           := [Run.Bind("appwiz.cpl")                                              ,"Window:ProgramInstall&Remove"]

;;;;;;;; Favorite Directories
OS["c"]                 := [Run.Bind("c:\")                                                                ,"Directory:C-drive"]
OS["d"]                 := [Run.Bind("d:\")                                                                ,"Directory:D-drive"]
OS["pf"]                := [Run.Bind(A_ProgramFiles)                                                 ,"Directory:Program Files"]
OS["pfa"]               := [_OSRunMore.Bind( "C:\Program Files\", A_ProgramFiles )                   ,"Directory:Program Files"]
OS["startup"]           := [Run.Bind( "shell:startup" )                                                    ,"Directory:StartUp"]
OS["doc"]               := [Run.Bind(A_MyDocuments)                                                      ,"Directory:MyDocument"]
OS["down"]              := [Run.Bind( "shell:::{374DE290-123F-4565-9164-39C4925E467B}")                   ,"Directory:Download"]
OS["qlaunch"]           := [Run.Bind( "shell:Quick Launch" )                                             ,"Directory:QuickLaunch"]




;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; shortcut keymap definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;; move, edit functionality must be defined in shortcut not abbreviation for convenience

Hotkey("$^+m",             (*) => 0)                       ;;^+m : do nothing (block key)
Hotkey("$#1",              (*) => _OSEditScript(ProgramSelect()["file"]))  ;;edit script of active program
