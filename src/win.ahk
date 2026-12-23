#Requires AutoHotkey v2.0
#Include common.ahk

A_HotkeyInterval := 0

; Windows 操作系统上的设置

; 将 Caps 按键映射到 Shift
CapsLock::Shift

; 使用 Alt + Q 退出当前窗口
!q::
{
    ToolTip("又差点关闭窗口")
    Sleep(1000)
    ToolTip()
    ; WinClose('A')
}

; Shift + 鼠标移动实现横向滚动
#HotIf WinActive("ahk_exe EXCEL.EXE")
~Shift & WheelUp:: Send("{Left}")  ; 按住 Shift 并向上滚动滚轮时向左滚动
~Shift & WheelDown:: Send("{Right}") ; 按住 Shift 并向下滚动滚轮时向右滚动
#HotIf

;任务栏音量
#HotIf MouseIsOver("ahk_class Shell_TrayWnd")
WheelUp:: Send "{Volume_Up 5}"
WheelDown:: Send "{Volume_Down 5}"
#HotIf

; 中键左右拖动切换虚拟桌面，单击打开任务视图，任务栏上单击静音
MButton::
{
    CoordMode("Mouse", "Screen")
    MouseGetPos(&startX, &startY)
    onTaskbar := MouseIsOver("ahk_class Shell_TrayWnd")
    dragged := false
    loop {
        released := KeyWait("MButton", "T0.01")
        MouseGetPos(&x, &y)
        dx := x - startX
        dy := y - startY
        if (Abs(dx) > 8 || Abs(dy) > 8)
            dragged := true
        if (Abs(dx) >= 80 && Abs(dx) > Abs(dy)) {
            SwitchDesktop(dx < 0)
            return
        }
        if released {
            if !dragged
                Send(onTaskbar ? "{Volume_Mute}" : "#{Tab}")
            return
        }
    }
}

SwitchDesktop(toRight) {
    key := "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VirtualDesktops"
    ids := RegRead(key, "VirtualDesktopIDs", "")
    current := RegRead(key, "CurrentVirtualDesktop", "")
    ; RegRead 将每个桌面的 16 字节 GUID 返回为 32 个十六进制字符
    if (StrLen(current) = 32 && StrLen(ids) >= 32 && Mod(StrLen(ids), 32) = 0
        && current = SubStr(ids, toRight ? -32 : 1, 32)) {
        ShowDesktopEdge(toRight)
        return
    }
    Send(toRight ? "^#{Right}" : "^#{Left}")
}

ShowDesktopEdge(rightEdge) {
    static bar := Gui("+AlwaysOnTop -Caption +ToolWindow +E0x20 -DPIScale")
    static hideBar := ObjBindMethod(bar, "Hide")
    bar.BackColor := "FFAA33"
    MouseGetPos(&x, &y)
    loop MonitorGetCount() {
        MonitorGet(A_Index, &left, &top, &right, &bottom)
        if (x >= left && x < right && y >= top && y < bottom) {
            edgeX := rightEdge ? right - 6 : left
            edgeY := (top + bottom) // 2 - 80
            bar.Show("NoActivate x" edgeX " y" edgeY " w6 h160")
            SetTimer(hideBar, -350)
            return
        }
    }
}

; LWin + Alt 切换桌面预览 有BUG！
; LWin & Alt::
; {
;     SendInput "{LWin down},{vkBC}" ; Win + , (逗号的虚拟键码是 vkBC)

;     KeyWait("Alt", "L")
;     KeyWait("LWin", "L")

;     SendInput "{Alt up}"
;     SendInput "{LWin up}" ; 释放 Win 键
; }

; 适应 Mac 的键盘布局
; LAlt::Ctrl
; LWin::Alt

; datetime input
:*:]d::
{
    CurrentDateTime := FormatTime("", "yyyy-MM-dd")
    SendInput(CurrentDateTime)
}

:*:]t::
{
    CurrentDateTime := FormatTime("", "yyyy-MM-dd HH:mm:ss")
    SendInput(CurrentDateTime)
}

; quote input
![::
{
    SendInput("「」{Left}")
}

^![::
{
    SendInput("『』{Left}")
}

; POT 划词翻译
#q::+!q

; Terminal
terminal := "ahk_exe WindowsTerminal.exe"
#T:: {
    if (!Trigger(terminal)) {
        WinActivate(terminal)
    }
}

; RWIN for task manager
RWin::
{
    Run("Taskmgr.exe")
}

; ScrollLock toggle active window always on top
ScrollLock::
{
    ToggleAlwaysOnTop()
}

ToggleAlwaysOnTop() {
    activeHwnd := WinExist("A")
    if !activeHwnd {
        return
    }

    isTopMost := (WinGetExStyle("ahk_id " activeHwnd) & 0x8) != 0
    WinSetAlwaysOnTop(!isTopMost, "ahk_id " activeHwnd)

    if isTopMost {
        ToolTip("窗口取消置顶")
    } else {
        ToolTip("窗口已置顶")
    }
    SetTimer(ClearToggleTip, -800)
}

ClearToggleTip() {
    ToolTip()
}
