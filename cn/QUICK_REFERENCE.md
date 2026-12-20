<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

# Claude Code 示例速查卡

## 🚀 快速安装命令

### 斜杠命令
```bash
# Install all — 全部安装
cp 01-slash-commands/*.md .claude/commands/

# Install specific — 选择性安装
cp 01-slash-commands/optimize.md .claude/commands/
```

### 记忆
```bash
# Project memory — 项目记忆
cp 02-memory/project-CLAUDE.md ./CLAUDE.md

# Personal memory — 个人记忆
cp 02-memory/personal-CLAUDE.md ~/.claude/CLAUDE.md
```

### 技能
```bash
# Personal skills — 个人技能
cp -r 03-skills/code-review-specialist ~/.claude/skills/

# Project skills — 项目技能
cp -r 03-skills/code-review-specialist .claude/skills/
```

### 子代理
```bash
# Install all — 全部安装
cp 04-subagents/*.md .claude/agents/

# Install specific — 选择性安装
cp 04-subagents/code-reviewer.md .claude/agents/
```

### MCP
```bash
# Set credentials — 设置凭据
export GITHUB_PERSONAL_ACCESS_TOKEN="your_token"
export DATABASE_URL="postgresql://..."

# Install config (project scope) — 安装项目级配置
cp 05-mcp/github-mcp.json .mcp.json

# Or user scope: add to ~/.claude.json — 用户级配置则添加到 ~/.claude.json
```

### 钩子
```bash
# Install hooks — 安装钩子
mkdir -p ~/.claude/hooks
cp 06-hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh

# Configure in settings (~/.claude/settings.json) — 在用户设置中配置
```

### 插件
```bash
# Load the examples for one session (from the repo root) — 在仓库根目录加载示例，仅对当前会话生效
claude --plugin-dir ./07-plugins/pr-review \
  --plugin-dir ./07-plugins/devops-automation \
  --plugin-dir ./07-plugins/documentation
```

### 检查点
```bash
# Checkpoints are created automatically with every user prompt — 用户每次提交提示词时都会自动创建检查点
# To rewind, press Esc twice or use: — 回退时连按两次 Esc，或使用下方命令
/rewind

# Then choose: Restore code and conversation, Restore conversation, — 接着可选择恢复代码和对话、仅恢复对话、
# Restore code, Summarize from here, or Never mind — 恢复代码、从此处开始总结或取消
```

### 高级功能
```bash
# Configure in settings (.claude/settings.json) — 在项目设置中配置
# See 09-advanced-features/config-examples.json — 参见高级功能的配置示例

# Planning mode — 规划模式
/plan Task description

# Permission modes (use --permission-mode flag) — 通过 --permission-mode 参数选择权限模式
# manual         - Ask for approval on every action (config value "default"; "manual" is its alias since v2.1.200) — 每个操作都需批准。配置值为 default，自 v2.1.200 起也可用别名 manual。
# acceptEdits    - Auto-accept file edits, ask for others — 自动接受文件编辑，其他操作需确认
# plan           - Read-only analysis, no modifications — 只读分析，不做修改
# auto           - Background classifier decides permissions automatically — 由后台分类器自动决定权限
# dontAsk        - Only pre-approved tools run; everything else is denied — 仅运行预先批准的工具，拒绝其余操作
# bypassPermissions - Accept all actions except deny rules and the few no mode auto-approves (--permission-mode bypassPermissions; --dangerously-skip-permissions is equivalent) — 除明确拒绝的规则和所有模式都不能自动批准的少数操作外，允许其余操作。所列两种参数等效。

# Session management — 会话管理
/resume                # Resume a previous conversation (no args = picker of past sessions) — 恢复之前的对话，不带参数时打开历史会话选择器
/rename "name"         # Name the current session — 为当前会话命名
/fork [prompt]         # Copy the conversation into a new background session; keep working here — 将对话复制到新的后台会话，继续在当前会话工作
/subtask <task>        # Spawn a forked subagent that inherits the conversation and reports back — 创建继承当前对话的分支子代理，完成后汇报结果
/branch [name]         # Switch into a copy of the conversation, preserving the original — 切换到对话副本，保留原对话
claude -c              # Continue most recent conversation — 继续最近一次对话
claude -r "session"    # Resume session by name/ID — 按名称或 ID 恢复会话
```

---

## 📋 功能说明表

| 功能 | 安装路径 | 用法 |
|---------|-------------|-------|
| **斜杠命令 (60+)** | `.claude/commands/*.md` | `/command-name` |
| **记忆** | `./CLAUDE.md` | 自动加载 |
| **技能** | `.claude/skills/*/SKILL.md` | 自动调用 |
| **子代理** | `.claude/agents/*.md` | 自动委派 |
| **MCP** | `.mcp.json`（项目）或 `~/.claude.json`（用户） | `/mcp__server__action` |
| **钩子（35 起事件）** | `~/.claude/hooks/*.sh` | 事件触发型（5 种类型） |
| **插件** | 通过 `/plugin install` | 汇总所有 |
| **检查点** | 内置 | `Esc+Esc` 或 `/rewind` |
| **规划模式** | 内置 | `/plan <task>` |
| **权限模式（6）** | 内置 | `--allowedTools`, `--permission-mode` |
| **会话** | 内置 | `/resume`, `/rename`, `/branch`, `/fork` |
| **后台任务** | 内置 | 在后台运行 |
| **远程控制** | 内置 | `claude --remote-control` 或 `/remote-control` |
| **网页会话** | 内置 | `claude --cloud "task"` |
| **Git 工作树** | 内置 | `claude -w <name>` |
| **自动记忆** | 内置 | 自动保存到 `~/.claude/projects/<project>/memory/` |
| **任务列表** | 内置 | `Ctrl+T`（检查清单），`/tasks`（后台工作） |
| **随附技能** | 内置 | `/batch`、`/claude-api`、`/code-review [low\|medium\|high\|xhigh\|max\|ultra] [--fix] [--comment] [pr#\|branch\|path]` *(从 v2.1.246 开始，Claude 也可以自行启动这些选项；在 v2.1.223 中，没有指定具体层级时，它会复用你刚刚输入的最后一个层级值)*、`/simplify` *(仅用于清理操作，与 `/code-review` 不同，因为从 v2.1.154 开始)*、`/debug`、`/fewer-permission-prompts`、`/loop`、`/run`、`/run-skill-generator`、`/verify` *(从 v2.1.215 开始才需要明确调用——Claude 不会自行触发这些选项)* |

---

## 🎯 常见使用场景

### 代码审查
```bash
# Method 1: Slash command — 方法 1：斜杠命令
cp 01-slash-commands/optimize.md .claude/commands/
# Use: /optimize — 使用 /optimize

# Method 2: Subagent — 方法 2：子代理
cp 04-subagents/code-reviewer.md .claude/agents/
# Use: Auto-delegated — 自动委派

# Method 3: Skill — 方法 3：技能
cp -r 03-skills/code-review-specialist ~/.claude/skills/
# Use: Auto-invoked — 自动调用

# Method 4: Plugin (best) — 方法 4：插件（推荐）
claude --plugin-dir ./07-plugins/pr-review
# Use: /pr-review:review-pr — 使用插件的 PR 审查命令
```

### 文档
```bash
# Slash command — 斜杠命令
cp 01-slash-commands/generate-api-docs.md .claude/commands/

# Subagent — 子代理
cp 04-subagents/documentation-writer.md .claude/agents/

# Skill — 技能
cp -r 03-skills/doc-generator ~/.claude/skills/

# Plugin (complete solution) — 插件，提供完整解决方案
claude --plugin-dir ./07-plugins/documentation
```

### DevOps
```bash
# Complete plugin — 完整插件
claude --plugin-dir ./07-plugins/devops-automation

# Commands: /devops-automation:deploy, /devops-automation:rollback, /devops-automation:status, /devops-automation:incident — 分别用于部署、回滚、查看状态和响应事件
```

### 团队标准
```bash
# Project memory — 项目记忆
cp 02-memory/project-CLAUDE.md ./CLAUDE.md

# Edit for your team — 按团队需要修改
vim CLAUDE.md
```

### 自动化与钩子
```bash
# Install hooks (35 events, 5 types: command, http, mcp_tool, prompt, agent) — 安装钩子，支持 35 个事件和所列 5 种类型
mkdir -p ~/.claude/hooks
cp 06-hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh

# Examples: — 示例
# - Pre-commit tests: pre-commit.sh — 提交前运行测试
# - Auto-format code: format-code.sh — 自动格式化代码
# - Security scanning: security-scan.sh — 安全扫描

# Auto Mode for fully autonomous workflows — 用自动模式运行完全自主的工作流
claude --permission-mode auto -p "Refactor and test the auth module"
# Or cycle modes interactively with Shift+Tab — 也可按 Shift+Tab 交互式切换模式
```

### 安全重构
```bash
# Checkpoints are created automatically before each prompt — 每条提示词执行前都会自动创建检查点
# Try refactoring — 尝试重构
# If it works: continue — 成功时继续
# If it fails: press Esc+Esc or use /rewind to go back — 失败时连按两次 Esc 或使用 /rewind 回退
```

### 复杂实施
```bash
# Use planning mode — 使用规划模式
/plan Implement user authentication system

# Claude creates detailed plan — Claude 制订详细计划
# Review and approve — 检查并批准计划
# Claude implements systematically — Claude 按计划逐步实现
```

### CI/CD 集成
```bash
# Run in headless mode (non-interactive). With no permission mode, -p starts in Manual mode — 以无界面、非交互式方式运行。未指定权限模式时，-p 以手动模式启动。
# (config value "default", v2.1.302+): tool calls that need approval are denied, so add — 此时需要批准的工具调用会被拒绝，请添加
# --allowedTools "Bash(npm test *)" or --permission-mode auto — 所列的工具许可参数或启用自动模式。
claude -p "Run all tests and generate report"

# With permission mode for CI — 在 CI 中指定权限模式
claude -p "Run tests" --permission-mode dontAsk

# With Auto Mode for fully autonomous CI tasks — 使用自动模式执行完全自主的 CI 任务
claude --permission-mode auto -p "Run tests and fix failures"

# With hooks for automation — 通过钩子实现自动化
# See 09-advanced-features/README.md — 参见高级功能章节
```

### 学习与实验
```bash
# Use plan mode for safe analysis — 使用规划模式进行安全分析
claude --permission-mode plan

# Experiment safely - checkpoints are created automatically — 放心尝试，系统会自动创建检查点
# If you need to rewind: press Esc+Esc or use /rewind — 如需回退，连按两次 Esc 或使用 /rewind
```

### 代理团队
```bash
# Enable agent teams — 启用代理团队
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1

# Or in settings.json — 也可以在 settings.json 中设置
{ "env": { "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1" } }

# Start with: "Implement feature X using a team approach" — 先请 Claude 用团队协作的方式实现功能 X
```

### 定时任务
```bash
# Run a command every 5 minutes — 每 5 分钟执行一次命令
/loop 5m /check-status

# One-time reminder: ask in plain language (/loop repeats until cancelled) — 用自然语言设置一次性提醒，/loop 则会重复执行直至取消
remind me in 30 minutes to check the deploy
```

---

## 📁 文件位置参考

```text
Your Project/
├── .claude/
│   ├── commands/              # Slash commands go here — 斜杠命令放在这里
│   ├── agents/                # Subagents go here — 子代理放在这里
│   ├── skills/                # Project skills go here — 项目技能放在这里
│   └── settings.json          # Project settings (hooks, etc.) — 项目设置，包括钩子等
├── .mcp.json                  # MCP configuration (project scope) — 项目级 MCP 配置
├── CLAUDE.md                  # Project memory — 项目记忆
└── src/
    └── api/
        └── CLAUDE.md          # Directory-specific memory — 目录专用记忆

User Home/
├── .claude/
│   ├── commands/              # Personal commands — 个人命令
│   ├── agents/                # Personal agents — 个人代理
│   ├── skills/                # Personal skills — 个人技能
│   ├── hooks/                 # Hook scripts — 钩子脚本
│   ├── settings.json          # User settings — 用户设置
│   └── CLAUDE.md              # Personal memory — 个人记忆
└── .claude.json               # Personal MCP config (user scope) — 个人 MCP 配置，用户作用域

System directory/              # macOS /Library/Application Support/ClaudeCode/, Linux /etc/claude-code/, Windows C:\Program Files\ClaudeCode\
├── managed-settings.json      # Managed settings (enterprise/org) — 企业或组织托管的设置
└── managed-settings.d/        # Managed settings drop-ins — 托管设置的补充配置文件
```

---

## 🔍 寻找示例

### 按类别分类
- **斜杠命令**：`01-slash-commands/`
- **记忆**：`02-memory/`
- **技能**：`03-skills/`
- **子代理**：`04-subagents/`
- **MCP**：`05-mcp/`
- **钩子**：`06-hooks/`
- **插件**：`07-plugins/`
- **检查点**：`08-checkpoints/`
- **高级功能**：`09-advanced-features/`
- **CLI**：`10-cli/`

### 通过用例
- **性能**：`01-slash-commands/optimize.md`
- **安全**：`04-subagents/secure-reviewer.md`
- **测试**：`04-subagents/test-engineer.md`
- **文档**：`03-skills/doc-generator/`
- **DevOps**：`07-plugins/devops-automation/`

### 通过复杂性
- **简单**：斜杠命令
- **中**：子代理，记忆
- **高级**：技能，钩子
- **完整**：插件

---

## 🎓 学习路线

### 天 1
```bash
# Read overview — 阅读概述
cat README.md

# Install a command — 安装一条命令
cp 01-slash-commands/optimize.md .claude/commands/

# Try it — 试用
/optimize
```

### 第 2-3 天
```bash
# Set up memory — 设置记忆
cp 02-memory/project-CLAUDE.md ./CLAUDE.md
vim CLAUDE.md

# Install subagent — 安装子代理
cp 04-subagents/code-reviewer.md .claude/agents/
```

### 第 4-5 天
```bash
# Set up MCP — 设置 MCP
export GITHUB_PERSONAL_ACCESS_TOKEN="your_token"
cp 05-mcp/github-mcp.json .mcp.json

# Try MCP commands — 尝试 MCP 命令
/mcp__github__list_prs
```

### 周 2
```bash
# Install skill — 安装技能
cp -r 03-skills/code-review-specialist ~/.claude/skills/

# Let it auto-invoke — 让 Claude 自动调用
# Just say: "Review this code for issues" — 直接说“请审查这段代码，看看有没有问题”
```

### 第 3 周+
```bash
# Install complete plugin — 安装完整插件
claude --plugin-dir ./07-plugins/pr-review

# Use bundled features — 使用插件打包的功能
/pr-review:review-pr
/pr-review:check-security
/pr-review:check-tests
```

---

## 特色亮点

| 功能 | 描述 | 用法 |
|---------|-------------|-------|
| **自动模式** | 具备后台分类器的完全自主操作功能；在 v2.1.207 中，该功能默认适用于 Bedrock/Vertex/Foundry | `Shift+Tab` 到循环模式，或 `--permission-mode auto` |
| **频道** | Discord 与 Telegram 集成 | `--channels` 标志，Discord/Telegram 机器人 |
| **语音听写** | 向 Claude 输入指令和上下文信息 | `/voice` 命令 |
| **输出样式** | 改变克洛德的角色、语气和默认回应方式 | `/config` → 输出样式，或 `outputStyle` 设置。内置选项：默认、主动式、解释性、学习式、简洁式 |
| **状态栏** | 通过命令获取会话结束时的自定义状态 | `/statusline` 或 `statusLine` 设置；通过标准输入接收会话/模型/成本/上下文的 JSON 数据 |
| **钩子（35 起事件）** | 包含 5 种类型的扩展钩子系统 | 命令、http、mcp_tool、提示词、代理钩子类型 |
| **MCP 信息征询（Elicitation）** | MCP 服务器可以在运行时请求用户输入 | 当服务器需要说明时，自动提示 |
| **插件 LSP** | 语言服务器协议对插件的支持 | `userConfig`, `${CLAUDE_PLUGIN_DATA}` 变量 |
| **远程控制** | 使用 claude.ai 或 Claude 应用进行本地会话 | `claude --remote-control`（或会话中的 `/remote-control`） |
| **网页会话** | claude.ai/code 处的云会话 | `claude --cloud "task"` 从终端开始启动一个 |
| **桌面应用** | 原生桌面应用 | 从 claude.ai/download 下载 |
| **任务列表** | 管理后台任务 | `/tasks`（别名 `/bashes`） |
| **自动记忆** | 自动保存对话中的记忆 | Claude 将笔记保存到 `~/.claude/projects/<project>/memory/MEMORY.md` 中；用 `/memory` 进行管理 |
| **AGENTS.md** *(v2.1.277)* | 跨工具共享的项目上下文文件。如果工作目录及其上级目录均没有 `CLAUDE.md`，系统会将此文件作为项目指令读取 | 通过 `/config` 中的**项目说明**切换模式。参见 [AGENTS.md](02-memory/README.md#agentsmd) |
| **Git 工作树** | 用于并行开发的独立工作区 | `claude --worktree <name>`（或 `-w`） |
| **模型选择** | 在《Fable 5.2》、《Fable 5.1》、《Fable 5》、 《Opus 5.5》、《Opus 5》、 《Sonnet 5.5》、《Sonnet 5》、《Sonnet 4.6》、 《Opus 4.8》、 《Haiku 5.5》和《Haiku 4.5》之间切换 | `/model`（`sonnet` 在 Anthropic API v2.1.284+ 版本中会选择 Sonnet 5.5）——从 v2.1.153 开始，该选择被设为新会话的默认选项；按 `s` 键则仅用于会话操作 |
| **代理团队** | 协调多个代理处理任务 | 通过 `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` 环境变量启用（实验性） |
| **动态工作流** *(v2.1.154)* | 确定性多代理调度；从 v2.1.219 开始，默认规模建议为中等（目标是少于 10 个代理） | `/workflows` 用于查看运行结果；让 Claude 生成一份；通过 `/config` 中的“动态工作流大小”来调整大小 |
| **计划任务（会话级）** | 会话期间以 `/loop` 为周期的任务 | `/loop 5m /command` 或 CronCreate 工具 |
| **集成 Chrome** | 浏览器自动化 | `--chrome` 标志或 `/chrome` 命令 |
| **键盘定制** | 自定义快捷键 | `/keybindings` 命令 |
| **/usage-credits** | 配置额外的使用限制（在 v2.1.144 中从 `/extra-usage` 更名为此名称；旧名称仍可用作别名） | `/usage-credits` |
| **/run** | 打开该项目的应用，看看是否有变化发生 | `/run` |
| **/verify** | 构建、运行并观察该应用，以确认修复方案有效（仅从 v2.1.215 开始可以手动触发——Claude 不会自动触发此操作） | `/verify` |
| **/run-skill-generator** | 教 `/run`/`/verify` 如何处理特定项目 | `/run-skill-generator` |
| **子代理输出扫描** *(v2.1.210+)* | Scans 子代理报告了即时注射模式，并消除了它们 | 默认情况下，没有选择退出选项 |
| **WebSearch 上限与子代理发散限制** *(v2.1.212，扩展版 v2.1.219)* | 从 v2.1.290 开始，每会话可调用 200 次 WebSearch（在 `-p` 和 Agent SDK 中每回合调用次数），在交互式会话中每小时可重新调用 100 次；v2.1.217 增加了并发子代理上限（默认为 20）；从 v2.1.219 开始，子代理可以生成嵌套子代理，默认深度为**3 级**（而 v2.1.217 则禁止嵌套）。每次会话中 200 个子代理的数量限制在**v2.1.224 中被移除**了——现在不再对每次会话中的总子代理数量设限了 | `CLAUDE_CODE_MAX_WEB_SEARCHES_PER_SESSION`（默认 200；`/clear` 可重置），`CLAUDE_CODE_WEB_SEARCH_REFILLS_PER_HOUR`（默认 100，可交互，有 `-p` 时为 0），`CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`（默认 20），`CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH`（默认 3；设置 1 可使其禁用） |
| **屏幕阅读器模式** *(v2.1.208)* | 屏幕阅读器的纯文本显示模式 | 使用 `--ax-screen-reader` 选项，在 shell 中设置 `CLAUDE_AX_SCREEN_READER=1`，或在用户设置（`~/.claude/settings.json`）、托管设置或 `--settings` 文件中配置 `"axScreenReader": true`。从 v2.1.305 起，项目设置和本地设置中的此项配置会被忽略 |
| **受限模式** *(v2.1.248+)* | 移除可执行命令或代码的内置工具（如 Bash 和 PowerShell）以及 WebFetch，除非在 `--tools` 中逐个指定（通过 `default` 预设指定无效）。忽略用户、项目和本地设置（托管设置和 `--settings` 仍生效）。文件工具仅能访问工作目录。拒绝 `bypassPermissions` 和云会话 | `claude --restricted`，或 `CLAUDE_CODE_RESTRICTED=1` |
| **子代理缓存 TTL** *(v2.1.248+)* | `experimental.cacheTtl` agent-frontmatter 字段决定了子代理的提示词缓存能保留多久 | 将 `experimental:` 与 `cacheTtl: "5m"`（或 `"1h"`）添加到代理的文件头中。参见 [子代理](04-subagents/README.md) |
| **强制子代理模型** *(v2.1.257+)* | `CLAUDE_CODE_SUBAGENT_MODEL_FORCE=1` 使得 `CLAUDE_CODE_SUBAGENT_MODEL` 能够覆盖代理 frontmatter。自 v2.1.251 起，环境变量不再具有优先性——除非被指定，否则 frontmatter（包括 `model: inherit`）将具有优先权 | `CLAUDE_CODE_SUBAGENT_MODEL=sonnet CLAUDE_CODE_SUBAGENT_MODEL_FORCE=1 claude` |

---

## 技巧与窍门

### 定制
- 以示例本身开始
- 根据你的需求进行修改
- 与团队分享前的测试
- 对配置进行版本控制

### 最佳实践
- 用记忆保存团队规范
- 使用插件以实现完整的工作流程
- 使用子代理来处理复杂任务
- 使用斜杠命令来完成快速任务

### 故障排查
```bash
# Check file locations — 检查文件位置
ls -la .claude/commands/
ls -la .claude/agents/

# Verify YAML syntax — 验证 YAML 语法
head -20 .claude/agents/code-reviewer.md

# Test MCP connection — 测试 MCP 连接
echo $GITHUB_PERSONAL_ACCESS_TOKEN
```

---

## 📊 功能矩阵

| 需要 | 使用这个 | 示例 |
|------|----------|---------|
| 快速快捷方式 | 斜杠命令 (60+) | `01-slash-commands/optimize.md` |
| 团队标准 | 记忆 | `02-memory/project-CLAUDE.md` |
| 自动工作流 | Skill | `03-skills/code-review-specialist/` |
| 专业任务 | 子代理 | `04-subagents/code-reviewer.md` |
| 外部数据 | MCP（+Elicitation） | `05-mcp/github-mcp.json` |
| 事件自动化 | 钩子（35 个事件，5 种类型） | `06-hooks/pre-commit.sh` |
| 完整解决方案 | 插件（+ LSP 支持） | `07-plugins/pr-review/` |
| 安全实验 | 检查点 | `08-checkpoints/checkpoint-examples.md` |
| 完全自主 | 自动模式 | `--permission-mode auto` 或 `Shift+Tab` |
| 聊天集成 | 频道 | `--channels` （Discord，Telegram） |
| CI/CD 流程 | CLI | `10-cli/README.md` |

---

## 🔗 快速链接

- **主指南**：`README.md`
- **完整索引**：`INDEX.md`
- **原始指南**：`claude_concepts_guide.md`

---

## 📞 常见问题

**Q：我应该使用哪一个？**
A：从斜杠命令开始，根据需求添加功能。

**Q：我可以混合功能吗？**
A：是的！它们协同工作。记忆 + 指令 + MCP = 非常强大。

**Q：我如何与团队分享？**
A：将 `.claude/` 目录提交到 git 中。

**Q：那么秘密呢？**
A：使用环境变量，切勿硬编码。

**Q：我可以修改示例吗？**
A：当然！它们是可供自定义的模板。

---

## ✅ 检查清单

入门检查清单：

- [ ] 阅读 `README.md`
- [ ] 安装 1 斜杠命令
- [ ] 尝试该命令
- [ ] 创建项目 `CLAUDE.md`
- [ ] 安装 1 个子代理
- [ ] 搭建 1 个 MCP 集成
- [ ] 安装 1 技能
- [ ] 尝试一个完整的插件
- [ ] 根据你的需求进行定制
- [ ] 与团队分享

---

**快速上手**：`cat README.md`

**完整索引**：`cat INDEX.md`

**这张卡片**：把它放在手边，方便快速参考！

---

**最后更新**：2026 年 11 月 12 日
**Claude Code 版本**：2.1.322
**参考来源**：
- https://code.claude.com/docs/en/workflows#set-a-size-guideline
- https://code.claude.com/docs/en/memory#agents-md
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/cli-reference
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/settings
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/env-vars
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/remote-control
- https://code.claude.com/docs/en/agent-teams
- https://code.claude.com/docs/en/memory#storage-location
- https://code.claude.com/docs/en/permission-modes
- https://code.claude.com/docs/en/managed-settings
- https://code.claude.com/docs/en/scheduled-tasks
- https://code.claude.com/docs/en/code-review-local
- https://code.claude.com/docs/en/changelog#2-1-307
- https://code.claude.com/docs/en/settings-reference#axscreenreader
- https://code.claude.com/docs/en/headless
- https://code.claude.com/docs/en/permission-modes#tool-calls-denied-in-claude-p-and-agent-sdk-runs
- https://code.claude.com/docs/en/tools-reference#session-search-limit
- https://code.claude.com/docs/en/routines
- https://code.claude.com/docs/en/model-config#work-with-fable
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
