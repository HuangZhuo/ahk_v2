#Requires AutoHotkey v2.0

SwitchDesktop(toRight) {
    static clearTip := () => ToolTip(, , , 2)
    key := "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VirtualDesktops"
    ids := RegRead(key, "VirtualDesktopIDs", "")
    current := RegRead(key, "CurrentVirtualDesktop", "")
    ; RegRead 将每个桌面的 GUID 返回为 32 个十六进制字符
    if (StrLen(current) = 32 && StrLen(ids) >= 32 && Mod(StrLen(ids), 32) = 0
        && current = SubStr(ids, toRight ? -32 : 1, 32)) {
        ToolTip(toRight ? "已是最后一个桌面" : "已是第一个桌面", , , 2)
        SetTimer(clearTip, -800)
        return
    }
    clearTip()
    Send(toRight ? "^#{Right}" : "^#{Left}")
}
