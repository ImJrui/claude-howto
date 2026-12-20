<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

# Claude Code 功能目录

> 速查 Claude Code 的各项功能，包括命令、代理、技能、插件和钩子。

**导航**：[命令](#斜杠命令) | [权限模式](#权限模式) | [子代理](#子代理) | [技能](#技能) | [插件](#插件) | [MCP 服务器](#mcp-服务器) | [钩子](#钩子) | [记忆](#记忆文件) | [新增功能](#新增功能)

---

## 总结

| 功能 | 内置 | 示例 | 合计 | 参考 |
|---------|----------|----------|-------|-----------|
| **斜杠命令** | 60+ | 8 | 68+ | [01-slash-commands/](01-slash-commands/) |
| **子代理** | 6 | 9 | 15 | [04-subagents/](04-subagents/) |
| **技能** | 20 个捆绑在一起 | 6 | 26 | [03-skills/](03-skills/) |
| **插件** | - | 3 | 3 | [07-plugins/](07-plugins/) |
| **MCP 服务器** | - | 4 | 4 | [05-mcp/](05-mcp/) |
| **钩子** | 35 个事件 | 11 | 46 | [06-hooks/](06-hooks/) |
| **记忆** | 7 种类型 | 3 | 10 | [02-memory/](02-memory/) |
| **合计** | **128** | **44** | **172** | |

---

## 斜杠命令

命令是用户调用的快捷方式，用于执行特定操作。

### 内置命令

| 命令 | 描述 | 适用场景 |
|---------|-------------|-------------|
| `/help` | 显示帮助信息 | 开始使用，学习命令 |
| `/btw` | 临时插问，不占用主对话的上下文 | 快速旁问问题 |
| `/chrome` | 配置 Chrome 集成 | 浏览器自动化 |
| `/clear` | 清晰的对话历史记录 | 重新开始，减少上下文占用 |
| `/diff` | 交互式差异查看器。在全屏 TUI 模式下（版本 v2.1.260 以上），它会在对话旁边打开一个差异面板，该面板会一直保持打开状态，并且每当 Claude 编辑文件或执行命令时都会重新刷新；而传统的渲染器则会在提示框的位置打开查看器 | 审查变更 |
| `/config` | 查看/编辑配置 | 自定义行为 |
| `/status` | 显示会话状态 | 检查当前状态 |
| `/agents` | 已移除：向导已升级到 v2.1.198，该命令从 `/` 菜单中消失，而 `/help` 在 v2.1.281 中仍然存在——请让 Claude 来创建或管理子代理，或者编辑 `.claude/agents/` | 通过询问 Claude 来管理子代理 |
| `/skills` | 列出可用的技能 | 查看自动调用功能 |
| `/hooks` | 配置的列表钩子 | 调试自动化 |
| `/insights` | 分析会话模式 | 会话优化 |
| `/install-slack-app` | 安装 Claude Slack 应用 | Slack 集成 |
| `/keybindings` | 自定义键盘快捷键 | 关键定制功能 |
| `/mcp` | 列出 MCP 服务器 | 检查外部集成情况 |
| `/memory` | 查看已加载的记忆文件 | 调试上下文加载 |
| `/mobile` | 生成移动端二维码 | 移动访问 |
| `/passes` | 与朋友共享免费的 Claude Code 一周时间（仅限符合条件的账户） | 推荐人 |
| `/plugin` | 管理插件 | 安装/卸载扩展程序 |
| `/plan` | 进入规划模式 | 复杂的实现任务 |
| `/proactive` | `/loop` 的别名（v2.1.105） | 与 `/loop` 相同 |
| `/recap` | 返回到会话时展示会话总结 | 离开一段时间后，了解此前已完成的工作 |
| `/rewind` | 回退到检查点 | 撤销更改，探索替代方案 |
| `/checkpoint` | `/rewind` 的别名 | 与 `/rewind` 相同 |
| `/cost` | 快捷别名，用于打开 `/usage` 的成本选项卡（v2.1.118+） | 监控支出 |
| `/context` | 显示上下文窗口使用情况 | 控制对话长度 |
| `/export` | 导出对话 | 保存以供参考 |
| `/usage-credits` | 配置额外的使用限制（在 v2.1.144 中从 `/extra-usage` 更名为此名称；旧名称仍可用作别名） | 速率限制管理 |
| `/feedback` | 提交反馈或错误报告 | 报告问题 |
| `/login` | 与 Anthropic 进行认证 | 访问功能 |
| `/logout` | 签名离场 | 切换账户 |
| `/sandbox` | 切换沙箱模式 | 安全的命令执行 |
| `/doctor` | 运行诊断 | 解决问题困扰 |
| `/reload-plugins` | 重新加载已安装的插件。自 v2.1.221 起，大多数安装会立即生效。仅当安装摘要显示 `Run /reload-plugins to activate.` 时才需要运行。v2.1.260+ 支持在无头会话中使用，因此该命令也会出现在 Claude Code Desktop 和 SDK 的命令列表中 | 插件管理 |
| `/reload-skills` | 无需重启即可重新扫描技能目录（v2.1.152）；从 v2.1.304 开始，它仅向 Claude 发送新的或已改变的技能，而压缩功能则单独重新发送技能列表 | 技能管理 |
| `/workflows` | 查看正在运行和已完成的动态工作流运行（v2.1.154） | 多代理调度 |
| `/changelog` | 浏览和搜索发布说明（v2.1.345+；别名 `/release-notes`，其旧名称） | 查看新功能 |
| `/remote-control` | 启用远程控制 | 远程访问 |
| `/permissions` | 管理权限 | 控制访问权限 |
| `/auto-mode-setup` | 从你的项目和最近会话中生成 `autoMode.environment` 草案条目，对其进行审核后保存到用户设置中。Pro/Max/Ultra/Team 版本 v2.1.228+（原生 Windows 系统上为 v2.1.233+）；企业版或控制台 API 密钥版本 v2.1.283+；在 Bedrock、Vertex、Foundry 环境中以及无遥测会话中为 v2.1.304+；非云环境中的会话则不适用此版本 | 教授自动模式关于你的环境设置 |
| `/rename` | 重命名当前会话 | 组织会话 |
| `/resume` | 回顾上一次会话 | 继续工作 |
| `/restart` | 重新启动 Claude Code，然后继续此会话，应用已安装的更新（别名 `/update`）。Pro/Max/Ultra 计划，需要在 macOS 或 Linux 上直接安装（不通过 WSL），版本为 v2.1.288+ | 当页脚显示已安装更新后 |
| `/tui [classic\|fullscreen]` | 设置终端 UI 渲染器（`fullscreen` 为无闪烁的副屏幕；`classic`、v2.1.327+ 或 `default` 为经典渲染器）；bare `/tui` 则显示当前使用的渲染器 | 全屏/tmux 模式下无闪烁的渲染 |
| `/tasks` | 查看后台任务 | 监控异步操作 |
| `/schedule [description]` | 创建、更新、列出或运行在 Anthropic 云上按特定时间、API 调用或 GitHub 事件执行的云计划任务（旧称 routines）。别名：`/routines` | 无需使用机器即可运行的循环自动化 |
| `/copy` | 将最后回复复制到剪贴板 | 快速分享成果 |
| `/teleport`（别名 `/tp`） | 在此终端中生成网络会话中的 Claude Code；会打开一个选择器。需要 claude.ai 订阅服务 | 继续远程工作 |
| `/desktop` | 打开 Claude 桌面应用 | 切换到桌面界面 |
| `/theme` | 更改主题颜色；v2.1.118 增加了通过 `~/.claude/themes/<name>.json` 指定自定义主题的功能（插件可以打包在 `themes/` 目录中） | 自定义外观 |
| `/usage` | 用于查看/成本/统计数据的标准命令——将 `/cost` 和 `/stats` 合并为单一的标签页视图（v2.1.118）；从 v2.1.149 开始，成本视图会按类别细分支出（技能、子代理、插件、每 MCP 服务器）。在 **VS Code 扩展**（v2.1.174）中，`/usage`（Account & usage）对话框增加了用量明细，列出过去 24 小时和 7 天内的缓存未命中、长上下文成本、子代理用量，以及按技能、代理、插件和 MCP 细分的用量。从 v2.1.305 起，`/usage` 中每条建议都是一行修复方案，按 `f` 即可应用其中能自动执行的项（`/doctor` 和 VS Code 对话框也会显示相同的修复方案） | 监控配额和成本 |
| `/focus` | 切换焦点视图（无干扰的显示效果） | 在长时间任务中减少视觉噪音 |
| `/fork` | 将对话复制到一个新的独立后台会话中（v2.1.212+） | 同时探索各种替代方案 |
| `/subtask` | 生成一个拥有对话内容的派生子代理，并负责反馈信息（v2.1.212+） | 分配辅助任务，同时不失去自己的位置 |
| `/stats` | 快捷别名，可打开 `/usage` 的统计面板（v2.1.118+） | 评审会话指标 |
| `/statusline` | 配置状态栏 | 自定义状态显示 |
| `/stickers` | 检查 Claude Code 贴纸的库存情况 | 有趣奖励 |
| `/fast` | 切换快速输出模式；适用于**Fable 5.2**（v2.1.321+ 版本）、**Opus 5.5**（从 v2.1.280 起成为默认版本）、**Opus 5**以及**Opus 4.8**。截至 2026 年 10 月 30 日，**Opus 4.8 的快速模式已不再支持，将于 2026 年 11 月 30 日被移除，建议迁移到 Opus 5.5 版本** | 加快响应速度 |
| `/terminal-setup` | 配置终端集成 | 设置终端功能 |
| `/undo` | `/rewind` 的别名（v2.1.108） | 与 `/rewind` 相同 |
| `/upgrade` | 打开升级页面以选择更高等级的计划 | 计划升级 |
| `/team-onboarding` | 根据该项目的 Claude Code 使用情况，生成同事成长指导手册 | 新队友入职流程（v2.1.101） |
| `/code-review ultra` | 对当前的修改进行云多代理代码审查。`/ultrareview` 仍作为别名使用；推荐直接使用 `/code-review ultra`。在 Pro、Max 和 Ultra 版本中可免费进行 3 次审查，之后需要消耗使用积分 | 在多个代理上进行深度合并前审查（v2.1.112） |
| `/fewer-permission-prompts` | 扫描文本记录，为常见的只读工具制定优先许可清单 | 减少项目中的重复权限提示（v2.1.112） |
| `/skill-doctor` | 显示哪些已加载的技能未被使用，以及它们所消耗的代价。在 `/plugin` 管理器的**统计**标签页中打开；结果以文本形式显示在 `-p` 下方 | 不再需要的李子技能（v2.1.252+） |

### 自定义命令（示例）

| 命令 | 描述 | 适用场景 | 作用范围 | 安装 |
|---------|-------------|-------------|-------|--------------|
| `/optimize` | 分析代码以进行优化 | 性能提升 | 项目 | `cp 01-slash-commands/optimize.md .claude/commands/` |
| `/pr` | 准备拉取请求 | 在提交 PR 之前 | 项目 | `cp 01-slash-commands/pr.md .claude/commands/` |
| `/generate-api-docs` | 生成 API 文档 | 文档 API 接口 | 项目 | `cp 01-slash-commands/generate-api-docs.md .claude/commands/` |
| `/commit` | 创建带有上下文的 git 提交 | 提交更改 | 用户 | `cp 01-slash-commands/commit.md .claude/commands/` |
| `/push-all` | 阶段、提交和推送 | 快速部署 | 用户 | `cp 01-slash-commands/push-all.md .claude/commands/` |
| `/doc-refactor` | 重新整理文件内容 | 改进文档 | 项目 | `cp 01-slash-commands/doc-refactor.md .claude/commands/` |
| `/setup-ci-cd` | 设置 CI/CD 流水线 | 新项目 | 项目 | `cp 01-slash-commands/setup-ci-cd.md .claude/commands/` |
| `/unit-test-expand` | 扩大测试覆盖范围 | 改进测试 | 项目 | `cp 01-slash-commands/unit-test-expand.md .claude/commands/` |

> **作用范围**：`User` = 个人工作流程（`~/.claude/commands/`），`Project` = 团队共享（`.claude/commands/`）

**参考**：[01-slash-commands/](01-slash-commands/) | [官方文档](https://code.claude.com/docs/en/interactive-mode)

**快速安装（所有自定义命令）**：
```bash
cp 01-slash-commands/*.md .claude/commands/
```

---

## 权限模式

Claude Code 支持 6 种权限模式，用于控制工具使用的授权方式。

| 模式 | 描述 | 适用场景 |
|------|-------------|-------------|
| `manual` | 每个工具调用的提示 | 自己审查每一项操作（从 v2.1.200 开始以“手动”形式显示；配置值仍为 `default`，`manual` 是别名）。从 v2.1.283 起，自动模式成为交互式终端和 VS Code 会话的默认启动模式；而 `claude -p` 和 Agent SDK 从 v2.1.302 起采用手动模式启动，因此需要审批的请求会被拒绝，除非有相关审批结果 |
| `acceptEdits` | 自动接受文件编辑，提示他人 | 可信编辑工作流 |
| `plan` | 研究并制定计划；在获得批准之前不得对来源进行任何修改 | 规划与探索 |
| `auto` | 所有操作，包括后台安全分类器检查 | 长任务，减少提示疲劳 |
| `bypassPermissions` | 跳过权限提示；拒绝规则以及无模式自动批准的操作（如关键路径 `rm`）仍然会提示或拒绝 | CI/CD，无头环境 |
| `dontAsk` | 跳过需要许可的工具 | 非交互式脚本编写 |

> **注意**：`auto` 模式需要符合要求的计划、模型和供应商——详见 [09-advanced-features/](09-advanced-features/#自动模式)。`bypassPermissions` 仅应在可信的沙箱环境中使用。

**参考**：[官方文档](https://code.claude.com/docs/en/permissions)

---

## 子代理

具有特定任务独立上下文的专业人工智能助手。

> **默认允许嵌套创建子代理，深度为 3（v2.1.219）**。子代理可以创建自己的子代理，从主对话往下最多嵌套三层。可以通过 `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` 调整上限，设为 `1` 即可禁用嵌套。v2.1.172–v2.1.216 默认允许嵌套 5 层且不可调整，v2.1.217 将默认深度改为 1 层，需手动启用嵌套，v2.1.219 又将默认深度改为 3 层。如要通过 `Agent(agent_type)` 语法限制某个子代理可创建的子代理类型，请参阅 [04-subagents/README.md](04-subagents/README.md#限制可创建的子代理类型)。

### 内置子代理

| Agent | 描述 | 工具 | 模型 | 适用场景 |
|-------|-------------|-------|-------|-------------|
| **general-purpose** | 多步骤任务，研究 | 所有工具 | 继承模型 | 复杂的研究，多文件任务 |
| **Plan** | 实施计划 | Read, Glob, Grep, Bash | 继承模型 | 建筑设计、规划 |
| **Explore** | 代码库探索 | Read, Glob, Grep | 继承（上限为 Opus） | 快速搜索，理解代码 |
| **claude** | 用于处理那些不符合更专业分类的任务的通用类别 | 所有工具 | 继承模型 | 没有专用代理的任务；对于被派遣的后台会话，使用默认代理 |
| **statusline-setup** | 状态栏配置 | Bash, Read, Write | Sonnet | 配置状态栏显示 |
| **claude-code-guide** | 帮助与文档资料 | Read, Glob, Grep | Haiku | 寻求帮助，学习功能 |

### 子代理配置字段

| 字段 | 类型 | 描述 |
|-------|------|-------------|
| `name` | 字符串 | 代理标识符 |
| `description` | 字符串 | 代理做什么 |
| `model` | 字符串 | 模型覆盖（`sonnet`、`opus`、`haiku`、`fable`，完整的模型标识符，或 `inherit`） |
| `tools` | 数组 | 允许工具列表 |
| `effort` | 字符串 | 推理强度（`low`, `medium`, `high`, `xhigh`, `max`；取决于模型） |
| `initialPrompt` | 字符串 | 当代理作为主会话代理运行时（`--agent`），第一个用户轮次会自动提交 |
| `disallowedTools` | 数组 | 工具被明确拒绝用于此代理 |

### 自定义子代理（示例）

| Agent | 描述 | 适用场景 | 作用范围 | 安装 |
|-------|-------------|-------------|-------|--------------|
| `code-reviewer` | 综合代码质量 | 代码审查会话 | 项目 | `cp 04-subagents/code-reviewer.md .claude/agents/` |
| `clean-code-reviewer` | 清洁代码原则审查 | 可维护性审查 | 项目 | `cp 04-subagents/clean-code-reviewer.md .claude/agents/` |
| `test-engineer` | 测试策略与覆盖情况 | 测试规划 | 项目 | `cp 04-subagents/test-engineer.md .claude/agents/` |
| `documentation-writer` | 技术文档 | API 文档、指南 | 项目 | `cp 04-subagents/documentation-writer.md .claude/agents/` |
| `secure-reviewer` | 以安全为重点的审查 | 安全审计 | 项目 | `cp 04-subagents/secure-reviewer.md .claude/agents/` |
| `implementation-agent` | 实现完整功能 | 功能开发 | 项目 | `cp 04-subagents/implementation-agent.md .claude/agents/` |
| `debugger` | 根因分析 | 漏洞调查 | 用户 | `cp 04-subagents/debugger.md .claude/agents/` |
| `data-scientist` | SQL 查询，数据分析 | 数据任务 | 用户 | `cp 04-subagents/data-scientist.md .claude/agents/` |
| `performance-optimizer` | 特征分析与性能调优 | 瓶颈调查 | 项目 | `cp 04-subagents/performance-optimizer.md .claude/agents/` |

> **作用范围**：`User` = 个人（`~/.claude/agents/`），`Project` = 团队共享（`.claude/agents/`）

**参考**：[04-subagents/](04-subagents/) | [官方文档](https://code.claude.com/docs/en/sub-agents)

**快速安装（所有自定义代理）**：
```bash
cp 04-subagents/*.md .claude/agents/
```

---

## 技能

带有指令、脚本和模板的自动调用功能。

### 技能示例

| Skill | 描述 | 当自动被调用时 | 作用范围 | 安装 |
|-------|-------------|-------------------|-------|--------------|
| `code-review-specialist` | 全面的代码审查 | “审查此代码”，“检查质量” | 项目 | `cp -r 03-skills/code-review-specialist .claude/skills/` |
| `brand-voice` | 品牌一致性检查器 | 撰写营销文案 | 项目 | `cp -r 03-skills/brand-voice .claude/skills/` |
| `doc-generator` | API 文档生成器 | “生成文档”，“文档 API” | 项目 | `cp -r 03-skills/doc-generator .claude/skills/` |
| `refactor` | 系统化的代码重构（Martin Fowler） | “重构代码”，“清理代码” | 用户 | `cp -r 03-skills/refactor ~/.claude/skills/` |
| `claude-md` | 创建或更新 CLAUDE.md 文件 | “创建 CLAUDE.md”，“审计 CLAUDE.md” | 项目 | `cp -r 03-skills/claude-md .claude/skills/` |
| `blog-draft` | 从想法和资源中起草一篇博客文章 | “撰写博客文章”，“起草文章” | 用户 | `cp -r 03-skills/blog-draft ~/.claude/skills/` |

> **作用范围**：`User` = 个人（`~/.claude/skills/`），`Project` = 团队共享（`.claude/skills/`）

### 技能结构

```
~/.claude/skills/skill-name/
├── SKILL.md          # Skill definition & instructions — 技能定义与指令
├── scripts/          # Helper scripts — 辅助脚本
└── templates/        # Output templates — 输出模板
```

### 技能文件头字段

`SKILL.md` 中的技能支持 YAML 文件头元数据用于配置：

| 字段 | 类型 | 描述 |
|-------|------|-------------|
| `name` | 字符串 | 技能显示名称 |
| `description` | 字符串 | 技能能做什么 |
| `when_to_use` | 字符串 | 附加在 `description` 上的触发短语或示例请求 |
| `effort` | 字符串 | 推理强度（`low`, `medium`, `high`, `xhigh`, `max`；取决于模型） |
| `shell` | 字符串 | 内联 `` !`command` `` 块的shell（默认为 `bash` 或 `powershell`） |

**参考**：[03-skills/](03-skills/) | [官方文档](https://code.claude.com/docs/en/skills)

**快速安装（所有技能）**：
```bash
cp -r 03-skills/* ~/.claude/skills/
```

### 随附技能

| Skill | 描述 | 当自动被调用时 |
|-------|-------------|-------------------|
| `/artifact-capabilities` | 加载用于运行时功能参考的已发布工件所需的资源（连接器、文件下载） | 在创建使用一个的制品页面之前 |
| `/artifact-diagramming` *(v2.1.221+)* | 图形加载图表的绘制指南：当图表有帮助时，应绘制什么内容，内联 SVG 应在亮色和暗色主题下清晰可辨 | 在文件中绘制图表 |
| `/batch` | 将较大的变化分成 5–30 个独立的单元，每个单元由独立的后台代理在各自的工作线程中运行 | 大型并行重构器 |
| `/claude-api [subcommand]` | 使用 Claude API 构建应用程序。子命令包括 `migrate`、`api-version`（将代码更新为更新的 API 版本，如 `2026-10-21`、v2.1.307+）、`managed-agents-secure`（将托管代理的设置与 Anthropic 的安全指南进行对比；需要 `ant` CLI、v2.1.304+）、以及 `latency-optimize`（找出 Claude API 代码中导致用户等待的地方，并尝试更快速的设置以优化评估效果，v2.1.319+） | API 开发 |
| `/claude-in-chrome [task]` | 通过 Chrome 中的 Claude 在浏览器上执行任务（测试页面、填写表单、查看控制台日志）。需开启 Chrome 集成功能才能使用 | 浏览器任务 |
| `/dataviz [request]` | 图表、图形和仪表板的设计指南：图表形式、按角色分配颜色、为色盲安全与对比度进行调色板验证 | 构建图表或仪表板 |
| `/debug [description]` | 开启该会话的调试日志功能，然后从会话调试日志中排查问题 | 调试 Claude Code 本身 |
| `/design` *(v2.1.265+)* | 创建一个多面板设计画布——包括用户界面原型、界面流程、落地页以及海报等，以视觉方式而非代码形式进行优化。Pro/Max/Ultra/Team/Enterprise | 设计一个你更愿意手动调整而不是用 HTML 来调整的页面或屏幕 |
| `/design-sync [hint]` | 将你仓库中的 React 设计系统转换为 Claude Design 格式，这样其设计元素就能使用你的真实组件了。仅适用于 Anthropic API。独立的 Claude Design 服务（claude.ai/design）将于 2026 年 12 月 14 日关闭。 | 将设计系统与 Claude Design 同步 |
| `/design-login` | 授权使用设计系统访问 `/design-sync`（登录独立的 claude.ai/设计网站，该网站将于 2026 年 12 月 14 日关闭） | 在运行 `/design-sync` 之前 |
| `/design consent`, `/design revoke` | 允许 Claude 使用 Claude 设计工具，或者取消他的使用权限。当 Claude 要求你运行 `/design consent` 时，就在提示符下自己输入它 | 授予或移除 Claude Design 访问权限 |
| `/doctor [prompt-audit [path]]` | 进行设置检查，以识别安装、设置、扩展以及 `CLAUDE.md` 相关的问题，并提出解决方案。别名：`/checkup` | 解决你的设置问题 |
| `/fewer-permission-prompts` | 扫描文本记录，并制定优先许可清单 | 减少重复授权提示 |
| `/loop` | 按间隔运行提示 | 重复任务 |
| `/run` | 打开该项目的应用，看看是否有变化发生 | 验证实际应用中的变更 |
| `/run-skill-generator` | 教 `/run`/`/verify` 如何处理特定项目 | `/run` 项目的首次设置 |
| `/code-review [low\|medium\|high\|xhigh\|max\|ultra] [--fix] [--comment] [pr#\|branch\|path]` | 检查当前的差异内容——无论是缺陷报告、分支还是路径——是否存在错误。`--fix` 会记录这些发现，`--comment` 则将其作为内联缺陷报告中的评论发布。如果没有指定具体级别，则复用你最后输入的版本（v2.1.223）。在 v2.1.218 中，较低级别的编辑工作被转移到**后台子代理**上；`high`、`xhigh` 和 `max` 则在 v2.1.232 中继续处理，因此审查结果不再占据整个对话内容 | 编写代码后，在提交 PR 之前 |
| `/slides [brief]` *(v2.1.265+)* | 根据你的报告，以 Claude Slides 格式制作一个新的演示文稿。需要相关素材以及 Slides 模板 | 制作幻灯片演示文稿 |
| `/simplify` *(在 v2.1.154 后再次变得独立)* | 仅用于清理的审查（重复利用/简化/效率/海拔），应用了修复措施；不会去查找漏洞 | 整理代码，无需查找漏洞 |
| `/update-config [request]` | 描述一个设置更改（允许执行命令、设置环境变量、添加钩子），然后 Claude 会修改对应的 `settings.json` | 无需手动编辑 JSON 即可更改设置 |
| `/verify` | 构建、运行并观察该应用，以确认问题已得到解决 | 对修复方案进行端到端验证 |
| `/workflow-authoring` *(v2.1.248+)* | 加载用于编写动态工作流脚本的参考内容（脚本接口、简历、质量模式）。当启用动态工作流时可用 | 编写或编辑工作流脚本 |

---

## 插件

命令集合、代理、MCP 服务器和钩子。

### 插件示例

| 插件 | 描述 | 组件 | 适用场景 | 作用范围 | 安装 |
|--------|-------------|------------|-------------|-------|--------------|
| `pr-review` | PR 审核流程 | 3 条指令，3 个代理，GitHub MCP | 代码审查 | 项目 | `claude --plugin-dir ./07-plugins/pr-review` |
| `devops-automation` | 部署与监控 | 4 条命令，3 个代理，2 个钩子 | DevOps 任务 | 项目 | `claude --plugin-dir ./07-plugins/devops-automation` |
| `documentation` | 文档生成套件 | 4 条指令，3 个代理，GitHub MCP，模板 | 文档 | 项目 | `claude --plugin-dir ./07-plugins/documentation` |

> **作用范围**：`Project` = 团队共享，`User` = 个人工作流程

### 插件结构

```text
my-plugin/
├── .claude-plugin/
│   └── plugin.json   # Manifest file (the only file in .claude-plugin/) — 清单文件，是 .claude-plugin/ 下唯一的文件
├── commands/         # Slash commands — 斜杠命令
├── agents/           # Subagents — 子代理
├── skills/           # Skills (<name>/SKILL.md) — 技能文件
├── hooks/
│   └── hooks.json    # Hook configuration — 钩子配置
├── .mcp.json         # MCP configurations — MCP 配置
├── bin/              # Executables — 可执行文件
└── scripts/          # Utility scripts — 实用脚本
```

**参考**：[07-plugins/](07-plugins/) | [官方文档](https://code.claude.com/docs/en/plugins)

**插件管理命令**：
```bash
/plugin list              # List installed plugins — 列出已安装的插件
/plugin install <name>    # Install plugin — 安装插件
/plugin uninstall <name>  # Uninstall plugin — 卸载插件
claude plugin update <name>   # Update a plugin (CLI; the /plugin update slash form is referenced in prose but not in the command reference) — 用 CLI 更新插件，正文虽提到斜杠命令写法，但命令参考中未收录
```

---

## MCP 服务器

用于外部工具和 API 访问的模型上下文协议服务器。

### 常见的 MCP 服务器

| 服务器 | 描述 | 适用场景 | 作用范围 | 安装 |
|--------|-------------|-------------|-------|--------------|
| **GitHub** | PR 管理、问题、代码 | GitHub 工作流 | 本地 | `claude mcp add github -- npx -y @modelcontextprotocol/server-github` |
| **数据库** | SQL 查询，数据访问 | 数据库操作 | 本地 | `claude mcp add db -- npx -y @modelcontextprotocol/server-postgres` |
| **文件系统** | 高级文件操作 | 复杂的文件任务 | 本地 | `claude mcp add fs -- npx -y @modelcontextprotocol/server-filesystem` |
| **Slack** | 团队沟通 | 通知、更新 | 项目 | 在设置中配置 |
| **Google Docs** | 文件访问权限 | 文档编辑，审核 | 项目 | 在设置中配置 |
| **Asana** | 项目管理 | 任务跟踪 | 项目 | 在设置中配置 |
| **Stripe** | 支付数据 | 财务分析 | 项目 | 在设置中配置 |
| **记忆** | 持久记忆 | 跨会话回忆 | 用户 | 在设置中配置 |
| **Context7** | 图书馆文档 | 最新的文档查询 | 用户 | 在设置中配置（第三方服务器） |

> **作用范围**：`Local` = 当没有 `--scope` 时，`claude mcp add` 的默认值（仅指本项目本身；`~/.claude.json`）；`Project` = 团队（`.mcp.json`、`--scope project`）；`User` = 个人（`~/.claude.json`、`--scope user`）；`Built-in` = 预装内容

### MCP 配置示例

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "${GITHUB_TOKEN}"
      }
    }
  }
}
```

**参考**：[05-mcp/](05-mcp/) | [MCP 协议文档](https://modelcontextprotocol.io)

**快速安装（GitHub MCP）**：
```bash
export GITHUB_TOKEN="your_token" && claude mcp add github -- npx -y @modelcontextprotocol/server-github
```

---

## 钩子

基于事件的自动化，可在 Claude Code 事件发生时执行 shell 命令。

### 钩子事件

| 事件 | 描述 | 触发时机 | 使用场景 |
|-------|-------------|----------------|-----------|
| `SessionStart` | 会话开始/继续 | 会话初始化 | 设置任务 |
| `Setup` | 仓库设置或维护运行 | 只有 `--init-only`，或者 `--init`/`--maintenance` 与 `-p` | 配置工具并安装依赖 |
| `InstructionsLoaded` | 指令已加载 | CLAUDE.md 或规则文件已加载 | 自定义指令处理 |
| `UserPromptSubmit` | 在提示词处理之前（从 v2.1.299 开始，在技能或自定义命令被展开之前） | 用户发送消息 | 验证输入 |
| `UserPromptExpansion` | 一种类型化的斜杠命令（技能、自定义命令或 MCP 提示词）会展开成一个提示词 | `UserPromptSubmit` 之后，在扩展提示到达 Claude 之前 | 禁用 Direct `/command` 使用，增加每项技能的上下文信息，记录命令 |
| `PreSkillShellCommand` | 加载技能或命令时，在执行其注入的 shell 命令之前（v2.1.332） | 具有内联 shell 命令的技能或命令会被加载 | 日志或块注入命令 |
| `PreToolUse` | 执行工具前 | 在任何工具运行之前 | 验证，记录 |
| `PermissionRequest` | 显示权限对话框时 | 在采取敏感行动之前 | 自定义审批流程 |
| `PermissionDenied` | 用户拒绝了权限提示 | 在被拒绝后 | 记录日志、分析和执行策略 |
| `PostToolUse` | 工具成功执行后 | 当任何工具完成之后 | 格式设置，通知 |
| `PostToolUseFailure` | 工具执行失败时 | 工具误差之后 | 处理错误并记录日志 |
| `PostToolBatch` | 一批工具调用完成后 | 工具批次结束 | 汇总报告、批量验证 |
| `Notification` | 发送通知时 | Claude 发送了通知 | 外部警报 |
| `MessageDisplay` | 辅助消息文本被显示出来 | 虽然信息传达了 | 转换或隐藏显示文本 |
| `SubagentStart` | 创建子代理时 | 子代理任务开始 | 初始化子代理上下文 |
| `SubagentStop` | 子代理完成任务时 | 子代理任务完成 | 连锁行动 |
| `Stop` | Claude 完成回复时 | 回复完成 | 清理，报告 |
| `StopFailure` | API 错误导致本轮结束时 | API 错误发生了 | 从错误中恢复、记录日志 |
| `Interrupt` | 因 `Esc` 等中断操作结束主对话的当前轮次时（v2.1.335） | 一个人、另一个环节或系统会停止这一轮 | 在本轮中断后记录日志或执行清理 |
| `TeammateIdle` | 队友代理处于闲置状态 | 代理团队协调 | 分配工作 |
| `TaskCompleted` | 任务已完成（仅在启用待办工具时触发——参见 [钩子](06-hooks/README.md#钩子事件)） | 任务完成 | 任务完成后处理 |
| `TaskCreated` | 通过 TaskCreate 创建的任务（仅在任务工具被启用时触发——参见 [钩子](06-hooks/README.md#钩子事件)） | 新任务已创建 | 跟踪任务、记录日志 |
| `ConfigChange` | 配置已更新 | 设置已修改 | 响应配置变化 |
| `CwdChanged` | 工作目录变更时 | 目录已更改 | 应用特定目录的设置 |
| `DirectoryAdded` | 在会话期间注册了新的工作目录 | `/add-dir` 或 SDK `register_repo_root` | 为新目录设置工具设备 |
| `FileChanged` | 受监控的文件发生变化时 | 文件已修改 | 监控文件、重新构建 |
| `PreCompact` | 在压缩操作之前 | 上下文压缩 | 国家保护 |
| `PostCompact` | 上下文压缩完成后 | 压缩完成 | 执行压缩后的操作 |
| `PreModelSwitch` | 在应用所请求的模型切换之前 | 请求模型切换 | 检查或阻止模型切换 |
| `PostModelSwitch` | 会话模式发生变化后 | 模型切换完成 | 记录或响应模型变更 |
| `WorktreeCreate` | 创建工作树时 | Git 工作树已创建 | 设置工作树环境 |
| `WorktreeRemove` | 移除工作树时 | Git 工作树被移除 | 清理工作树资源 |
| `Elicitation` | MCP 服务器请求输入 | MCP 诱导 | 验证输入 |
| `ElicitationResult` | 用户回应信息征询时 | 用户回应 | 处理回复 |
| `SessionEnd` | 会话结束 | 会话结束 | 清理，保存状态 |

### 钩子示例

| 钩子 | 描述 | 事件 | 作用范围 | 安装 |
|------|-------------|-------|-------|--------------|
| `pre-tool-check.sh` | 拦截高风险 Bash 命令或发出警告 | PreToolUse:Bash | 用户 | `cp 06-hooks/pre-tool-check.sh ~/.claude/hooks/` |
| `security-scan.sh` | 安全扫描 | PostToolUse:Write | 项目 | `cp 06-hooks/security-scan.sh .claude/hooks/` |
| `format-code.sh` | 自动格式化 | PostToolUse:Write | 用户 | `cp 06-hooks/format-code.sh ~/.claude/hooks/` |
| `validate-prompt.sh` | 验证提示词 | UserPromptSubmit | 项目 | `cp 06-hooks/validate-prompt.sh .claude/hooks/` |
| `context-tracker.py` | token 使用追踪 | UserPromptSubmit、Stop | 用户 | `cp 06-hooks/context-tracker.py ~/.claude/hooks/` |
| `context-tracker-tiktoken.py` | token 使用追踪（tiktoken，约 90-95% 准确率） | UserPromptSubmit、Stop | 用户 | `cp 06-hooks/context-tracker-tiktoken.py ~/.claude/hooks/` |
| `pre-commit.sh` | 预提交验证 | PreToolUse:Bash | 项目 | `cp 06-hooks/pre-commit.sh .claude/hooks/` |
| `log-bash.sh` | 命令日志 | PostToolUse:Bash | 用户 | `cp 06-hooks/log-bash.sh ~/.claude/hooks/` |
| `dependency-check.sh` | 清单变更的脆弱性扫描 | PostToolUse:Write | 项目 | `cp 06-hooks/dependency-check.sh .claude/hooks/` |
| `notify-team.sh` | git push 时的团队通知 | PostToolUse:Bash | 项目 | `cp 06-hooks/notify-team.sh .claude/hooks/` |
| `session-end.sh` | 当会话结束时，就能记录到进展 | SessionEnd | 用户 | `cp 06-hooks/session-end.sh ~/.claude/hooks/` |

> **作用范围**：`Project` = 团队（`.claude/settings.json`），`User` = 个人（`~/.claude/settings.json`）

### 钩子配置

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          { "type": "command", "command": "~/.claude/hooks/pre-tool-check.sh" }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Write",
        "hooks": [
          { "type": "command", "command": "~/.claude/hooks/format-code.sh" }
        ]
      }
    ]
  }
}
```

**参考**：[06-hooks/](06-hooks/) | [官方文档](https://code.claude.com/docs/en/hooks)

**快速安装（所有钩子）**：
```bash
mkdir -p ~/.claude/hooks && cp 06-hooks/*.sh ~/.claude/hooks/ && chmod +x ~/.claude/hooks/*.sh
```

---

## 记忆文件

持续上下文会在不同会话间自动加载。

### 记忆类型

| 类型 | 位置 | 作用范围 | 适用场景 |
|------|----------|-------|-------------|
| **托管策略** | 组织管理的政策 | 组织 | 执行全组织标准 |
| **项目** | `./CLAUDE.md` | 项目（团队） | 团队规范和项目上下文 |
| **项目规则** | `.claude/rules/` | 项目（团队） | 模块化项目规则 |
| **用户** | `~/.claude/CLAUDE.md` | 用户（个人） | 个人偏好 |
| **用户规则** | `~/.claude/rules/` | 用户（个人） | 模块化个人规则 |
| **本地** | `./CLAUDE.local.md` | 本地（被 git 忽略） | 特定机器的本地覆盖配置（被忽略）。在 https://code.claude.com/docs/en/memory 中进行了记录，作为每个开发者可使用的覆盖文件而受到支持。 |
| **自动记忆** | 自动 | 会话 | 自动捕获的洞察与修正 |

> **作用范围**：`Organization` = 由管理员管理，`Project` = 通过 git 与团队共享，`User` = 个人偏好，`Local` = 未提交，`Session` = 自动管理

**参考**：[02-memory/](02-memory/) | [官方文档](https://code.claude.com/docs/en/memory)

**快速安装**：
```bash
cp 02-memory/project-CLAUDE.md ./CLAUDE.md
cp 02-memory/personal-CLAUDE.md ~/.claude/CLAUDE.md
```

---

## 新增功能

| 功能 | 描述 | 使用方法 |
|---------|-------------|------------|
| **/focus** | 切换焦点视图，实现无干扰的显示效果（v2.1.110） | 运行 `/focus`，以减少长时间任务中的视觉干扰 |
| **/proactive** | `/loop` 的别名——具有相同的重复任务行为（v2.1.105） | 将 `/proactive` 与 `/loop` 互换使用 |
| **/recap** | 在返回现有会话时显示会话总结（v2.1.108） | 离开后运行 `/recap`，以了解所完成的工作情况 |
| **/tui** | 设置终端 UI 渲染器：`/tui fullscreen` 用于无闪烁渲染，`/tui classic`（v2.1.327+）或 `/tui default` 用于切换回其他模式；纯 `/tui` 则显示当前使用的渲染器（v2.1.110） | 在全屏终端或 tmux 中使用 `/tui fullscreen` |
| **/undo** | `/rewind` 的别名（v2.1.108） | 可以交替使用 `/undo`、`/checkpoint` 或 `/rewind` |
| **监控工具** | 查看后台命令的 stdout 流，并根据事件进行响应，而非进行轮询（v2.1.98+ 版本） | 使用 [高级功能](09-advanced-features/) 上的监视器工具 |
| **输出样式** | 通过系统提示来改变 Claude 的角色、语气以及默认回应方式。内置选项：默认、主动式、解释性、学习式、简洁式 | `/config` → 输出样式，设置 `outputStyle`，或运行 `/output-style`（在 v2.1.91 中被移除后，在 v2.1.269 中重新添加）。参见 [高级功能](09-advanced-features/#输出样式) |
| **状态栏** | 从在标准输入中接收的会话、模型、成本和上下文 JSON 数据的命令中，生成自定义状态栏 | `/statusline` 或 `statusLine` 设置。参见 [高级功能](09-advanced-features/#状态栏) |
| **社区市场** | 通过 Anthropic 自动验证的第三方插件，每个都绑定在一个提交 SHA 值上 | `/plugin marketplace add anthropics/claude-plugins-community`，那么 `/plugin install <name>@claude-community` |
| **/team-onboarding** | 根据项目的 Claude Code 设置（v2.1.101）自动生成队友成长指南 | 在项目中运行 `/team-onboarding` |
| **远程控制** | 通过 API 远程控制 Claude Code 的会话。**已不再属于研究预览版本**——任何运行 `claude remote-control` 的机器在 Claude 应用的“Code”选项卡中都会显示为设备卡片，因此可以从手机上启动该设备的会话 | 在机器上运行 `claude remote-control`，然后在 Claude 应用中选择它的设备卡。查看 [高级功能](09-advanced-features/README.md) |
| **网页会话** | 在云端会话中运行 Claude Code | 从 `claude --cloud "task"` 或 claude.ai/code 开始 |
| **桌面应用** | Claude Code 的本地桌面应用 | 使用 `/desktop`，或从 Anthropic 网站下载 |
| **跨会话消息** | 会话可以互相发送消息——包括其他设备和云端会话——这些会话是通过 `ListAgents` 发现的（在 macOS/Linux 上需版本 v2.1.224 以上；在 Windows 上需版本 v2.1.234 以上） | 参见 [高级功能](09-advanced-features/README.md#跨会话消息)；用 `crossSessionInbound` 控制入站 |
| **自托管跑者** | 在你的机器或容器中运行 Claude Code 的网页、移动端和桌面版会话（v2.1.224+，团队/企业版） | `claude self-hosted-runner setup`；参见 [CLI](10-cli/README.md) |
| **`archive` 插件源码** | 从 HTTPS 压缩包中安装插件，可以选择由 `sha256` 固定（v2.1.224+ 版本） | 见 [插件](07-plugins/README.md#archive-源v21224) |
| **`command` 插件源码** | 本地安装的工具会打印插件目录路径（v2.1.229+） | 见 [插件](07-plugins/README.md#command-源v21229) |
| **插件市场所有者的 wildcard 权** | `"owner/*"` 可以允许或阻止 GitHub 所有者下的所有市场库——仅对 `strictKnownMarketplaces` 和 `blockedMarketplaces` 有效（v2.1.223+ 版本） | 见 [插件](07-plugins/README.md#市场配置) |
| **沙箱凭据隐藏** | 沙箱化命令读取哨兵，而代理则在出口处替换真实的密钥（v2.1.221+，Linux/WSL） | 见 [高级功能](09-advanced-features/README.md#凭据掩码v21221v21224) |
| **代理团队** | 协调多个代理处理相关任务 | 配置协作并共享上下文的队友代理 |
| **任务列表** | 后台任务管理与监控 | 使用 `/tasks` 来查看和管理后台操作 |
| **提示词建议** | 上下文感知的命令建议 | 建议会根据当前上下文自动出现 |
| **Git 工作树** | 用于并行开发的独立 git 工作树 | 使用工作树命令进行安全的并行分支操作 |
| **沙箱隔离** | 用于安全的独立执行环境 | 使用 `/sandbox` 进行切换；在受限环境中执行命令 |
| **MCP OAuth** | MCP 服务器的 OAuth 认证 | 在 MCP 服务器设置中配置 OAuth 凭据，以实现安全访问 |
| **MCP 工具搜索** | 动态搜索并发现 MCP 工具 | 使用工具搜索功能，在连接的服务器上查找可用的 MCP 工具 |
| **计划任务（会话级）** | 使用 `/loop` 和 cron 工具在会话中设置重复任务；对于云端定时任务（以前称为常规任务），则使用 `/schedule` | 使用 `/loop 5m /command` 或 CronCreate 工具 |
| **集成 Chrome** | 通过 Chrome 扩展中的 Claude，使用自己的 Chrome/Edge 浏览器打开窗口并登录 | 使用 `--chrome` 标志或 `/chrome` 命令 |
| **键盘定制** | 自定义快捷键，包括和弦支持 | 使用 `/keybindings` 或编辑 `~/.claude/keybindings.json` |
| **自动模式** | 具备后台安全分类器检查功能的完全自主运行 | `Shift+Tab` 循环使用它，或者 `--permission-mode auto` |
| **频道** | 多通道通信（Telegram、Slack 等）（研究预览） | 配置频道插件；2026 年 3 月 |
| **语音听写** | 语音输入用于提示 | 使用麦克风图标或语音快捷键 |
| **代理钩子类型** | 代替执行 shell 命令而生成子代理的钩子 | 将 `"type": "agent"` 设置为钩子配置 |
| **提示词钩子类型** | 用于单次评估的提示词发送给 Claude 模型的钩子；模型以 JSON 格式返回其决策结果 | 将 `"type": "prompt"` 设置为钩子配置 |
| **MCP 信息征询（Elicitation）** | MCP 服务器可以在工具执行过程中请求用户输入 | 通过 `Elicitation` 和 `ElicitationResult` 钩子事件处理 |
| **插件 LSP 支持** | 通过插件实现语言服务器协议集成 | 配置 `plugin.json` 中的 LSP 服务器以支持编辑器功能 |
| **托管配置片段** | 由组织管理的即插即用配置（v2.1.83） | 通过管理策略进行管理员配置；自动应用于所有用户 |
| **`claude plugin init`** | 在 `.claude/skills` 中安装新的插件；这类插件无需通过市场进行加载（v2.1.157） | 运行 `claude plugin init <name>` |
| **第三方提供商采用自动模式** | 默认情况下，该功能可在 Amazon Bedrock、Google Cloud 的代理平台、Microsoft Foundry 以及已登录的 Claude 应用网关会话中使用。支持的模型包括 Claude Sonnet 5 及更高版本、Opus 4.7 及更高版本、Haiku 5.5（v2.1.293+ 版本）以及 Fable 模型（需主动选择，版本范围为 v2.1.158–v2.1.206；v2.1.207 后该模型被移除——`CLAUDE_CODE_ENABLE_AUTO_MODE` 模型仍然被接受，但无效果） | `Shift+Tab` 循环使用它，或者 `--permission-mode auto` |
| **即时对话命令** | 当 Claude 正在处理任务时，可以打开 `/permissions`（规则变更适用于整个操作过程）；而 `/add-dir`、`/autocompact`、`/theme`、`/help`、`/config` 和 `/advisor` 这些对话框则会在操作过程中直接在全屏 TUI 界面中打开，无需等待 Claude 完成响应（`/bug` 在 v2.1.232 中就已经实现了这一功能）（v2.1.234 也是如此） | 在 Claude 运行时，执行其中一条命令。参见 [斜杠命令](01-slash-commands/README.md) |
| **`CLAUDE_CODE_PROJECT_DIR_NAME`** | 控制每个项目转录目录命名的环境变量（v2.1.234） | 在启动 Claude Code 之前，将其设置为 shell/env；除非也设置了 `CLAUDE_CONFIG_DIR`，否则会被忽略。参见 [CLI](10-cli/README.md) |
| **目标检查阈值** | 当 `/goal` 处于活动状态时，如果后台任务在 30 分钟以上没有进展，Claude 会报告状态更新，而不是继续默默运行；可以通过调整 `CLAUDE_CODE_GOAL_CHECKIN_MINUTES`，或设置为 `0` 来禁用该功能（v2.1.234） | 将 `CLAUDE_CODE_GOAL_CHECKIN_MINUTES=<n>` 与活跃的 `/goal` 放在一起。参见 [斜杠命令](01-slash-commands/README.md) |
| **使用限制自动继续** | 当 claude.ai 使用限制被重置，且之前因该限制而被阻止时，Claude Code 会自动继续会话（v2.1.234） | 默认开启状态；在 `/config` 处将其关闭 → “在使用限制时自动继续”。参见 [高级功能](09-advanced-features/) |
| **`spellcheck` 设置** | 使用 `PATH` 中可用的 aspell、hunspell 或 ispell，为输入提示词中拼写错误的单词添加下划线。默认关闭（v2.1.235） | 安装检查器后，将 `"spellcheck": { "enabled": true }` 设置为 `~/.claude/settings.json`。用户、`--settings` 以及管理设置则被考虑——而项目设置中则忽略这些。参见 [高级功能](09-advanced-features/) |
| **代理 Teams 默认模型** | “默认队友模型”`/config` 设置已被移除；除非生成调用中明确指定，否则队友默认继承团队领导的模型（v2.1.234） | 见 [子代理 — 代理 Teams](04-subagents/README.md#agent-teams实验性功能) |
| **`/design`** | 设计画布——一种多画布式的视觉设计工具（包括 UI 模型、界面流程、落地页、海报等），其设计是通过视觉方式来完成的，而非通过代码实现。需要 v2.1.265+ 版本及以上；Pro/Max/Ultra/Team/Enterprise 版本也适用 | 在 CLI 或桌面应用中运行 `/design`。参见 [斜杠命令](01-slash-commands/README.md) |
| **`notify_when_idle`** | 跨会话 `SendMessage` 输入功能，可请求同一台设备上的另一个会话在下次空闲时发送通知——属于自愿使用，一次性操作，无需定期查询（版本 v2.1.236）。相关功能：`ListAgents` 能够显示会话的名称以及当前队友的信息，而 Windows 也支持了跨会话消息传递功能（版本 v2.1.239） | 将 `notify_when_idle` 传递给 `SendMessage`。查看 [高级功能](09-advanced-features/README.md#跨会话消息) |
| **插件清单字段** | `plugin.json` 接受 `workflows`、`channels`、`dependencies`（版本号）、`outputStyles`、`keywords`、`metadata`、`lspServers` 和 `experimental.themes`/`experimental.monitors`。CLI 还支持 `claude plugin new`、`remove`/`rm`、`prune`/`autoremove`，以及标志 `--with`、`-f`/`--force`、`--available`、`--push`、`--dry-run` | 见 [插件](07-plugins/README.md) |
| **限制模式** | 移除执行命令或代码的内置工具（如 Bash 和 PowerShell）以及 WebFetch，除非在 `--tools` 中逐个指定（通过 `default` 预设指定无效）。忽略用户、项目和本地设置（托管设置和 `--settings` 仍生效）。文件工具只能访问工作目录。拒绝 `bypassPermissions`，也拒绝创建云会话（v2.1.248+） | `claude --restricted`，或 `CLAUDE_CODE_RESTRICTED=1`。参见 [CLI](10-cli/README.md) |
| **`/advisor` 文本形式** | 在桌面应用、Remote Control 以及其他无头会话（`-p` / Agent SDK）中，除了使用对话框，也可以直接以文本命令的形式使用 `/advisor`、`/advisor <model>` 和 `/advisor off`（v2.1.260+） | 在无头会话中使用 `/advisor off` 类型。参见 [斜杠命令](01-slash-commands/README.md) |

---

## 快速参考矩阵

### 功能选择指南

| 需要 | 推荐功能 | 原因 |
|------|---------------------|-----|
| 快速快捷方式 | 斜杠命令 | 手册，立即 |
| 持久化上下文 | 记忆 | 自动加载 |
| 复杂自动化 | Skill | 自动调用 |
| 专业任务 | 子代理 | 独立上下文 |
| 外部数据 | MCP 服务器 | 实时访问 |
| 事件自动化 | 钩子 | 事件触发 |
| 完整解决方案 | 插件 | 一站式套餐 |

### 安装优先级

| 优先级 | 功能 | 命令 |
|----------|---------|---------|
| 1. 重要 | 记忆 | `cp 02-memory/project-CLAUDE.md ./CLAUDE.md` |
| 2. 日常使用 | 斜杠命令 | `cp 01-slash-commands/*.md .claude/commands/` |
| 3. 质量 | 子代理 | `cp 04-subagents/*.md .claude/agents/` |
| 4. 自动化 | 钩子 | `cp 06-hooks/*.sh ~/.claude/hooks/ && chmod +x ~/.claude/hooks/*.sh` |
| 5. 外部 | MCP | `claude mcp add github -- npx -y @modelcontextprotocol/server-github` |
| 6. 高级 | 技能 | `cp -r 03-skills/* ~/.claude/skills/` |
| 7. 完整 | 插件 | `claude --plugin-dir ./07-plugins/pr-review` |

---

## 一键完成安装

安装此仓库中的所有示例：

```bash
# Create directories — 创建目录
mkdir -p .claude/{commands,agents,skills} ~/.claude/{hooks,skills}

# Install all features — 安装所有功能
cp 01-slash-commands/*.md .claude/commands/ && \
cp 02-memory/project-CLAUDE.md ./CLAUDE.md && \
cp -r 03-skills/* ~/.claude/skills/ && \
cp 04-subagents/*.md .claude/agents/ && \
cp 06-hooks/*.sh ~/.claude/hooks/ && \
chmod +x ~/.claude/hooks/*.sh
```

---

## 更多资源

- [官方 Claude Code 文档](https://code.claude.com/docs/en/overview)
- [MCP 协议规范](https://modelcontextprotocol.io)
- [学习路线图](LEARNING-ROADMAP.md)
- [主要 README](README.md)

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.346
**参考来源**：
- https://code.claude.com/docs/en/sub-agents
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/overview
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/permission-modes
- https://code.claude.com/docs/en/changelog#2-1-172
- https://code.claude.com/docs/en/changelog#2-1-174
- https://github.com/anthropics/claude-code/releases/tag/v2.1.145
- https://github.com/anthropics/claude-code/releases/tag/v2.1.154
- https://code.claude.com/docs/en/plugins
- https://code.claude.com/docs/en/cli-reference
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/plugin-marketplaces
- https://code.claude.com/docs/en/discover-plugins
- https://code.claude.com/docs/en/settings
- https://code.claude.com/docs/en/plugins-reference
- https://code.claude.com/docs/en/slash-commands
- https://code.claude.com/docs/en/fast-mode
- https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode
- https://code.claude.com/docs/en/mcp
- https://code.claude.com/docs/en/chrome
- https://code.claude.com/docs/en/skills#bundled-skills
- https://code.claude.com/docs/en/plugins/manifest-reference
- https://code.claude.com/docs/en/plugins/cli-reference
- https://code.claude.com/docs/en/env-vars
- https://code.claude.com/docs/en/cross-session-messaging
- https://support.claude.com/en/articles/17440474-migrate-from-standalone-claude-design-to-claude
- https://code.claude.com/docs/en/permission-modes#which-mode-a-session-starts-in
- https://code.claude.com/docs/en/changelog#2-1-305
- https://code.claude.com/docs/en/costs#apply-recommendations-with-the-fix-shortcut
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/commands#all-commands
- https://code.claude.com/docs/en/context-window#what-survives-compaction
- https://code.claude.com/docs/en/changelog#2-1-307
- https://code.claude.com/docs/en/skills#work-on-claude-api-projects
- https://code.claude.com/docs/en/routines
- https://code.claude.com/docs/en/auto-mode-config#generate-environment-entries-with-auto-mode-setup
- https://code.claude.com/docs/en/scheduled-tasks
- https://code.claude.com/docs/en/feature-availability#ultra-plan
- https://code.claude.com/docs/en/ultrareview#pricing-and-free-runs
- https://code.claude.com/docs/en/changelog#2-1-316
- https://code.claude.com/docs/en/changelog#2-1-321
- https://code.claude.com/docs/en/changelog#2-1-319
- https://code.claude.com/docs/en/changelog#2-1-345
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
