# ui-design

让 Codex 在动手前先读懂项目的 UI 规范，改完后实际渲染并检查截图。适用于网页、桌面软件、移动应用和设备屏幕。

- **已有项目**沿用 `DESIGN.md`、主题变量和公共组件，保留现有的设计决策。
- **首次开发 UI** 时，只有在已获授权且缺少适用规范的情况下，才在项目根目录创建 `DESIGN.md`。
- **关键数据**先从完整画面看任务和操作，再逐字读一条代表记录。卡片上原有的身份、状态、时间和数量也会核对来源与格式，避免把默认值当成实读结果。
- **动态文案与可读性**会核对数量变化和不同入口下的最终句子。检查双语布局时，从顶部摘要看到侧栏底部，区分完整文本、实际可见部分和允许省略的内容。
- **只读审查**可以显式使用此 Skill。它会列出问题、影响和建议，保留项目文件原样。只做设计时可按要求交付效果图或对比稿。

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

安装器只复制 Skill 的 13 个文件，包括入口、界面元数据和 11 份按需读取的指南。它不会改动全局或项目的 `AGENTS.md`，也不会在安装时创建 `DESIGN.md`。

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

**核对列表和详情中的数据**

```text
$ui-design 只读审查库存列表。选同一件商品，从首次加载、进入详情到返回后刷新，核对编号、数量、状态和更新时间。用未盘点和盘点为零的样例对照，指出哪些结论还缺依据。
```

**审查多语言与返回操作**

```text
$ui-design 只读审查列表、详情和编辑页。用同一条记录对照单语和双语，检查标识格式、刷新反馈、带草稿返回和列表重排。切换 0、1 和多条结果，读完整句子。按影响给出证据和复验方法，单列会改变行为的建议。
```

**只有一张截图**

```text
$ui-design 只读检查这张文件管理器截图。逐区读出数量摘要和固定栏状态，指出哪句有语法问题、哪些关键信息看不全。分开说明截图能确认什么、哪些操作还要实际验证。
```

**修复双语侧栏**

```text
$ui-design 修复双语侧栏的状态截断，保留原始文件名和现有操作。分别验证文字放大和显示缩放，检查最后一行与相邻按钮。用现有测试核对文案和布局，再看同条件的前后截图。
```

**先看效果图**

```text
$ui-design 先精修总览和表单，把当前界面与效果图并排展示，保留相同的数据、窗口和主题。只做设计，暂时不改项目文件。
```

**实施并复验**

```text
$ui-design 按选定的效果图实现，保持原有功能。对照目标稿检查完整窗口，测试弹层打开时切换主题、编辑后取消和长文本。列出已验证与未验证的状态。
```

**修复错误的状态提示**

```text
$ui-design 修复读数尚未返回时提前显示零的问题。保持请求和刷新逻辑，用已有组件测试复现，确认实读为零仍显示零。对照修复前后画面，说明读数依据和未测范围。
```

**分批补验**

```text
$ui-design 沿用上次审查编号，核实当前运行版本后补验未完成项和重打包后受影响的页面。标明哪些截图能直接对比，哪些只适用于旧版。结束时恢复原来的界面偏好。
```

## 按任务查阅

小改动可直接实施。全应用改版优先确认页面与状态，选代表页确定方向，再对照实际渲染。已有规范遇到冲突时先报告差异，获得授权后再合并。

| 关注点 | 指南 |
| --- | --- |
| 项目约定 | [建立与维护规范](ui-design/references/first-use.md) · [选择设计体系](ui-design/references/systems.md) |
| 视觉精修 | [字体、层次、双语布局与省略](ui-design/references/visual-quality.md) · [从效果图到实现](ui-design/references/design-to-code.md) |
| 内容与操作 | [字段来源、反例、数量语法与多语言](ui-design/references/content-integrity.md) · [草稿保护与返回定位](ui-design/references/session-continuity.md) |
| 适配与实测 | [交互和中断恢复](ui-design/references/interaction-checks.md) · [各平台与共享组件](ui-design/references/platform-guides.md) |
| 回归验收 | [页面与状态覆盖](ui-design/references/coverage.md) · [视觉回归和证据等级](ui-design/references/visual-checks.md) · [审查、补验与交付](ui-design/references/review-delivery.md) |

验收按页面或流程标注实际依据，从 L1 源码检查、L2 组件渲染、L3 整体模拟、L4 目标平台运行到 L5 真实业务流程。关键字段分别说明画面显示了什么、哪些数据支持这个判断。只有截图时，数据真实性可能仍待核实。预览需要可用的运行环境，连接设备或操作真实业务仍需相应授权。

## 重复安装、更新与移除

内容完全一致时重复安装会提示已安装。目标内容不同、存在额外文件、发现旧位置 `~/.codex/skills/ui-design` 或存在不受支持的链接时，脚本会停止，保留已有内容。

从旧版（含 5 文件版和 10 文件版）更新前，请先比较本地修改，把旧的 `ui-design` 目录移到 Codex 扫描范围之外作为备份，再运行安装命令。检查新版入口和 11 份指南后，按需合并自己的修改。移除时将该目录移出扫描范围，并移除自行添加的触发规则。项目的 `DESIGN.md` 可以保留。

## 许可证

[MIT](LICENSE) · Che-Eridanus
