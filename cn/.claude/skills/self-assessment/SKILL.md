---
name: self-assessment
version: 2.5.10
description: "Comprehensive Claude Code self-assessment and learning path advisor. Runs a multi-category quiz covering 10 feature areas, produces a detailed skill profile with per-topic scores, identifies specific gaps, and generates a personalized learning path with prioritized next steps. Use when asked to \"assess my level\", \"take the quiz\", \"find my level\", \"where should I start\", \"what should I learn next\", \"check my skills\", \"skill check\", or \"level up\". — 全面评估 Claude Code 的掌握程度并推荐学习路线。通过覆盖 10 个功能领域的分类测验，给出各主题得分和详细的能力分析，找出具体不足，并生成个人学习路线，按优先级排列后续步骤。当用户提出“评估我的水平”“参加测验”“看看我是什么水平”“我该从哪里开始”“接下来该学什么”“检查我的技能”“技能测试”或“提升水平”等请求时使用。"
---

# Self-Assessment & Learning Path Advisor · 自我评估与学习路径顾问

Comprehensive interactive assessment that evaluates Claude Code proficiency across 10 feature areas, identifies specific skill gaps, and generates a personalized learning path to level up.<br>全面的互动评估能够评估 Claude Code 在 10 个领域的熟练程度，找出具体的技能短板，并生成个性化的学习路径以提升水平。

## Instructions · 操作说明

### Step 1: Welcome & Choose Assessment Mode · 步骤 1：欢迎与评估模式选择

Present the user with a choice of assessment depth:<br>向用户提供不同评估深度的选择：

Use AskUserQuestion with these options:<br>使用 AskUserQuestion 并采用这些选项：
- **Quick Assessment** — "2 multi-select questions (8 items), ~2 minutes. Determines your overall level (Beginner/Intermediate/Advanced) and gives a learning path."<br>**快速评估** — “2 个多选题（共 8 项），大约需要 2 分钟时间。这些题目能确定你的整体水平（初学者/中级/高级），并为你提供学习路径。”
- **Deep Assessment** — "5 categories with detailed questions, ~5 minutes. Gives per-topic skill scores, identifies specific gaps, and builds a prioritized learning path."<br>**深度评估** — 5 个类别，包含详细问题，约 5 分钟时间。每个主题都会给出技能得分，识别具体不足，并制定优先学习路径。

If user chooses **Quick Assessment**, go to Step 2A.<br>如果用户选择**快速评估**，请进入步骤 2A。
If user chooses **Deep Assessment**, go to Step 2B.<br>如果用户选择**深度评估**，请进入步骤 2B。

---

### Step 2A: Quick Assessment · 步骤 2A：快速评估

Present TWO multi-select questions (AskUserQuestion supports max 4 options each):<br>现在给出两个多选题（每个 AskUserQuestion 最多支持 4 个选项）：

**Question 1** (header: "Basics") / **问题 1**（标题：“基础”）：
"Part 1/2: Which of these Claude Code skills do you already have?"<br>第 1/2 部分：你已经拥有哪些 Claude Code 技能？
Options / 选项：
1. "Start Claude Code and chat" — I can run `claude` and interact with it<br>“启动 Claude Code 并聊天”——我可以运行 `claude` 并与其互动
2. "Created/edited CLAUDE.md" — I have set up project or user memory<br>“创建/编辑了 CLAUDE.md” — 我已设置项目或用户记忆
3. "Used 3+ slash commands" — e.g., /help, /compact, /model, /clear<br>“使用了 3 个以上斜杠命令” — 例如：/help、/compact、/model、/clear
4. "Created custom command/skill" — Written a SKILL.md or custom command file<br>“创建自定义命令/技能” — 编写 SKILL.md 或自定义命令文件

**Question 2** (header: "Advanced"): / **问题 2**（标题：“高级”）：
"Part 2/2: Which of these advanced skills do you have?"<br>“第 2/2 部分：你拥有哪些高级技能？”
Options / 选项：
1. "Configured an MCP server" — e.g., GitHub, database, or other external data source<br>“配置了 MCP 服务器”——例如 GitHub、数据库或其他外部数据源
2. "Set up hooks" — Configured hooks in a settings file (e.g. ~/.claude/settings.json or .claude/settings.json)<br>“设置钩子” — 在设置文件中配置钩子（例如 ~/.claude/settings.json 或 .claude/settings.json）
3. "Created/used subagents" — Used .claude/agents/ for task delegation<br>“创建或使用过子代理”——使用 .claude/agents/ 委派任务
4. "Used print mode (claude -p)" — Used `claude -p` for non-interactive or CI/CD use<br>“使用打印模式（claude -p）” — 使用 `claude -p` 模式用于非交互或 CI/CD 场景

**Scoring / 评分**：
- 0-2 total = Level 1: Beginner / 0-2 总计 = 一级：初学者
- 3-5 total = Level 2: Intermediate / 3-5 总计 = 二级：中级
- 6-8 total = Level 3: Advanced / 6-8 总计 = 3 级：高级

Go to Step 3 with the level result, listing which specific items were NOT checked as gaps.<br>根据等级结果进入第三步，列出那些未被检查为空白项的具体项目。

---

### Step 2B: Deep Assessment · 步骤 2B：深度评估

Present 5 rounds of questions, one AskUserQuestion call per round. Each round covers 2 related feature areas. Use multi-select for all rounds.<br>现在进行 5 轮提问，每轮进行一次 AskUserQuestion 调用。每轮涵盖 2 个相关的功能领域。所有轮次都使用多选功能。

**IMPORTANT / 重要**：AskUserQuestion supports max 4 options per question. Each round has exactly 1 question with 4 options covering 2 topics (2 options per topic).<br>AskUserQuestion 每个问题最多支持 4 个选项。每一轮中恰好有 1 个问题，包含 4 个选项，涵盖 2 个主题（每个主题对应 2 个选项）。

---

**Round 1 — Slash Commands & Memory** (header: "Commands")<br>**第一轮 — 斜杠命令 & 记忆** (标题: “命令”)

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Created a custom slash command or skill" — Written a SKILL.md file with frontmatter, or created .claude/commands/ files<br>“创建过自定义斜杠命令或技能”——编写过带有文件头的 SKILL.md 文件，或在 .claude/commands/ 中创建过文件
2. "Used dynamic context in commands" — Used `$ARGUMENTS`, `$0`/`$1`, backtick `!command` syntax, or `@file` references in skill/command files<br>“在命令中使用动态上下文” — 在技能/命令文件中使用 `$ARGUMENTS`、`$0`/`$1`、反引号 `!command` 语法或 `@file` 引用
3. "Set up project + personal memory" — Created both a project CLAUDE.md and personal ~/.claude/CLAUDE.md (or CLAUDE.local.md)<br>“建立项目与个人记忆”——同时创建了项目 CLAUDE.md 以及个人 ~/.claude/CLAUDE.md（或 CLAUDE.local.md）
4. "Used memory hierarchy features" — Understand how the 7 memory locations are concatenated into context (loaded root-down, CLAUDE.local.md appended after CLAUDE.md at each level, subdirectory files loaded on demand), used .claude/rules/ directory, path-specific rules, or @import syntax<br>“使用过记忆层级功能”——了解 7 个记忆位置如何合并到上下文中（从根目录向下加载，每一级都将 CLAUDE.local.md 追加在 CLAUDE.md 之后，子目录中的文件按需加载），并使用过 .claude/rules/ 目录、针对特定路径的规则或 @import 语法

**Scoring for Round 1 / 第一轮评分**：
- Options 1-2 map to **Slash Commands** (0-2 points)<br>选项 1-2 对应**斜杠命令**（0-2 分）
- Options 3-4 map to **Memory** (0-2 points)<br>选项 3-4 对应**记忆**（0-2 分）

---

**Round 2 — Skills & Hooks** (header: "Automation")<br>**第二轮 — 技能与钩子** （标题：“自动化”）

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Installed and used an auto-invoked skill" — A skill that triggers automatically based on its description, without manual /command invocation<br>“安装并使用了自动触发技能” — 这是一种根据其描述自动触发，无需手动调用 /command 的技能
2. "Controlled skill invocation behavior" — Used `disable-model-invocation`, `user-invocable`, or `context: fork` with agent field in SKILL.md frontmatter<br>“受控制的技能调用行为” — 在 SKILL.md 文件头元数据中使用 `disable-model-invocation`、`user-invocable` 或 `context: fork` 以及代理字段
3. "Set up a PreToolUse or PostToolUse hook" — Configured a hook that runs before/after tool execution (e.g., command validator, auto-formatter)<br>“设置 PreToolUse 或 PostToolUse 钩子” — 配置了一个在工具执行之前/之后运行的钩子（例如命令验证器、自动格式化工具）
4. "Used advanced hook features" — Configured prompt-type hooks, skill-frontmatter hooks, HTTP hooks, or hooks with custom JSON output (updatedInput, systemMessage)<br>“使用先进的钩子功能” — 配置了提示式钩子、技能前置钩子、HTTP 钩子，或具有自定义 JSON 输出的钩子（updatedInput、systemMessage）

**Scoring for Round 2 / 第二轮评分**：
- Options 1-2 map to **Skills** (0-2 points)<br>选项 1-2 对应**技能**（0-2 分）
- Options 3-4 map to **Hooks** (0-2 points) / 选项 3-4 对应**钩子**（0-2 分）

---

**Round 3 — MCP & Subagents** (header: "Integration")<br>**第三轮 — MCP 与子代理** （标题：“集成”）

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Connected an MCP server and used its tools" — e.g., GitHub MCP for PRs/issues, database MCP for queries, or any external data source<br>连接了 MCP 服务器并使用了其工具——例如，用于处理问题与异常的 GitHub MCP，用于查询的数据库 MCP，或任何外部数据源
2. "Used advanced MCP features" — Project-scope .mcp.json, OAuth authentication, MCP resources with @mentions, Tool Search, or `claude mcp serve`<br>“使用先进的 MCP 功能” — 项目范围 .mcp.json，OAuth 认证，带有@提及的 MCP 资源，工具搜索，或 `claude mcp serve`
3. "Created or configured custom subagents" — Defined agents in .claude/agents/ with custom tools, model, or permissions<br>“创建或配置过自定义子代理”——在 .claude/agents/ 中定义过具有自定义工具、模型或权限的代理
4. "Used advanced subagent features" — Worktree isolation, persistent agent memory, background tasks with Ctrl+B, agent allowlists with `Agent(agent_type)` for an agent run as the main thread with `claude --agent` (the `Task(...)` form is a back-compat alias), or agent teams<br>“使用了先进的代理功能”——工作树隔离机制、持久的代理记忆、通过 Ctrl+B 执行后台任务、带有 `Agent(agent_type)` 的代理允许列表，代理以 `claude --agent` 作为主线程运行（`Task(...)` 形式只是兼容性的别名），或者代理团队模式

**Scoring for Round 3 / 第三轮评分**：
- Options 1-2 map to **MCP** (0-2 points) / 选项 1-2 对应**MCP**（0-2 分）
- Options 3-4 map to **Subagents** (0-2 points)<br>选项 3-4 对应**子代理**（0-2 分）

---

**Round 4 — Checkpoints & Advanced Features** (header: "Power User")<br>**第四轮 — 检查点与高级功能** （标题：“高级用户”）

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Used checkpoints for safe experimentation" — Rewound to a checkpoint with Esc+Esc or /rewind, restored code and/or conversation, or used either Summarize option (summarize from here / summarize up to here)<br>“使用检查点进行安全实验” — 通过 Esc+Esc 或 /rewind 回到某个检查点，恢复代码和/或对话内容，或者选择总结选项（从此处开始总结 / 到此处为止总结）
2. "Used planning mode or extended thinking" — Activated planning via /plan, Shift+Tab, or --permission-mode plan; toggled extended thinking with Alt+T/Option+T on a model that allows it, or set reasoning depth with `/effort`<br>“使用规划模式或扩展思考” — 通过 /plan、Shift+Tab 或 --permission-mode 计划激活规划；在支持的情况下，使用 Alt+T/Option+T 切换扩展思考；通过 `/effort` 设置推理深度
3. "Configured permission modes" — Used any of the six modes — manual (config value `default`; shown as Manual since v2.1.200), acceptEdits, plan, auto, dontAsk, or bypassPermissions — via CLI flags, keyboard shortcuts, or settings (just starting in the built-in auto default doesn't count)<br>“配置权限模式”——可以使用六种模式中的任意一种：手动模式（配置值为 `default`；从 v2.1.200 起显示为 Manual 模式）、acceptEdits、规划模式、自动模式、dontAsk 或 bypassPermissions——这些模式可以通过命令行参数、键盘快捷键或设置来设定（仅从内置的自动默认模式开始设置的情况不计入在内）
4. "Used remote/desktop/web features" — Used `claude --remote-control`, `claude --cloud`, `/teleport`, `/desktop`, or worktrees with `claude -w`<br>“使用远程/桌面/网络功能” — 使用 `claude --remote-control`、`claude --cloud`、`/teleport`、`/desktop` 或带有 `claude -w` 的工作树

**Scoring for Round 4 / 第四轮评分**：
- Option 1 maps to **Checkpoints** (0-1 point)<br>选项 1 对应为**检查点**（0-1 分）
- Options 2-4 map to **Advanced Features** (0-3 points)<br>选项 2-4 对应**高级功能**（0-3 分）

---

**Round 5 — Plugins & CLI** (header: "Mastery")<br>**第 5 轮 — 插件与 CLI** （标题：“精通”）

"Which of these have you done? Select all that apply."<br>“其中你做了哪些？请选择所有适用的选项。”
Options / 选项：
1. "Installed or created a plugin" — Used a bundled plugin from marketplace, or created a .claude-plugin/ directory with plugin.json manifest<br>“安装或创建插件” —— 使用市场中的打包插件，或者创建包含 plugin.json 清单的.claude-plugin/目录
2. "Used plugin advanced features" — Plugin skills (`skills/` — the preferred form; namespaced `commands/` is legacy but still works), plugin hooks, plugin MCP servers, LSP configuration, or --plugin-dir flag for testing<br>“使用插件高级功能” — 插件技能（首选形式为 `skills/`；命名形式的 `commands/` 属于旧式方式，但仍然可用），插件钩子，插件 MCP 服务器，LSP 配置，或用于测试的 --plugin-dir 标志
3. "Used print mode in scripts or CI/CD" — Used `claude -p` with --output-format json, --max-turns, piped input, or integrated into GitHub Actions / CI pipelines<br>在脚本或 CI/CD 中使用打印模式”——使用 `claude -p` 与 --output-format json、--max-turns 输入流，或集成到 GitHub 操作/CI 管道中
4. "Used advanced CLI features" — Session resumption (-c/-r), --agents flag, --json-schema for structured output, --fallback-model, --from-pr, or batch processing loops<br>“使用先进的 CLI 功能” — 会话恢复（-c/-r）、--agents 标志、用于结构化输出的 --json-schema、--fallback-model、--from-pr 或批量处理循环

**Scoring for Round 5 / 第五轮评分**：
- Options 1-2 map to **Plugins** (0-2 points)<br>选项 1-2 对应**插件**（0-2 分）
- Options 3-4 map to **CLI** (0-2 points) / 选项 3-4 对应**CLI**（0-2 分）

---

### Step 3: Calculate & Present Results · 步骤 3：计算并展示结果

#### 3A: For Quick Assessment · 3A：用于快速评估

Count total selections and determine level. Then present:<br>统计选中的选项总数，确定等级并展示结果：

```markdown
## Claude Code Skill Assessment Results — Claude Code 技能评估结果

### Your Level: [Level 1: Beginner / Level 2: Intermediate / Level 3: Advanced] — 你的水平：[一级初学者 / 二级中级 / 三级高级]

You checked **N/8** items. — 你勾选了 N/8 项。

[One-line motivational summary based on level] — [根据水平给出一句鼓励]

### Your Skill Profile — 你的技能概况

| Area — 领域 | Status — 状态 |
|------|--------|
| Basic CLI & Conversations — CLI 基础与对话 | [Checked/Gap] — [已勾选 / 待补习] |
| CLAUDE.md & Memory — CLAUDE.md 与记忆 | [Checked/Gap] — [已勾选 / 待补习] |
| Slash Commands (built-in) — 内置斜杠命令 | [Checked/Gap] — [已勾选 / 待补习] |
| Custom Commands & Skills — 自定义命令和技能 | [Checked/Gap] — [已勾选 / 待补习] |
| MCP Servers — MCP 服务器 | [Checked/Gap] — [已勾选 / 待补习] |
| Hooks — 钩子 | [Checked/Gap] — [已勾选 / 待补习] |
| Subagents — 子代理 | [Checked/Gap] — [已勾选 / 待补习] |
| Print Mode & CI/CD — 打印模式与 CI/CD | [Checked/Gap] — [已勾选 / 待补习] |

### Identified Gaps — 识别出的知识缺口

[For each unchecked item, provide a 1-line description of what to learn and a link to the tutorial] — [针对每个未勾选项，用一句话说明要学什么，并附上教程链接]

### Your Personalized Learning Path — 个性化学习路线

[Output the level-specific learning path — see Step 4] — [按水平给出学习路线，见第 4 步]
```

#### 3B: For Deep Assessment · 3B：用于深入评估

Calculate per-topic scores from the 5 rounds. Each topic gets 0-2 points, except Advanced Features (0-3) and Checkpoints (0-1). Then present:<br>根据 5 轮答题情况计算各主题得分。高级功能为 0–3 分，检查点为 0–1 分，其余主题各为 0–2 分。然后展示结果：

```markdown
## Claude Code Skill Assessment Results — Claude Code 技能评估结果

### Overall Level: [Level 1 / Level 2 / Level 3] — 整体水平：[一级 / 二级 / 三级]

**Total Score: N/20 points** — 总分 N/20

[One-line motivational summary] — [一句鼓励性的总结]

### Your Skill Profile — 你的技能概况

| Feature Area — 功能领域 | Score — 得分 | Mastery — 掌握程度 | Status — 状态 |
|-------------|-------|---------|--------|
| Slash Commands — 斜杠命令 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Memory — 记忆 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Skills — 技能 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Hooks — 钩子 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| MCP | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Subagents — 子代理 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Checkpoints — 检查点 | N/1 | [None/Proficient] — [未掌握 / 熟练] | [Learn/Mastered] — [学习 / 已掌握] |
| Advanced Features — 高级功能 | N/3 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Plugins — 插件 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| CLI | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |

**Mastery key:** 0 = None, 1 = Basic, 2 = Proficient — 掌握程度说明：0 分为未掌握，1 分为基础，2 分为熟练

### Strength Areas — 优势领域
[List topics with score 2/2 — these are mastered] — [列出得到 2/2 分的主题，这些内容已经掌握]

### Priority Gaps (Learn Next) — 优先补习的内容
[List topics with score 0 — these need attention first, ordered by dependency] — [按依赖关系排列得分为 0 的主题，优先学习这些内容]

### Review Areas — 需要复习的领域
[List topics with score 1/2 — basics known but advanced features not yet used] — [列出得到 1/2 分的主题，已掌握基础但尚未使用高级功能]

### Your Personalized Learning Path — 个性化学习路线

[Output gap-specific learning path — see Step 4] — [针对知识缺口给出学习路线，见第 4 步]
```

**Overall level calculation for Deep Assessment / 深度评估的整体水平计算**：
- 0-6 total points = Level 1: Beginner / 0-6 分总得分 = 1 级：初学者
- 7-13 total points = Level 2: Intermediate / 7-13 分总得分 = 2 级：中级
- 14-20 total points = Level 3: Advanced / 14-20 分总分 = 3 级：高级

---

### Step 4: Generate Personalized Learning Path · 步骤 4：生成个性化学习路径

Based on the assessment results, generate a learning path that is specific to the user's gaps. Do NOT just repeat the generic level path — adapt it.<br>根据评估结果，生成针对用户不足点的学习路径。不要只是重复通用的学习路径——要对其进行调整。

#### Rules for Path Generation · 路径生成规则

1. **Skip mastered topics / 跳过已掌握的课题**：If a topic scored 2/2, do not include it in the path.<br>如果某个主题得分为 2/2，则不要将其包含在路径中。
2. **Prioritize by dependency order / 按依赖顺序进行优先级排序**：Slash Commands before Skills, Memory before Subagents, etc. The dependency order is:<br>斜杠命令在技能之前，记忆在子代理之前等。依赖顺序为：
   - Slash Commands (no deps) -> Skills (depends on Slash Commands)<br>斜杠命令 (无依赖) -> 技能 (依赖于斜杠命令)
   - Memory (no deps) -> Subagents (depends on Memory)<br>记忆 (不依赖) -> 子代理 (依赖于记忆)
   - CLI Basics (no deps) -> CLI Mastery (depends on all)<br>CLI 基础（无需依赖） -> CLI 精通（依赖所有内容）
   - Checkpoints (no deps) / 检查点（无依赖）
   - Hooks (depends on Slash Commands) / 钩子（取决于斜杠命令）
   - MCP (no deps) -> Plugins (depends on MCP, Skills, Hooks)<br>MCP（不依赖） -> 插件（依赖 MCP、技能、钩子）
   - Advanced Features (depends on all previous) / 高级功能（取决于之前的所有功能）
3. **For score 1/2 topics / 得分为 1/2 的主题**：Recommend the "deep dive" — link to the specific advanced section they're missing.<br>推荐“深入探索”——指向他们缺少的具体高级内容部分。
4. **Estimate time / 估算时间**：Sum only the topics they need to learn/review. / 只列出他们需要学习/复习的主题。
5. **Group into phases / 按阶段分组**：Organize remaining topics into logical phases of 2-3 topics each.<br>将剩余的主题按每 2-3 个主题一个的逻辑阶段进行整理。

#### Path Output Format · 路径输出格式

```markdown
### Your Personalized Learning Path — 个性化学习路线

**Estimated time**: ~N hours (adjusted for your current skills) — 预计用时约 N 小时，按当前水平调整

#### Phase 1: [Phase Name] (~N hours) — 阶段 1：[阶段名称]（约 N 小时）
[Only if they have gaps in these areas] — [仅在这些领域有知识缺口时加入]

**[Topic Name]** — [Learn from scratch / Deep dive into advanced features] — [主题名称]：[从头学习 / 深入学习高级功能]
- Tutorial: [link to tutorial directory] — 教程：[教程目录链接]
- Focus on: [specific sections/concepts they need] — 重点：[需要学习的章节或概念]
- Key exercise: [one concrete exercise to do] — 核心练习：[一项具体练习]
- You'll know it's done when: [specific success criterion] — 完成标准：[具体的成功判据]

**[Topic Name]** — ... — [主题名称]……

---

#### Phase 2: [Phase Name] (~N hours) — 阶段 2：[阶段名称]（约 N 小时）
...

---

### Recommended Practice Projects — 推荐练习项目

Based on your gaps, try these real-world exercises to solidify your learning: — 针对薄弱环节，通过以下实际项目巩固所学。

1. **[Project name]**: [1-line description combining 2-3 gap topics] — [项目名称]：[用一句话介绍结合 2–3 个薄弱主题的项目]
2. **[Project name]**: [1-line description] — [项目名称]：[一句话描述]
3. **[Project name]**: [1-line description] — [项目名称]：[一句话描述]
```

#### Topic-Specific Recommendations · 分主题学习建议

Use these specific recommendations when a topic is a gap:<br>针对各主题的薄弱环节，给出以下具体建议：

**Slash Commands (score 0) / 斜杠命令（得分 0）**：
- Tutorial / 教程：[01-slash-commands/](../../../01-slash-commands/)
- Focus on: Built-in commands reference, creating your first SKILL.md, `$ARGUMENTS` syntax<br>学习重点：内置命令参考，创建你的第一个 SKILL.md、`$ARGUMENTS` 语法
- Key exercise: Create a `/optimize` command and test it<br>关键练习：创建 `/optimize` 命令并测试它
- Done when: You can create a custom skill with arguments and dynamic context<br>完成标准：你可以创建带有参数和动态上下文的自定义技能

**Slash Commands (score 1 — review) / 斜杠命令（得分 1，建议复习）**：
- Focus on: Dynamic context with the ``!`command` `` syntax, `@file` references, `disable-model-invocation` vs `user-invocable` control<br>学习重点：使用 ``!`command` `` 语法注入动态上下文、通过 `@file` 引用文件，以及 `disable-model-invocation` 和 `user-invocable` 对调用方式的控制
- Done when: You can create a skill that injects live command output and controls its own invocation behavior<br>完成标准：你可以创建一个能够注入实时命令输出并控制自身调用行为的技能

**Memory (score 0) / 记忆（得分 0）**：
- Tutorial / 教程：[02-memory/](../../../02-memory/)
- Focus on: CLAUDE.md creation, `/init` and `/memory` commands, and the difference from auto memory (asking Claude to remember something saves it to auto memory; to put it in CLAUDE.md, say "add this to CLAUDE.md" or edit via `/memory` — the old `#` shortcut was removed)<br>学习重点：CLAUDE.md 的创建、`/init` 和 `/memory` 命令，以及与自动记忆的区别（让 Claude 记住某件事即可将其保存到自动记忆中；要将其放入 CLAUDE.md 中，可以说“将此内容添加到 CLAUDE.md 中”，或通过 `/memory` 进行编辑——旧的 `#` 快捷方式已被移除）
- Key exercise: Create a project CLAUDE.md with your coding standards<br>关键练习：按照你的编码规范创建一个项目 CLAUDE.md
- Done when: Claude remembers your preferences across sessions<br>完成标准：当 Claude 能记住你在不同会话中的偏好设置时

**Memory (score 1 — review) / 记忆（得分 1，建议复习）**：
- Focus on: the 7 memory locations and how they are concatenated into context (loaded root-down, not overridden), .claude/rules/ directory with path-specific rules, `@import` syntax (max depth 4), Auto Memory MEMORY.md (Claude loads its first 200 lines or 25 KB, whichever comes first — a load cap, not a file-size limit), on-demand files (subdirectory CLAUDE.md, path-scoped rules) truncated past a per-file size limit since v2.1.309<br>学习重点：7 个记忆位置以及它们如何合并到上下文中（从根目录向下加载，彼此不会覆盖），.claude/rules/ 目录及针对特定路径的规则，`@import` 语法（最大深度为 4），自动记忆 MEMORY.md（Claude 只加载前 200 行或 25 KB，以先达到的限制为准。这是加载上限，不限制文件大小），以及自 v2.1.309 起按需加载的文件（子目录 CLAUDE.md、按路径限定的规则）超过单文件大小限制时会被截断
- Done when: You have modular rules for different directories and understand how every memory file is concatenated into context<br>完成标准：你拥有针对不同目录的模块化规则，并且明白每个记忆文件是如何被组合成整体内容的

**Skills (score 0) / 技能（得分 0）**：
- Tutorial / 教程：[03-skills/](../../../03-skills/)
- Focus on: SKILL.md format, auto-invocation via description field, progressive disclosure (3 loading levels)<br>重点在于：SKILL.md 格式，通过描述字段自动调用，渐进式显示（3 种加载级别）
- Key exercise: Install `03-skills/code-review-specialist` and verify it auto-triggers<br>关键操作：安装 `03-skills/code-review-specialist`，并确认其能自动触发
- Done when: A skill automatically activates based on conversation context<br>完成标准：根据对话上下文，一项技能会自动激活

**Skills (score 1 — review) / 技能（得分 1，建议复习）**：
- Focus on: `context: fork` with `agent` field for subagent execution, `disable-model-invocation` vs `user-invocable`, the skill-listing budget (1% of the context window, fallback 8,000 characters; each entry's `description` + `when_to_use` capped at 1,536 characters by default via `skillListingMaxDescChars`), bundled resources (scripts/, references/, assets/)<br>学习重点：`context: fork` 与 `agent` 字段用于子代理执行；`disable-model-invocation` 与 `user-invocable` 的关系；技能列表的预算（占上下文窗口的 1%，无法确定时按 8,000 个字符计算，每一项的 `description` + `when_to_use` 通过 `skillListingMaxDescChars` 限制在 1,536 个字符以内）；随附资源（scripts/、references/、assets/）
- Done when: You can create a skill that runs in a subagent with forked context<br>完成标准：你可以创建一个在子代理中运行、且拥有独立上下文的技能

**Hooks (score 0) / 钩子（得分 0）**：
- Tutorial / 教程：[06-hooks/](../../../06-hooks/)
- Focus on: Configuration structure (matcher + hooks array), PreToolUse/PostToolUse events, exit codes (0=success, 2=block), JSON input/output format<br>学习重点：配置结构（匹配器 + 钩子数组）、PreToolUse/PostToolUse 事件、退出码（0=成功，2=阻塞），JSON 输入/输出格式
- Key exercise: Create a PreToolUse hook that validates Bash commands<br>关键练习：创建一种 PreToolUse 钩子来验证 Bash 命令
- Done when: A hook blocks dangerous commands before execution<br>执行时间：在执行之前，一个钩子会阻止执行危险的命令

**Hooks (score 1 — review) / 钩子（得分 1，建议复习）**：
- Focus on: All 35 hook events (including PreSkillShellCommand, Interrupt, PostToolUseFailure, StopFailure, TaskCreated, CwdChanged, FileChanged, PostCompact, Elicitation, ElicitationResult, Setup, UserPromptExpansion, MessageDisplay, PreModelSwitch, PostModelSwitch — the last two added in v2.1.251), 5 hook types (command, http, mcp_tool, prompt, agent — agent hooks are experimental and may change), hooks in SKILL.md frontmatter (they persist for the session after invocation; subagent-frontmatter hooks end with the subagent), HTTP hooks with allowedEnvVars, `onFailure: "block"` to block the action when a command or HTTP hook (v2.1.295+) or an `mcp_tool` hook (v2.1.328+) fails, `CLAUDE_ENV_FILE` for SessionStart, Setup, CwdChanged and FileChanged<br>学习重点：所有 35 种钩子事件（包括 PreSkillShellCommand、Interrupt、PostToolUseFailure、StopFailure、TaskCreated、CwdChanged、FileChanged、PostCompact、Elicitation、ElicitationResult、Setup、UserPromptExpansion、MessageDisplay、PreModelSwitch、PostModelSwitch——后者是在 v2.1.251 中新增的）；5 种钩子类型（命令、http、mcp_tool、提示词、代理——代理钩子为实验性，可能发生变化）；SKILL.md 前序中的钩子（这些钩子在调用后仍持续存在；子代理前序中的钩子则会在子代理中结束）；带有 allowedEnvVars、`onFailure: "block"` 的 HTTP 钩子，用于在命令或 HTTP 钩子（v2.1.295+）或 `mcp_tool` 钩子（v2.1.328+）失败时阻止该操作；`CLAUDE_ENV_FILE` 用于 SessionStart、Setup、CwdChanged 和 FileChanged
- Done when: You can create a prompt-based Stop hook and a hook in a skill's frontmatter (and you know it stays registered for the rest of the session)<br>完成标准：你可以创建一个基于提示的“停止”钩子，并在技能的文件头元数据中添加一个钩子（你知道该钩子会在后续会话中仍然被保留）

**MCP (score 0) / MCP（得分 0）**：
- Tutorial / 教程：[05-mcp/](../../../05-mcp/)
- Focus on: `claude mcp add` command, transport types (`http` recommended, `stdio`, `ws` for push-style servers, and the deprecated `sse` — note `--transport` does not accept `ws`, so add WebSocket servers with `claude mcp add-json`), GitHub MCP setup, environment variable expansion<br>学习重点：`claude mcp add` 命令、传输类型（推荐使用 `http`，对于推送式服务器则使用 `stdio` 和 `ws`，已废弃的 `sse`——注意 `--transport` 不接受 `ws`，因此应添加 WebSocket 服务器并使用 `claude mcp add-json`）；GitHub MCP 设置、环境变量展开
- Key exercise: Add GitHub MCP server and query PRs<br>关键操作：添加 GitHub MCP 服务器并查询 PRs
- Done when: You can query live data from an external service via MCP<br>执行时间：可以通过 MCP 从外部服务查询实时数据

**MCP (score 1 — review) / MCP（得分 1，建议复习）**：
- Focus on: Project-scope .mcp.json (each user approves it on first use; workspace trust applies), OAuth 2.0 auth, MCP resources with `@server:resource` mentions, Tool Search (ENABLE_TOOL_SEARCH; on by default, including behind a custom `ANTHROPIC_BASE_URL` gateway since v2.1.304), `claude mcp serve`, output limits (10,000 tokens warning; 25,000 tokens default max via `MAX_MCP_OUTPUT_TOKENS`; 50,000 characters disk-persistence threshold)<br>学习重点：项目级 .mcp.json（每位用户首次使用时都要批准，受工作区信任设置约束），OAuth 2.0 身份验证，使用 `@server:resource` 提及 MCP 资源，工具搜索（ENABLE_TOOL_SEARCH，默认开启，自 v2.1.304 起通过自定义 `ANTHROPIC_BASE_URL` 网关时也默认开启），`claude mcp serve`，以及输出限制（10,000 token 时警告，通过 `MAX_MCP_OUTPUT_TOKENS` 设置的默认上限为 25,000 token，持久化到磁盘的阈值为 50,000 个字符）
- Done when: You have a project .mcp.json and understand how tool search defers MCP tools by default and what `ENABLE_TOOL_SEARCH=auto`/`false` change<br>完成标准：你有一个项目 .mcp.json，并且了解工具搜索默认情况下会延迟使用 MCP 工具，以及 `ENABLE_TOOL_SEARCH=auto`/`false` 会发生什么变化

**Subagents (score 0) / 子代理（得分 0）**：
- Tutorial / 教程：[04-subagents/](../../../04-subagents/)
- Focus on: Agent file format (.claude/agents/*.md), built-in agents (Explore, Plan, general-purpose, claude, statusline-setup, claude-code-guide), tools/model/permissionMode config, spawn limits (depth default 3 since v2.1.219, concurrency default 20, and the 200-per-session spawn cap removed in v2.1.224)<br>学习重点：代理文件格式（.claude/agents/*.md），内置代理（Explore、Plan、general-purpose、claude、statusline-setup、claude-code-guide），tools/model/permissionMode 配置，生成限制（自 v2.1.219 起，默认深度为 3；并发数默认为 20；而每会话 200 次的生成上限在 v2.1.224 中已被移除）
- Key exercise: Create a code-reviewer subagent and test delegation<br>关键练习：创建代码审查子代理，并测试委托功能
- Done when: Claude delegates code review to your custom agent<br>完成标准：Claude 将代码审查委托给你的自定义代理

**Subagents (score 1 — review) / 子代理（得分 1，建议复习）**：
- Focus on: Worktree isolation (`isolation: worktree`), persistent agent memory (`memory` field with scopes), background agents (Ctrl+B to background; Ctrl+X Ctrl+K twice to stop them all), agent allowlists with `Agent(agent_type)` for a main-thread agent started with `claude --agent` (`Task(...)` remains a back-compat alias; in a subagent's own `tools` the type list is ignored), agent teams (`--teammate-mode`)<br>学习重点：工作线程的隔离（`isolation: worktree`），持续的代理记忆（带有范围的 `memory` 字段），后台代理（使用 Ctrl+B 设置为后台；使用 Ctrl+X 和 Ctrl+K 各两次来停止所有后台代理），包含 `Agent(agent_type)` 的代理允许列表，以 `claude --agent` 开始的主线程代理（`Task(...)` 只是一种兼容别名；在子代理的 `tools` 中，类型列表被忽略），代理团队（`--teammate-mode`）
- Done when: You have a subagent with persistent memory running in worktree isolation<br>完成标准：当有一个具有持久记忆的子代理在工作树环境中运行时

**Checkpoints (score 0) / 检查点（得分 0）**：
- Tutorial / 教程：[08-checkpoints/](../../../08-checkpoints/)
- Focus on: Esc+Esc and /rewind access, 6 rewind options (restore code and conversation, restore conversation, restore code, summarize from here, summarize up to here, never mind) — the two Summarize options are hidden when `DISABLE_COMPACT` is set, limitations — files changed only by Bash commands are untracked (once Claude has edited a file with its file editing tools, `/rewind` also undoes changes that Bash commands make to that file afterward; since v2.1.309, `sed -i` is treated like any other Bash edit), subagent edits (except a foreground `context: fork` skill), edits made outside Claude Code are normally untracked (unless they touch a file this session also edited, in which case a code restore can overwrite them), and symlinked/hard-linked paths are skipped on restore<br>重点在于：Esc+Esc 和 /rewind 访问方式，有 6 种回放选项（恢复代码和对话、恢复对话、恢复代码、从这里开始总结、到此为止总结、无需处理）——当 `DISABLE_COMPACT` 被设置为开启状态时，这两个“总结”选项会被隐藏，此外还有局限性——仅通过 Bash 命令修改的文件无法被追踪（一旦 Claude 使用文件编辑工具修改了某个文件，`/rewind` 还会撤销 Bash 命令对该文件所做的修改；从 v2.1.309 开始，`sed -i` 就被视为普通的 Bash 编辑内容。子代理编辑内容（除了前台 `context: fork` 技能）以及未在 Claude Code 中进行的编辑内容通常不会被跟踪（除非这些编辑内容涉及到本次会话中编辑过的文件，此时代码恢复操作可能会覆盖这些编辑内容）。此外，符号链接/硬链接路径在恢复过程中会被忽略
- Key exercise: Make experimental changes, then rewind to restore<br>关键练习：进行实验性调整，然后回退原状以恢复
- Done when: You can confidently experiment knowing you can rewind<br>完成标准：你可以放心尝试，因为你知道可以回退过去

**Advanced Features (score 0) / 高级功能（得分 0）**：
- Tutorial / 教程：[09-advanced-features/](../../../09-advanced-features/)
- Focus on: Planning mode (/plan or Shift+Tab), permission modes (6 types: manual — config value `default`, shown as Manual since v2.1.200 — acceptEdits, plan, auto, dontAsk, bypassPermissions), extended thinking (Alt+T/Option+T toggle — no effect on Opus 5.5 (the default model), Sonnet 5.5, Haiku 5.5, or the Fable models, where thinking stays on), and the `ultrathink` keyword, which runs that turn at `xhigh` effort on Opus 5.5, Sonnet 5.5, Haiku 5.5, Fable 5.2, and Fable 5.1 in the terminal (v2.1.311+) and VS Code (v2.1.316+) through Anthropic's API, not on Bedrock (Fable 5.2 needs v2.1.321+)<br>学习重点：规划模式（/plan 或 Shift+Tab），6 种权限模式（手动模式的配置值为 `default`，自 v2.1.200 起显示为 Manual，其他模式为 acceptEdits、plan、auto、dontAsk、bypassPermissions），扩展思考（Alt+T/Option+T 切换，默认模型 Opus 5.5、Sonnet 5.5、Haiku 5.5 和 Fable 系列始终开启，因此快捷键无效），以及 `ultrathink` 关键词。在终端（v2.1.311+）和 VS Code（v2.1.316+）中通过 Anthropic API 使用 Opus 5.5、Sonnet 5.5、Haiku 5.5、Fable 5.2 和 Fable 5.1 时，该关键词会让本轮使用 `xhigh` 推理强度。Bedrock 不支持此功能，Fable 5.2 需要 v2.1.321+
- Key exercise: Use planning mode to design a feature, then implement it<br>关键操作：使用规划模式设计功能，然后实施它
- Done when: You can switch between planning and implementation modes fluently<br>完成标准：能够流畅地在规划与执行模式之间切换

**Advanced Features (score 1 — review) / 高级功能（得分 1，建议复习）**：
- Focus on: Remote control (`claude --remote-control`, alias `--rc`), web sessions (`claude --cloud`; `--remote` is a deprecated alias), desktop handoff (`/desktop`), worktrees (`claude -w`), task lists (Ctrl+T), managed settings for enterprise<br>学习重点：远程控制（`claude --remote-control`，别名 `--rc`），网络会话（`claude --cloud`；`--remote` 是已废弃的别名），桌面切换（`/desktop`），工作树（`claude -w`），任务列表（Ctrl+T），企业级管理设置
- Done when: You can hand off sessions between CLI, web, and desktop<br>完成时间：你可以将 CLI、网页和桌面之间的会话交接给他人

**Plugins (score 0) / 插件（得分 0）**：
- Tutorial / 教程：[07-plugins/](../../../07-plugins/)
- Focus on: Plugin structure (.claude-plugin/plugin.json), what plugins bundle (skills, agents, MCP, hooks, settings — plus the legacy `commands/` directory, which still works but `skills/` is preferred for new plugins), installation from marketplace (`/plugin install`, or `claude plugin install <plugin> --marketplace <source>` from the shell)<br>学习重点：插件结构（.claude-plugin/plugin.json），插件包的内容（技能、代理、MCP、钩子、设置——此外还有仍可使用的旧版 `commands/` 目录，但新插件建议使用 `skills/`），从市场进行安装（`/plugin install`，或通过 shell 进行 `claude plugin install <plugin> --marketplace <source>` 安装）
- Key exercise: Install a plugin from Anthropic's official marketplace (`claude plugin install <plugin>@claude-plugins-official`) and explore its components<br>关键练习：从 Anthropic 官方市场（`claude plugin install <plugin>@claude-plugins-official`）安装插件，并探索其组件
- Done when: You understand when to use a plugin vs standalone components<br>何时进行：了解何时使用插件与独立组件

**Plugins (score 1 — review) / 插件（得分 1，建议复习）**：
- Focus on: Creating plugin.json manifest, plugin hooks (hooks/hooks.json), LSP configuration (.lsp.json), `${CLAUDE_PLUGIN_ROOT}` variable, --plugin-dir for testing, marketplace publishing, mods (hooks modules shipped in a plugin that add panes, commands, and tool-call rules — v2.1.287+)<br>学习重点：创建 plugin.json 清单、插件钩子（hooks/hooks.json）、LSP 配置（.lsp.json）、`${CLAUDE_PLUGIN_ROOT}` 变量、用于测试的 --plugin-dir、市场发布以及模组（钩子模块以插件形式提供，这些插件可添加面板、命令和工具调用规则——版本 v2.1.287+）
- Done when: You can create and test a plugin for your team<br>完成时间：你可以为团队创建并测试插件

**CLI (score 0) / CLI（得分 0）**：
- Tutorial / 教程：[10-cli/](../../../10-cli/)
- Focus on: Interactive vs print mode, `claude -p` with piping, `--output-format json`, session management (-c/-r)<br>学习重点：交互模式与打印模式、`claude -p` 与管道的使用、`--output-format json`、会话管理（-c/-r）
- Key exercise: Pipe a file to `claude -p` and get JSON output<br>关键操作：将文件传输到 `claude -p`，获取 JSON 输出
- Done when: You can use Claude non-interactively in a script<br>完成标准：你可以在脚本中非交互式地使用 Claude

**CLI (score 1 — review) / CLI（得分 1，建议复习）**：
- Focus on: --agents flag with JSON config, --json-schema for structured output, --fallback-model, --from-pr, --strict-mcp-config, `--permission-mode`/`--allowedTools` for `claude -p` (a run with no mode set starts in Manual mode, config value `default`, and denies calls that need approval), batch processing with for loops, `claude mcp serve`<br>学习重点：--agents 标志与 JSON 配置相关；--json-schema 用于结构化输出；--fallback-model、--from-pr、--strict-mcp-config、`--permission-mode`/`--allowedTools` 用于处理 `claude -p`（未设置模式的运行会进入手动模式，配置值为 `default`，同时会拒绝需要批准的请求）；使用 for 循环进行批量处理；`claude mcp serve`
- Done when: You have a CI/CD script that uses Claude with structured JSON output<br>完成时间：你拥有一个使用 Claude 且以结构化 JSON 格式输出的 CI/CD 脚本

---

### Step 5: Offer Follow-up Actions · 步骤 5：提供后续行动

After presenting results, ask the user what they'd like to do next:<br>展示完结果后，询问用户接下来想做什么：

Use AskUserQuestion with these options:<br>使用 AskUserQuestion 并采用这些选项：
- **Start learning** — "Help me begin the first topic in my learning path right now"<br>**开始学习** — “现在就帮助我开始我的学习路径中的第一个主题”
- **Deep dive on a gap** — "Explain one of my gap areas in detail so I can learn it here"<br>**对漏洞的深入探究** — 详细解释一下我薄弱的一个领域，这样我就能在这里学习了
- **Practice project** — "Set up a practice project that covers my gap areas"<br>**实践项目** — 设置一个涵盖我的薄弱环节的实践项目
- **Retake assessment** — "I want to retake the quiz (maybe the other mode)"<br>**重新评估** — “我想重新参加测验（也许采用其他模式）”

If **Start learning**: Read the README.md of the first gap tutorial and walk the user through the first exercise.<br>如果**开始学习**：阅读第一个教程的 README.md 部分，并指导用户完成第一个练习。
If **Deep dive on a gap**: Ask which gap topic, then read the relevant tutorial README.md and explain the key concepts with examples.<br>如果是对某个空白主题的深入探究：先确定该空白主题，然后阅读相关的教程 README.md，并通过实例来解释关键概念。
If **Practice project**: Design a small project that combines 2-3 of their gap topics with concrete steps.<br>如果**实践项目**：设计一个小型项目，将 2-3 个空白主题结合在一起，并包含具体的实施步骤。
If **Retake assessment**: Go back to Step 1.<br>如果进行**重新评估**：回到步骤 1。

## Error Handling · 错误处理

### User selects no items in a round · 用户在一轮中未选择任何项目
Treat as 0 points for that round's topics. Continue to next round.<br>将那一轮的主题视为 0 分。继续下一轮。

### User selects no items in any round · 在任何一轮中，用户都没有选择任何项目
Assign Level 1: Beginner. Encourage starting from the beginning. Output the full Level 1 path.<br>分配 1 级：初学者。鼓励从零开始学习。输出完整的 1 级学习路径。

### User wants to retake · 用户希望重新尝试
Re-run from Step 1 with a fresh assessment. / 从步骤 1 重新开始，进行新的评估。

### User disagrees with their level · 用户不同意自己的水平
Acknowledge their preference. Ask which level they identify with. Present the path for their chosen level with a prerequisites check for topics they may have missed.<br>认可他们的偏好。询问他们认同哪个等级。针对他们选择的等级，提供相应的路径，同时说明他们可能遗漏的主题要求。

### User asks about a specific topic · 用户询问某个特定主题
If the user says something like "tell me about hooks" or "I want to learn MCP" during the assessment, note it. After presenting results, highlight that topic in their learning path regardless of score.<br>如果用户在评估过程中说类似“告诉我关于钩子的知识”或“我想学习 MCP”这样的话，请记录下来。在展示结果后，无论得分如何，都要把该主题突出显示在他们的学习路径中。

## Validation · 验证

### Triggering test suite · 触发测试套件

**Should trigger / 应该触发**：
- "assess my level" / “评估我的水平”
- "take the quiz" / “参加测验”
- "find my level" / “找到我的等级”
- "where should I start" / “我应该从哪里开始”
- "what level am I" / “我处于什么水平”
- "learning path quiz" / “学习路径测验”
- "self-assessment" / “自我评估”
- "what should I learn next" / “接下来我应该学什么”
- "check my skills" / “检查我的技能”
- "skill check" / “技能检查”
- "level up" / “升级”
- "how good am I at Claude Code" / “我在 Claude Code 上的水平有多好”
- "evaluate my Claude Code knowledge" / “评估我的 Claude Code 知识”

**Should NOT trigger / 不应触发**：
- "review my code" / “审查我的代码”
- "create a skill" / “创建一项技能”
- "help me with MCP" / “帮我处理 MCP”
- "explain slash commands" / “解释斜杠命令”
- "what is a checkpoint" / “什么是检查点”
