# ui-design

让 Codex 在动手前先读懂项目的 UI 规范，改完后实际渲染并检查截图。适用于网页、桌面软件、移动应用和设备屏幕。

- **已有项目**沿用 `DESIGN.md`、主题变量和公共组件，保留现有的设计决策。
- **首次开发 UI** 时，只有在已获授权且缺少适用规范的情况下，才在项目根目录创建 `DESIGN.md`。
- **只读审查**可以显式使用此 Skill。它会列出问题、影响和建议，保留项目文件原样。

## 一键安装

已安装 [Codex](https://learn.chatgpt.com/docs/build-skills) 和 Git 时，复制对应命令运行即可。命令会下载本仓库 `main` 分支的当前版本，在临时目录运行安装脚本。建议先阅读脚本，或使用下方的离线安装方法。

### Windows

在 PowerShell 中运行。支持 Windows PowerShell 5.1 和 PowerShell 7，命令通过系统自带的 Windows PowerShell 执行脚本。`RemoteSigned` 仅用于本次子进程，组织策略仍然生效。

```powershell
$src = Join-Path $env:TEMP ("ui-design-" + [guid]::NewGuid()); git clone --depth 1 https://github.com/Che-Eridanus/ui-design.git "$src"; if ($LASTEXITCODE -eq 0) { powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "$src\install.ps1" }
```

### macOS 和 Linux

在终端中运行。

```sh
src=$(mktemp -d) && git clone --depth 1 https://github.com/Che-Eridanus/ui-design.git "$src" && sh "$src/install.sh"
```

### 离线安装

[下载 ZIP](https://github.com/Che-Eridanus/ui-design/archive/refs/heads/main.zip)，完整解压，在含有 `README.md` 的目录中执行对应命令。安装脚本自身不需要联网或安装软件包。

| 平台 | 本地命令 | 脚本 |
| --- | --- | --- |
| Windows | `powershell.exe -NoProfile -File .\install.ps1` | [install.ps1](install.ps1) |
| macOS、Linux | `sh ./install.sh` | [install.sh](install.sh) |

如组织策略禁止运行脚本，可在检查内容后手动复制 [ui-design](ui-design/) 文件夹到下方安装位置，保留已有同名目录。

## 安装位置与验证

安装器只复制 Skill 的 5 个文件。它不会改动全局或项目的 `AGENTS.md`，也不会在安装时创建 `DESIGN.md`。

| 平台 | 安装后的入口 |
| --- | --- |
| Windows | `%USERPROFILE%\.agents\skills\ui-design\SKILL.md` |
| macOS、Linux | `~/.agents/skills/ui-design/SKILL.md` |

打开 Codex，在新会话中输入 `$` 并查找 `ui-design`（UI 设计与验收）。未出现时重启 Codex，检查是否多套了一层文件夹。可以先用下面的请求验证只读行为。

```text
$ui-design 只读审查当前项目的设置页，给出三项最值得改的地方。不要修改文件或生成 DESIGN.md。
```

## 按需自动触发

Codex 可以自动选择 Skill。要明确约定何时使用，可将 [AGENTS.example.md](AGENTS.example.md) 的相关段落合并到 [Codex 指令文件](https://learn.chatgpt.com/docs/agent-configuration/) 中，保留原有规则。

- 所有项目使用时，合并到 `~/.codex/AGENTS.md`。自定义了 `CODEX_HOME` 时使用对应目录。
- 仅一个项目使用时，合并到该项目根目录的 `AGENTS.md`。
- 仅在团队仓库内分发时，也可以将 `ui-design/` 放在仓库的 `.agents/skills/` 下，避免同时安装两份同名 Skill。

合并后开启新会话。实际修改界面时按规则触发，普通讨论、纯逻辑改动和只读审查默认跳过。需要指定使用时，直接在请求中写 `$ui-design`。

## 使用示例

**新建界面**

```text
$ui-design 为这个应用新增设备列表页。复用现有主题，支持窄屏、空数据和读取失败。完成后渲染并检查截图。
```

**改进现有界面**

```text
$ui-design 解决窗口变窄后工具栏文字被截断的问题，保持交互逻辑不变。用相同窗口尺寸对比修改前后的截图。
```

Skill 提供 [规范建立方法](ui-design/references/first-use.md)、[设计体系选择建议](ui-design/references/systems.md) 和 [视觉验收清单](ui-design/references/visual-checks.md)。实际预览需要项目可用的运行环境、模拟器或设备。无法渲染时，应说明未验证范围。

## 重复安装、更新与移除

内容完全一致时重复安装会提示已安装。目标内容不同、存在额外文件、发现旧位置 `~/.codex/skills/ui-design` 或存在不受支持的链接时，脚本会停止，保留已有内容。

更新前请先比较本地修改，把旧的 `ui-design` 目录备份到 Codex 扫描范围之外，再运行安装命令。移除时将该目录移出扫描范围，并移除自行添加的触发规则。项目的 `DESIGN.md` 可以保留。

## 许可证

[MIT](LICENSE) · Che-Eridanus
