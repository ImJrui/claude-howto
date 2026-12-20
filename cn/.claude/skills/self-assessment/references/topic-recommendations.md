# Topic-Specific Recommendations · 分主题学习建议

Use these specific recommendations when a topic is a gap. Paths are relative to this reference file (`.claude/skills/self-assessment/references/`).<br>当存在差异时，使用这些具体的建议。路径与这个参考文件（`.claude/skills/self-assessment/references/`）相关。

**Slash Commands (score 0) / 斜杠命令（得分 0）**：
- Tutorial / 教程：[01-slash-commands/](../../../../01-slash-commands/)
- Focus on: Built-in commands reference, creating your first SKILL.md, `$ARGUMENTS` syntax<br>学习重点：内置命令参考，创建你的第一个 SKILL.md、`$ARGUMENTS` 语法
- Key exercise: Create a `/optimize` command and test it<br>关键练习：创建 `/optimize` 命令并测试它
- Done when: You can create a custom skill with arguments and dynamic context<br>完成标准：你可以创建带有参数和动态上下文的自定义技能

**Slash Commands (score 1 — review) / 斜杠命令（得分 1，建议复习）**：
- Focus on: Dynamic context with the ``!`command` `` syntax, `@file` references, `disable-model-invocation` vs `user-invocable` control<br>学习重点：使用 ``!`command` `` 语法注入动态上下文、通过 `@file` 引用文件，以及 `disable-model-invocation` 和 `user-invocable` 对调用方式的控制
- Done when: You can create a skill that injects live command output and controls its own invocation behavior<br>完成标准：你可以创建一个能够注入实时命令输出并控制自身调用行为的技能

**Memory (score 0) / 记忆（得分 0）**：
- Tutorial / 教程：[02-memory/](../../../../02-memory/)
- Focus on: CLAUDE.md creation, `/init` and `/memory` commands, and the difference from auto memory (asking Claude to remember something saves it to auto memory; to put it in CLAUDE.md, say "add this to CLAUDE.md" or edit via `/memory` — the old `#` shortcut was removed)<br>学习重点：CLAUDE.md 的创建、`/init` 和 `/memory` 命令，以及与自动记忆的区别（让 Claude 记住某件事即可将其保存到自动记忆中；要将其放入 CLAUDE.md 中，可以说“将此内容添加到 CLAUDE.md 中”，或通过 `/memory` 进行编辑——旧的 `#` 快捷方式已被移除）
- Key exercise: Create a project CLAUDE.md with your coding standards<br>关键练习：按照你的编码规范创建一个项目 CLAUDE.md
- Done when: Claude remembers your preferences across sessions<br>完成标准：当 Claude 能记住你在不同会话中的偏好设置时

**Memory (score 1 — review) / 记忆（得分 1，建议复习）**：
- Focus on: the 7 memory locations and how they are concatenated into context (loaded root-down, not overridden), .claude/rules/ directory with path-specific rules, `@import` syntax (max depth 4), Auto Memory MEMORY.md (Claude loads its first 200 lines or 25 KB, whichever comes first — a load cap, not a file-size limit), on-demand files (subdirectory CLAUDE.md, path-scoped rules) truncated past a per-file size limit since v2.1.309<br>学习重点：7 个记忆位置以及它们如何合并到上下文中（从根目录向下加载，彼此不会覆盖），.claude/rules/ 目录及针对特定路径的规则，`@import` 语法（最大深度为 4），自动记忆 MEMORY.md（Claude 只加载前 200 行或 25 KB，以先达到的限制为准。这是加载上限，不限制文件大小），以及自 v2.1.309 起按需加载的文件（子目录 CLAUDE.md、按路径限定的规则）超过单文件大小限制时会被截断
- Done when: You have modular rules for different directories and understand how every memory file is concatenated into context<br>完成标准：你拥有针对不同目录的模块化规则，并且明白每个记忆文件是如何被组合成整体内容的

**Skills (score 0) / 技能（得分 0）**：
- Tutorial / 教程：[03-skills/](../../../../03-skills/)
- Focus on: SKILL.md format, auto-invocation via description field, progressive disclosure (3 loading levels)<br>重点在于：SKILL.md 格式，通过描述字段自动调用，渐进式显示（3 种加载级别）
- Key exercise: Install `03-skills/code-review-specialist` and verify it auto-triggers<br>关键操作：安装 `03-skills/code-review-specialist`，并确认其能自动触发
- Done when: A skill automatically activates based on conversation context<br>完成标准：根据对话上下文，一项技能会自动激活

**Skills (score 1 — review) / 技能（得分 1，建议复习）**：
- Focus on: `context: fork` with `agent` field for subagent execution, `disable-model-invocation` vs `user-invocable`, the skill-listing budget (1% of the context window, fallback 8,000 characters; each entry's `description` + `when_to_use` capped at 1,536 characters by default via `skillListingMaxDescChars`), bundled resources (scripts/, references/, assets/)<br>学习重点：`context: fork` 与 `agent` 字段用于子代理执行；`disable-model-invocation` 与 `user-invocable` 的关系；技能列表的预算（占上下文窗口的 1%，无法确定时按 8,000 个字符计算，每一项的 `description` + `when_to_use` 通过 `skillListingMaxDescChars` 限制在 1,536 个字符以内）；随附资源（scripts/、references/、assets/）
- Done when: You can create a skill that runs in a subagent with forked context<br>完成标准：你可以创建一个在子代理中运行、且拥有独立上下文的技能

**Hooks (score 0) / 钩子（得分 0）**：
- Tutorial / 教程：[06-hooks/](../../../../06-hooks/)
- Focus on: Configuration structure (matcher + hooks array), PreToolUse/PostToolUse events, exit codes (0=success, 2=block), JSON input/output format<br>学习重点：配置结构（匹配器 + 钩子数组）、PreToolUse/PostToolUse 事件、退出码（0=成功，2=阻塞），JSON 输入/输出格式
- Key exercise: Create a PreToolUse hook that validates Bash commands<br>关键练习：创建一种 PreToolUse 钩子来验证 Bash 命令
- Done when: A hook blocks dangerous commands before execution<br>执行时间：在执行之前，一个钩子会阻止执行危险的命令

**Hooks (score 1 — review) / 钩子（得分 1，建议复习）**：
- Focus on: All 35 hook events (including PreSkillShellCommand, Interrupt, PostToolUseFailure, StopFailure, TaskCreated, CwdChanged, FileChanged, PostCompact, Elicitation, ElicitationResult, Setup, UserPromptExpansion, MessageDisplay, PreModelSwitch, PostModelSwitch — the last two added in v2.1.251), 5 hook types (command, http, mcp_tool, prompt, agent — agent hooks are experimental and may change), hooks in SKILL.md frontmatter (they persist for the session after invocation; subagent-frontmatter hooks end with the subagent), HTTP hooks with allowedEnvVars, `onFailure: "block"` to block the action when a command or HTTP hook (v2.1.295+) or an `mcp_tool` hook (v2.1.328+) fails, `CLAUDE_ENV_FILE` for SessionStart, Setup, CwdChanged and FileChanged<br>学习重点：所有 35 种钩子事件（包括 PreSkillShellCommand、Interrupt、PostToolUseFailure、StopFailure、TaskCreated、CwdChanged、FileChanged、PostCompact、Elicitation、ElicitationResult、Setup、UserPromptExpansion、MessageDisplay、PreModelSwitch、PostModelSwitch——后者是在 v2.1.251 中新增的）；5 种钩子类型（命令、http、mcp_tool、提示词、代理——代理钩子为实验性，可能发生变化）；SKILL.md 前序中的钩子（这些钩子在调用后仍持续存在；子代理前序中的钩子则会在子代理中结束）；带有 allowedEnvVars、`onFailure: "block"` 的 HTTP 钩子，用于在命令或 HTTP 钩子（v2.1.295+）或 `mcp_tool` 钩子（v2.1.328+）失败时阻止该操作；`CLAUDE_ENV_FILE` 用于 SessionStart、Setup、CwdChanged 和 FileChanged
- Done when: You can create a prompt-based Stop hook and a hook in a skill's frontmatter (and you know it stays registered for the rest of the session)<br>完成标准：你可以创建一个基于提示的“停止”钩子，并在技能的文件头元数据中添加一个钩子（你知道该钩子会在后续会话中仍然被保留）

**MCP (score 0) / MCP（得分 0）**：
- Tutorial / 教程：[05-mcp/](../../../../05-mcp/)
- Focus on: `claude mcp add` command, transport types (`http` recommended, `stdio`, `ws` for push-style servers, and the deprecated `sse` — note `--transport` does not accept `ws`, so add WebSocket servers with `claude mcp add-json`), GitHub MCP setup, environment variable expansion<br>学习重点：`claude mcp add` 命令、传输类型（推荐使用 `http`，对于推送式服务器则使用 `stdio` 和 `ws`，已废弃的 `sse`——注意 `--transport` 不接受 `ws`，因此应添加 WebSocket 服务器并使用 `claude mcp add-json`）；GitHub MCP 设置、环境变量展开
- Key exercise: Add GitHub MCP server and query PRs<br>关键操作：添加 GitHub MCP 服务器并查询 PRs
- Done when: You can query live data from an external service via MCP<br>执行时间：可以通过 MCP 从外部服务查询实时数据

**MCP (score 1 — review) / MCP（得分 1，建议复习）**：
- Focus on: Project-scope .mcp.json (each user approves it on first use; workspace trust applies), OAuth 2.0 auth, MCP resources with `@server:resource` mentions, Tool Search (ENABLE_TOOL_SEARCH; on by default, including behind a custom `ANTHROPIC_BASE_URL` gateway since v2.1.304), `claude mcp serve`, output limits (10,000 tokens warning; 25,000 tokens default max via `MAX_MCP_OUTPUT_TOKENS`; 50,000 characters disk-persistence threshold)<br>学习重点：项目级 .mcp.json（每位用户首次使用时都要批准，受工作区信任设置约束），OAuth 2.0 身份验证，使用 `@server:resource` 提及 MCP 资源，工具搜索（ENABLE_TOOL_SEARCH，默认开启，自 v2.1.304 起通过自定义 `ANTHROPIC_BASE_URL` 网关时也默认开启），`claude mcp serve`，以及输出限制（10,000 token 时警告，通过 `MAX_MCP_OUTPUT_TOKENS` 设置的默认上限为 25,000 token，持久化到磁盘的阈值为 50,000 个字符）
- Done when: You have a project .mcp.json and understand how tool search defers MCP tools by default and what `ENABLE_TOOL_SEARCH=auto`/`false` change<br>完成标准：你有一个项目 .mcp.json，并且了解工具搜索默认情况下会延迟使用 MCP 工具，以及 `ENABLE_TOOL_SEARCH=auto`/`false` 会发生什么变化

**Subagents (score 0) / 子代理（得分 0）**：
- Tutorial / 教程：[04-subagents/](../../../../04-subagents/)
- Focus on: Agent file format (.claude/agents/*.md), built-in agents (Explore, Plan, general-purpose, claude, statusline-setup, claude-code-guide), tools/model/permissionMode config, spawn limits (depth default 3 since v2.1.219, concurrency default 20, and the 200-per-session spawn cap removed in v2.1.224)<br>学习重点：代理文件格式（.claude/agents/*.md），内置代理（Explore、Plan、general-purpose、claude、statusline-setup、claude-code-guide），tools/model/permissionMode 配置，生成限制（自 v2.1.219 起，默认深度为 3；并发数默认为 20；而每会话 200 次的生成上限在 v2.1.224 中已被移除）
- Key exercise: Create a code-reviewer subagent and test delegation<br>关键练习：创建代码审查子代理，并测试委托功能
- Done when: Claude delegates code review to your custom agent<br>完成标准：Claude 将代码审查委托给你的自定义代理

**Subagents (score 1 — review) / 子代理（得分 1，建议复习）**：
- Focus on: Worktree isolation (`isolation: worktree`), persistent agent memory (`memory` field with scopes), background agents (Ctrl+B to background; Ctrl+X Ctrl+K twice to stop them all), agent allowlists with `Agent(agent_type)` for a main-thread agent started with `claude --agent` (`Task(...)` remains a back-compat alias; in a subagent's own `tools` the type list is ignored), agent teams (`--teammate-mode`)<br>学习重点：工作线程的隔离（`isolation: worktree`），持续的代理记忆（带有范围的 `memory` 字段），后台代理（使用 Ctrl+B 设置为后台；使用 Ctrl+X 和 Ctrl+K 各两次来停止所有后台代理），包含 `Agent(agent_type)` 的代理允许列表，以 `claude --agent` 开始的主线程代理（`Task(...)` 只是一种兼容别名；在子代理的 `tools` 中，类型列表被忽略），代理团队（`--teammate-mode`）
- Done when: You have a subagent with persistent memory running in worktree isolation<br>完成标准：当有一个具有持久记忆的子代理在工作树环境中运行时

**Checkpoints (score 0) / 检查点（得分 0）**：
- Tutorial / 教程：[08-checkpoints/](../../../../08-checkpoints/)
- Focus on: Esc+Esc and /rewind access, 6 rewind options (restore code and conversation, restore conversation, restore code, summarize from here, summarize up to here, never mind) — the two Summarize options are hidden when `DISABLE_COMPACT` is set, limitations — files changed only by Bash commands are untracked (once Claude has edited a file with its file editing tools, `/rewind` also undoes changes that Bash commands make to that file afterward; since v2.1.309, `sed -i` is treated like any other Bash edit), subagent edits (except a foreground `context: fork` skill), edits made outside Claude Code are normally untracked (unless they touch a file this session also edited, in which case a code restore can overwrite them), and symlinked/hard-linked paths are skipped on restore<br>重点在于：Esc+Esc 和 /rewind 访问方式，有 6 种回放选项（恢复代码和对话、恢复对话、恢复代码、从这里开始总结、到此为止总结、无需处理）——当 `DISABLE_COMPACT` 被设置为开启状态时，这两个“总结”选项会被隐藏，此外还有局限性——仅通过 Bash 命令修改的文件无法被追踪（一旦 Claude 使用文件编辑工具修改了某个文件，`/rewind` 还会撤销 Bash 命令对该文件所做的修改；从 v2.1.309 开始，`sed -i` 就被视为普通的 Bash 编辑内容。子代理编辑内容（除了前台 `context: fork` 技能）以及未在 Claude Code 中进行的编辑内容通常不会被跟踪（除非这些编辑内容涉及到本次会话中编辑过的文件，此时代码恢复操作可能会覆盖这些编辑内容）。此外，符号链接/硬链接路径在恢复过程中会被忽略
- Key exercise: Make experimental changes, then rewind to restore<br>关键练习：进行实验性调整，然后回退原状以恢复
- Done when: You can confidently experiment knowing you can rewind<br>完成标准：你可以放心尝试，因为你知道可以回退过去

**Advanced Features (score 0) / 高级功能（得分 0）**：
- Tutorial / 教程：[09-advanced-features/](../../../../09-advanced-features/)
- Focus on: Planning mode (/plan or Shift+Tab), permission modes (6 types: manual — config value `default`, shown as Manual since v2.1.200 — acceptEdits, plan, auto, dontAsk, bypassPermissions), extended thinking (Alt+T/Option+T toggle — no effect on Opus 5.5 (the default model), Sonnet 5.5, Haiku 5.5, or the Fable models, where thinking stays on), and the `ultrathink` keyword, which runs that turn at `xhigh` effort on Opus 5.5, Sonnet 5.5, Haiku 5.5, Fable 5.2, and Fable 5.1 in the terminal (v2.1.311+) and VS Code (v2.1.316+) through Anthropic's API, not on Bedrock (Fable 5.2 needs v2.1.321+)<br>学习重点：规划模式（/plan 或 Shift+Tab），6 种权限模式（手动模式的配置值为 `default`，自 v2.1.200 起显示为 Manual，其他模式为 acceptEdits、plan、auto、dontAsk、bypassPermissions），扩展思考（Alt+T/Option+T 切换，默认模型 Opus 5.5、Sonnet 5.5、Haiku 5.5 和 Fable 系列始终开启，因此快捷键无效），以及 `ultrathink` 关键词。在终端（v2.1.311+）和 VS Code（v2.1.316+）中通过 Anthropic API 使用 Opus 5.5、Sonnet 5.5、Haiku 5.5、Fable 5.2 和 Fable 5.1 时，该关键词会让本轮使用 `xhigh` 推理强度。Bedrock 不支持此功能，Fable 5.2 需要 v2.1.321+
- Key exercise: Use planning mode to design a feature, then implement it<br>关键操作：使用规划模式设计功能，然后实施它
- Done when: You can switch between planning and implementation modes fluently<br>完成标准：能够流畅地在规划与执行模式之间切换

**Advanced Features (score 1 — review) / 高级功能（得分 1，建议复习）**：
- Focus on: Remote control (`claude --remote-control`, alias `--rc`), web sessions (`claude --cloud`; `--remote` is a deprecated alias), desktop handoff (`/desktop`), worktrees (`claude -w`), task lists (Ctrl+T), managed settings for enterprise<br>学习重点：远程控制（`claude --remote-control`，别名 `--rc`），网络会话（`claude --cloud`；`--remote` 是已废弃的别名），桌面切换（`/desktop`），工作树（`claude -w`），任务列表（Ctrl+T），企业级管理设置
- Done when: You can hand off sessions between CLI, web, and desktop<br>完成时间：你可以将 CLI、网页和桌面之间的会话交接给他人

**Plugins (score 0) / 插件（得分 0）**：
- Tutorial / 教程：[07-plugins/](../../../../07-plugins/)
- Focus on: Plugin structure (.claude-plugin/plugin.json), what plugins bundle (skills, agents, MCP, hooks, settings — plus the legacy `commands/` directory, which still works but `skills/` is preferred for new plugins), installation from marketplace (`/plugin install`, or `claude plugin install <plugin> --marketplace <source>` from the shell)<br>学习重点：插件结构（.claude-plugin/plugin.json），插件包的内容（技能、代理、MCP、钩子、设置——此外还有仍可使用的旧版 `commands/` 目录，但新插件建议使用 `skills/`），从市场进行安装（`/plugin install`，或通过 shell 进行 `claude plugin install <plugin> --marketplace <source>` 安装）
- Key exercise: Install a plugin from Anthropic's official marketplace (`claude plugin install <plugin>@claude-plugins-official`) and explore its components<br>关键练习：从 Anthropic 官方市场（`claude plugin install <plugin>@claude-plugins-official`）安装插件，并探索其组件
- Done when: You understand when to use a plugin vs standalone components<br>何时进行：了解何时使用插件与独立组件

**Plugins (score 1 — review) / 插件（得分 1，建议复习）**：
- Focus on: Creating plugin.json manifest, plugin hooks (hooks/hooks.json), LSP configuration (.lsp.json), `${CLAUDE_PLUGIN_ROOT}` variable, --plugin-dir for testing, marketplace publishing, mods (hooks modules shipped in a plugin that add panes, commands, and tool-call rules — v2.1.287+)<br>学习重点：创建 plugin.json 清单、插件钩子（hooks/hooks.json）、LSP 配置（.lsp.json）、`${CLAUDE_PLUGIN_ROOT}` 变量、用于测试的 --plugin-dir、市场发布以及模组（钩子模块以插件形式提供，这些插件可添加面板、命令和工具调用规则——版本 v2.1.287+）
- Done when: You can create and test a plugin for your team<br>完成时间：你可以为团队创建并测试插件

**CLI (score 0) / CLI（得分 0）**：
- Tutorial / 教程：[10-cli/](../../../../10-cli/)
- Focus on: Interactive vs print mode, `claude -p` with piping, `--output-format json`, session management (-c/-r)<br>学习重点：交互模式与打印模式、`claude -p` 与管道的使用、`--output-format json`、会话管理（-c/-r）
- Key exercise: Pipe a file to `claude -p` and get JSON output<br>关键操作：将文件传输到 `claude -p`，获取 JSON 输出
- Done when: You can use Claude non-interactively in a script<br>完成标准：你可以在脚本中非交互式地使用 Claude

**CLI (score 1 — review) / CLI（得分 1，建议复习）**：
- Focus on: --agents flag with JSON config, --json-schema for structured output, --fallback-model, --from-pr, --strict-mcp-config, `--permission-mode`/`--allowedTools` for `claude -p` (a run with no mode set starts in Manual mode, config value `default`, and denies calls that need approval), batch processing with for loops, `claude mcp serve`<br>学习重点：--agents 标志与 JSON 配置相关；--json-schema 用于结构化输出；--fallback-model、--from-pr、--strict-mcp-config、`--permission-mode`/`--allowedTools` 用于处理 `claude -p`（未设置模式的运行会进入手动模式，配置值为 `default`，同时会拒绝需要批准的请求）；使用 for 循环进行批量处理；`claude mcp serve`
- Done when: You have a CI/CD script that uses Claude with structured JSON output<br>完成时间：你拥有一个使用 Claude 且以结构化 JSON 格式输出的 CI/CD 脚本

---

**Last Updated / 最后更新**：2026 年 12 月 12 日
**Claude Code Version / Claude Code 版本**：2.1.335
**Sources / 参考来源**
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/memory
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/mcp
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/checkpointing
- https://code.claude.com/docs/en/permission-modes
- https://code.claude.com/docs/en/plugins-reference
- https://code.claude.com/docs/en/interactive-mode
- https://code.claude.com/docs/en/model-config#extended-thinking
- https://code.claude.com/docs/en/settings-reference
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/plugins/mods/overview
- https://code.claude.com/docs/en/plugins/cli-reference
- https://code.claude.com/docs/en/mcp#configure-tool-search
- https://code.claude.com/docs/en/mcp#project-server-approvals-and-workspace-trust
- https://code.claude.com/docs/en/checkpointing#bash-command-changes-not-tracked
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/permission-modes#tool-calls-denied-in-claude-p-and-agent-sdk-runs
- https://code.claude.com/docs/en/mcp#tool-search-through-an-llm-gateway
- https://code.claude.com/docs/en/checkpointing#external-changes-not-tracked
- https://code.claude.com/docs/en/changelog#2-1-311
- https://code.claude.com/docs/en/model-config#use-ultrathink-for-one-off-deep-reasoning
- https://code.claude.com/docs/en/plugins/anthropic-marketplaces#deprecated-claude-code-plugins-marketplace
- https://code.claude.com/docs/en/hooks#block-the-action-when-a-hook-fails
