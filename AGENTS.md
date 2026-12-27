# ui-design 维护说明

本仓库分发 Codex 的 UI 设计与验收 Skill。使用与安装见 [README.md](README.md)。自动触发规则示例见 [AGENTS.example.md](AGENTS.example.md)，安装程序不会将本文件或示例写入使用者项目。

## 维护边界

- `ui-design/` 是唯一的 Skill 源目录。入口引用的材料应使用目录内的相对路径，内容与特定账号、组织、仓库和机器解耦。
- `install.ps1` 面向 Windows PowerShell 5.1 和 PowerShell 7。`install.sh` 面向 macOS 和 Linux 的 POSIX shell。增减文件时同步两个安装器的清单。
- 验证安装时使用临时用户目录，覆盖首次安装、重复安装、不同内容、缺少源文件和链接冲突。检查结果应保留已有配置。不要在真实用户目录执行安装测试。
- 发布前检查 Markdown 的相对链接和两个脚本，使用 Codex 的 `quick_validate.py` 校验 `ui-design/`。临时产物放在 `.tmp/`。
