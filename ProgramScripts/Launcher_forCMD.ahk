CMD := Map()
CMD["name"] := "Windows Terminal v1.22"
CMD["win"]  := "ahk_exe WindowsTerminal\.exe"
CMD["file"] := "CMD"

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; unique action list
;;;; run Windows Terminal action by its command palette name (Ctrl+Shift+P)
;;;; Name must be the display language of Windows Terminal (Korean UI)
_CMDPalette(Name) {
    _OSPopupAction("^+p", 300, "{text}" Name, true)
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
CMD["pset"]              := ["^,"                                                                    ,"Program:Settings"]
CMD["pdir"]              := [_CMDPalette.Bind("설정 파일 디렉터리 열기")                           ,"Program:Settings.Directory"]
CMD["pc"]                := ["^+p"                                                             ,"Program:Command.Palette"]


;;;;;;;; new tab / window (profile number = order of new tab dropdown)
CMD["n"]                 := ["^+t"                                                            ,"New:Tab.DefaultProfile"]
CMD["nw"]                := ["^+n"                                                                       ,"New:Window"]
CMD["nlist"]             := ["^+{space}"                                                       ,"New:Tab.Dropdown.List"]
CMD["ndup"]              := ["^+d"                                                                ,"New:Tab.Duplicate"]
CMD["nada"]              := ["^+1"                                                                      ,"New:Tab.ADA"]
CMD["nvada"]             := ["^+2"                                                                      ,"New:Tab.VADA"]
CMD["nps"]               := ["^+4"                                                       ,"New:Tab.Profile4(PowerShell)"]
CMD["ncmd"]              := ["^+5"                                                   ,"New:Tab.Profile5(Command Prompt)"]
CMD["nubuntu"]           := ["^+6"                                                           ,"New:Tab.Profile6(Ubuntu)"]


;;;;;;;; tab
CMD["tn"]                := ["^{tab}"                                                                         ,"Tab:Next"]
CMD["tp"]                := ["^+{tab}"                                                                    ,"Tab:Previous"]
CMD["t1"]                := ["^!1"                                                                           ,"Tab:Goto.1"]
CMD["t2"]                := ["^!2"                                                                           ,"Tab:Goto.2"]
CMD["t3"]                := ["^!3"                                                                           ,"Tab:Goto.3"]
CMD["t4"]                := ["^!4"                                                                           ,"Tab:Goto.4"]
CMD["t5"]                := ["^!5"                                                                           ,"Tab:Goto.5"]
CMD["tlast"]             := ["^!9"                                                                        ,"Tab:Goto.Last"]
CMD["tsearch"]           := [_CMDPalette.Bind("탭 검색")                                               ,"Tab:Search.List"]
CMD["tc"]                := [_CMDPalette.Bind("탭 닫기")                                                     ,"Tab:Close"]
CMD["tco"]               := [_CMDPalette.Bind("다른 모든 탭 닫기")                                  ,"Tab:Close.AllOthers"]
CMD["tcr"]               := [_CMDPalette.Bind("현재 탭 이전 모든 탭 닫기")                    ,"Tab:Close.AllAfterCurrent"]
CMD["trestore"]          := [_CMDPalette.Bind("마지막 닫힌 창 또는 탭 복원")                   ,"Tab:Restore.LastClosed"]
CMD["trename"]           := [_CMDPalette.Bind("탭 이름 바꾸기")                                          ,"Tab:Rename"]
CMD["treset"]            := [_CMDPalette.Bind("탭 제목 재설정")                                     ,"Tab:Rename.Reset"]
CMD["tcolor"]            := [_CMDPalette.Bind("탭 색 설정...")                                         ,"Tab:Color.Set"]
CMD["tcolorr"]           := [_CMDPalette.Bind("탭 색 다시 설정")                                     ,"Tab:Color.Reset"]
CMD["tmove"]             := [_CMDPalette.Bind("탭을 새 창으로 이동")                             ,"Tab:Move.toNewWindow"]


;;;;;;;; pane (split), Alt+Arrow: move focus, Alt+Shift+Arrow: resize
CMD["wv"]                := ["!+="                                                    ,"Pane:Split.Vertical(Right)"]
CMD["wh"]                := ["!+-"                                                   ,"Pane:Split.Horizontal(Down)"]
CMD["wsplit"]            := [_CMDPalette.Bind("분할 창...")                                ,"Pane:Split.withProfile"]
CMD["wc"]                := ["^+w"                                                                       ,"Pane:Close"]
CMD["wco"]               := [_CMDPalette.Bind("다른 모든 창 닫기")                                 ,"Pane:Close.AllOthers"]
CMD["wzoom"]             := [_CMDPalette.Bind("창 확대/축소 토글")                                 ,"Pane:Zoom.Toggle"]
CMD["wswap"]             := [_CMDPalette.Bind("창 스왑")                                                 ,"Pane:Swap"]
CMD["wrotate"]           := [_CMDPalette.Bind("창 전환 방향 분할")                         ,"Pane:Split.Orientation.Toggle"]
CMD["wmove"]             := [_CMDPalette.Bind("창을 새 창으로 이동")                            ,"Pane:Move.toNewWindow"]
CMD["wro"]               := [_CMDPalette.Bind("토글 창 읽기 전용 모드")                         ,"Pane:ReadOnly.Toggle"]
CMD["wbroad"]            := [_CMDPalette.Bind("브로드캐스트 입력을 모든 창으로 토글")    ,"Pane:Broadcast.Input.toAll"]


;;;;;;;; view (window)
CMD["vfull"]             := ["{F11}"                                                        ,"View:FullScreen.Toggle"]
CMD["vfocus"]            := [_CMDPalette.Bind("포커스 모드 토글")                     ,"View:FocusMode(hide tabs).Toggle"]
CMD["vtop"]              := [_CMDPalette.Bind("항상 위 모드 전환")                             ,"View:AlwaysOnTop.Toggle"]
CMD["vrename"]           := [_CMDPalette.Bind("창 이름 바꾸기...")                                     ,"View:Window.Rename"]
CMD["vquake"]            := ["#``"                                                      ,"View:QuakeMode.Window.Toggle"]
CMD["vf+"]               := ["^="                                                                 ,"View:Font.Increase"]
CMD["vf-"]               := ["^-"                                                                 ,"View:Font.Decrease"]
CMD["vf0"]               := ["^0"                                                                    ,"View:Font.Reset"]
CMD["vscheme"]           := [_CMDPalette.Bind("색 구성표 선택...")                                 ,"View:ColorScheme.Select"]
CMD["vopacity"]          := [_CMDPalette.Bind("배경 불투명도 설정...")                         ,"View:Background.Opacity"]
CMD["vfx"]               := [_CMDPalette.Bind("터미널 시각 효과 설정/해제")                     ,"View:VisualEffects.Toggle"]
CMD["vsys"]              := ["!{space}"                                                           ,"View:System.Menu"]
CMD["vclose"]            := ["!{F4}"                                                                ,"View:Window.Close"]


;;;;;;;; edit (selection, buffer)
CMD["eall"]              := ["^+a"                                                                   ,"Edit:Select.All"]
CMD["emark"]             := ["^+m"                                                     ,"Edit:MarkMode(keyboard select)"]
;;CMD["eblock"]            := [_CMDPalette.Bind("블록 선택 영역 토글")                          ,"Edit:BlockSelection.Toggle"]
CMD["ecopy1"]            := [_CMDPalette.Bind("텍스트를 한 줄로 복사")                          ,"Edit:Copy.as.SingleLine"]
CMD["eclear"]            := ["^+k"                                                                ,"Edit:Buffer.Clear"]
CMD["eexport"]           := [_CMDPalette.Bind("텍스트 내보내기")                              ,"Edit:Buffer.Export.toFile"]


;;;;;;;; symbol search
CMD["sfind"]             := ["^+f"                                                                ,"Symbol:Find.inBuffer"]
CMD["sweb"]              := [_CMDPalette.Bind("웹에서 선택한 텍스트 검색")                     ,"Symbol:Selection.Search.inWEB"]


;;;;;;;; scroll & marks (marks/command need shell integration)
CMD["mtop"]              := ["^+{home}"                                                                ,"Scroll:Top"]
CMD["mbottom"]           := ["^+{end}"                                                              ,"Scroll:Bottom"]
CMD["mpage-"]            := ["^+{pgup}"                                                              ,"Scroll:Page.Up"]
CMD["mpage+"]            := ["^+{pgdn}"                                                            ,"Scroll:Page.Down"]
CMD["madd"]              := [_CMDPalette.Bind("스크롤 표시 추가")                                         ,"Mark:Add"]
CMD["mprev"]             := [_CMDPalette.Bind("이전 표시로 스크롤")                                   ,"Mark:Previous"]
CMD["mnext"]             := [_CMDPalette.Bind("다음 표시로 스크롤")                                       ,"Mark:Next"]
CMD["mclear"]            := [_CMDPalette.Bind("모든 표시 지우기")                                   ,"Mark:Clear.All"]
CMD["mcmdp"]             := [_CMDPalette.Bind("이전 명령 선택")                                 ,"Mark:Command.Previous"]
CMD["mcmdn"]             := [_CMDPalette.Bind("다음 명령 선택")                                     ,"Mark:Command.Next"]
CMD["moutp"]             := [_CMDPalette.Bind("이전 명령 출력 선택")                             ,"Mark:Output.Previous"]
CMD["moutn"]             := [_CMDPalette.Bind("다음 명령 출력 선택")                                 ,"Mark:Output.Next"]


;;;;;;;; tool (x = external)
CMD["xdir"]              := [_CMDPalette.Bind("현재 작업 디렉터리 열기")             ,"Tool:Explorer.CWD(shell integration)"]
CMD["xpwd"]              := [_CMDPalette.Bind("터미널의 현재 작업 디렉터리 표시")                  ,"Tool:CWD.Show"]
CMD["xex"]               := [_CMDRun.Bind("explorer.exe .")                                  ,"Tool:Explorer.Launch.Here"]
CMD["xcode"]             := [_CMDRun.Bind("code .")                                            ,"Tool:VScode.Open.Here"]
