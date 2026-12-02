CMD := Map()
CMD["name"] := "Windows Terminal v1.22"
CMD["win"]  := "ahk_exe WindowsTerminal\.exe"
CMD["file"] := "CMD"

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; unique action list
;;;; run Windows Terminal action by its command palette name (Ctrl+Shift+P)
;;;; Name must be the display language of Windows Terminal (Korean UI)
_CMDPalette(Name) {
    ;;;; paste Name at once through clipboard (not char-by-char typing), then restore user's clipboard
    SavedClip := ClipboardAll()
    A_Clipboard := Name
    if !ClipWait(1) {
        A_Clipboard := SavedClip
        SoundPlay("*-1")
        return
    }
    _OSPopupAction("^+p", 300, "^v", true)
    Sleep(100) ;; let the palette read clipboard before restoring it
    A_Clipboard := SavedClip
}

;;;; type command line into the active shell and run it (cmd, PowerShell, WSL)
_CMDRun(CommandLine) {
    _OSKeys("{text}" CommandLine, "{enter}")
}


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; basic rule of shortcuts
;;;; length of abbreviation should be under 2~5 char.
;;;; basic sequence of chars (object - action - target) or (object - sub object)
;;;; count functionality ends with ~c (means count)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Example
;; Command              := [shortcut key command                                                        ,"TAG string"]
;; CMD["fa"]            := ["^s"                                                                            ,"hotkey"]
;; CMD["fb"]            := [_OSKeys.Bind("^+a", 100, "{text}Close All")                ,"key sequence, number = sleep ms"]
;; CMD["fc"]            := [_CMDPalette.Bind("탭 이름 바꾸기")                              ,"command palette action"]
;; CMD["fd"]            := CMD["fa"]                                                                         ,alias


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; abbreviation definition
;;;; default keybindings of Windows Terminal, palette names of Korean UI
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;; program
CMD["pset"]              := ["^,"                                                                     ,"Program:Settings"]
CMD["pc"]                := ["^+p"                                                             ,"Program:Command.Palette"]
CMD["pdir"]              := [_CMDPalette.Bind("설정 파일 디렉터리 열기")                      ,"Program:Settings.Directory"]


;;;;;;;; new tab / window (profile number = order of new tab dropdown)
CMD["tlist"]             := ["^+{space}"                                                                  ,"New:Tab.List"]
CMD["tclone"]            := ["^+d"                                                             ,"New:Tab.Clone.Duplicate"]
CMD["tlocal"]            := ["^+1"                                                                   ,"New:Tab.ADA.local"]
CMD["tremote"]           := ["^+2"                                                                 ,"New:Tab.VADA.remote"]
CMD["tpower"]            := ["^+4"                                                                  ,"New:Tab.PowerShell"]
CMD["tcmd"]              := ["^+5"                                                                         ,"New:Tab.CMD"]
CMD["trecent"]           := [_CMDPalette.Bind("마지막 닫힌 창 또는 탭 복원")                      ,"Tab:Restore.LastClosed"]
CMD["twin"]              := [_CMDPalette.Bind("탭을 새 창으로 이동")                               ,"Tab:Move.toNewWindow"]


;;;;;;;; pane (split), Alt+Arrow: move focus, Alt+Shift+Arrow: resize
CMD["wnew"]              := ["^+n"                                                                          ,"New:Window"]
CMD["wsverical"]         := ["!+="                                                          ,"Pane:Split.Vertical(Right)"]
CMD["wshorizen"]         := ["!+-"                                                         ,"Pane:Split.Horizontal(Down)"]
CMD["wsplit"]            := [_CMDPalette.Bind("분할 창...")                                      ,"Pane:Split.withProfile"]
CMD["wc"]                := ["^+w"                                                                          ,"Pane:Close"]
CMD["wco"]               := [_CMDPalette.Bind("다른 모든 창 닫기")                                 ,"Pane:Close.AllOthers"]
CMD["wmaxmin"]           := [_CMDPalette.Bind("창 확대/축소 토글")                                     ,"Pane:Zoom.Toggle"]
CMD["wwin"]              := [_CMDPalette.Bind("창을 새 창으로 이동")                              ,"Pane:Move.toNewWindow"]
CMD["wfull"]             := ["{F11}"                                                            ,"View:FullScreen.Toggle"]
CMD["wscheme"]           := [_CMDPalette.Bind("색 구성표 선택...")                              ,"View:ColorScheme.Select"]




;;;;;;;; string, edit, symbols
CMD["selectall"]        := ["^+a"                                                                     ,"Edit:Select.All"]
CMD["scopy"]             := [_CMDPalette.Bind("텍스트를 한 줄로 복사")                          ,"Edit:Copy.as.SingleLine"]
CMD["sclear"]            := ["^+k"                                                                   ,"Edit:Buffer.Clear"]
CMD["sexport"]           := [_CMDPalette.Bind("텍스트 내보내기")                              ,"Edit:Buffer.Export.toFile"]
CMD["sfind"]             := ["^+f"                                                                ,"Symbol:Find.inBuffer"]



;;;;;;;; scroll & move
CMD["mtop"]              := ["^{home}"                                                                     ,"Scroll:Top"]
CMD["mbottom"]           := ["^+{end}"                                                                  ,"Scroll:Bottom"]
CMD["mpage-"]            := ["^+{pgup}"                                                                ,"Scroll:Page.Up"]
CMD["mpage+"]            := ["^+{pgdn}"                                                              ,"Scroll:Page.Down"]


;;;;;;;; tool (x = external)
CMD["xdir"]              := [_CMDPalette.Bind("현재 작업 디렉터리 열기")            ,"Tool:Explorer.CWD(shell integration)"]
CMD["xexplor"]           := [_CMDRun.Bind("explorer.exe .")                                  ,"Tool:Explorer.Launch.Here"]
CMD["xcode"]             := [_CMDRun.Bind("code .")                                              ,"Tool:VScode.Open.Here"]



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; shortcut keymap definition
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

HotIfWinActive(CMD["win"])
;;;;;;;; tab
Hotkey("$^PgUp",           (*) => SendInput("^+{tab}"))           ;;previous tab
Hotkey("$^PgDn",           (*) => SendInput("^{tab}"))            ;;next tab
Hotkey("$^w",              (*) => SendInput(CMD["wc"][1]))        ;;close current tab (closes focused pane when split)
Hotkey("$^+t",             (*) => CMD["trecent"][1]())            ;;restore last closed tab or window
Hotkey("$^Home",           (*) => SendInput(CMD["mtop"][1]))      ;;scroll to top
Hotkey("$^End",            (*) => SendInput(CMD["mbottom"][1]))   ;;scroll to bottom
Hotkey("$PgUp",            (*) => SendInput(CMD["mpage-"][1]))    ;;scroll one page up
Hotkey("$PgDn",            (*) => SendInput(CMD["mpage+"][1]))    ;;scroll one page down

;;;;;;;;
HotIfWinActive()
