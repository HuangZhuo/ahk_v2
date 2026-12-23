#Requires AutoHotkey v2.0

; 通过 #o 打开 Obsidian
#o:: {
    if (!Trigger(OBSIDIAN_WIN_TITLE)) {
        Run('obsidian://open?vault=docs')
        Sleep(1000)
        WinExist(OBSIDIAN_WIN_TITLE) && WinActivate(OBSIDIAN_WIN_TITLE)
    }
}
