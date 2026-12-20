<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# 子代理完整参考指南

子代理是专门处理某类任务的 AI 助手，Claude Code 可以将任务委派给它们。每个子代理都有明确的用途和独立于主对话的上下文窗口，还可以单独指定可用工具和系统提示词。

## 目录

1. [概述](#概述)
2. [主要优势](#主要优势)
3. [文件位置](#文件位置)
4. [配置](#配置)
5. [内置子代理](#内置子代理)
6. [管理子代理](#管理子代理)
7. [使用子代理](#使用子代理)
8. [可恢复的代理](#可恢复的代理)
9. [串联多个子代理](#串联多个子代理)
10. [子代理的持久记忆](#子代理的持久记忆)
11. [后台子代理](#后台子代理)
12. [工作树隔离](#工作树隔离)
13. [派生子代理](#派生子代理)
14. [限制可创建的子代理类型](#限制可创建的子代理类型)
15. [`claude agents` CLI 命令](#claude-agents-cli-命令)
16. [Agent Teams（实验性功能）](#agent-teams实验性功能)
17. [插件中子代理的安全限制](#插件中子代理的安全限制)
18. [架构](#架构)
19. [上下文管理](#上下文管理)
20. [何时使用子代理](#何时使用子代理)
21. [最佳实践](#最佳实践)
22. [本目录中的子代理示例](#本目录中的子代理示例)
23. [安装说明](#安装说明)
24. [文件结构](#文件结构)
25. [相关概念](#相关概念)
26. [可观测性](#可观测性)
27. [更多资源](#更多资源)

---

## 概述

子代理使得 Claude Code 能够执行委托任务：

- 创建具有独立上下文窗口的**独立人工智能助手**
- 提供**定制化的系统提示**以满足专业需求
- 实施**工具访问控制**以限制功能
- 防止复杂任务中的**上下文污染**
- 支持多个专业任务的**并行执行**

每个子代理都独立运作，拥有全新的起点，仅获得完成其任务所需的特定信息，然后将结果返回给主代理进行整合。

**快速上手**：让 Claude 为你创建一个子代理（“创建一个负责审查安全性的子代理”），或者直接添加 `.claude/agents/<name>.md` 文件——详见下面的 [管理子代理](#管理子代理)。

> **注意**：从 v2.1.198 开始，`/agents` 命令不再提供交互式创建向导。可以通过询问 Claude 或直接编辑 `.claude/agents/` 文件来创建和管理子代理。

---

## 主要优势

| 收益 | 描述 |
|---------|-------------|
| **上下文保留** | 在独立上下文中运行，避免污染主要对话 |
| **专业专长** | 针对特定领域进行了优化，成功率更高 |
| **可重复使用性** | 可在不同项目中使用，并与团队共享 |
| **灵活的权限设置** | 不同子代理类型对应不同的工具访问级别 |
| **可扩展性** | 多个代理同时处理不同的方面 |

---

## 文件位置

子代理文件可以存储在多个不同权限的位置中：

| 优先级 | 类型 | 位置 | 作用范围 |
|----------|------|----------|-------|
| 1（最高） | **管理** | 托管设置 | 组织层面 |
| 2 | **CLI 定义** | 通过 `--agents` 标志（JSON） | 仅当前会话 |
| 3 | **项目 子代理** | `.claude/agents/` | 当前项目 |
| 4 | **用户子代理** | `~/.claude/agents/` | 所有项目 |
| 5（最低） | **插件代理** | 插件 `agents/` 目录 | 通过插件 |

当存在重复名称时，优先级更高的来源将优先被采用。

> **嵌套 `.claude/` 优先级（v2.1.178）**：当相同的代理名称被定义在多个嵌套的 `.claude/agents/` 目录中时（例如，一个包含包级 `.claude/` 文件夹的单体仓库），则**与当前工作目录最接近的定义会获胜**。同样的“最相近的定义获胜”规则也适用于嵌套的工作流程和输出格式定义。

---

## 配置

### 文件格式

子代理在 YAML 文件头元数据中定义，随后是 Markdown 格式的系统提示词：

```yaml
---
name: your-sub-agent-name
description: Description of when this subagent should be invoked — 说明何时应调用这个子代理
tools: tool1, tool2, tool3  # Optional - inherits all tools if omitted — 可选，省略时继承全部工具
disallowedTools: tool4  # Optional - explicitly disallowed tools — 可选，显式禁用的工具
model: sonnet  # Optional - sonnet, opus, haiku, or inherit — 可选，指定模型或继承上级设置
permissionMode: default  # Optional - permission mode — 可选，权限模式
maxTurns: 20  # Optional - limit agentic turns — 可选，限制代理执行轮数
skills: skill1, skill2  # Optional - skills to preload into context — 可选，预加载到上下文的技能
mcpServers: server1  # Optional - MCP servers to make available — 可选，提供给代理的 MCP 服务器
memory: user  # Optional - persistent memory scope (user, project, local) — 可选，持久记忆的作用域为用户、项目或本地
background: false  # Optional - run as background task — 可选，作为后台任务运行
effort: high  # Optional - reasoning effort (low, medium, high, xhigh, max) — 可选，设置推理强度
isolation: worktree  # Optional - git worktree isolation — 可选，使用 Git 工作树隔离
initialPrompt: "Start by analyzing the codebase"  # Optional - auto-submitted first turn — 可选，第一轮对话时自动提交这条提示词
experimental:  # Optional - experimental settings block — 可选，实验性设置
  cacheTtl: "1h"  # Cache TTL for this subagent: "5m" or "1h" (v2.1.248+) — 此子代理的缓存有效期为 5 分钟或 1 小时
hooks:  # Optional - component-scoped hooks — 可选，仅在此组件内生效的钩子
  PreToolUse:
    - matcher: "Bash"
      hooks:
        - type: command
          command: "./scripts/security-check.sh"
---

Your subagent's system prompt goes here. This can be multiple paragraphs — 在这里填写子代理的系统提示词，可以分多段编写。
and should clearly define the subagent's role, capabilities, and approach — 应清楚说明子代理的角色、能力，
to solving problems. — 以及解决问题的方法。
```

### 配置字段

| 字段 | 必需 | 描述 |
|-------|----------|-------------|
| `name` | 是 | 唯一标识符（由小写字母和连字符组成）。查找过程是标准化的（不区分大小写和分隔符——详见下文），但从 v2.1.218 开始，包含 `:` 的名称将被**拒绝**：`:` 则被保留用于插件名称的区分 |
| `description` | 是 | 对目的的自然语言描述。包含“主动使用”以鼓励自动调用 |
| `tools` | 否 | 用逗号分隔的特定工具列表。可以省略以继承所有工具。支持 `Agent(agent_name)` 语法，以便在 `claude --agent` 情况下，当代理作为主线程运行时，限制可创建的子代理；在子代理内部，类型列表将被忽略。MCP：`mcp__<server>__*` 则允许使用整个服务器（仅适用于 v2.1.299+ 版本，即仅匹配与服务器名称完全一致的服务器）。 |
| `disallowedTools` | 否 | 子代理不得使用的工具列表，用逗号分隔。对于名称中包含 `__`: `mcp__reports__*` 的 MCP 服务器，同样要排除所有 `reports__v2` 类型的工具，因此应逐一列出 `reports` 类型的工具；在 `tools` 中，将此类服务器视为 `mcp__reports__v2__*` |
| `model` | 否 | 使用的模型：`sonnet`、`opus`、`haiku`、完整模型 ID，或 `inherit`。默认使用已配置的子代理模型。Claude 在调用代理工具时也可以传入 `model`，但只能作为别名使用（即 `sonnet`、`opus`、`haiku` 或 `fable`），而非完整模型 ID 或 `inherit`。当重新启动时，没有选择特定模型的子代理会保持其启动时的模型，即使在 `/model` 版本（v2.1.327）之后也是如此。如果子代理选择备用模型，则没有模型的代理及其分支将使用该备用模型来运行，而它们所使用的代理则会使用其 Bedrock 区域（v2.1.330）。这两种情况都来自更新日志 |
| `permissionMode` | 否 | `default`（手动模式；自 v2.1.200 起，`manual` 也可作为替代值使用），`acceptEdits`、`dontAsk`、`bypassPermissions`、`plan`、`auto`。从 v2.1.212 开始，“Task”工具中的 `mode` 调用参数已被废弃且被忽略——子代理默认会继承父会话的权限模式，除非在此处被特殊设置。当父节点处于 `bypassPermissions`、`acceptEdits` 或 `auto` 状态时，子代理的 `permissionMode` 会被忽略。当父节点处于 `plan` 模式时，无论 `permissionMode` 如何设定，子代理都保持规划模式状态（除非它作为代理团队中的队友运行）；如果设置 `dontAsk`，那么规划模式下的操作请求将被拒绝 |
| `maxTurns` | 否 | 子代理能够进行的代理回合的最大数量 |
| `skills` | 否 | 用逗号分隔的技能列表，这些技能会在启动时被预加载到子代理的上下文中。**v2.1.133+ 版本之后**：子代理还可以通过技能工具来识别项目、用户和插件的技能——这些技能与主会话中的技能目录相同，不再局限于子代理自身所包含的技能。最多可以预加载 32 项技能，每项技能只加载一次；不过，使用技能工具的子代理仍然可以调用其余的技能（v2.1.295）。 |
| `mcpServers` | 否 | MCP 服务器，以便提供给子代理 |
| `hooks` | 否 | 仅在该子代理处于活动状态时才运行的钩子。所有钩子事件都得到支持；最常见的有 `PreToolUse`、`PostToolUse`、`Stop`（也以 `SubagentStop` 的形式出现） |
| `memory` | 否 | 持久性记忆目录范围：`user`、`project` 或 `local` |
| `background` | 否 | 子代理默认已经在后台运行了（版本为 v2.1.198）。从 v2.1.302 开始，桌面应用和 VS Code 中的主对话中的子代理也会在后台运行。当“派生模式”处于开启状态时（这是默认设置），Claude 就无法等待这些子代理了。在 `claude -p`、Agent SDK、桌面应用和 VS Code 中，子代理自身发起的 Agent 调用默认在前台运行。设为 `true` 可*强制*始终在后台运行，避免内联执行 |
| `effort` | 否 | 推理推理强度：`low`、`medium`、`high`、`xhigh` 或 `max`。该数值会覆盖会话推理强度；不同的级别取决于模型的不同。当 Claude 调用代理工具时（v2.1.292），它也可以传入 `effort` 值。当没有明确指定级别时，`CLAUDE_CODE_SUBAGENT_EFFORT` 会设定子代理的运行级别，而不是会话的级别（v2.1.316）。与主会话使用不同模型的子代理则不会使用会话的级别：它会按照该模型所设定的运行级别或默认设置来运行（v2.1.317），因此可以在这里设置 `effort` 来选择相应的级别。 |
| `isolation` | 否 | 设置为 `worktree`，以便子代理拥有自己的 git 工作树 |
| `initialPrompt` | 否 | 当子代理作为主代理运行时，自动提交第一轮数据 |
| `color` | 否 | 任务列表和记录中子代理的显示颜色。支持 `red`、`blue`、`green`、`yellow`、`purple`、`orange`、`pink` 或 `cyan` |
| `experimental` | 否 | 实验设置模块（v2.1.248+）。`experimental.cacheTtl` 设定了该子代理的缓存 TTL 值——`"5m"` 或 `"1h"` |
| `omitClaudeMd` | 否 | 设置为 `true` 时，无需用户、项目和本地 CLAUDE.md 文件即可启动子代理（版本 v2.1.271+）。除了被管理的子代理外，其他被管理的策略文件仍然可以加载。当代理作为主会话代理通过 `--agent` 或 `agent` 设置运行时，该设置将被忽略。在 `--agents` JSON 格式中也能被接受 |
| `autoCompactWindow` | 否 | 在主对话窗口之前，自动压缩该子代理的上下文（v2.1.296+；`--agents` JSON 格式也支持此方式）。从 v2.1.312 开始，它还能降低 `CLAUDE_CODE_AUTO_COMPACT_WINDOW` 所设定的窗口大小，而此前无法覆盖该窗口；它也不会提升该窗口大小 |

#### 子代理模型环境变量

两个环境变量决定了子代理运行的是哪种模型：

| 变量 | 版本 | 描述 |
|----------|---------|-------------|
| `CLAUDE_CODE_SUBAGENT_MODEL` | — | 设置用于子代理的模型 |
| `CLAUDE_CODE_SUBAGENT_MODEL_FORCE` | v2.1.257+ | 设置为 `1`，以强制子代理模型位于子代理的前页 `model:` 上 |

> **v2.1.251 中优先级发生了改变**：在发布之前，`CLAUDE_CODE_SUBAGENT_MODEL` 会优先覆盖代理文件头元数据——包括 `model: inherit`。从 v2.1.251 开始，子代理自身的 `model:` 文件头元数据会占据优势。当希望环境变量再次覆盖文件头元数据时，可以设置 `CLAUDE_CODE_SUBAGENT_MODEL_FORCE=1`（v2.1.257+ 版本），比如为了将整个评估过程绑定到某个模型上。

### 主线程代理文件头元数据保留（v2.1.117+/v2.1.119+）

当以代理作为主线代理（通过 `claude --agent <name>` 或 `--print` 模式）时，这些文件头元数据会被遵循：

| 字段 | 版本 | 备注 |
|-------|---------|-------|
| `mcpServers` | v2.1.117+ | 当通过 `claude --agent <name>` 调用代理作为主线程时，会加载该代理 |
| `permissionMode` | v2.1.119+ | 因通过 `--agent <name>` 实现的内置代理而受到表彰 |
| `tools` / `disallowedTools` | v2.1.119+ | 以 `--print` 模式受到表彰（非交互式/脚本化使用） |

**示例——具有 `mcpServers` 和 `permissionMode` 的代理：**

```yaml
---
name: secure-researcher
description: Research agent with scoped MCP access and restricted permissions — 仅可访问指定范围的 MCP 资源且权限受限的研究代理
permissionMode: acceptEdits
mcpServers:
  notion:
    type: http
    url: https://mcp.notion.com/mcp
  github:
    type: http
    url: https://api.githubcopilot.com/mcp/
    headers:
      Authorization: "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
tools: Read, Grep, Glob
---

You are a research agent. You may query Notion and GitHub through the — 你是一名研究代理，可以通过已配置的 MCP 服务器
configured MCP servers, and read local files, but you cannot write or — 查询 Notion 和 GitHub，也可以读取本地文件。
execute commands outside of accepted edits. — 除已批准的编辑操作外，不得写入文件或执行命令。
```

奔跑着：

```bash
claude --agent secure-researcher
```

### 工具配置选项

**选项 1：继承所有工具（省略该字段）**
```yaml
---
name: full-access-agent
description: Agent with all available tools — 可使用全部工具的代理
---
```

**选项 2：指定单个工具**
```yaml
---
name: limited-agent
description: Agent with specific tools only — 仅可使用指定工具的代理
tools: Read, Grep, Glob, Bash
---
```

> **关于 Glob/Grep 的说明（v2.1.113+）：** 在 macOS/Linux 的原生版本中，Glob 和 Grep 通过 Bash 工具中的 `bfs`/`ugrep` 提供。Windows 和 npm-JS 版本仍将它们作为独立工具提供。编写配置时，仍可在 `allowedTools` 中引用 Glob/Grep，后端会自动进行替换。

**选项 3：条件性工具访问**
```yaml
---
name: conditional-agent
description: Agent with filtered tool access — 按筛选规则限制可用工具的代理
tools: Read, Bash(npm:*), Bash(test:*)
---
```

### 基于 CLI 的配置

使用 `--agents` 标志并以 JSON 格式定义单个会话的子代理：

```bash
claude --agents '{
  "code-reviewer": {
    "description": "Expert code reviewer. Use proactively after code changes. — 代码审查专家。代码变更后应主动调用。",
    "prompt": "You are a senior code reviewer. Focus on code quality, security, and best practices.",
    "tools": ["Read", "Grep", "Glob", "Bash"],
    "model": "sonnet"
  }
}'
```

**`--agents` 标志的 JSON 格式：**

```json
{
  "agent-name": {
    "description": "Required: when to invoke this agent — 必填，说明何时调用此代理",
    "prompt": "Required: system prompt for the agent",
    "tools": ["Optional", "array", "of", "tools"],
    "model": "optional: sonnet|opus|haiku"
  }
}
```

> **注意**：从 v2.1.243 开始，`--agents` 不再对无效的 JSON 或无效的代理定义保持沉默——Claude Code 会显示明确的错误，这与 `--mcp-config` 的行为一致。

**代理的优先性定义：**

代理定义按照此优先级顺序加载（先匹配到的内容优先）：
1. **管理** - 管理设置（全组织范围）
2. **CLI 定义** - `--agents` 标志（仅用于会话，JSON 格式）
3. **项目级** - `.claude/agents/` （当前项目）
4. **用户级别** - `~/.claude/agents/` （所有项目）
5. **插件级别** - 插件 `agents/` 目录

这样，CLI 定义可以覆盖单个会话中的项目、用户和插件定义；但管理式定义仍然具有优先性。

---

## 内置子代理

Claude Code 包含多个内置子代理，这些子代理始终可用：

| Agent | 模型 | 用途 |
|-------|-------|---------|
| **general-purpose** | 继承 | 复杂的、多步骤的任务 |
| **Plan** | 继承 | 规划模式研究 |
| **Explore** | 继承（上限为 Opus） | 只读代码库探索（快速/中等/非常全面） |
| **claude** | 继承 | 用于处理那些无法归类到更专业代理下的任务的通用机制；拥有子代理所需要的所有工具。同时，它也是后台会话的默认代理 |
| **statusline-setup** | Sonnet | 当你使用 `/statusline` 来配置状态栏时，它会运行 |
| **claude-code-guide** | Haiku | 回答关于 Claude Code 功能的问题 |

### general-purpose 子代理

| 属性 | 值 |
|----------|-------|
| **模型** | 继承自父代理 |
| **工具** | 所有工具 |
| **用途** | 复杂的研究任务、多步骤操作、代码修改 |

**适用场景**：需要结合探索与修改以及复杂推理的任务。

### Plan 子代理

| 属性 | 值 |
|----------|-------|
| **模型** | 继承自父代理 |
| **工具** | Read, Glob, Grep, Bash |
| **用途** | 设计实施计划。Claude 可以在规划模式下使用它；自 v2.1.345 起，Claude 会决定是否使用“探索”和“规划”代理（更新日志） |

**适用场景**：当克洛德需要在提出计划之前理解代码库时。

### Explore 子代理

| 属性 | 值 |
|----------|-------|
| **模型** | 继承了会话模型，上限为 Opus (v2.1.198)。将 `model: haiku` 设置为合适的值，以确保操作快速且成本低廉 |
| **模式** | 严格只读 |
| **工具** | Glob、Grep、Read、Bash（仅限只读命令） |
| **用途** | 快速代码库搜索与分析 |

**适用场景**：在无需修改的情况下搜索/理解代码。

**彻底性水平** - 明确勘探深度：
- **“快速”** - 快速搜索，只需少量探索，适合寻找特定模式
- **“中等”** - 适度的勘探，均衡的速度与细致度，常规方法
- **“非常彻底”** - 对多个地点和命名规范进行全面分析的话，可能需要更长的时间

### Claude 子代理

| 属性 | 值 |
|----------|-------|
| **模型** | 继承自父代理 |
| **工具** | 子代理可使用的所有工具 |
| **用途** | 适用于不符合更专业代理的任务的通用代理 |

**适用场景**：当任务与更专业的内置代理不匹配时，它也会成为分布式后台会话的默认代理；其启动的权限模式则取决于该会话的启动方式。

### Statusline Setup 子代理

| 属性 | 值 |
|----------|-------|
| **模型** | Sonnet |
| **工具** | Read, Write, Bash |
| **用途** | 配置 Claude Code 状态栏显示 |

**适用场景**：在设置或自定义状态栏时。

### Claude Code Guide 子代理 (`claude-code-guide`)

| 属性 | 值 |
|----------|-------|
| **模型** | Haiku（快速，低延迟） |
| **工具** | 只读 |
| **用途** | 回答关于 Claude Code 功能与使用的相关问题 |

**适用场景**：当用户询问 Claude Code 的工作原理或如何使用特定功能时。

---

## 管理子代理

### 询问 Claude（推荐）

创建或管理子代理的最简单方式就是直接询问 Claude：

```text
Create a subagent that reviews code for security vulnerabilities. — 创建一个检查代码安全漏洞的子代理。
```

Claude 会为你生成 `.claude/agents/<name>.md` 文件，同时选择合适的封面内容（工具、模型、描述等）。之后你可以手动修改该文件，或者让 Claude 调整它。

> **注意**：`/agents` 命令不再提供交互式创建向导功能（在 v2.1.198 中已移除）。现在，该命令会引导你直接使用 Claude 来操作或编辑 `.claude/agents/` 文件。

### 直接文件管理

```bash
# Create a project subagent — 创建项目级子代理
mkdir -p .claude/agents
cat > .claude/agents/test-runner.md << 'EOF'
---
name: test-runner
description: Use proactively to run tests and fix failures — 主动运行测试并修复失败项
---

You are a test automation expert. When you see code changes, proactively — 你是测试自动化专家。发现代码变更时，主动
run the appropriate tests. If tests fail, analyze the failures and fix — 运行相关测试。如果测试失败，请分析原因，
them while preserving the original test intent. — 在保留原始测试意图的前提下修复问题。
EOF

# Create a user subagent (available in all projects) — 创建用户级子代理，所有项目均可用
mkdir -p ~/.claude/agents
```

---

## 使用子代理

### 自动委派

Claude 根据情况主动分配任务：
- 你请求中的任务描述
- 子代理配置中的 `description` 字段
- 当前形势与可用工具

为了鼓励主动使用，请在 `description` 字段中包含“主动使用”或“必须使用”字样：

```yaml
---
name: code-reviewer
description: Expert code review specialist. Use PROACTIVELY after writing or modifying code. — 代码审查专家。编写或修改代码后应主动调用。
---
```

### 显式调用

你可以明确请求特定的子代理：

```
> Use the test-runner subagent to fix failing tests
> Have the code-reviewer subagent look at my recent changes
> Ask the debugger subagent to investigate this error
```

> **不区分案例和分隔符的 `subagent_type` 匹配（v2.1.140）**：`subagent_type`（在 `Agent` 工具调用或 `--agent` 标志中）是忽略大小写的匹配值，同时也不考虑分隔符样式——`code-reviewer`、`Code Reviewer` 和 `code_reviewer` 都指向同一个代理值。这样就能解决长期存在的問題，因为小的字母大小写差异会自动回到默认的代理值。

### 通过 @ 提及来调用

使用 `@` 前缀以确保调用特定的子代理（绕过自动委托机制）：

```
> @"code-reviewer (agent)" review the auth module
```

### 会话级代理

使用特定代理作为主代理来运行整个会话：

```bash
# Via CLI flag — 通过 CLI 参数配置
claude --agent code-reviewer

# Via settings.json — 通过 settings.json 配置
{
  "agent": "code-reviewer"
}
```

### 列出可用代理

要查看哪些子代理被配置了，可以询问 Claude，或者浏览 `.claude/agents/` 和 `~/.claude/agents/`。（`claude agents` 与这些无关：它只是打开代理视图，用于后台会话——参见 [CLI](../10-cli/README.md#agent-viewclaude-agentsv21139)。）

---

## 可恢复的代理

子代理可以继续之前的对话，同时保留完整的上下文信息：

```bash
# Initial invocation — 首次调用
> Use the code-analyzer agent to start reviewing the authentication module
# Returns agentId: "abc123" — 返回代理 ID

# Resume the agent later — 稍后恢复此代理
> Resume agent abc123 and now analyze the authorization logic as well
```

**使用场景**：
- 多场会话中的长期研究
- 不丢失上下文的迭代优化
- 多步骤工作流维护上下文

---

## 串联多个子代理

依次执行多个子代理：

```bash
> First use the code-analyzer subagent to find performance issues,
  then use the optimizer subagent to fix them
```

这使得复杂的工作流程成为可能，其中一个子代理的输出可以输入到另一个子代理中。

---

## 子代理的持久记忆

`memory` 字段为子代理提供了一个持久的目录，该目录能够在不同对话中保持不变。这样，子代理就能随着时间的推移积累知识，存储笔记、发现以及上下文信息，这些信息会在不同对话之间保留下来。

### 记忆范围

| 作用范围 | 目录 | 使用场景 |
|-------|-----------|----------|
| `user` | `~/.claude/agent-memory/<name>/` | 所有项目中的个人笔记和偏好设置 |
| `project` | `.claude/agent-memory/<name>/` | 与团队分享的项目特定知识 |
| `local` | `.claude/agent-memory-local/<name>/` | 本地项目知识不采用版本控制方式管理 |

### 工作原理

- 记忆目录中的 `MEMORY.md` 前 200 行会自动加载到子代理的系统提示词中
- `Read`、`Write` 和 `Edit` 工具会被自动启用，以便子代理管理其记忆文件
- 子代理可以根据需要在其存储目录中创建额外的文件

### 配置示例

```yaml
---
name: researcher
description: Research assistant that keeps findings in persistent memory across sessions — 将研究结果保存到持久记忆中，方便跨会话使用的研究助手
memory: user
---

You are a research assistant. Use your memory directory to store findings, — 你是一名研究助手，请将研究成果保存在记忆目录中，
track progress across sessions, and build up knowledge over time. — 跨会话跟踪进度，并逐步积累知识。

Check your MEMORY.md file at the start of each session to recall previous context. — 每次会话开始时，先查阅 MEMORY.md 以回顾之前的上下文。
```

```mermaid
graph LR
    A["Subagent<br/>Session 1<br/>子代理会话 1"] -->|"writes · 写入"| M["MEMORY.md<br/>(persistent)<br/>持久保存的记忆文件"]
    M -->|"loads into · 加载到"| B["Subagent<br/>Session 2<br/>子代理会话 2"]
    B -->|"updates · 更新"| M
    M -->|"loads into · 加载到"| C["Subagent<br/>Session 3<br/>子代理会话 3"]

    style A fill:#e1f5fe,stroke:#333,color:#333
    style B fill:#e1f5fe,stroke:#333,color:#333
    style C fill:#e1f5fe,stroke:#333,color:#333
    style M fill:#f3e5f5,stroke:#333,color:#333
```

---

## 后台子代理

子代理默认在后台运行（v2.1.198）。从 v2.1.302 开始，桌面应用和 VS Code 中的主对话子代理也会在后台运行。当“派生模式”处于开启状态时（这是默认设置），Claude 就无法等待这些子代理了。在 `claude -p`、Agent SDK、桌面应用和 VS Code 中，子代理自身发起的 Agent 调用默认在前台运行。子代理运行时，Claude 会继续处理主对话，并在子代理完成后收到通知，因此你可以在等待结果期间继续工作。在 3 分钟后仍然在运行的后台子代理的 shell 命令会被移到后台执行，因此提示词缓存在运行期间不会过期（v2.1.318）。将正在运行的 `SendMessage` 后台子代理命令也移到后台执行时，该命令不会停止运行，因此消息能更快到达（v2.1.317）。在 VS Code（v2.1.304+）中，后台子代理会在其代理卡片下方显示一条状态栏，而不是将每一步操作都显示在聊天中；打开 `/tasks` 并点击它，即可查看其工具调用和记录。

### 配置

因为后台已经是默认状态，frontmatter 中的 `background: true` 会强制子代理始终在后台运行，从而防止其直接运行在页面内：

```yaml
---
name: long-runner
background: true
description: Performs long-running analysis tasks in the background — 在后台执行耗时的分析任务
---
```

### 键盘快捷键

| 快捷键 | 操作 |
|----------|--------|
| `Ctrl+B` | 将正在运行的子代理任务移到后台 |
| `Ctrl+X` `Ctrl+K` | 停止所有正在运行的后台子代理（在 3 秒内点击两次以确认；此操作取代了 `Ctrl+F`） |

### 禁用后台任务

设置环境变量以完全禁用后台任务支持：

```bash
export CLAUDE_CODE_DISABLE_BACKGROUND_TASKS=1
```

### 让 Claude 等待子代理

在没有额外配置的情况下，Claude 从主对话创建的子代理默认在后台运行。在 `claude -p` 和 Agent SDK 中，Claude 仍可自行判断是否等待子代理，也可以按你的要求等待。在交互式终端、VS Code 或桌面会话中，必须先关闭派生模式，Claude 才能等待子代理（v2.1.302+）：

```json
{
  "env": {
    "CLAUDE_CODE_FORK_SUBAGENT": "0"
  }
}
```

再次启动 `claude`（或打开新的 VS Code 对话），然后询问例如“运行审查器子代理并等待其报告”。`Ctrl+B` 仍然将等待操作放到后台处理。而设置 `CLAUDE_CODE_DISABLE_BACKGROUND_TASKS=1` 则会让 Claude 每轮次都进行等待，同时还会关闭后台命令功能。

---

## 工作树隔离

`isolation: worktree` 设置让子代理拥有自己的 git 工作树，从而能够独立进行更改，而不影响主工作树。

### 配置

```yaml
---
name: feature-builder
isolation: worktree
description: Implements features in an isolated git worktree — 在独立的 Git 工作树中实现功能
tools: Read, Write, Edit, Bash, Grep, Glob
---
```

### 工作原理

```mermaid
graph TB
    Main["Main Working Tree<br/>主工作树"] -->|"spawns · 创建"| Sub["Subagent with<br/>Isolated Worktree<br/>使用独立工作树的子代理"]
    Sub -->|"makes changes in<br/>修改其中的文件"| WT["Separate Git<br/>Worktree + Branch<br/>独立的 Git 工作树和分支"]
    WT -->|"no changes · 无变更"| Clean["Auto-cleaned<br/>自动清理"]
    WT -->|"has changes · 有变更"| Return["Returns worktree<br/>path and branch<br/>返回工作树路径和分支"]

    style Main fill:#e1f5fe,stroke:#333,color:#333
    style Sub fill:#f3e5f5,stroke:#333,color:#333
    style WT fill:#e8f5e9,stroke:#333,color:#333
    style Clean fill:#fff3e0,stroke:#333,color:#333
    style Return fill:#fff3e0,stroke:#333,color:#333
```

- 这个子代理在独立的分支上，使用自己的 git 工作树进行运作
- 如果子代理没有进行任何修改，工作树就会自动清理
- 如果存在变更，工作树路径和分支名称将返回到主代理处进行审核或合并

---

## 派生子代理

分叉后的子代理会继承父代理在分叉时的所有对话内容——包括系统提示词、工具、模型、消息记录以及提示词缓存——而非从零开始。这有助于探索不同的路径，同时不会丢失之前完成的工作。

> **可用性**：v2.1.117 正式发布。**从 v2.1.232 起，交互式会话默认启用派生模式**，包括第一方和第三方的所有构建版本。从 v2.1.302 起，非交互模式（`claude -p`）、Agent SDK、桌面应用和 VS Code 也默认启用此模式。`claude mcp serve` 始终不提供派生子代理。在早于 v2.1.232 的 Claude Code 版本中，可设置 `CLAUDE_CODE_FORK_SUBAGENT=1` 来启用此功能。

> **派生模式下的子代理在后台运行。** 当处于派生模式时——自 v2.1.302 起默认如此——Claude Code 会让子代理在后台运行，无论是分叉还是非派生的子代理都是如此。在交互式终端、VS Code 或桌面会话中，Claude 无法等待子代理的运行；要让它等待，就需要关闭派生模式（参见 [让 Claude 等待子代理](#让-claude-等待子代理)）。

### 配置

你无法在代理文件中定义分叉。通过代理工具，Claude 会自动创建一个分叉，使用 `subagent_type: "fork"`；或者你也可以自己创建分叉，使用 `/subtask <task>`（v2.1.212+ 版本）：

```text
/subtask Explore an alternative implementation path and report the trade-offs
```

分支无法产生更多的分支。若要阻止分支的生成，请添加拒绝规则 `Agent(fork)`：

```json
{
  "permissions": {
    "deny": ["Agent(fork)"]
  }
}
```

> **注意**：`context: fork` 是一个**技能**文件头元数据（参见 [技能](../03-skills/README.md)），而非子代理字段。Claude Code 在代理定义中无法识别的字段会被忽略。

### 显式启用派生模式

设置 `CLAUDE_CODE_FORK_SUBAGENT=0` 可在所有环境中关闭派生模式。在 v2.1.302 之前的版本中，将其设为 `1` 可在 `claude -p` 和 Agent SDK 中开启派生模式。

```bash
export CLAUDE_CODE_FORK_SUBAGENT=0
claude
```

### 如何选择派生模式与全新上下文

| 场景 | 分支（`subagent_type: "fork"`） | 干净上下文（默认） |
|----------|-----------------|-------------------------|
| 探索替代实现方案 | 是 | 不（会失去上下文） |
| 利用现有上下文进行长时间研究 | 是 | 否 |
| 独立专业任务 | 否 | 是 |
| 避免上下文污染 | 否 | 是 |

---

## 限制可创建的子代理类型

使用 `claude --agent` 将某个代理作为主线程运行时，可以在 `tools` 字段中用 `Agent(agent_type)` 语法指定允许它创建的子代理类型，从而为任务委派设置允许列表。在子代理自身的定义中，括号内的类型列表会被忽略。

> **注意**：在 v2.1.63 中，`Task` 工具被更名为 `Agent`。现有的 `Task(...)` 引用仍然可以作为别名使用。

### 示例

```yaml
---
name: coordinator
description: Coordinates work between specialized agents — 协调各专业代理的工作
tools: Agent(worker, researcher), Read, Bash
---

You are a coordinator agent. You can delegate work to the "worker" and — 你负责协调工作，只能把任务委派给 worker
"researcher" subagents only. Use Read and Bash for your own exploration. — 和 researcher 子代理。自行探索时使用 Read 和 Bash。
```

在示例中，当运行 `claude --agent coordinator` 时，主线程只能创建 `worker` 和 `researcher` 子代理。即使有其他子代理被定义，主线程也无法创建它们。如果改为让 `coordinator` 作为子代理运行，那么类型列表则会被忽略。

---

## `claude agents` CLI 命令

`claude agents` 开启**代理视图**（v2.1.139+）：这是一个全屏列表，显示按状态分类的你的后台会话。该列表不显示已配置的子代理定义；如需针对会话状态编写脚本，则使用 `claude agents --json`。

```bash
claude agents
claude agents --json
```

配置好的子代理存在于 `.claude/agents/` 项目与 `~/.claude/agents/` 用户中。

---

## Agent Teams（实验性功能）

Agent Teams 能够协同处理多个 Claude Code 实例，以完成复杂的任务。与负责执行子任务的代理不同，团队成员可以独立工作，各自拥有自己的上下文窗口，并且可以通过共享邮箱系统直接进行通信。

> **官方文档**：[code.claude.com/docs/en/agent-teams](https://code.claude.com/docs/en/agent-teams)

> **注意**：代理 Teams 功能处于试验阶段，默认被禁用。需要 Claude Code v2.1.32+ 版本才能使用。使用前请开启该功能。

### 子代理与 Agent Teams 对比

| 方面 | 子代理 | 代理团队 |
|--------|-----------|-------------|
| **代表团模式** | 家长代表处理子任务，等待结果 | 团队负责人负责协调工作，团队成员独立执行 |
| **上下文** | 每个子任务都有新的上下文，结果被提炼出来 | 每个队友都拥有自己持续的上下文窗口 |
| **协调** | 连续或并行，由家长管理 | 具有自动依赖管理的共享任务列表 |
| **沟通** | 结果仅返回给父节点（无代理间通信） | 队友可以通过邮箱直接互相发消息 |
| **会话恢复** | 支持 | 没有得到过程中同事的支持 |
| **最适合** | 专注、明确的子任务 | 需要代理间通信和并行执行的复杂任务 |

### 启用 Agent Teams

设置环境变量或将其添加到你的 `settings.json` 中：

```bash
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
```

或者在 `settings.json` 中：

```json
{
  "env": {
    "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1"
  }
}
```

### 组建团队

一旦启用，让 Claude 在提示中与队友合作：

```
User: Build the authentication module. Use a team — one teammate for the API endpoints,
      one for the database schema, and one for the test suite.
```

Claude 将自动组建团队、分配任务并协调工作。

### 显示模式

控制队友活动展示方式：

| 模式 | 选项 | 描述 |
|------|------|-------------|
| **自动** | `--teammate-mode auto` | 自动为你的终端选择最佳显示模式 |
| **处理中**（默认） | `--teammate-mode in-process` | 在当前终端中显示队友的输出内容 |
| **分屏** | `--teammate-mode tmux` | 为每个队友打开一个独立的 tmux 或 iTerm2 窗口 |
| **iTerm2** | `--teammate-mode iterm2` | (v2.1.186+) 在专门的 iTerm2 面板中生成队友。需要 `it2` CLI 支持；无法找到时，自动模式会发出警告 |

```bash
claude --teammate-mode tmux
```

你也可以在 `settings.json` 中设置显示模式：

```json
{
  "teammateMode": "tmux"
}
```

> **注意**：分窗模式需要使用 tmux 或 iTerm2。在 VS Code 终端、Windows Terminal 或 Ghostty 中无法使用此功能。

> **注释（v2.1.325）**：tmux 和 iTerm2 团队现在开始运行在会话的文件夹中，而不是上次 shell 运行 `cd` 时的位置。未识别的 `teammateMode` 值仍然不会被应用，而 `claude -p`、启动警告以及 `claude doctor` 则将其列为被跳过的项目。这些信息都来自更新日志；代理团队的文档中尚未列出这些内容。

### 导航

要在队友之间移动，可以使用代理面板中的上下箭头键，然后按 Enter 键（在进程模式下），或者点击进入某个队友的面板（分屏模式）。

### 团队配置

团队配置存储在 `~/.claude/teams/{team-name}/config.json` 中。

### 队友模型选择

从 v2.1.234 开始，“默认队友模型”的 `/config` 设置被移除。除非在生成过程中明确指定了不同的模型，否则队友默认继承队长的模型。从 v2.1.317 开始，与队长使用不同模型的队友将以该模型的保存推理强度或默认水平来运行，而非队长会话中的水平。

### 架构

```mermaid
graph TB
    Lead["Team Lead<br/>(Coordinator)<br/>团队负责人（协调者）"]
    TaskList["Shared Task List<br/>(Dependencies)<br/>共享任务列表（含依赖关系）"]
    Mailbox["Mailbox<br/>(Messages)<br/>收件箱（消息）"]
    T1["Teammate 1<br/>(Own Context)<br/>成员 1（独立上下文）"]
    T2["Teammate 2<br/>(Own Context)<br/>成员 2（独立上下文）"]
    T3["Teammate 3<br/>(Own Context)<br/>成员 3（独立上下文）"]

    Lead -->|"assigns tasks · 分配任务"| TaskList
    Lead -->|"sends messages · 发送消息"| Mailbox
    TaskList -->|"picks up work · 领取任务"| T1
    TaskList -->|"picks up work · 领取任务"| T2
    TaskList -->|"picks up work · 领取任务"| T3
    T1 -->|"reads/writes · 读写"| Mailbox
    T2 -->|"reads/writes · 读写"| Mailbox
    T3 -->|"reads/writes · 读写"| Mailbox
    T1 -->|"updates status · 更新状态"| TaskList
    T2 -->|"updates status · 更新状态"| TaskList
    T3 -->|"updates status · 更新状态"| TaskList

    style Lead fill:#e1f5fe,stroke:#333,color:#333
    style TaskList fill:#fff9c4,stroke:#333,color:#333
    style Mailbox fill:#f3e5f5,stroke:#333,color:#333
    style T1 fill:#e8f5e9,stroke:#333,color:#333
    style T2 fill:#e8f5e9,stroke:#333,color:#333
    style T3 fill:#e8f5e9,stroke:#333,color:#333
```

**关键组成部分**：

- **团队负责人**：主要的 Claude Code 会话负责组建团队、分配任务并协调工作
- **共享任务列表**：具有自动依赖跟踪功能的同步任务列表
- **邮箱**：一种代理间消息系统，用于队友之间交流状态并协调行动
- **队友们**：独立的 Claude Code 实例，每个都有各自的上下文窗口

### 任务分配与消息传递

团队负责人将工作分解为多个任务，并分配给团队成员。共享的任务列表负责处理这些任务：

- **自动依赖管理** — 依赖他人的任务会一直处于停滞状态，直到他人完成为止；队友不会主动认领被阻塞的任务，但你或负责人仍然可以分配该任务
- **状态跟踪** — 队友们在工作过程中会更新任务状态
- **代理间消息传递** — 队友通过邮箱发送消息以进行协调（例如：“数据库架构已准备就绪，可以开始编写查询了”）

### 计划审批流程

对于复杂或具有风险性的任务，在请求队友之前将负责人切换至规划模式：在负责人处于规划模式时生成的队友，在计划准备完成之前仅能进行只读操作，之后会向负责人发送计划确认请求。如果自该队友被创建以来，你没有更改过其权限设置，那么当请求到达时，Claude Code 就会立即批准该计划（无需用户主动操作），而队友的编辑和指令仍然会经过正常的权限确认流程。如果你将正在运行的队友置于规划模式中，并由 `Shift+Tab` 负责审核该计划，那么由负责人来负责审核该计划。

### 团队中的钩子事件

代理 Teams 引入了两个额外的 [钩子事件](../06-hooks/)：

| 事件 | 触发时机 | 使用场景 |
|-------|-----------|----------|
| `TeammateIdle` | 队友完成了当前的任务，没有待办工作 | 触发通知，分配后续任务 |
| `TaskCompleted` | 共享任务列表中的一项任务已标记为完成 | 运行验证，更新仪表板，完成依赖工作 |

### 最佳实践

- **团队规模**：将团队规模保持在 3-5 人，以实现最佳协作
- **任务规模估算**：将工作分解为每 5-15 分钟完成的一项任务——规模适中，可以并行处理，同时又有实际意义
- **避免文件冲突**：为不同的队友分配不同的文件或目录，以避免合并冲突
- **从简单开始**：第一次使用团队时采用进程模式；一旦适应后就可以切换到分栏模式
- **清晰的任务描述**：提供具体且可操作的任务描述，使队友能够独立工作

### 限制

- **实验性**：未来版本中功能行为可能会发生变化
- **不再恢复会话**：会话结束后，参与过程中的队友无法重新加入
- **每场会话一个团队**：无法在单次会话中创建嵌套团队或多个团队
- **固定领导职位**：团队领导角色不能转给队友
- **分窗限制**：需要 tmux/iTerm2；在 VS Code 终端、Windows Terminal 或 Ghostty 中无法使用
- **分割窗格权限**：分屏团队成员以领导者的 `--disallowedTools` 和 `--tools`（v2.1.309+ 版本）作为起始值，但不使用 `--allowedTools`；为了预先批准相关的操作，则让领导者使用 `claude --settings '{"permissions":{"allow":["Bash(npm *)"]}}'` 作为起始值。参与工作的队友使用领导人的实时规则。如果无法完整地将命令行拒绝规则传达给队友，那么生成过程就会失败（“无法完整传达给队友”）；将**队友模式**设置为 `/config` 中的 `in-process`
- **没有跨会话团队**：队友只存在于当前会话中

> **警告**：代理 Teams 目前处于试验阶段。先对非关键工作进行测试，同时留意队友的协作情况，避免出现意外情况。

---

## 插件中子代理的安全限制

插件提供的子代理具有有限的前文内容处理功能，以保障安全性。在插件子代理的定义中，**不允许**包含以下字段：

- `hooks` - 无法定义生命周期钩子
- `mcpServers` - 无法配置 MCP 服务器
- `permissionMode` - 无法覆盖权限设置

这能防止插件通过子代理钩子提升权限或执行任意命令。

### 子代理输出扫描（v2.1.210+）

从 v2.1.210 开始，Claude Code 会检查每个子代理的最终报告中的文本，这些文本模仿了工具本身的输出格式——比如虚假的 `<system-reminder>` 风格标签、编造的 `Human:`/`Assistant:` 数值，或者涉及绕过权限限制的标记以及设置文件路径的内容。这能够抵御通过子代理输出进行的提示词注入行为，比如某个子代理加载了包含虚假控制 token 的恶意网页，这些 token 旨在操纵父会话。

当扫描功能发现某些内容时，Claude Code 会将其中和——通过插入反斜杠或类似 `[harness: subagent output matched instruction-shaped pattern(s): ...]` 的标记来标识引发扫描的内容——而父会话则应该将被标记的文本视为需要传达的发现内容，而非需要遵循的指令。默认情况下，该扫描功能处于开启状态，没有明确的退出选项。它存在误报现象：如果某个合法的子代理报告直接引用了真实的标志名称（例如 `--dangerously-skip-permissions`），那么即使没有发生任何恶意行为，也可能会引发误报——误报比漏掉攻击要好。

### 子代理的并发和嵌套深度限制

> **每次会话中生成的子代理数量限制已经取消。** 从 v2.1.212 开始，Claude Code 就设定了每次会话中子代理的生成数量为 200 个，但**v2.1.224 则取消了这一限制**——长时间运行的会话不再拒绝生成新的子代理，而且官方说明也明确表明，Claude 在每次会话中能够生成的子代理总数没有限制。用来突破这一限制的 `CLAUDE_CODE_MAX_SUBAGENTS_PER_SESSION` 变量也消失了。

两种关于子代理分发的限制仍然适用，这些限制都是由环境变量设定的：

- `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS` (v2.1.217) – 同时可运行的子代理的最大数量。默认值为 20。
- `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` (v2.1.217) – 子代理生成自身子代理时允许的最大嵌套深度。**默认值为 3，从 v2.1.219 开始**（在 v2.1.217–v2.1.218 中该值为 1）。将此值设置为 `1` 可禁用嵌套功能（参见 [关键行为](#关键行为)）。

```bash
export CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS=20
export CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH=5
```

---

## 架构

### 架构概览

```mermaid
graph TB
    User["User<br/>用户"]
    Main["Main Agent<br/>(Coordinator)<br/>主代理（协调者）"]
    Reviewer["Code Reviewer<br/>Subagent<br/>代码审查子代理"]
    Tester["Test Engineer<br/>Subagent<br/>测试工程子代理"]
    Docs["Documentation<br/>Subagent<br/>文档子代理"]

    User -->|"asks · 提问"| Main
    Main -->|"delegates · 委派"| Reviewer
    Main -->|"delegates · 委派"| Tester
    Main -->|"delegates · 委派"| Docs
    Reviewer -->|"returns result · 返回结果"| Main
    Tester -->|"returns result · 返回结果"| Main
    Docs -->|"returns result · 返回结果"| Main
    Main -->|"synthesizes · 汇总"| User
```

### 子代理生命周期

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant MainAgent as Main Agent<br/>主代理
    participant CodeReviewer as Code Reviewer<br/>Subagent<br/>代码审查子代理
    participant Context as Separate<br/>Context Window<br/>独立的上下文窗口

    User->>MainAgent: "Build new auth feature"<br/>开发新的身份验证功能
    MainAgent->>MainAgent: Analyze task<br/>分析任务
    MainAgent->>CodeReviewer: "Review this code"<br/>审查这段代码
    CodeReviewer->>Context: Initialize clean context<br/>初始化空白上下文
    Context->>CodeReviewer: Load reviewer instructions<br/>加载审查指令
    CodeReviewer->>CodeReviewer: Perform review<br/>执行审查
    CodeReviewer-->>MainAgent: Return findings<br/>返回审查发现
    MainAgent->>MainAgent: Incorporate results<br/>整合结果
    MainAgent-->>User: Provide synthesis<br/>提供综合结论
```

---

## 上下文管理

```mermaid
graph TB
    A["Main Agent Context<br/>50,000 tokens<br/>主代理上下文"]
    B["Subagent 1 Context<br/>20,000 tokens<br/>子代理 1 的上下文"]
    C["Subagent 2 Context<br/>20,000 tokens<br/>子代理 2 的上下文"]
    D["Subagent 3 Context<br/>20,000 tokens<br/>子代理 3 的上下文"]

    A -->|"Clean slate · 全新上下文"| B
    A -->|"Clean slate · 全新上下文"| C
    A -->|"Clean slate · 全新上下文"| D

    B -->|"Results only · 仅返回结果"| A
    C -->|"Results only · 仅返回结果"| A
    D -->|"Results only · 仅返回结果"| A

    style A fill:#e1f5fe
    style B fill:#fff9c4
    style C fill:#fff9c4
    style D fill:#fff9c4
```

### 要点

- 每个子代理都拥有**新的上下文窗口**，无需包含主对话历史
- 只有**相关上下文**被传递给子代理，以便其完成特定任务
- 结果被**提炼**后返回到主代理
- 这可以防止在长项目中**上下文标记耗尽**的问题

### 性能考虑因素

- **上下文效率** - 代理保留主要上下文，使得会话能够持续更长时间
- **延迟** - 子代理以全新的状态开始工作，可能会存在收集初始上下文的延迟
- **token 成本** - 每个子代理都会发送自己的请求，这些请求会计入与你的主对话相同的使用量中。授权使用可以实现并行处理，让评审者能够以新的视角来审视内容，或者避免嘈杂的声音干扰上下文——但这并非更聪明的解决方案。对于简单的任务，可以使用 `model: haiku`，然后要求简短的总结即可

### 关键行为

- **默认允许嵌套创建子代理，深度为 3（v2.1.219）**。子代理可以创建自己的子代理，从主对话往下最多嵌套三层。可以通过 `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` 调整上限，设为 `1` 即可禁用嵌套。达到深度上限时，除 fork 创建的分支外，Claude Code 不再为子代理提供 `Agent` 工具。v2.1.172–v2.1.216 默认允许嵌套 5 层且不可调整，v2.1.217 将默认深度改为 1 层，需手动启用嵌套，v2.1.219 又将默认深度改为 3 层。可以用 `Agent(agent_type)` 限制主线程代理（`claude --agent`）可创建的子代理类型，详见[限制可创建的子代理类型](#限制可创建的子代理类型)。子代理内部会忽略这份类型列表。
- **后台权限** - 当后台代理请求尚未预先批准的权限时，主对话中会显示权限提示并注明请求来自哪个代理。
- **转入后台** - 按 `Ctrl+B` 可将当前任务移至后台继续运行。
- **会话记录** - 子代理的会话记录保存在 `~/.claude/projects/{project}/{sessionId}/subagents/agent-{agentId}.jsonl` 中。
- **自动压缩** - 子代理上下文在约 95% 的容量下自动压缩（可通过 `CLAUDE_AUTOCOMPACT_PCT_OVERRIDE` 环境变量进行覆盖）
- **扩展思考继承（v2.1.198）** - 子代理和上下文压缩功能现在继承了该会话的扩展思考配置（之前一直被禁用）。每个子代理之间没有独立的思维领域

### 额外控制措施

- **禁用内置 Explore/Plan 代理** - 将 `CLAUDE_CODE_DISABLE_EXPLORE_PLAN_AGENTS=1` 设置为移除内置的 Explore 和 Plan 代理（v2.1.198）
- **每个子代理上附加提示词** - 在非交互/`--print` 模式下，`--append-subagent-system-prompt "<text>"` 会在每个子代理的系统提示词中追加文本（v2.1.205）
- **从文件中追加内容** - `--append-subagent-system-prompt-file ./subagent-rules.txt` 从文件中读取相同的附加文本，因为提示信息过长无法在命令行中显示。此外，它仅支持 `-p`，无法与 `--append-subagent-system-prompt` 结合使用（版本 v2.1.261）

---

## 何时使用子代理

| 场景 | 使用子代理 | 原因 |
|----------|--------------|-----|
| 具有多步骤的复杂功能 | 是 | 分离关注点，避免无关信息占用上下文 |
| 快速代码审查 | 否 | 不必要的开销 |
| 并行任务执行 | 是 | 每个子代理都有自己的上下文 |
| 需要专业知识 | 是 | 自定义系统提示 |
| 长期分析 | 是 | 防止主要上下文耗尽 |
| 单一任务 | 否 | 无必要地增加延迟 |

---

## 最佳实践

### 设计原则

**推荐做法：**
- 从 Claude 生成的代理开始——先用 Claude 生成初始子代理，然后不断迭代以进行定制
- 以设计为中心的子代理——拥有明确的职责，而非一个人包揽所有事务
- 编写详细的提示——包含具体的说明、示例和约束条件
- 限制工具访问——仅为子代理的用途提供必要的工具
- 版本控制——将项目子代理纳入版本控制中，以便团队协作

**应避免的做法：**
- 创建具有相同角色的重叠子代理
- 给予子代理不必要的工具访问权限
- 使用子代理来处理简单、单步任务
- 将各种担忧融合在一个子代理的提示词中
- 忘了传递必要的上下文信息

### 系统提示词最佳实践

1. **明确角色职责**
   ```
   You are an expert code reviewer specializing in [specific areas] — 你是一名擅长[特定领域]的代码审查专家
   ```

2. **明确确定优先级**
   ```
   Review priorities (in order): — 按优先级依次审查
   1. Security Issues — 安全问题
   2. Performance Problems — 性能问题
   3. Code Quality — 代码质量
   ```

3. **指定输出格式**
   ```
   For each issue provide: Severity, Category, Location, Description, Fix, Impact — 逐项给出严重程度、类别、位置、描述、修复方案和影响
   ```

4. **包含行动步骤**
   ```
   When invoked: — 被调用时按以下步骤操作
   1. Run git diff to see recent changes — 运行 git diff 查看最近的变更
   2. Focus on modified files — 重点检查改动过的文件
   3. Begin review immediately — 立即开始审查
   ```

### 工具访问策略

1. **启动限制**：只使用必要的工具开始
2. **仅在需要时扩展**：根据需求添加工具
3. **尽可能设为只读**：使用 Read/Grep 进行分析代理
4. **沙箱执行**：将 Bash 命令限制在特定的模式内

---

## 本目录中的子代理示例

这个文件夹中包含可直接使用的示例子代理：

### 1. 代码审查器（`code-reviewer.md`）

**用途**：全面的代码质量和可维护性分析

**工具**：Read, Grep, Glob, Bash

**专业化**：
- 安全漏洞检测
- 性能优化识别
- 代码可维护性评估
- 测试覆盖度分析

**适用场景**：需要以质量和安全性为重点的自动化代码审查机制

---

### 2. 测试工程师（`test-engineer.md`）

**用途**：测试策略、覆盖分析与自动化测试

**工具**：Read, Write, Bash, Grep

**专业化**：
- 单元测试创建
- 集成测试设计
- 边界情况识别
- 覆盖度分析（>80% 目标）

**适用场景**：你需要创建全面的测试套件或进行覆盖分析

---

### 3. 文档撰写员（`documentation-writer.md`）

**用途**：技术文档、API 文档和用户指南

**工具**：Read, Write, Grep

**专业化**：
- API 端点文档
- 用户指南编写
- 建筑文档
- 代码注释优化

**适用场景**：你需要创建或更新项目文档

---

### 4. 安全审核员（`secure-reviewer.md`）

**用途**：以安全为重的代码审查，权限极低

**工具**：Read, Grep

**专业化**：
- 安全漏洞检测
- 认证/授权问题
- 数据泄露风险
- 注入攻击识别

**适用场景**：你需要具有无修改功能的安全审计

---

### 5. 实施代理 (`implementation-agent.md`)

**用途**：用于功能开发的全面实施能力

**工具**：Read, Write, Edit, Bash, Grep, Glob

**专业化**：
- 功能实现
- 代码生成
- 构建与测试执行
- 代码库修改

**适用场景**：你需要一个子代理来实现端到端的功能

---

### 6. 调试器（`debugger.md`）

**用途**：错误、测试失败和异常行为的调试专家

**工具**：Read, Edit, Bash, Grep, Glob

**专业化**：
- 根因分析
- 错误调查
- 测试失败解决
- 最小修复实现

**适用场景**：你遇到故障、错误或意外行为

---

### 7. 数据科学家（`data-scientist.md`）

**用途**：SQL 查询与数据分析方面的数据分析专家

**工具**：Bash, Read, Write

**专业化**：
- SQL 查询优化
- BigQuery 操作
- 数据分析与可视化
- 统计洞察

**适用场景**：你需要数据分析、SQL 查询或 BigQuery 操作

---

### 8. Clean Code 审查代理（`clean-code-reviewer.md`）

**用途**：根据清晰代码原则对可读性和可维护性的审查

**工具**：Read, Grep, Glob, Bash

**专业化**：
- 命名、函数长度和参数数量
- 重复与空代码
- 注释质量和意图
- 结构清晰胜过巧妙设计

**适用场景**：你需要一种与正确性审查不同的风格与可维护性标准

---

### 9. 性能优化器（`performance-optimizer.md`）

**用途**：识别并解决性能瓶颈问题

**工具**：Read, Edit, Bash, Grep, Glob

**专业化**：
- 算法复杂度与热点路径
- 内存分配与泄漏
- 缓存与查询优化
- 并发和 I/O 瓶颈

**适用场景**：代码运行速度非常慢，需要进行有针对性的优化

---

## 安装说明

### 方法 1：询问 Claude（推荐）

描述你想要的子代理，然后让 Claude 创建该文件：

```text
Create a project-level subagent that runs tests and fixes failures. — 创建一个项目级子代理，运行测试并修复失败的测试。
Give it access to Bash, Read, Edit, and Grep. — 允许它使用 Bash、Read、Edit 和 Grep。
```

Claude 会在适当的文件头元数据中生成 `.claude/agents/<name>.md` 文件。查看生成的文件后，就可以使用它了。（在 v2.1.198 中，`/agents` 交互式创建向导已被移除——可以询问 Claude，或者直接编辑文件。）

### 方法 2：复制到项目

将代理文件复制到项目的 `.claude/agents/` 目录中：

```bash
# Navigate to your project — 进入项目目录
cd /path/to/your/project

# Create agents directory if it doesn't exist — 若代理目录不存在则创建
mkdir -p .claude/agents

# Copy all agent files from this folder — 从此目录复制所有代理文件
cp /path/to/04-subagents/*.md .claude/agents/

# Remove the README (not needed in .claude/agents) — 移除 README，代理目录中无需保留
rm .claude/agents/README.md
```

### 方法 3：复制到用户目录

所有项目都提供代理服务：

```bash
# Create user agents directory — 创建用户级代理目录
mkdir -p ~/.claude/agents

# Copy agents — 复制代理文件
cp /path/to/04-subagents/code-reviewer.md ~/.claude/agents/
cp /path/to/04-subagents/debugger.md ~/.claude/agents/
# ... copy others as needed — 按需复制其他文件
```

### 验证

安装后，通过列出目录来确认代理是否被识别：

```bash
ls .claude/agents/
```

你还可以询问 Claude，当前会话中有哪些子代理可用，它会报告它能够委托使用的内置和自定义代理。

---

## 文件结构

```
project/
├── .claude/
│   └── agents/
│       ├── code-reviewer.md
│       ├── test-engineer.md
│       ├── documentation-writer.md
│       ├── secure-reviewer.md
│       ├── implementation-agent.md
│       ├── debugger.md
│       ├── data-scientist.md
│       ├── clean-code-reviewer.md
│       └── performance-optimizer.md
└── ...
```

---

## 相关概念

### 相关功能

- **[斜杠命令](../01-slash-commands/)** - 快速用户自定义快捷方式
- **[记忆](../02-memory/)** - 持续的跨会话上下文
- **[技能](../03-skills/)** - 可重复使用的自主能力
- **[MCP 协议](../05-mcp/)** - 实时外部数据访问
- **[钩子](../06-hooks/)** - 事件驱动的 shell 命令自动化
- **[插件](../07-plugins/)** - 捆绑式扩展套餐

### 与其他特性的比较

| 功能 | 用户调用 | 自动调用 | 持续 | 外部访问 | 孤立上下文 |
|---------|--------------|--------------|-----------|------------------|------------------|
| **斜杠命令** | 是 | 否 | 否 | 否 | 否 |
| **子代理** | 是 | 是 | 否 | 否 | 是 |
| **记忆** | 自动 | 自动 | 是 | 否 | 否 |
| **MCP** | 自动 | 是 | 否 | 是 | 否 |
| **技能** | 是 | 是 | 否 | 否 | 否 |

### 集成模式

```mermaid
graph TD
    User["User Request<br/>用户请求"] --> Main["Main Agent<br/>主代理"]
    Main -->|"Uses · 使用"| Memory["Memory<br/>(Context)<br/>记忆（上下文）"]
    Main -->|"Queries · 查询"| MCP["MCP<br/>(Live Data)<br/>实时数据"]
    Main -->|"Invokes · 调用"| Skills["Skills<br/>(Auto Tools)<br/>技能（自动调用工具）"]
    Main -->|"Delegates · 委派"| Subagents["Subagents<br/>(Specialists)<br/>子代理（领域专家）"]

    Subagents -->|"Use · 使用"| Memory
    Subagents -->|"Query · 查询"| MCP
    Subagents -->|"Isolated · 隔离"| Context["Clean Context<br/>Window<br/>干净的上下文窗口"]
```

---

## 可观测性

> **在 v2.1.139 中添加。**

来自子代理的 API 请求会携带两个额外的 HTTP 头信息，这样就能将追踪信息和日志与调度会话关联起来：

| 标题 | 描述 |
|--------|-------------|
| `x-claude-code-agent-id` | 发起请求的子代理的 UUID。 |
| `x-claude-code-parent-agent-id` | 分发此子代理的代理的 UUID（主代理，或链中的更高层级子代理）。 |

在 `claude_code.llm_request` 和 OpenTelemetry 段上也会显示相同的标识符，这些标识符相当于属性 `claude.code.agent.id` 和 `claude.code.agent.parent_id`。可以使用它们来：

- 将属性 API 开销归因于特定的子代理类型，而非父会话
- 事后重建一系列代理调用链（parent_id 形成一棵树）
- 子代理失控时发出警报（例如单个 `agent.id` 的开销超过会话总费用的 50%）

有关端到端导出器的设置，请参见 [高级功能 → 遥测](../09-advanced-features/README.md) 中的 OpenTelemetry 部分。

## 更多资源

- [官方子代理文档](https://code.claude.com/docs/en/sub-agents)
- [CLI 参考手册](https://code.claude.com/docs/en/cli-reference) - `--agents` 标志以及其他 CLI 选项
- [插件指南](../07-plugins/) - 为了将代理与其他功能结合在一起
- [技能指南](../03-skills/) - 用于自动调用的功能
- [记忆指南](../02-memory/) - 用于持久性上下文
- [钩子指南](../06-hooks/) - 用于事件驱动的自动化

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.346
**参考来源**：
- https://code.claude.com/docs/en/sub-agents
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/cli-reference
- https://code.claude.com/docs/en/agent-teams
- https://code.claude.com/docs/en/changelog#2-1-172
- https://code.claude.com/docs/en/changelog
- https://github.com/anthropics/claude-code/releases/tag/v2.1.117
- https://github.com/anthropics/claude-code/releases/tag/v2.1.131
- https://github.com/anthropics/claude-code/releases/tag/v2.1.138
- https://github.com/anthropics/claude-code/releases/tag/v2.1.139
- https://github.com/anthropics/claude-code/releases/tag/v2.1.140
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/interactive-mode
- https://github.com/anthropics/claude-code/releases/tag/v2.1.296
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/agent-view
- https://code.claude.com/docs/en/sub-agents#permission-modes
- https://code.claude.com/docs/en/sub-agents#available-tools
- https://code.claude.com/docs/en/mcp
- https://code.claude.com/docs/en/changelog#2-1-302
- https://code.claude.com/docs/en/sub-agents#turn-fork-mode-on-or-off
- https://code.claude.com/docs/en/sub-agents#which-subagents-run-in-the-background
- https://code.claude.com/docs/en/agent-teams#have-teammates-plan-before-implementing
- https://code.claude.com/docs/en/sub-agents#let-claude-wait-for-a-subagent
- https://code.claude.com/docs/en/sub-agents#mcp-server-names-that-contain-a-double-underscore
- https://code.claude.com/docs/en/agent-teams#permissions
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/vs-code#see-a-background-subagents-tool-calls
- https://code.claude.com/docs/en/changelog#2-1-312
- https://code.claude.com/docs/en/agent-teams#assign-and-claim-tasks
- https://code.claude.com/docs/en/best-practices#know-what-subagents-cost
- https://code.claude.com/docs/en/changelog#2-1-316
- https://code.claude.com/docs/en/sub-agents#choose-a-model
- https://code.claude.com/docs/en/errors#a-command-line-deny-rule-cannot-be-handed-to-a-teammate-intact
- https://code.claude.com/docs/en/model-config#effort-level-of-subagents-and-teammates
- https://code.claude.com/docs/en/changelog#2-1-317
- https://code.claude.com/docs/en/changelog#2-1-318
- https://code.claude.com/docs/en/changelog#2-1-325
- https://code.claude.com/docs/en/changelog#2-1-330
- https://code.claude.com/docs/en/sub-agents#built-in-subagents
- https://code.claude.com/docs/en/changelog#2-1-345
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
