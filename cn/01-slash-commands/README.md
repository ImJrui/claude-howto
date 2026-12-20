<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# 斜杠命令

## 概述

斜杠命令是在交互式会话中控制 Claude 行为的快捷方式，分为以下几类：

- **内置命令**：由 Claude Code 提供（`/help`、`/clear`、`/model`）
- **技能**：用户以 `SKILL.md` 文件形式创建的命令（`/optimize`、`/pr`）
- **插件命令**：来自已安装插件的命令（`/frontend-design:frontend-design`）
- **MCP 提示词**：来自 MCP 服务器的命令（`/mcp__github__list_prs`）

> **注意**：自定义斜杠命令已并入技能。`.claude/commands/` 中的文件仍可使用，现在推荐用技能（`.claude/skills/`）来实现。两种方式都会创建 `/command-name` 快捷命令。完整说明请参阅 [技能指南](../03-skills/)。

## 内置命令参考

内置命令为常用操作提供了快捷方式。Claude Code 提供 **60 多条内置命令**和**约 20 个随附技能**（部分需开启相应功能）。在 Claude Code 中输入 `/` 可查看完整列表，也可以输入 `/` 后再键入字母来筛选。

> **注意**：从 v2.1.236 起，如果斜杠命令拼写有误或在当前会话中不可用，按 Enter 会报错。系统不再悄悄运行模糊匹配度最高的命令。能唯一匹配命令的前缀和已定义的别名仍可照常使用。

| 命令 | 用途 |
|---------|---------|
| `/access` | 以只读列表查看你的 claude.ai 账户已加入的验证计划（例如 Cyber Verification Program）。需要订阅 Claude |
| `/add-dir <path>` | 添加工作目录 |
| `/advisor [model\|off]` | 配置顾问。默认打开交互式对话框。在桌面应用、Remote Control 和无头会话（`-p` / Agent SDK）中，请使用文本形式，直接输入 `/advisor`、`/advisor <model>` 或 `/advisor off`（v2.1.260+） |
| `/agents` | 此命令已停用。交互式向导已于 v2.1.198 移除。从 v2.1.281 起，`/agents` 不再出现在 `/` 菜单或 `/help` 中，输入它只会看到有关向导去向的说明。请让 Claude 创建或管理子代理，或直接编辑 `.claude/agents/` 中的文件 |
| `/artifacts` | 列出你拥有或他人与你共享的 Artifacts，可将其中一项附加到会话、在浏览器中打开或复制其链接（v2.1.208+）。按 `d` 删除时需要确认，按 1 或 Enter 保留，按 2 删除，按 Esc 取消（v2.1.305） |
| `/auto-mode-setup` | 根据项目和最近的会话起草 `autoMode.environment` 条目，审阅后保存到用户设置。Pro/Max/Ultra/Team 需要 v2.1.228+（原生 Windows 需要 v2.1.233+），Enterprise 或 Console API 密钥需要 v2.1.283+。从 v2.1.304 起也支持 Bedrock、Vertex、Foundry、Claude 应用网关和关闭遥测的会话 |
| `/branch [name]` | 从当前位置复制对话并切换到副本。原对话仍保留，可用 `/resume` 返回 |
| `/fork [prompt]` | 将当前对话复制到新的**后台会话**，你可以留在这里继续工作。两个会话从此相互独立，副本在 `claude agents` 中单独占一行（v2.1.212+）。除非副本就地编辑，否则 Claude Code 会要求它在更改代码前先创建自己的工作树（这条隔离指令需要 v2.1.221+） |
| `/subtask <task>` | 派生一个**子代理**，让它继承完整对话并处理指定任务，同时你可以继续工作。任务完成后，结果会返回当前对话（v2.1.212+） |
| `/btw [question]` | Claude 处理主任务时，临时插问一个问题，内容不会进入主对话的上下文。单独输入 `/btw` 会重新打开上次的临时提问（v2.1.212+） |
| `/cd <path>` | 将会话移到新的工作目录，同时保留提示词缓存（v2.1.169 新增） |
| `/chrome` | 配置 Chrome 浏览器集成 |
| `/clear` | 清空对话（别名为 `/reset`、`/new`） |
| `/color [color\|default]` | 设置提示栏颜色。不带参数运行 `/color` 会为会话随机选色（v2.1.128+）。传入颜色名称或十六进制色值即可指定颜色 |
| `/compact [instructions]` | 压缩对话，可指定需要重点保留的内容。如果压缩失败，界面会显示错误提示（v2.1.216） |
| `/config` | 打开设置（别名为 `/settings`） |
| `/context` | 用彩色网格显示上下文用量。超出上下文窗口限制时会明确警告（v2.1.216）。从 v2.1.319 起，Claude 仅读取表格，跳过网格。终端中的表格也会精简显示，每个列表只保留占用最大的 10 行。按需加载的 MCP 工具在调用前按服务器合并显示，每台服务器占一行。 |
| `/copy [N]` | 将助手的回复复制到剪贴板。按 `w` 可写入文件 |
| `/cost` | `/usage` 的快捷别名，打开费用选项卡（v2.1.118+） |
| `/desktop` | 在桌面应用中继续（别名为 `/app`） |
| `/diff` | 交互式查看尚未提交的改动。全屏模式会在对话旁打开差异面板，列出改动文件及其增删行数。面板会一直显示，每次 Claude 编辑文件或运行 shell 命令时都会刷新。再次运行 `/diff` 或点击 `✕` 即可关闭（v2.1.260+）。经典模式会在输入提示符的位置打开查看器 |
| `/doctor` | 诊断安装状态。Claude 正在回复时也能打开。此命令是随附技能，Claude 会检查配置并提出修复建议，确认后才会执行（`claude doctor` 只进行只读诊断）。Pro、Max、Ultra、Team 和 Enterprise 套餐还会显示 `/usage` 建议的调整（v2.1.305，连接 Remote Control 时跳过）。`/doctor prompt-audit`（也可用 `/checkup prompt-audit`）会检查 CLAUDE.md 文件、技能、代理和命令中是否存在为旧模型编写的提示模式（v2.1.283） |
| `/effort [low\|medium\|high\|xhigh\|max\|auto\|ultracode [on\|off]]` | 用方向键调节滑块，设置推理强度。级别依次为 `low` → `medium` → `high` → `xhigh`（v2.1.111 新增）→ `max`。Opus 5.5（自 v2.1.280 起为默认模型）、Sonnet 5.5、Haiku 5.5 和 Fable 5.2 默认使用 `medium`。Fable 5.1、Fable 5、Opus 5、Sonnet 5 和 Opus 4.8 默认使用 `high`。Opus 4.7 默认使用 `xhigh`。`xhigh` 需要 Fable 5.2、Fable 5.1、Fable 5、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8 或 Opus 4.7。`max` 支持 Fable 5.2、Fable 5.1、Fable 5、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8/4.7/4.6 和 Sonnet 4.6。在 `/effort` 改为按模型单独设置之前保存的级别，不适用于 Opus 5.5 等新发布的模型（v2.1.280）。滑块还带有 **Ultracode** 开关（Tab 或 `/effort ultracode [on\|off]`）。此开关让 Claude 按会话当前的推理强度编排动态工作流，本身不代表推理强度级别。从 v2.1.284 起，开启后不再强制使用 `xhigh`，更改级别时也会保持开启。`/effort ultracode` 仅对当前会话生效，使用 `ultracode` 设置可以长期启用。如果在 Claude 工作时运行此命令，新级别从下一条消息起生效。若要在本轮内切换，可在 Claude 正在调用工具时将一条消息（如 `keep going`）加入队列 |
| `/exit` | 退出 REPL（别名为 `/quit`） |
| `/export [filename]` | 将当前对话导出到文件或剪贴板 |
| `/usage-credits` | 配置达到速率限制后的额外用量（v2.1.144 从 `/extra-usage` 更名，`/extra-usage` 仍可作为别名使用） |
| `/fast [on\|off]` | 切换快速模式。支持 Fable 5.2（v2.1.321+）、Opus 5.5（自 v2.1.280 起为快速模式的默认模型）、Opus 5 和 Opus 4.8。Opus 4.8 的快速模式于 2026 年 10 月 30 日弃用，计划在 2026 年 11 月 30 日移除。届时，对 Opus 4.8 的快速请求会返回错误，无法自动回退到标准速度。如需继续加速，请切换到 Opus 5.5（v2.1.316） |
| `/feedback` | 提交反馈。从 v2.1.141 起，可附上最近 24 小时或 7 天的会话，方便为跨会话的问题报告提供上下文。从 v2.1.178 起，提交 `/bug` 时必须填写描述。 |
| `/focus` | 切换专注视图（v2.1.110 新增，取代原先切换专注视图的 `Ctrl+O`） |
| `/goal <statement>` | 注册会话级完成条件。Claude 会持续工作，直到达到目标。用 `/goal clear` 可移除该条件。当前目标显示在状态栏中，浮层会实时显示已用时间、对话轮数和 token 用量（v2.1.139 新增）。 |
| `/help` | 显示帮助 |
| `/hooks` | 查看钩子配置 |
| `/ide` | 管理 IDE 集成。从 v2.1.318 起，在 IDE 的集成终端中启动 `claude` 时不会再安装或更新 IDE 扩展。请从编辑器的扩展视图中安装，或在外部终端中运行 `/ide`。安装前，`/ide` 会提示“No available IDEs detected”。 |
| `/init` | 初始化 `CLAUDE.md`。设置 `CLAUDE_CODE_NEW_INIT=1` 可进入交互式流程 |
| `/insights` | 生成会话分析报告 |
| `/install-github-app` | 设置 GitHub Actions 应用 |
| `/install-slack-app` | 安装 Slack 应用 |
| `/keybindings` | 打开按键绑定配置 |
| `/fewer-permission-prompts` | 分析近期对 Bash/MCP 工具的调用，在 `.claude/settings.json` 中添加按优先级排序的允许列表，减少权限确认提示（v2.1.111 新增） |
| `/login` | 切换 Anthropic 账户 |
| `/logout` | 退出 Anthropic 账户 |
| `/mcp` | 管理 MCP 服务器和 OAuth |
| `/memory` | 编辑 `CLAUDE.md`，开启或关闭自动记忆 |
| `/mobile` | 显示移动应用的二维码（别名为 `/ios`、`/android`） |
| `/model [model]` | 选择模型，用左右方向键调整推理强度。从 v2.1.153 起，所选模型会**保存为新会话的默认模型**（与 IDE 一致）。选中后按 `s` 则仅对当前会话生效。（按键绑定 `modelPicker:setAsDefault` 已更名为 `modelPicker:thisSessionOnly`，原来的 `d` 操作现在使用 `s`。）从 v2.1.219 起，选择器将合并后的 Opus 行显示为“Opus (1M context)”。从 v2.1.283 起，如果 Opus 已有 1M 上下文窗口，Opus 和 Default 两行将不再显示这个标签，窗口大小保持不变。从 v2.1.319 起，旧模型归在 **More models** 一行下。从 v2.1.321 起，该行移至最下方且不再编号，展开时其他选项的编号不变。从 v2.1.336 起，已下线的模型只会在仍被当前会话使用时显示。从 v2.1.339 起，Bedrock、Vertex 和 Foundry 上的列表也会显示 Haiku 5.5（两项均来自更新日志。根据模型配置文档，这些平台上的 `haiku` 别名仍指向 Haiku 4.5）。从 v2.1.345 起，Bedrock 和 Vertex 的列表中也会显示早于通过 `ANTHROPIC_DEFAULT_OPUS_MODEL` 等设置固定的版本（可用 `modelPicker` 自定义列表）。在 Bedrock、Vertex 和 Foundry 上，选择器也不会再停留在账户无权使用的模型上，或隐藏当前模型的其他版本（据更新日志）。 |
| `/output-style [name]` | 列出并切换输出样式（在 v2.1.269 中重新添加，之前在 v2.1.91 中被移除）。无需参数时，系统会列出所有样式，并标记当前使用的样式。该功能在无服务器和远程控制会话中也能使用；所选样式会被保存到 `.claude/settings.local.json` 中 |
| `/passes` | Claude Code 免费试用周 |
| `/permissions` | 查看/更新权限（别名：`/allowed-tools`） |
| `/plan [description]` | 进入规划模式 |
| `/plugin` | 管理插件 |
| `/proactive` | `/loop` 的别名（添加于 v2.1.105） |
| `/powerup` | 通过互动课程和动画演示来探索功能 |
| `/privacy-settings` | 隐私设置（仅限 Pro/Max/Ultra） |
| `/changelog` | 浏览并搜索每个版本（v2.1.345+）的发布说明。别名：`/release-notes`，这是该命令的旧名称 |
| `/recap` | 返回会话时显示会话回顾/总结（已更新至 v2.1.108） |
| `/reload-plugins` | 重新加载活动插件。由于 v2.1.221 中大多数安装都能立即生效，因此只有在安装说明中明确说明需要执行 `Run /reload-plugins to activate.` 操作时才需要这样做。对于从终端中安装的插件来说，[插件安装说明](https://code.claude.com/docs/en/plugins/install#install-from-your-shell) 表示需要开始一个新的会话，或者是在已经打开的会话中运行 `/reload-plugins`；而 v2.1.339 的更新日志中说明，现在打开的会话会自动加载新安装的插件。从 v2.1.260 开始，它可以在无头会话中使用，因此也出现在 Claude Code Desktop 和 SDK 命令列表中 |
| `/reload-skills` | 无需重启会话即可重新扫描技能目录（v2.1.152 新增）。从 v2.1.304 开始，该工具只会发送新的或已更改的技能信息；现在则会自动重新发送技能列表，因此压缩后无需使用 `/reload-skills` 了 |
| `/remote-control` | claude.ai（别名：`/rc`）的远程控制 |
| `/remote-env` | 配置默认远程环境 |
| `/rename [name]` | 重命名会话 |
| `/restart` | 重新启动 Claude Code，然后继续此会话以应用已安装的更新；在更新后，当页面底部出现提示时即可执行该操作。需要 Pro、Max 或 Ultra 计划套餐，且必须在 macOS 或 Linux 上进行原生安装（不可通过 WSL）；版本要求为 v2.1.288+（别名：`/update`） |
| `/resume [session]` | 恢复对话（别名：`/continue`） |
| `/review [low\|medium\|high\|xhigh\|max\|ultra] [--fix] [--comment] [pr#\|branch\|path]` | `/code-review` 的别名（v2.1.223）：用于查看当前的差异内容，或者你所指定的 PR 编号、分支或路径——例如 `/review 1234`。其处理方式和标记规则与之前相同。如果未指定级别，则使用你之前输入的 `low`–`max` 级别 |
| `/rewind` | 回退对话和/或代码（别名：`/checkpoint`, `/undo`） |
| `/sandbox` | 切换沙箱模式 |
| `/schedule [description]` | 创建、更新、列出或运行云计划任务（旧称：常规任务）。别名：`/routines` |
| `/scroll-speed` | 打开交互式对话框以调整全屏模式下的鼠标滚轮滚动速度：使用←/→键进行调整，`r` 键用于重置，Enter 键用于保存。保存结果存储在 `~/.claude/settings.json` 中（v2.1.139 新增）。 |
| `/security-review` | 分析分支中的安全漏洞 |
| `/skill-doctor` | 显示哪些已加载的技能未被使用，以及每个技能在场景中的消耗情况，这样你就可以决定要关闭哪些技能。该报告会在 `/plugin` 管理器的**统计**标签页中显示；在非交互式 `-p` 模式下，则以文本形式输出。通过远程控制功能，它会在 `Skill usage reports are not available on this connection.` 模式下响应——可以在承载该会话的机器上的终端中运行它（需要 v2.1.252 以上版本） |
| `/skills` | 列出可用的技能 |
| `/stats` | `/usage` 的输入快捷键别名——打开统计面板（每日使用量、会话次数、连续使用记录）（v2.1.118+） |
| `/stickers` | 检查 Claude Code 贴纸的库存情况 |
| `/status` | 显示版本、模型、账户信息，以及 `Session kind` 行中的 `background job · attached`、`background job · unattended` 或 `interactive` 值（该行在 v2.1.221 中新增）。在 Claude 正在处理时仍可打开 |
| `/statusline` | 配置状态栏 |
| `/tasks` | 列出/管理后台任务。从 v2.1.319 开始，“此会话中更早的”这一行会列出已完成的子代理任务，因此即使这些任务从列表中消失或你重新启动程序后，你仍然可以重新打开它们并查看其信息。从 v2.1.329 开始，该列表还包含此会话的计划任务、`/loop` 唤醒机制、目标以及此对话中的分支点，还有 `x` 在询问后停止的指令（更新日志中未列出这些指令）。 |
| `/team-onboarding` | 根据你过去 30 天的 Claude Code 课程、命令以及 MCP 使用情况，生成一份队友成长指南；在团队和企业版计划中，还会提供分享链接（适用于 v2.1.101） |
| `/teleport` | 在当前终端继续 Claude Code 网页会话。此命令会打开网页会话选择器（别名为 `/tp`）。需要订阅 claude.ai |
| `/terminal-setup` | 配置终端快捷键 |
| `/theme` | 打开主题选择器 / 管理自定义主题（v2.1.118）。通过 `~/.claude/themes/<name>.json` 中的 JSON 定义自定义主题 |
| `/tui [classic\|fullscreen]` | 设置终端 UI 渲染器（`fullscreen` 可实现无闪烁的渲染），然后重新启动；`classic`（v2.1.327+）或 `default` 选择经典渲染器；简单的 `/tui` 则显示当前使用的渲染器（自 v2.1.110 起支持） |
| `/ultrareview` | 全面的基于云的多代理代码审查功能（v2.1.111 新增）。现在推荐的调用方式是 `/code-review ultra`；`/ultrareview` 则仍作为别名使用。在 Pro、Max 和 Ultra 设备上可以免费使用 3 次，之后则需要支付使用积分 |
| `/upgrade` | 打开升级页面以选择更高计划级别 |
| `/usage` | 标准使用仪表板（v2.1.118）——包含计划使用限制、速率限制、成本以及每日会话统计信息。`/cost` 和 `/stats` 是输入快捷键别名，可打开特定标签页。该仪表板还会提示最大推理强度、工作流程、持续运行状态以及大型工具产生的结果（v2.1.299）；从 v2.1.305 开始，每个提示都是一条式的修复方案，按下 `f` 则应用 Claude Code 能够执行的解决方案 |
| `/voice` | 开启或关闭按住说话的语音听写功能 |
| `/workflows` | 查看正在运行和已完成的动态工作流运行（v2.1.154 新增）。参见 [动态工作流](../09-advanced-features/README.md#动态工作流) |

> **为什么 `/cd` 很重要：** 更改目录会导致缓存失效（使得下一次操作更慢且成本更高）；而 `/cd` 则能保持交换过程中的缓存状态。

### 随附技能

这些技能随 Claude Code 一起提供，调用方式与斜杠命令相同：

| Skill | 用途 |
|-------|---------|
| `/batch <instruction>` | 使用工作树来协调大规模的并行变化 |
| `/claude-api` | 加载项目语言的 Claude API 参考文档。子命令包括 `api-version`（将代码迁移到新版本 API，v2.1.307+）、`managed-agents-secure`（审核托管代理的设置，v2.1.304+）和 `latency-optimize`（找出 Claude API 代码中导致等待的情况，并尝试更快速的设置以优化评估结果，v2.1.319+） |
| `/dataviz` | 图表与仪表板设计指南，包含可运行的色彩方案验证器（v2.1.198） |
| `/debug [description]` | 启用调试日志 |
| `/design [description]` | 创建一个**设计画布**——即一个包含多个画板的视觉设计作品（包括 UI 界面模型、页面布局、落地页、海报等），该作品以视觉形式进行优化，而非通过代码来修改。当需要调整布局时，就使用这个设计画布，而不是手动编写 HTML 代码。需要 v2.1.265 以上版本，必须处于有工具可用的会话中，且账户需拥有设计模板；在 AWS 的 Bedrock、Vertex、Foundry 或 Claude 平台上无法使用。独立的 Claude 设计功能（claude.ai/design）将于 2026 年 12 月 14 日停止服务。`/design consent` 和 `/design revoke` 会决定 Claude 能否继续使用 Claude 设计功能；当 Claude 要求你运行 `/design consent` 时，就由你自己在提示框中输入相关内容。 |
| `/loop [interval] [prompt]` | 定期重复运行提示 |
| `/code-review [low\|medium\|high\|xhigh\|max\|ultra] [--fix] [--comment] [--max-findings n\|all\|default] [pr#\|branch\|path]` | 检查当前的差异内容——或者你提供的 PR 编号、分支或路径——是否存在错误。如果没有指定目标，[本地代码审查文档](https://code.claude.com/docs/en/code-review-local#choose-what-to-review) 会审查你的分支中的提交内容以及尚未提交的更改；changelog v2.1.329 则表明，在大多数模型中，它会对整个分支与默认分支进行对比审查。将 `--fix` 用于发布发现内容，`--comment` 用于将其作为 GitHub 产品评论发布，`ultra` 则用于进行深入的云系统审查；`ultra` 用于针对 `github.com` 产品评论目标进行操作，`--post` 则用于预先选择将发现内容发布到产品评论中。如果未指定推理强度，那么审查将使用你之前输入的那个级别（v2.1.223）。在 v2.1.147 中，`/simplify` 被吸收到了其中；而在 v2.1.154 中，`/simplify` 则作为独立的命令出现。传递 `--max-findings <n>\|all` 时，所报告的发现数量会超出或低于常规限制；这种选择可以重复使用，直到传递 `--max-findings default` 为止（v2.1.288）。在大多数模型中，它仅报告错误和 CLAUDE.md 违规情况，将每个发现标记为“重要”、“已存在”或“Nit”，并在每个总结末尾提出修复建议；运行 `/simplify` 可进一步进行再利用、简化和效率优化（版本 v2.1.328，更新日志）。本地评论是从你的 `origin` 遥控器默认分支中的 `REVIEW.md` 根节点开始的，这一情况在你最后一次获取时（v2.1.333+）已经存在。如果没有指定提交范围或目标，那么大多数包含已提交更改的子目录中的默认分支 `REVIEW.md` 文件也会被纳入评论范围中（v2.1.334+）。v2.1.337 解决了一些 `REVIEW.md` 规则被忽略的问题：超过 150,000 字节的内容，以及名称中包含括号的文件夹。有时，甚至会出现在大型仓库的每个文件夹中；v2.1.341 解决了在云端会话中 `/code-review` 无法遵循仓库中的 `REVIEW.md` 问题（更新日志）。v2.1.345 解决了在未下载分支或提交时，每次读取时都需要请求许可的问题；v2.1.346 则解决了在浅层克隆中查看分支时，显示该分支从未做出的更改的问题（更新日志）。 |
| `/eval-builder [question]` | 在你的代码库中的历史错误中测试 `/code-review`，根据结果调整 `REVIEW.md`，或者测试 Claude Approvals 自定义分类器。需要使用 Claude 订阅账号、Claude Code v2.1.346 及以上版本，以及功能标志获取功能（[eval-builder 文档](https://code.claude.com/docs/en/eval-builder)） |
| `/simplify` | 进行仅清理问题的审查（重复利用/简化/效率/高度方面），并应用相应的修复方案；不会去查找漏洞——相关工作用 `/code-review` 来处理。它只是 `/code-review --fix` 的简写形式（v2.1.152），在 v2.1.154 中改为仅清理功能的模式 |

### 已弃用的命令

| 命令 | 状态 |
|---------|--------|
| `/pr-comments` | 在 v2.1.91 中已移除——直接让 Claude 查看代码提交注释 |
| `/vim` | 在 v2.1.92 中已移除——使用 /config → 编辑模式 |

### 近期变化

- 在**v2.1.212**版本中，`/fork` 和 `/subtask` 的角色互换了。`/fork` 现在会将对话内容复制到一个新的独立后台会话中；它之前使用的“分身子代理”行为则转移到了新的 `/subtask` 命令上。历史说明：在 v2.1.77 到 v2.1.161 期间，`/fork` 是 `/branch` 的别名；从 v2.1.161 到 v2.1.211 开始，它开始成为一个独立的子代理（即现在 `/subtask` 所扮演的角色）。当“代理视图”被关闭时，`/subtask` 无法使用，而 `/fork` 则仍然保持其独立子代理的特性
- `/resume` （无参数）打开历史会话选择器，其中包括已从可见列表移除的会话。选中后以后台会话的形式继续（v2.1.212）
- 在后台运行的会话中，`/resume` 和 `claude --resume` 会打开该会话而不是拒绝，而 `claude --resume <id> "prompt"` 则将其提示作为下一个操作执行（v2.1.285）
- `/output-style` 已被弃用（v2.1.73 中已移除，v2.1.91 中彻底删除），但在 v2.1.269 中又重新被加入——在 v2.1.278 中它又成为可用的命令，且可以在无服务器和远程控制会话中使用。输出样式也可以通过 `/config`→输出样式或 `outputStyle` 设置来设置；内置输出样式包括默认、主动式、解释性、学习式以及简洁式（这些样式在 v2.1.237 中新增）
- `/review` 成为了 `/code-review` 的完整别名——相同的目标、推理强度以及标志（v2.1.223）。历史情况：在 v2.1.186 中，它开始使用 `/code-review medium` 引擎，但仅用于公开报告用途
- 增加了 `/effort` 命令；`max` 级别在 Opus 4.6+ 版本中可用（原本仅在 Opus 4.6 版本中可用）
- 新增 `/voice` 命令，支持按住说话进行语音听写
- 增加了 `/schedule` 命令，用于创建/管理计划任务
- 增加了 `/color` 命令，用于自定义提示栏
- /pr-comments 在 v2.1.91 中被移除了——直接让 Claude 查看代码审查吧
- /vim 在 v2.1.92 中被移除了——请使用 /config → 编辑模式
- 在 v2.1.222 中删除了 `/ultraplan`——改用规划模式
- /powerup 用于互动功能课程
- /sandbox 用于切换沙箱模式
- `/model` 选择器现在显示了人类可读的标签（例如“Sonnet 4.6”），而不是原始的模型编号
- `/resume` 支持 `/continue` 别名
- MCP 提示词可以作为 `/mcp__<server>__<prompt>` 命令使用（参阅 [将 MCP 提示词用作命令](#将-mcp-提示词用作命令)）
- `/team-onboarding` 用于自动生成队友成长指南（v2.1.101）
- 增加了 `/tui` 命令，用于实现无闪烁的全屏 TUI 显示（v2.1.110）
- 增加了 `/focus` 命令用于切换聚焦视图；`Ctrl+O` 现在仅用于切换详细记录（v2.1.110）
- `/recap` 命令被添加用于手动触发会话上下文回顾功能（v2.1.108）
- `/undo` 被作为 `/rewind` 的别名添加（v2.1.108）；它仍然是 `/rewind` 的别名，同时也是 `/checkpoint` 的别名
- `/proactive` 被作为 `/loop` 的别名添加（v2.1.105）
- `/effort` 增加了交互式箭头键滑块功能，同时新增了 `xhigh` 等级，该等级位于 `high` 和 `max` 之间；对于 Opus 4.7 版本计划（v2.1.111），默认推理强度值提升至 `xhigh`。在 Opus 4.8 版本中，默认值为 `high`（v2.1.154）；Opus 5 版本则默认为 `high`（v2.1.219）
- `/ultrareview` 新增用于全面的基于云的多代理代码审查功能（v2.1.111）
- `/fewer-permission-prompts` 用于分析 Bash/MCP 工具调用，并通过 `.claude/settings.json` 中的允许列表减少权限提示（v2.1.111 版）
- 在 Opus 4.7（v2.1.112）版本中，自动模式不再需要 `--enable-auto-mode` 标志来设定最大订阅者数量
- `/goal` 新增了——会话级别的完成条件，Claude 会在回合中努力达到该条件；实时叠加界面会显示已过去的时间、对话轮数以及 token 使用量（v2.1.139）
- `/scroll-speed` 已添加——调整 TUI 实时预览窗格的鼠标滚轮滚动速度；每个机器都保持此设置（v2.1.139）
- `/reload-skills` 已添加——无需重启会话即可重新扫描技能目录（v2.1.152）
- `/model` 现在会将所选模型设为新会话的默认设置；如需仅针对会话使用，请按 `s`（快捷键为 `modelPicker:setAsDefault`→`modelPicker:thisSessionOnly`）（版本 v2.1.153）
- `/workflows` 增加——查看正在运行和已完成的动态工作流运行（v2.1.154）
- `/simplify` 被作为一种纯粹的清理型审查命令被返回（重用/简化/效率/高度），与 `/code-review` 的漏洞排查功能（v2.1.154）分开
- `/status` 获得了 `Session kind` 行，用于区分未干预和干预的后台任务与交互式会话（v2.1.221）
- 插件在安全的情况下会立即被激活；而 `/reload-plugins` 则仅在安装说明要求时使用（版本 v2.1.221）
- `/ultraplan` 已移除——使用规划模式（v2.1.222）
- `/code-review` 和 `/review` 记住了你在省略时输入的最后推理强度（v2.1.223）
- `/code-review ultra` 成为云多代理审查的首选入口；`/ultrareview` 则保留为别名（v2.1.223）
- `/code-review`、`high`、`xhigh` 和 `max` 任务现在像其他级别一样，通过后台代理运行（v2.1.232）
- 提示用户创建自定义子代理的启动提示，以及 `/powerup` 之旅中的相关建议也已被移除（v2.1.232）
- 现在可以在 Claude 正在工作时打开 `/permissions`——规则变更适用于当前回合的其余部分（v2.1.234）
- 现在可以在 Claude 正在工作时使用 `/add-dir <path>`；`/add-dir`、`/autocompact`、`/theme`、`/help`、`/config` 和 `/advisor` 的对话会在全屏 TUI 界面中立即打开，而不需要等待 Claude 完成响应后才显示（`/bug` 在 v2.1.232 中已经可以立即打开，在 v2.1.234 中也是如此）
- `/schedule`、权限提示以及 `/loop` 的云服务提示中均显示为“云计划任务”而非“常规任务”或“云调度”；`/routines` 仍然可用（版本 v2.1.332）
- 当列表中有超过 25 种模型且名称与模型 ID 匹配时，`/model` 会显示一个搜索框；点击↓进入 `s` 模式，再按数字键（v2.1.334）
- `/desktop` 和 `claude --desktop` 可在 Windows Arm64 计算机上运行（版本 v2.1.334），也可在 Linux 桌面上运行（版本 v2.1.335）
- Tab 完成了 `/model`、`/effort`、`/mcp`、`/advisor`、`/tui` 和 `/color` 的设定；在这些菜单以及 `/plugin` 和 `/config` 菜单中，按 Enter 键即可输入所输入的内容，除非你点击了某行（v2.1.335）
- 没有服务器名称的 `/mcp enable` 和 `/mcp disable` 可以在终端中打开 MCP 界面；输入 `all` 可以更换所有服务器（v2.1.335）
- `/plugin install` 在终端会话中接受一个 Git 地址——可能是 GitHub、`owner/repo`、`https://` 这样的克隆 URL（没有用户名），或者 `git@` 这样的地址——然后无需确认步骤即可安装，因此请先阅读该插件的源代码（版本 v2.1.337）；通过输入 `/plugin install <plugin>@<marketplace>`，或者从命令建议列表中选择该插件，就可以在用户范围内无需确认步骤地安装它了（版本 v2.1.339）
- `/release-notes` 现在变成了 `/changelog`，它展示了自上次更新以来新增的内容，并且可以进行搜索；旧名称仍然有效（版本 v2.1.345）

### `/goal` — 会话级完成条件

> **v2.1.139 新功能**

使用 `/goal` 来记录当前会话的完成条件。Claude 会在各回合中努力达成该条件，而叠加面板则显示已用时间、对话轮数以及使用的 token 数量。通过 `/goal clear` 可以清除该面板。该工具还支持交互模式、`claude -p` 以及远程控制功能。

```
User: /goal Migrate the payments service from REST to gRPC and get the integration tests passing.
Claude: Goal registered. I'll work toward this until you clear it.
[Goal panel: ⏱ 0s · turns 0 · tokens 0]

User: start by listing the REST endpoints
Claude: [does the work, panel updates]
```

**检查停滞的后台任务（v2.1.234）：** 当某个任务处于活跃状态时，如果后台任务在 30 分钟以上没有进展，Claude 就会发送状态更新，而不是继续默默运行。可以通过 `CLAUDE_CODE_GOAL_CHECKIN_MINUTES` 环境变量来调整阈值（以分钟为单位），或者将阈值设置为 `0`，从而完全禁用状态更新功能。

### `/team-onboarding` — 团队新人上手指南

> **v2.1.101 新功能**

使用 `/team-onboarding` 功能，可以根据项目中的 Claude Code 使用情况来生成队友的入门指南。Claude 会分析过去 30 天内你的会话、命令以及 MCP 服务器的使用情况，然后生成一份入门指南，帮助新开发者快速上手并开始工作。对于“团队”和“企业”计划下的 claude.ai 订阅用户，还会提供分享链接，队友可以直接在 Claude Code 中打开。

这是一个内置命令——无需安装。

**用法：**

```bash
claude /team-onboarding
```

生成的指南借鉴了：

- 在你最近的会话中反复出现的流程
- 你最常运行的命令
- 你使用的 [MCP 服务器](../05-mcp/README.md)

**可用性：** 已按 Claude Code v2.1.101 于 2026 年 4 月 11 日发货。

## 自定义命令（现已并入技能）

自定义斜杠命令已**合并到技能中**。这两种方式都能生成可通过 `/command-name` 调用的命令：

| 方案 | 位置 | 状态 |
|----------|----------|--------|
| **技能 (推荐)** | `.claude/skills/<name>/SKILL.md` | 现行标准 |
| **旧版命令** | `.claude/commands/<name>.md` | 仍然能使用 |

如果某个“技能”和某个“命令”的名称相同，那么**“技能”优先**。例如，当 `.claude/commands/review.md` 和 `.claude/skills/review/SKILL.md` 都存在时，会使用“技能”版本。

### 迁移路径

你现有的 `.claude/commands/` 文件仍然可以正常使用，无需做任何修改。即将迁移到技能：

**之前（命令）：**
```
.claude/commands/optimize.md
```

**之后（技能）：**
```
.claude/skills/optimize/SKILL.md
```

### 为什么推荐使用技能？

技能提供了比旧版命令更多的功能：

- **目录结构**：打包脚本、模板和参考文件
- **自动调用**：当合适时，Claude 可以自动触发技能
- **调用控制**：决定用户、Claude 还是两者都能调用
- **子代理执行**：在孤立环境中使用 `context: fork` 运行技能
- **逐步披露**：仅在需要时加载额外的文件

### 以技能的形式创建自定义命令

创建一个包含 `SKILL.md` 文件的目录：

```bash
mkdir -p .claude/skills/my-command
```

**文件：** `.claude/skills/my-command/SKILL.md`

```yaml
---
name: my-command
description: What this command does and when to use it — 说明命令的作用和使用时机
---

# My Command — 我的命令

Instructions for Claude to follow when this command is invoked. — 调用此命令时 Claude 应遵循的指令。

1. First step — 第一步
2. Second step — 第二步
3. Third step — 第三步
```

### 文件头字段参考

| 字段 | 用途 | 默认值 |
|-------|---------|---------|
| `name` | 命令名称（变为 `/name`） | 目录名称 |
| `description` | 简要说明（帮助 Claude 知道何时使用它） | 第一条非空行 |
| `argument-hint` | 自动补全的预期参数 | 无 |
| `allowed-tools` | 未经许可，该命令可以使用这些工具 | 继承 |
| `model` | 具体使用的模型 | 继承 |
| `disable-model-invocation` | 如果 `true`，只有用户可以调用（不是 Claude） | `false` |
| `user-invocable` | 如果 `false`，从 `/` 菜单中隐藏 | `true` |
| `context` | 设置为 `fork` 以在独立子代理中运行 | 无 |
| `agent` | 使用 `context: fork` 时的代理类型 | `general-purpose` |
| `hooks` | 当技能运行时注册钩子（任何钩子事件；它们会在会话的剩余时间保持活跃） | 无 |

### 参数

命令可以接收参数：

**所有与 `$ARGUMENTS` 相关的争论：**

```yaml
---
name: fix-issue
description: Fix a GitHub issue by number — 按编号修复 GitHub issue
---

Fix issue #$ARGUMENTS following our coding standards — 按编码规范修复参数指定的问题
```

用法：`/fix-issue 123` → `$ARGUMENTS` 变为“123”

**关于 `$0`、`$1` 等个体的论点：**

```yaml
---
name: review-pr
description: Review a PR with priority — 按优先级审查 PR
---

Review PR #$0 with priority $1 — 按第二个参数指定的优先级审查第一个参数所指的 PR
```

使用方式：`/review-pr 456 high` → `$0`="456", `$1`="high"

`${CLAUDE_PROJECT_DIR}` 指向项目根目录的绝对路径（v2.1.196）。

### 用 shell 命令注入动态上下文

使用 `` !`command` `` 在提示词之前执行 bash 命令：

> **注释（v2.1.299）**：`UserPromptSubmit` 钩子在命令展开之前就执行了，因此，能够阻止提示词的钩子也会阻止这些 `!` 命令的执行。

```yaml
---
name: commit
description: Create a git commit with context — 根据上下文创建 Git 提交
allowed-tools: Bash(git *)
---

## Context — 上下文

- Current git status: !`git status` — 当前 Git 状态
- Current git diff: !`git diff HEAD` — 当前 Git 差异
- Current branch: !`git branch --show-current` — 当前分支
- Recent commits: !`git log --oneline -5` — 近期提交

## Your task — 你的任务

Based on the above changes, create a single git commit. — 根据上述更改创建一次 Git 提交。
```

### 文件引用

使用 `@` 包含文件内容：

```markdown
Review the implementation in @src/utils/helpers.js — 审查指定文件中的实现
Compare @src/old-version.js with @src/new-version.js — 比较新旧版本的文件
```

## 插件命令

插件可以提供自定义命令：

```
/plugin-name:command-name
```

或者在没有命名冲突时直接为 `/command-name`。

**示例：**
```bash
/frontend-design:frontend-design
/commit-commands:commit
```

## 将 MCP 提示词用作命令

MCP 服务器可以将提示词以斜杠命令的形式呈现：

```
/mcp__<server-name>__<prompt-name> [arguments]
```

**示例：**
```bash
/mcp__github__list_prs
/mcp__github__pr_review 456
/mcp__jira__create_issue "Bug title" high
```

### MCP 权限语法

在权限中控制 MCP 服务器的访问权限：

- `mcp__github` - 访问整个 GitHub MCP 服务器
- `mcp__github__*` - 对所有工具的自由访问权限
- `mcp__github__get_issue` - 特定工具访问

> **v2.1.299+：** 规则仅适用于它所指定的服务器——`mcp__github` 不再与名为 `github__x` 或 `github_` 的服务器匹配。对于标准化名称中包含 `__` 的服务器，则写为 `mcp__<whole normalized name>__*`（子代理 `tools:` 列表也适用此规则）。

## 命令架构

```mermaid
graph TD
    A["User Input: /command-name<br/>用户输入命令"] --> B{"Command Type?<br/>命令类型？"}
    B -->|"Built-in · 内置命令"| C["Execute Built-in<br/>执行内置命令"]
    B -->|"Skill · 技能"| D["Load SKILL.md<br/>加载技能文件"]
    B -->|"Plugin · 插件"| E["Load Plugin Command<br/>加载插件命令"]
    B -->|MCP| F["Execute MCP Prompt<br/>执行 MCP 提示词"]

    D --> G["Parse Frontmatter<br/>解析文件头元数据"]
    G --> H["Substitute Variables<br/>替换变量"]
    H --> I["Execute Shell Commands<br/>执行 Shell 命令"]
    I --> J["Send to Claude<br/>发送给 Claude"]
    J --> K["Return Results<br/>返回结果"]
```

## 命令生命周期

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude as Claude Code
    participant FS as File System<br/>文件系统
    participant CLI as Shell/Bash

    User->>Claude: Types /optimize<br/>输入 /optimize
    Claude->>FS: Searches .claude/skills/ and .claude/commands/<br/>搜索技能和命令目录
    FS-->>Claude: Returns optimize/SKILL.md<br/>返回 optimize/SKILL.md
    Claude->>Claude: Parses frontmatter<br/>解析文件头元数据
    Claude->>CLI: Executes !`command` substitutions<br/>执行命令并替换为输出结果
    CLI-->>Claude: Command outputs<br/>命令输出
    Claude->>Claude: Substitutes $ARGUMENTS<br/>替换参数占位符
    Claude->>User: Processes prompt<br/>处理提示词
    Claude->>User: Returns results<br/>返回结果
```

## 本目录提供的命令

这些示例命令可以作为技能或旧版命令来安装。

### 1. `/optimize` - 代码优化

分析代码中的性能问题、内存泄漏及优化机会。

**用法：**
```
/optimize
[Paste your code]
```

### 2. `/pr` - 拉取请求准备

指导完成 PR 准备清单，包括绒毛清理、测试和提交格式设置。

**用法：**
```
/pr
```

**截图：**
![/pr](pr-slash-command.png)

### 3. `/generate-api-docs` - API 文档生成器

从源代码生成全面的 API 文档。

**用法：**
```
/generate-api-docs
```

### 4. `/commit` - 带上下文的 Git 提交

从你的代码库中创建带有动态上下文的 git commit。

**用法：**
```
/commit [optional message]
```

### 5. `/push-all` - 暂存、提交并推送

记录所有变更，创建提交，并通过安全检查将代码推送到远程服务器。

**用法：**
```
/push-all
```

**安全检查：**
- 秘密：`.env*`、`*.key`、`*.pem`、`credentials.json`
- API 密钥：区分真正的密钥与占位符
- 大文件：`>10MB`，无需使用 Git LFS
- 构建产物：`node_modules/`, `dist/`, `__pycache__/`

### 6. `/doc-refactor` - 重组文档结构

对项目文件进行重组，以使其更清晰易读。

**用法：**
```
/doc-refactor
```

### 7. `/setup-ci-cd` - 配置 CI/CD 流水线

实现预提交钩子和 GitHub 操作以进行质量保障。

**用法：**
```
/setup-ci-cd
```

### 8. `/unit-test-expand` - 提高测试覆盖率

通过针对未测试的分支和边缘情况来增加测试覆盖率。

**用法：**
```
/unit-test-expand
```

## 安装

### 作为技能（推荐）

复制到你的技能目录中：

```bash
# Create skills directory — 创建技能目录
mkdir -p .claude/skills

# For each command file, create a skill directory — 为每个命令文件创建一个技能目录
for cmd in optimize pr commit; do
  mkdir -p .claude/skills/$cmd
  cp 01-slash-commands/$cmd.md .claude/skills/$cmd/SKILL.md
done
```

### 作为旧版命令安装

复制到你的命令目录中：

```bash
# Project-wide (team) — 整个项目使用，供团队共享
mkdir -p .claude/commands
cp 01-slash-commands/*.md .claude/commands/ && rm .claude/commands/README.md

# Personal use — 个人使用
mkdir -p ~/.claude/commands
cp 01-slash-commands/*.md ~/.claude/commands/ && rm ~/.claude/commands/README.md
```

## 创建你自己的命令

### 技能模板（推荐）

创建 `.claude/skills/my-command/SKILL.md`：

```yaml
---
name: my-command
description: What this command does. Use when [trigger conditions]. — 说明命令的用途及触发条件
argument-hint: [optional-args]
allowed-tools: Bash(npm *), Read, Grep
---

# Command Title — 命令标题

## Context — 上下文

- Current branch: !`git branch --show-current` — 当前分支
- Related files: @package.json — 相关文件

## Instructions — 操作指令

1. First step — 第一步
2. Second step with argument: $ARGUMENTS — 第二步，使用传入的参数
3. Third step — 第三步

## Output Format — 输出格式

- How to format the response — 如何设置回复的格式
- What to include — 需要包含的内容
```

### 仅限用户调用的命令（禁止自动调用）

对于具有副作用且 Claude 不应自动触发的命令：

```yaml
---
name: deploy
description: Deploy to production — 部署到生产环境
disable-model-invocation: true
allowed-tools: Bash(npm *), Bash(git *)
---

Deploy the application to production: — 将应用部署到生产环境

1. Run tests — 运行测试
2. Build application — 构建应用
3. Push to deployment target — 推送到部署目标
4. Verify deployment — 验证部署结果
```

## 最佳实践

| 推荐做法 | 应避免的做法 |
|------|---------|
| 使用清晰、以行动为导向的名称 | 为一次性任务创建命令 |
| 包含 `description`，并满足触发条件 | 在命令中构建复杂的逻辑 |
| 让命令专注于单一任务 | 硬编码敏感信息 |
| 使用 `disable-model-invocation` 处理副作用 | 跳过描述字段 |
| 使用 `!` 前缀表示动态上下文 | 假设 Claude 知道当前状态 |
| 将相关文件整理到技能目录中 | 把所有内容放在一个文件中 |

## 故障排查

### 找不到命令

**解决方案：**
- 检查文件位于 `.claude/skills/<name>/SKILL.md` 或 `.claude/commands/<name>.md` 位置
- 确认 frontmatter 中的 `name` 字段与预期的命令名称一致
- 重启 Claude Code 会话
- 运行 `/help` 以查看可用的命令

### 命令没有按预期执行

**解决方案：**
- 添加更具体的说明
- 在技能文件中包含示例
- 使用 bash 命令时检查 `allowed-tools`
- 先对简单的输入进行测试

### 技能与命令冲突

如果两者名称相同，则**技能优先**。删除其中一个或重新命名它即可。

## 相关指南

- **[技能](../03-skills/)** - 技能（自动调用能力）的完整参考
- **[记忆](../02-memory/)** - 具有 CLAUDE.md 的持久上下文
- **[子代理](../04-subagents/)** - 委托式 AI 代理
- **[插件](../07-plugins/)** - 捆绑的命令集合
- **[钩子](../06-hooks/)** - 事件驱动的自动化

## 更多资源

- [官方互动模式文档](https://code.claude.com/docs/en/interactive-mode) - 内置命令参考
- [官方技能文档](https://code.claude.com/docs/en/skills) - 完整技能参考
- [CLI 参考手册](https://code.claude.com/docs/en/cli-reference) - 命令行选项

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.346
**参考来源**：
- https://code.claude.com/docs/en/output-styles
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/slash-commands
- https://code.claude.com/docs/en/interactive-mode
- https://code.claude.com/docs/en/interactive-mode#review-changes-with-diff
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/whats-new/2026-w34
- https://code.claude.com/docs/en/model-config
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://github.com/anthropics/claude-code/releases/tag/v2.1.139
- https://github.com/anthropics/claude-code/releases/tag/v2.1.144
- https://github.com/anthropics/claude-code/releases/tag/v2.1.152
- https://github.com/anthropics/claude-code/releases/tag/v2.1.153
- https://github.com/anthropics/claude-code/releases/tag/v2.1.154
- https://github.com/anthropics/claude-code/releases/tag/v2.1.281
- https://code.claude.com/docs/en/fast-mode
- https://github.com/anthropics/claude-code/releases/tag/v2.1.283
- https://code.claude.com/docs/en/workflows#let-claude-decide-with-ultracode
- https://github.com/anthropics/claude-code/releases/tag/v2.1.285
- https://code.claude.com/docs/en/hooks#hooks-in-skills-and-agents
- https://code.claude.com/docs/en/permissions#mcp
- https://code.claude.com/docs/en/changelog#2-1-299
- https://code.claude.com/docs/en/hooks#hook-lifecycle
- https://code.claude.com/docs/en/fullscreen
- https://support.claude.com/en/articles/17440474-migrate-from-standalone-claude-design-to-claude
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/commands#all-commands
- https://code.claude.com/docs/en/context-window#what-survives-compaction
- https://code.claude.com/docs/en/changelog#2-1-305
- https://code.claude.com/docs/en/changelog#2-1-307
- https://code.claude.com/docs/en/skills#work-on-claude-api-projects
- https://code.claude.com/docs/en/costs#apply-recommendations-with-the-fix-shortcut
- https://code.claude.com/docs/en/skills#check-your-setup-with-/doctor
- https://code.claude.com/docs/en/routines#where-the-name-routines-still-appears
- https://code.claude.com/docs/en/artifacts#find-an-artifact-again
- https://code.claude.com/docs/en/auto-mode-config#generate-environment-entries-with-auto-mode-setup
- https://code.claude.com/docs/en/feature-availability#ultra-plan
- https://code.claude.com/docs/en/changelog#2-1-316
- https://code.claude.com/docs/en/model-config#when-a-new-effort-level-starts
- https://code.claude.com/docs/en/changelog#2-1-321
- https://code.claude.com/docs/en/changelog#2-1-319
- https://code.claude.com/docs/en/vs-code#run-cli-in-vs-code
- https://code.claude.com/docs/en/changelog#2-1-318
- https://code.claude.com/docs/en/changelog#2-1-329
- https://code.claude.com/docs/en/code-review-local
- https://code.claude.com/docs/en/changelog#2-1-328
- https://code.claude.com/docs/en/desktop#coming-from-the-cli
- https://code.claude.com/docs/en/changelog#2-1-336
- https://code.claude.com/docs/en/changelog#2-1-337
- https://code.claude.com/docs/en/changelog#2-1-339
- https://code.claude.com/docs/en/changelog#2-1-341
- https://code.claude.com/docs/en/model-config#model-aliases
- https://code.claude.com/docs/en/plugins/install#install-from-a-git-address
- https://code.claude.com/docs/en/eval-builder
- https://code.claude.com/docs/en/changelog#2-1-345
- https://code.claude.com/docs/en/changelog#2-1-346
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5

*[Claude How To](../) 指南系列的一部分*
