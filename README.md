# ahk_v2

两个平台都从 `main.ahk` 启动。

- Windows 使用 [AutoHotkey v2](https://www.autohotkey.com/v2/)，启用共享热字符串和 Windows 功能。
- macOS 使用 [Keysharp](https://github.com/keysharp-org/Keysharp)，仅启用共享热字符串。
- `work_wm.ahk` 是按需单独运行的 Windows 工作配置。

## 添加功能

- 新模块统一在 `main.ahk` 引入。共享热字符串放在 `src/shared/`，Windows 功能放在 `src/windows/`。
- 两端都会解析所有 `#Include` 文件。Windows 模块自定义 `#HotIf` 时要保留 `IS_WINDOWS` 条件，结束后恢复 `#HotIf IS_WINDOWS`。
- Obsidian 的 Callout 模板在 `src/shared/obsidian.ahk`，Windows 唤起快捷键在 `src/windows/obsidian.ahk`。
