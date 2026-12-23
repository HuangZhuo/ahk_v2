#Requires AutoHotkey v2.0
#SingleInstance Force

IS_WINDOWS := EnvGet("OS") = "Windows_NT"
OBSIDIAN_WIN_TITLE := IS_WINDOWS ? "ahk_exe Obsidian.exe" : "ahk_exe Obsidian"

#Include src/shared/git_alias.ahk
#Include src/shared/datetime.ahk
#Include src/shared/obsidian.ahk

; return 跳过 Windows 初始化，静态注册的热键另由 #HotIf 限制。
if !IS_WINDOWS
    return

#HotIf IS_WINDOWS
#Include src/windows/common.ahk
#Include src/windows/hotkeys.ahk
#Include src/windows/obsidian.ahk
#Include src/windows/aero_peek.ahk
#HotIf
