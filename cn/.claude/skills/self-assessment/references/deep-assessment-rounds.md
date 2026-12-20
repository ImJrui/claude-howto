# Deep Assessment — Round Questions · 深度评估的各轮问题

The 5 rounds for Deep Assessment. Present one AskUserQuestion call per round (multi-select, max 4 options). Each round covers 2 feature areas with 2 options each. The scoring map for each round is duplicated in SKILL.md Step 2B so results can be computed without re-reading this file.<br>深度评估的 5 轮过程。每轮调用一次 AskUserQuestion（多选，最多 4 个选项）。每轮涉及 2 个功能区域，每个区域有 2 个选项。每轮的评分表被复制到 SKILL.md 步骤 2B 中，这样就可以在不重新阅读该文件的情况下计算结果了。

---

**Round 1 — Slash Commands & Memory** (header: "Commands")<br>**第一轮 — 斜杠命令 & 记忆** (标题: “命令”)

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Created a custom slash command or skill" — Written a SKILL.md file with frontmatter, or created .claude/commands/ files<br>“创建过自定义斜杠命令或技能”——编写过带有文件头的 SKILL.md 文件，或在 .claude/commands/ 中创建过文件
2. "Used dynamic context in commands" — Used `$ARGUMENTS`, `$0`/`$1`, backtick `!command` syntax, or `@file` references in skill/command files<br>“在命令中使用动态上下文” — 在技能/命令文件中使用 `$ARGUMENTS`、`$0`/`$1`、反引号 `!command` 语法或 `@file` 引用
3. "Set up project + personal memory" — Created both a project CLAUDE.md and personal ~/.claude/CLAUDE.md (or CLAUDE.local.md)<br>“建立项目与个人记忆”——同时创建了项目 CLAUDE.md 以及个人 ~/.claude/CLAUDE.md（或 CLAUDE.local.md）
4. "Used memory hierarchy features" — Understand how the 7 memory locations are concatenated into context (loaded root-down, CLAUDE.local.md appended after CLAUDE.md at each level, subdirectory files loaded on demand), used .claude/rules/ directory, path-specific rules, or @import syntax<br>“使用过记忆层级功能”——了解 7 个记忆位置如何合并到上下文中（从根目录向下加载，每一级都将 CLAUDE.local.md 追加在 CLAUDE.md 之后，子目录中的文件按需加载），并使用过 .claude/rules/ 目录、针对特定路径的规则或 @import 语法

**Scoring / 评分**：Options 1-2 → **Slash Commands** (0-2); Options 3-4 → **Memory** (0-2)<br>选项 1-2 → **斜杠命令** (0-2)；选项 3-4 → **记忆** (0-2)

---

**Round 2 — Skills & Hooks** (header: "Automation")<br>**第二轮 — 技能与钩子** （标题：“自动化”）

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Installed and used an auto-invoked skill" — A skill that triggers automatically based on its description, without manual /command invocation<br>“安装并使用了自动触发技能” — 这是一种根据其描述自动触发，无需手动调用 /command 的技能
2. "Controlled skill invocation behavior" — Used `disable-model-invocation`, `user-invocable`, or `context: fork` with agent field in SKILL.md frontmatter<br>“受控制的技能调用行为” — 在 SKILL.md 文件头元数据中使用 `disable-model-invocation`、`user-invocable` 或 `context: fork` 以及代理字段
3. "Set up a PreToolUse or PostToolUse hook" — Configured a hook that runs before/after tool execution (e.g., command validator, auto-formatter)<br>“设置 PreToolUse 或 PostToolUse 钩子” — 配置了一个在工具执行之前/之后运行的钩子（例如命令验证器、自动格式化工具）
4. "Used advanced hook features" — Configured prompt-type hooks, skill-frontmatter hooks, HTTP hooks, or hooks with custom JSON output (updatedInput, systemMessage)<br>“使用先进的钩子功能” — 配置了提示式钩子、技能前置钩子、HTTP 钩子，或具有自定义 JSON 输出的钩子（updatedInput、systemMessage）

**Scoring / 评分**：Options 1-2 → **Skills** (0-2); Options 3-4 → **Hooks** (0-2)<br>选项 1-2 → **技能** (0-2)；选项 3-4 → **钩子** (0-2)

---

**Round 3 — MCP & Subagents** (header: "Integration")<br>**第三轮 — MCP 与子代理** （标题：“集成”）

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Connected an MCP server and used its tools" — e.g., GitHub MCP for PRs/issues, database MCP for queries, or any external data source<br>连接了 MCP 服务器并使用了其工具——例如，用于处理问题与异常的 GitHub MCP，用于查询的数据库 MCP，或任何外部数据源
2. "Used advanced MCP features" — Project-scope .mcp.json, OAuth authentication, MCP resources with @mentions, Tool Search, or `claude mcp serve`<br>“使用先进的 MCP 功能” — 项目范围 .mcp.json，OAuth 认证，带有@提及的 MCP 资源，工具搜索，或 `claude mcp serve`
3. "Created or configured custom subagents" — Defined agents in .claude/agents/ with custom tools, model, or permissions<br>“创建或配置过自定义子代理”——在 .claude/agents/ 中定义过具有自定义工具、模型或权限的代理
4. "Used advanced subagent features" — Worktree isolation, persistent agent memory, background tasks with Ctrl+B, agent allowlists with `Agent(agent_type)` for an agent run as the main thread with `claude --agent` (the `Task(...)` form is a back-compat alias), or agent teams<br>“使用了先进的代理功能”——工作树隔离机制、持久的代理记忆、通过 Ctrl+B 执行后台任务、带有 `Agent(agent_type)` 的代理允许列表，代理以 `claude --agent` 作为主线程运行（`Task(...)` 形式只是兼容性的别名），或者代理团队模式

**Scoring / 评分**：Options 1-2 → **MCP** (0-2); Options 3-4 → **Subagents** (0-2)<br>选项 1-2 → **MCP** (0-2)；选项 3-4 → **子代理** (0-2)

---

**Round 4 — Checkpoints & Advanced Features** (header: "Power User")<br>**第四轮 — 检查点与高级功能** （标题：“高级用户”）

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Used checkpoints for safe experimentation" — Rewound to a checkpoint with Esc+Esc or /rewind, restored code and/or conversation, or used either Summarize option (summarize from here / summarize up to here)<br>“使用检查点进行安全实验” — 通过 Esc+Esc 或 /rewind 回到某个检查点，恢复代码和/或对话内容，或者选择总结选项（从此处开始总结 / 到此处为止总结）
2. "Used planning mode or extended thinking" — Activated planning via /plan, Shift+Tab, or --permission-mode plan; toggled extended thinking with Alt+T/Option+T on a model that allows it, or set reasoning depth with `/effort`<br>“使用规划模式或扩展思考” — 通过 /plan、Shift+Tab 或 --permission-mode 计划激活规划；在支持的情况下，使用 Alt+T/Option+T 切换扩展思考；通过 `/effort` 设置推理深度
3. "Configured permission modes" — Used any of the six modes — manual (config value `default`; shown as Manual since v2.1.200), acceptEdits, plan, auto, dontAsk, or bypassPermissions — via CLI flags, keyboard shortcuts, or settings (just starting in the built-in auto default doesn't count)<br>“配置权限模式”——可以使用六种模式中的任意一种：手动模式（配置值为 `default`；从 v2.1.200 起显示为 Manual 模式）、acceptEdits、规划模式、自动模式、dontAsk 或 bypassPermissions——这些模式可以通过命令行参数、键盘快捷键或设置来设定（仅从内置的自动默认模式开始设置的情况不计入在内）
4. "Used remote/desktop/web features" — Used `claude --remote-control`, `claude --cloud`, `/teleport`, `/desktop`, or worktrees with `claude -w`<br>“使用远程/桌面/网络功能” — 使用 `claude --remote-control`、`claude --cloud`、`/teleport`、`/desktop` 或带有 `claude -w` 的工作树

**Scoring / 评分**：Option 1 → **Checkpoints** (0-1); Options 2-4 → **Advanced Features** (0-3)<br>选项 1 → **检查点** (0-1); 选项 2-4 → **高级功能** (0-3)

---

**Round 5 — Plugins & CLI** (header: "Mastery")<br>**第 5 轮 — 插件与 CLI** （标题：“精通”）

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Installed or created a plugin" — Used a bundled plugin from marketplace, or created a .claude-plugin/ directory with plugin.json manifest<br>“安装或创建插件” —— 使用市场中的打包插件，或者创建包含 plugin.json 清单的.claude-plugin/目录
2. "Used plugin advanced features" — Plugin skills (`skills/` — the preferred form; namespaced `commands/` is legacy but still works), plugin hooks, plugin MCP servers, LSP configuration, or --plugin-dir flag for testing<br>“使用插件高级功能” — 插件技能（首选形式为 `skills/`；命名形式的 `commands/` 属于旧式方式，但仍然可用），插件钩子，插件 MCP 服务器，LSP 配置，或用于测试的 --plugin-dir 标志
3. "Used print mode in scripts or CI/CD" — Used `claude -p` with --output-format json, --max-turns, piped input, or integrated into GitHub Actions / CI pipelines<br>在脚本或 CI/CD 中使用打印模式”——使用 `claude -p` 与 --output-format json、--max-turns 输入流，或集成到 GitHub 操作/CI 管道中
4. "Used advanced CLI features" — Session resumption (-c/-r), --agents flag, --json-schema for structured output, --fallback-model, --from-pr, or batch processing loops<br>“使用先进的 CLI 功能” — 会话恢复（-c/-r）、--agents 标志、用于结构化输出的 --json-schema、--fallback-model、--from-pr 或批量处理循环

**Scoring / 评分**：Options 1-2 → **Plugins** (0-2); Options 3-4 → **CLI** (0-2)<br>选项 1-2 → **插件** (0-2)；选项 3-4 → **CLI** (0-2)

---

**Last Updated / 最后更新**：2026 年 10 月 18 日
**Claude Code Version / Claude Code 版本**：2.1.302
**Sources / 参考来源**
- https://code.claude.com/docs/en/memory
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/permission-modes
- https://code.claude.com/docs/en/checkpointing
- https://code.claude.com/docs/en/plugins-reference
- https://code.claude.com/docs/en/permission-modes#which-mode-a-session-starts-in
- https://code.claude.com/docs/en/hooks#hooks-in-skills-and-agents
- https://code.claude.com/docs/en/model-config#extended-thinking
