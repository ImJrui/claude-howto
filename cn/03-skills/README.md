<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# Agent Skills 指南

Agent Skills 以文件形式保存可复用的能力，扩展 Claude 的功能。它把专业知识、工作流和最佳实践封装成易于发现的组件，Claude 会在需要时自动调用。

## 概述

**Agent Skills** 让通用代理具备模块化的专业能力。提示词通常是在对话中为一次性任务提供的指令。技能则按需加载，省去了在不同对话中反复提供相同指导的麻烦。

### 主要优势

- **让 Claude 擅长特定任务**：按专业领域的任务需求定制能力
- **减少重复劳动**：创建一次，即可在不同对话中自动使用
- **组合多种能力**：组合多个技能，构建复杂工作流
- **推广工作流**：在多个项目和团队中复用技能
- **保证质量**：把最佳实践直接融入工作流

技能遵循 [Agent Skills](https://agentskills.io) 开放标准，可跨多种 AI 工具使用。Claude Code 在此基础上增加了调用控制、子代理执行和动态上下文注入等功能。

> **注意**：自定义斜杠命令已并入技能。`.claude/commands/` 中的文件仍然有效，支持相同的文件头字段。新建时推荐使用技能。两种格式在同一位置同时存在时（例如 `.claude/commands/review.md` 和 `.claude/skills/review/SKILL.md`），技能优先。

## 技能的工作原理与渐进式披露

技能采用**渐进式披露**架构。Claude 按需分阶段加载信息，避免一开始就占用大量上下文。这样既能有效管理上下文，又能持续扩展可用的技能。

### 三个加载层级

```mermaid
graph TB
    subgraph "Level 1: Metadata (Always Loaded) · 第 1 层：元数据（始终加载）"
        A["YAML Frontmatter<br/>YAML 文件头"]
        A1["~100 tokens per skill<br/>每项技能约 100 个 token"]
        A2["name + description<br/>名称和描述"]
    end

    subgraph "Level 2: Instructions (When Triggered) · 第 2 层：指令（触发时加载）"
        B["SKILL.md Body<br/>SKILL.md 正文"]
        B1["Under 5k tokens<br/>少于 5,000 个 token"]
        B2["Workflows & guidance<br/>工作流与操作指南"]
    end

    subgraph "Level 3: Resources (As Needed) · 第 3 层：资源（按需加载）"
        C["Bundled Files<br/>随附文件"]
        C1["Effectively unlimited<br/>实际使用中几乎不受限制"]
        C2["Scripts, templates, docs<br/>脚本、模板和文档"]
    end

    A --> B
    B --> C
```

| 级别 | 加载时机 | token 开销 | 内容 |
|-------|------------|------------|---------|
| **级别 1：元数据** | 始终（启动时） | 每项技能约 100 个 token | YAML 文件头中的 `name` 和 `description` |
| **级别 2：操作说明** | 技能触发时 | 少于 5,000 个 token | 包含操作步骤和指导说明的 SKILL.md 正文 |
| **级别 3 及以上：资源** | 根据需要 | 基本不受限制 | 通过 bash 执行随附文件，不将文件内容加载到上下文中 |

这让技能保持轻量。实际触发前，Claude 只需知道有哪些技能以及何时使用。不过，列出的每项技能仍有一定开销，因为每轮对话都会将其描述加入上下文。

## 技能加载过程

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude
    participant System as System<br/>系统
    participant SkillInst as Skill Instructions<br/>技能指令
    participant SkillRes as Skill Resources<br/>技能资源

    User->>Claude: "Review this code for security issues"<br/>检查这段代码有无安全问题
    Claude->>System: Check available skills (metadata)<br/>检查可用技能的元数据
    System-->>Claude: Skill descriptions loaded at startup<br/>启动时已加载技能描述
    Claude->>Claude: Match request to skill description<br/>将请求与技能描述匹配
    Claude->>SkillInst: Read code-review-specialist/SKILL.md<br/>读取代码审查技能文件
    SkillInst-->>Claude: Level 2: Instructions loaded<br/>第 2 层：已加载指令
    Claude->>Claude: Determine: Need templates?<br/>判断是否需要模板
    Claude->>SkillRes: Read templates/checklist.md<br/>读取检查清单模板
    SkillRes-->>Claude: Level 3: Template loaded<br/>第 3 层：已加载模板
    Claude->>Claude: Execute skill instructions<br/>执行技能指令
    Claude->>User: Comprehensive code review<br/>全面审查代码
```

## 技能类型与位置

| 类型 | 位置 | 作用范围 | 共享 | 最适合 |
|------|----------|-------|--------|----------|
| **企业** | 托管设置 | 所有组织用户 | 是 | 组织整体标准 |
| **个人** | `~/.claude/skills/<skill-name>/SKILL.md` | 个人 | 否 | 个人工作流程 |
| **项目** | `.claude/skills/<skill-name>/SKILL.md` | 团队 | 是的（通过 git） | 团队标准 |
| **插件** | `<plugin>/skills/<skill-name>/SKILL.md` | 在启用的情况下 | 取决于 | 与插件一起打包 |

不同层级存在同名技能时，按**企业 > 个人 > 项目**的顺序确定优先级。`~/.claude/skills/` 和 `.claude/skills/` 中如果有同名技能，将运行个人技能。如需调整技能的可见性，同时保持优先级不变，请使用 `skillOverrides` 设置（v2.1.129+），详见 [控制技能的可见性](#控制技能可见性-skilloverrides)。插件技能采用 `plugin-name:skill-name` 命名空间，因而不会发生冲突。

> **子代理如何发现技能（v2.1.133+）**：子代理现在可以通过技能工具来发现项目、用户和插件技能，其方式与主会话相同。早期版本中，子代理只能访问自己内部的集合，这导致技能+ 子代理的工作流程效率下降；从 v2.1.133 开始，两种方式都可以看到相同的技能目录了。

### 自动发现

**嵌套目录**：当你在子目录中处理文件时，Claude Code 会自动从嵌套的 `.claude/skills/` 目录中识别出技能。例如，如果你正在编辑 `packages/frontend/` 中的文件，Claude Code 也会在 `packages/frontend/.claude/skills/` 中查找技能。这支持单仓库架构，其中各个包拥有独立的技能。当嵌套技能的名称与仓库根目录下的技能相同时，**两者都会被加载**：对于根目录下的 `deploy` 技能，在 `apps/web/.claude/skills/` 和 `/deploy` 中会加载根目录的技能，而在 `/apps/web:deploy` 中则加载嵌套的技能。更新日志中还提到了两个例外情况，这些情况技能文档中尚未提及：当 Bash 沙箱处于开启状态（v2.1.319+）时，位于起始文件夹下的嵌套 `.claude/skills` 文件夹中的技能只有在你在该文件夹或 `/cd` 中启动 Claude Code 时才会被加载；此外，当 Claude 在处理 `~/.claude/plugins` 文件夹中的文件时，`.claude/skills` 文件夹也不再会被加载（v2.1.321+）。

**`--add-dir` 目录**：通过 `--add-dir` 添加的目录中的技能信息，会随着实时变化检测而自动加载。对这些目录中的技能文件进行任何编辑后，无需重启 Claude Code，即可立即生效。如果某个新增目录中的技能与某个企业、个人或项目的技能，或者之前添加的目录中的技能名称相同，那么该技能就会以带前缀的名称来运行。例如，当两个地方都有 `--add-dir ../cli` 和 `verify` 技能时，`/verify` 就会运行该项目的技能，而 `/cli:verify` 则运行来自 `../cli` 的技能（版本 v2.1.309+）。

**重新加载技能**：`/reload-skills` 命令（版本 v2.1.152）会重新扫描所有技能目录，而无需重启会话——这在添加或编辑那些无法被实时检测到的技能时非常有用。`SessionStart` 钩子可以通过返回 `reloadSkills: true` 来触发同样的重新扫描操作（参见 [钩子](../06-hooks/README.md)）。

**描述预算**：技能描述（一级元数据）的篇幅上限为**上下文窗口的 1%**（备用值：**8,000 个字符**）。如果你安装了大量技能，那么描述内容可能会被缩短。所有技能名称都会被包含在内，但描述内容会进行适当精简。在描述中重点突出主要使用场景。可以通过 `SLASH_COMMAND_TOOL_CHAR_BUDGET` 环境变量来修改预算限制。

## 创建自定义技能

### 基本目录结构

```
my-skill/
├── SKILL.md           # Main instructions (required) — 主指令文件，必需
├── template.md        # Template for Claude to fill in — 供 Claude 填写的模板
├── examples/
│   └── sample.md      # Example output showing expected format — 展示预期格式的输出示例
└── scripts/
    └── validate.sh    # Script Claude can execute — Claude 可执行的脚本
```

### SKILL.md 格式

```yaml
---
name: your-skill-name
description: Brief description of what this Skill does and when to use it — 简述技能的作用和使用时机
---

# Your Skill Name — 你的技能名称

## Instructions — 操作指令
Provide clear, step-by-step guidance for Claude. — 为 Claude 提供清晰、分步的操作指引。

## Examples — 示例
Show concrete examples of using this Skill. — 展示如何使用该技能的具体示例。
```

### 推荐字段

- **description**（推荐）：说明技能的作用和使用时机。若省略，Claude Code 会使用 Markdown 正文的第一个非空行。技能列表中 `description` 和 `when_to_use` 合并后的内容上限为 **1,536 个字符**，可通过 `skillListingMaxDescChars` 调整。Claude 会根据这段文字判断何时调用技能。
- **name**（可选）：默认使用技能的**目录名**。填写此字段即可设置显示名称。为方便跨平台使用，建议只用小写字母、数字和连字符，最多 64 个字符（claude.ai 和 Skills API 强制要求这种格式）。从 v2.1.299 起，如果技能或命令的名称包含隐藏字符、改变文本方向的字符、形似空格的字符、`<` 或 `>`，或超过 256 个字符，Claude Code 就会跳过它，直到你重命名。在 Claude Code 中，`anthropic-skills` 和 `synced` 是保留名称，在插件以外不会加载。在已启用电脑操作功能的 Mac 上，`computer-use` 也是保留名称（据 v2.1.332 更新日志）。你自己创建的同名技能或命令会停止加载，启动提示会要求你重命名。上传到 claude.ai 或 Skills API 的技能还须遵守更严格的规定，名称中不得出现“anthropic”或“claude”。对于插件技能，`name` 还决定了命令的最后一段名称。

SKILL.md 中的文件头字段全部可选，唯一建议填写的是 `description`。从 v2.1.340 起，如果项目或插件提供的技能、命令或代理文件开头的元数据超过 64 KB，系统就不会加载它。`/status` 会指出具体文件（据更新日志，技能文档尚未列出此限制）。

### 可选文件头字段

```yaml
---
name: my-skill
description: What this skill does and when to use it — 说明技能的作用和使用时机
argument-hint: "[filename] [format]"        # Hint for autocomplete — 自动补全提示
disable-model-invocation: true              # Only user can invoke — 仅允许用户调用
user-invocable: false                       # Hide from slash menu — 从斜杠命令菜单中隐藏
allowed-tools: Read, Grep, Glob             # Pre-approve these tools (no permission prompts) while the skill runs — 技能运行时预先批准这些工具，免去权限提示
disallowed-tools: Write, Edit               # Remove specific tools while active (v2.1.152) — 技能生效期间移除指定工具
model: opus                                 # Specific model to use — 指定使用的模型
effort: high                                # Effort for the rest of the turn (low, medium, high, xhigh, max) — 本轮剩余部分的推理强度
context: fork                               # Run in isolated subagent — 在隔离的子代理中运行
agent: Explore                              # Which agent type (with context: fork) — 指定使用 fork 上下文时的代理类型
background: false                           # Fork skills run in background (default true); false = foreground — 派生的技能默认在后台运行，设为 false 改为前台运行
shell: bash                                 # Shell for commands: bash (default) or powershell — 执行命令的 Shell，默认为 bash，也可用 powershell
hooks:                                      # Hooks registered when the skill is invoked — 调用技能时注册的钩子
  PreToolUse:
    - matcher: "Bash"
      hooks:
        - type: command
          command: "./scripts/validate.sh"
paths: "src/api/**/*.ts"               # Glob patterns limiting when skill activates — 用 Glob 模式限制技能的触发条件
---
```

| 字段 | 描述 |
|-------|-------------|
| `name` | 推荐格式（便携式）：仅使用小写字母、数字和连字符，长度不超过 64 个字符。`anthropic-skills` 和 `synced` 在 Claude Code 中被预留了，在支持计算机使用的 Mac 上，`computer-use` 也被预留了（版本 v2.1.332；相关更新日志显示，当前技能文档中尚未列出这一规则）。 |
| `description` | 该技能能做什么，以及何时使用它。在技能列表中，`description` + `when_to_use` 文本被截短为 1,536 个字符（可通过 `skillListingMaxDescChars` 进行调整）。这对自动调用匹配非常重要。角括号以 `&lt;` 和 `&gt;` 的形式显示，因此可以用 `[branch]` 作为占位符，或者将其放在 `argument-hint` 中。 |
| `when_to_use` | 补充说明 Claude 应在什么情况下调用该技能。这段内容会追加到技能列表的 `description` 后面，计入 1,536 个字符的长度上限。 |
| `argument-hint` | `/` 自动补全菜单中显示的提示（例如 `"[filename] [format]"`）。 |
| `disable-model-invocation` | `true`：只有用户可以通过 `/name` 来触发它。Claude 永远不会自动触发它。 |
| `user-invocable` | `false` 在 `/` 菜单中不可见。只有 Claude 能够自动调用它。 |
| `allowed-tools` | 以逗号分隔的工具列表，这些工具可以在没有权限提示词的情况下被技能使用。当管理设置列表中的 `hooks` 对应到 `strictPluginOnlyCustomization` 时，那些在文件头元数据中声明为 `hooks` 的个人或项目技能就会失去这种预先批准资格（v2.1.304）；可以移除其 `hooks`，或者将其转化为插件。 |
| `disallowed-tools` | 在技能激活时需要移除的工具列表，以逗号分隔（补充 `allowed-tools`）。v2.1.152 新增。 |
| `model` | 当使用 `/name` 来运行该技能时，存在不同的模式：可以接受 `/model` 值（例如 `opus`、`sonnet`）或 `inherit`。当 Claude 运行该技能时，会话会保留其模型；从 v2.1.330 开始，该版本包含了子代理、分叉、压缩以及 `/recap` 相关的功能（更新日志）。在规划模式、自动模式或受模型限制的情况下，会话同样可以保留其模型。而使用 `context: fork` 时，则用于设定派生子代理的模型。 |
| `effort` | 当前回合剩余时间的推理强度（用 `context: fork` 表示派生子代理的级别）。可以覆盖会话推理强度，但无法影响 `CLAUDE_CODE_EFFORT_LEVEL` 环境变量。数值：`low`、`medium`、`high`、`xhigh` 或 `max`——这五个数值都可以在 Fable 5.2、Fable 5.1、Fable 5、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8 和 Opus 4.7 中得到验证。对于所有支持“推理强度值”的模型来说，默认推理强度值为 `high`；不过 Fable 5.2、Opus 5.5、Sonnet 5.5 和 Haiku 5.5 的模型则默认为 `medium`，而 Opus 4.7 的模型则默认为 `xhigh`。 |
| `context` | `fork` 在独立的子代理环境中运行该技能，该子代理拥有自己的上下文窗口。 |
| `agent` | 子代理类型，当 `context: fork` 时（例如 `Explore`、`Plan`、`general-purpose`）。 |
| `background` | 只有 `context: fork` 才有意义。对于 `context: fork` 技能，默认设置为 `true`，因此它们会在后台运行；将 `false` 设置为则让它们在前台运行。v2.1.218 新增。 |
| `shell` | 用于 `` !`command` `` 替换的壳层和脚本：`bash`（默认）或 `powershell`。 |
| `hooks` | 当该技能被使用时，钩子就会被注册下来（格式与设置中的“钩子”相同；任何事件都适用）。这些钩子会在会话的剩余时间内保持活跃状态。从 v2.1.304 开始，一个来源（即你的项目、个人技能文件夹或插件）所包含的技能，每会话最多只能注册 1,024 个钩子和 16,384 个匹配字符；超过这个数量后，该技能就会失去其前序钩子（需通过 `/hooks` 来确认）。 |
| `paths` | 限制技能自动激活时的全局模式。采用逗号分隔的字符串或 YAML 列表形式。这些模式与 Claude Code 当前的工作目录相关，而位于工作目录之外的文件，比如通过 `/add-dir` 添加的同级工作树中的文件，则不会符合这些模式（可以在 Claude 中运行代码，或者使用 `/cd`）。其格式与路径特定的规则相同。 |
| `arguments` | 声明该技能所接受的参数，用于自动补全和参数替换。只有前 64 个参数，每个最多 64 个字符会被填充（v2.1.301）。 |
| `metadata` | 可自行添加的键值对，方便管理技能信息（例如 `version`、`author`）。Claude Code 会原样传递这些信息。 |
| `license` | 技能的许可证标识符（例如 `MIT`）。 |
| `compatibility` | 自由文本兼容声明，最多 500 个字符。Claude Code 可以接受该声明，但不会据此采取行动。 |

> **注意**：只有 `name`、`description`、`license`、`compatibility`、`metadata` 和 `allowed-tools` 适用于被上传到 claude.ai 或通过技能 API 创建的技能。表中的其他字段则与 Claude Code 相关。

从 v2.1.218 开始，布尔型前导字段除了支持 `true`/`false` 之外，还支持 `yes`/`no`、`on`/`off` 和 `1`/`0`（不区分大小写）格式。

## 技能内容类型

技能可以包含两种类型的内容，每种内容适用于不同的目的：

### 参考内容

Claude 所拥有的知识可以应用于你当前的工作中——包括各种惯例、模式、风格指南以及专业知识。这些知识与你的对话上下文相契合。

```yaml
---
name: api-conventions
description: API design patterns for this codebase — 本代码库的 API 设计模式
---

When writing API endpoints: — 编写 API 端点时遵循以下规则
- Use RESTful naming conventions — 遵循 RESTful 命名规范
- Return consistent error formats — 统一错误响应格式
- Include request validation — 加入请求校验
```

### 任务内容

针对特定操作的逐步说明。通常直接与 `/skill-name` 一起使用。

```yaml
---
name: deploy
description: Deploy the application to production — 将应用部署到生产环境
context: fork
disable-model-invocation: true
---

Deploy the application: — 部署应用
1. Run the test suite — 运行测试套件
2. Build the application — 构建应用
3. Push to the deployment target — 推送到部署目标
```

## 控制技能的调用方式

默认情况下，你和 Claude 都可以调用任何技能。两个文件头元数据可以控制三种调用模式：

| 文件头元数据 | 你可以调用 | Claude 可以调用 |
|---|---|---|
| （默认值） | 是 | 是 |
| `disable-model-invocation: true` | 是 | 否 |
| `user-invocable: false` | 否 | 是 |

**对于具有副作用的工作流程，使用 `disable-model-invocation: true`**：`/commit`、`/deploy`、`/send-slack-message`。你不想让 Claude 因为代码看起来已经准备就绪就决定部署。

**使用 `user-invocable: false`**来表示那些无法作为具体指令来使用的背景知识。`legacy-system-context` 技能则用于说明旧系统的运作方式——这对 Claude 来说很有用，但对用户而言却并非具有实际意义的操作。

## 字符串替换

在技能内容到达 Claude 之前，就解决了与技能支持动态值相关的问题：

| 变量 | 描述 |
|----------|-------------|
| `$ARGUMENTS` | 调用技能时传递的所有参数 |
| `$ARGUMENTS[N]` 或 `$N` | 通过索引（基于 0）访问特定参数 |
| `${CLAUDE_SESSION_ID}` | 当前会话 ID |
| `${CLAUDE_SKILL_DIR}` | 包含该技能的 SKILL.md 文件的目录 |
| `${CLAUDE_PROJECT_DIR}` | 项目的根目录的绝对路径。可在技能内容中以及 `allowed-tools`（v2.1.196）中使用 |
| `${CLAUDE_EFFORT}` | 当前推理强度（`low`、`medium`、`high`、`xhigh` 或 `max`）。适用于技能行为的分支处理：例如 `[ "${CLAUDE_EFFORT}" = "max" ] && deep_analysis`（v2.1.120+） |
| `` !`command` `` | 动态上下文注入——执行一个 shell 命令并将输出内容直接嵌入其中 |

**示例：**

```yaml
---
name: fix-issue
description: Fix a GitHub issue — 修复 GitHub issue
---

Fix GitHub issue $ARGUMENTS following our coding standards. — 按照编码规范修复参数指定的 GitHub issue。
1. Read the issue description — 阅读问题描述
2. Implement the fix — 实施修复
3. Write tests — 编写测试
4. Create a commit — 创建提交
```

运行 `/fix-issue 123` 用 `123` 替代 `$ARGUMENTS`。

### 组合使用多个技能

你可以在终端提示词中，像 `/write-tests /fix-issue 123` 那样，在一次请求中串联多个斜杠技能。从 v2.1.199 开始，这会加载所有前置技能——即第一个技能以及最多 5 个后续技能——并将后续参数（`123`）传递给每个技能；之前则只加载第一个技能。扩展操作在作为派生子代理运行的技能上停止，例如 `/code-review`；通过 Agent SDK 或 `claude -p` 时，只有第一个技能会被加载。如果同一个技能被调用多次，其相同内容会被去重处理（v2.1.202），而不是重复添加两次。

## 注入动态上下文

`` !`command` `` 语法在将技能内容发送给 Claude 之前会执行 shell 命令：

> **注释（v2.1.299）**：`UserPromptSubmit` 钩子在命令展开之前就执行了，因此，能够阻止提示词的钩子也会阻止这些 `!` 命令的执行。

```yaml
---
name: pr-summary
description: Summarize changes in a pull request — 概述拉取请求中的变更
context: fork
agent: Explore
---

## Pull request context — 拉取请求的上下文
- PR diff: !`gh pr diff` — PR 差异
- PR comments: !`gh pr view --comments` — PR 评论
- Changed files: !`gh pr diff --name-only` — 发生变更的文件

## Your task — 你的任务
Summarize this pull request... — 概述此拉取请求的内容……
```

命令会立即执行；Claude 仅能看到最终输出结果。默认情况下，命令在 `bash` 环境中运行。若在 frontmatter 中设置 `shell: powershell`，则使用 PowerShell 环境。

## 在子代理中运行技能

添加 `context: fork` 后，技能会在独立的子代理上下文中运行。技能内容将成为专用子代理的任务，该代理拥有自己的上下文窗口，不会挤占主对话空间。从 v2.1.218 起，`context: fork` 技能的 `background` 默认为 `true`，因此会在后台运行。如果希望派生技能在前台运行，请在文件头中设置 `background: false`。[技能文档](https://code.claude.com/docs/en/skills#frontmatter-reference) 说明，`background` 仅适用于 `context: fork`。v2.1.337 更新日志另有说明：在可将运行中的技能移到后台的桌面、云端及 Remote Control 会话中，设置 `background: false` 会让技能留在当前对话中。第三方服务提供商除外。

> **v2.1.145 修复**：以前，使用 `context: fork` 的某种技能在极少数情况下会导致无限调用循环。如果你负责编写或依赖这种技能的扩展功能，建议升级到 v2.1.145+ 版本。

`agent` 字段指定要使用的代理类型：

| 代理类型 | 最适合 |
|---|---|
| `Explore` | 只读研究，代码库分析 |
| `Plan` | 制定实施计划 |
| `general-purpose` | 需要所有工具的广泛任务 |
| Custom 代理 | 在你的配置中定义的专业代理 |

**文件头示例：**

```yaml
---
context: fork
agent: Explore
---
```

**完整技能示例：**

```yaml
---
name: topic-research
description: Research a topic thoroughly — 深入研究一个主题
context: fork
agent: Explore
---

Research $ARGUMENTS thoroughly: — 深入研究参数指定的主题
1. Find relevant files using Glob and Grep — 使用 Glob 和 Grep 查找相关文件
2. Read and analyze the code — 阅读并分析代码
3. Summarize findings with specific file references — 总结发现，并明确指出相关文件
```

## 实用示例

### 示例 1：代码审查技能

**目录结构：**

```
~/.claude/skills/code-review-specialist/
├── SKILL.md
├── templates/
│   ├── review-checklist.md
│   └── finding-template.md
└── scripts/
    ├── analyze-metrics.py
    └── compare-complexity.py
```

**文件：** `~/.claude/skills/code-review-specialist/SKILL.md`

```yaml
---
name: code-review-specialist
description: Comprehensive code review with security, performance, and quality analysis. Use when users ask to review code, analyze code quality, evaluate pull requests, or mention code review, security analysis, or performance optimization. — 全面审查代码的安全性、性能和质量。用户要求审查代码、分析代码质量、评估拉取请求，或提到代码审查、安全分析、性能优化时使用。
---

# Code Review Skill — 代码审查技能

This skill provides comprehensive code review capabilities focusing on: — 此技能提供全面的代码审查，重点涵盖以下方面

1. **Security Analysis** — 安全分析
   - Authentication/authorization issues — 身份验证与授权问题
   - Data exposure risks — 数据泄露风险
   - Injection vulnerabilities — 注入漏洞
   - Cryptographic weaknesses — 加密方面的薄弱环节

2. **Performance Review** — 性能审查
   - Algorithm efficiency (Big O analysis) — 算法效率（大 O 分析）
   - Memory optimization — 内存优化
   - Database query optimization — 数据库查询优化
   - Caching opportunities — 可采用缓存的地方

3. **Code Quality** — 代码质量
   - SOLID principles — SOLID 原则
   - Design patterns — 设计模式
   - Naming conventions — 命名规范
   - Test coverage — 测试覆盖率

4. **Maintainability** — 可维护性
   - Code readability — 代码可读性
   - Function size (should be < 50 lines) — 函数长度应少于 50 行
   - Cyclomatic complexity — 圈复杂度
   - Type safety — 类型安全

## Review Template — 审查模板

For each piece of code reviewed, provide: — 对每段被审查的代码提供以下内容

### Summary — 摘要
- Overall quality assessment (1-5) — 整体质量评分（1–5 分）
- Key findings count — 主要问题数量
- Recommended priority areas — 建议优先处理的方面

### Critical Issues (if any) — 严重问题（如有）
- **Issue**: Clear description — 问题：清晰描述问题
- **Location**: File and line number — 位置：文件名和行号
- **Impact**: Why this matters — 影响：说明为何重要
- **Severity**: Critical/High/Medium — 严重程度：严重、高、中
- **Fix**: Code example — 修复：代码示例

For detailed checklists, see [templates/review-checklist.md](templates/review-checklist.md). — 详见审查清单模板。
```

### 示例 2：Codebase Visualizer 技能

一种能够生成交互式 HTML 可视化效果的技能：

**目录结构：**

```
~/.claude/skills/codebase-visualizer/
├── SKILL.md
└── scripts/
    └── visualize.py
```

**文件：** `~/.claude/skills/codebase-visualizer/SKILL.md`

````yaml
---
name: codebase-visualizer
description: Generate an interactive collapsible tree visualization of your codebase. Use when exploring a new repo, understanding project structure, or identifying large files. — 生成可交互、可折叠的代码库树状图。探索新仓库、了解项目结构或查找大文件时使用。
allowed-tools: Bash(python *)
---

# Codebase Visualizer — 代码库可视化工具

Generate an interactive HTML tree view showing your project's file structure. — 生成可交互的 HTML 树状图，展示项目文件结构。

## Usage — 用法

Run the visualization script from your project root: — 在项目根目录运行可视化脚本

```bash
python ~/.claude/skills/codebase-visualizer/scripts/visualize.py .
```

This creates `codebase-map.html` and opens it in your default browser. — 脚本会生成 codebase-map.html 并在默认浏览器中打开。

## What the visualization shows — 图中展示的内容

- **Collapsible directories**: Click folders to expand/collapse — 可折叠目录：单击文件夹展开或收起
- **File sizes**: Displayed next to each file — 文件大小：显示在各文件旁边
- **Colors**: Different colors for different file types — 颜色：按文件类型区分
- **Directory totals**: Shows aggregate size of each folder — 目录总大小：汇总每个文件夹占用的空间
````

捆绑在一起的 Python 脚本负责执行主要工作，而 Claude 则负责协调操作。

### 示例 3：部署技能（仅限用户调用）

```yaml
---
name: deploy
description: Deploy the application to production — 将应用部署到生产环境
disable-model-invocation: true
allowed-tools: Bash(npm *), Bash(git *)
---

Deploy $ARGUMENTS to production: — 将参数指定的目标部署到生产环境

1. Run the test suite: `npm test` — 运行测试套件
2. Build the application: `npm run build` — 构建应用
3. Push to the deployment target — 推送到部署目标
4. Verify the deployment succeeded — 确认部署成功
5. Report deployment status — 报告部署状态
```

### 示例 4：品牌文风技能（背景知识）

```yaml
---
name: brand-voice
description: Ensure all communication matches brand voice and tone guidelines. Use when creating marketing copy, customer communications, or public-facing content. — 确保沟通内容符合品牌文风和语气规范。撰写营销文案、客户沟通材料或公开内容时使用。
user-invocable: false
---

## Tone of Voice — 表达语气
- **Friendly but professional** - approachable without being casual — 友好而专业，亲切但不随意
- **Clear and concise** - avoid jargon — 简明清晰，避免行话
- **Confident** - we know what we're doing — 自信，清楚自己在做什么
- **Empathetic** - understand user needs — 有同理心，理解用户需求

## Writing Guidelines — 写作指南
- Use "you" when addressing readers — 直接用第二人称称呼读者
- Use active voice — 使用主动语态
- Keep sentences under 20 words — 每句少于 20 个英文单词
- Start with value proposition — 先说明能给读者带来的价值

For templates, see [templates/](templates/). — 模板见所列目录。
```

### 示例 5：CLAUDE.md 生成器技能

```yaml
---
name: claude-md
description: Create or update CLAUDE.md files following best practices for optimal AI agent onboarding. Use when users mention CLAUDE.md, project documentation, or AI onboarding. — 按最佳实践创建或更新 CLAUDE.md，帮助 AI 代理快速熟悉项目。用户提及 CLAUDE.md、项目文档或 AI 代理接入时使用。
---

## Core Principles — 核心原则

**LLMs are stateless**: CLAUDE.md is the main project file loaded into every conversation (alongside auto memory and unscoped rules). — 大语言模型无状态。每次对话都会加载项目主文件 CLAUDE.md，以及自动记忆和不限定作用范围的规则。

### The Golden Rules — 黄金法则

1. **Less is More**: Keep each CLAUDE.md under 200 lines — 精简内容，每个 CLAUDE.md 控制在 200 行以内
2. **Universal Applicability**: Only include information relevant to EVERY session — 保证通用性，只写每次会话都需要的信息
3. **Don't Use Claude as a Linter**: Use deterministic tools instead — 代码规范检查交给结果确定的工具，不让 Claude 充当检查器
4. **Never Auto-Generate**: Craft it manually with careful consideration — 仔细斟酌并手动编写，切勿自动生成

## Essential Sections — 必备章节

- **Project Name**: Brief one-line description — 项目名称及一句话简介
- **Tech Stack**: Primary language, frameworks, database — 技术栈，包括主要语言、框架和数据库
- **Development Commands**: Install, test, build commands — 开发命令，包括安装、测试和构建命令
- **Critical Conventions**: Only non-obvious, high-impact conventions — 重要约定，仅保留不显而易见且影响较大的内容
- **Known Issues / Gotchas**: Things that trip up developers — 已知问题与注意事项，列出开发者容易踩的坑
```

### 示例 6：使用脚本的重构技能

**目录结构：**

```
refactor/
├── SKILL.md
├── references/
│   ├── code-smells.md
│   └── refactoring-catalog.md
├── templates/
│   └── refactoring-plan.md
└── scripts/
    ├── analyze-complexity.py
    └── detect-smells.py
```

**文件：** `refactor/SKILL.md`

```yaml
---
name: refactor
description: Systematic code refactoring based on Martin Fowler's methodology. Use when users ask to refactor code, improve code structure, reduce technical debt, or eliminate code smells. — 依据 Martin Fowler 的方法系统地重构代码。用户要求重构代码、改善结构、减少技术债务或消除代码异味时使用。
---

# Code Refactoring Skill — 代码重构技能

A phased approach emphasizing safe, incremental changes backed by tests. — 分阶段进行小幅、安全的修改，并以测试保障每次改动。

## Workflow — 工作流

Phase 1: Research & Analysis（阶段 1：调研与分析） → Phase 2: Test Coverage Assessment（阶段 2：评估测试覆盖率） →
Phase 3: Code Smell Identification（阶段 3：识别代码异味） → Phase 4: Refactoring Plan Creation（阶段 4：制订重构计划） →
Phase 5: Incremental Implementation（阶段 5：逐步实施） → Phase 6: Review & Iteration（阶段 6：审查与迭代）

## Core Principles — 核心原则

1. **Behavior Preservation**: External behavior must remain unchanged — 保持外部行为不变
2. **Small Steps**: Make tiny, testable changes — 小步推进，每次只做可测试的小改动
3. **Test-Driven**: Tests are the safety net — 测试驱动，用测试保障重构安全
4. **Continuous**: Refactoring is ongoing, not a one-time event — 持续进行重构，避免一次性完成全部工作

For code smell catalog, see [references/code-smells.md](references/code-smells.md). — 代码异味清单见所列参考文档。
For refactoring techniques, see [references/refactoring-catalog.md](references/refactoring-catalog.md). — 重构手法见所列参考文档。
```

## 辅助文件

技能可能包含 `SKILL.md` 之外的多个文件。这些辅助文件（模板、示例、脚本、参考文档）可以让你专注于主要的技能文件，同时给 Claude 提供额外的资源，使其能够根据需要加载这些资源。

```
my-skill/
├── SKILL.md              # Main instructions (required, keep under 500 lines) — 主指令文件，必需，控制在 500 行以内
├── templates/            # Templates for Claude to fill in — 供 Claude 填写的模板
│   └── output-format.md
├── examples/             # Example outputs showing expected format — 展示预期格式的输出示例
│   └── sample-output.md
├── references/           # Domain knowledge and specifications — 领域知识与规范
│   └── api-spec.md
└── scripts/              # Scripts Claude can execute — Claude 可执行的脚本
    └── validate.sh
```

支持文件的指南：

- 将 `SKILL.md` 的长度控制在**500 行**以内。把详细的参考材料、大示例和规格说明放到单独的文件中。
- 使用**相对路径**从 `SKILL.md` 获取参考附加文件（例如 `[API reference](references/api-spec.md)`）。
- 辅助文件会在第 3 级加载（根据需求），因此直到 Claude 实际读取这些文件后，它们才会占用上下文资源。

## 管理技能

### 查看可用技能

直接问 Claude：
```
What Skills are available? — 有哪些可用的技能？
```

或者检查文件系统：
```bash
# List personal Skills — 列出个人技能
ls ~/.claude/skills/

# List project Skills — 列出项目技能
ls .claude/skills/
```

> **提示（v2.1.121+）：** 输入文字以筛选 `/skills` 交互菜单——当安装了许多技能时非常有用。

### 测试一项技能

两种测试方法：

让 Claude 自动调用它，即提出与描述相符的问题：
```
Can you help me review this code for security issues? — 能帮我检查这段代码是否存在安全问题吗？
```

或者直接使用该技能名称来调用它：
```
/code-review-specialist src/auth/login.ts
```

> **注意**：这种本地技能被设置为 `code-review-specialist`，因此不会与捆绑的 `/code-review` 技能发生冲突（这是一个以漏洞为关注点的修复方案，别名 `/review`）。如果你将其复制到 `~/.claude/skills/code-review/`，它就会替代捆绑的 `/code-review` 技能（不过 `/review` 仍然会运行随附技能）——为了避免这种情况，请保留 `-specialist` 后缀。

### 更新技能

直接编辑 `SKILL.md` 文件，然后运行 `/reload-skills`（版本 v2.1.152+），以重新扫描技能目录。重启 Claude Code 也可以实现同样的效果，但不需要这样做——`--add-dir` 目录中的技能信息会实时被捕获，而 `SessionStart` 钩子触发 `reloadSkills: true` 后也会引发重新扫描。

```bash
# Personal Skill — 个人技能
code ~/.claude/skills/my-skill/SKILL.md

# Project Skill — 项目技能
code .claude/skills/my-skill/SKILL.md
```

### 限制 Claude 的技能访问权限

三种控制 Claude 可以调用哪些技能的方法：

在 `/permissions` 中禁用所有技能：
```
# Add to deny rules: — 加入拒绝规则
Skill
```

**允许或拒绝特定技能**：
```
# Allow only specific skills — 仅允许指定技能
Skill(commit)
Skill(review-pr *)

# Deny specific skills — 禁止指定技能
Skill(deploy *)
```

通过在其前文添加 `disable-model-invocation: true` 来隐藏单个技能。

### 控制技能可见性 (`skillOverrides`)

`skillOverrides`（v2.1.129+）可以分别设置各项技能的可见性，无需编辑 SKILL.md。每个键都是技能名称；`/skills` 菜单会自动生成这些名称（并保存到 `.claude/settings.local.json` 中）。优先级保持不变——个人技能仍然优先于同名的项目技能。可以将这些技能添加到 `~/.claude/settings.json` 或 `.claude/settings.json` 项目中：

```json
{
  "skillOverrides": {
    "deploy": "off",
    "legacy-helper": "name-only"
  }
}
```

接受的值：

| 值 | 行为 |
|-------|----------|
| `"on"` （默认值） | 名称和描述已列出给 Claude；显示在 `/` 菜单中。 |
| `"name-only"` | 只有名字被列在 Claude 上；显示在 `/` 菜单中。 |
| `"user-invocable-only"` | 隐藏在 Claude 中；仍然显示在 `/` 菜单里。 |
| `"off"` | 被隐藏了，既不在 Claude 菜单上，也不在 `/` 菜单上。 |

插件提供的技能不受 `skillOverrides` 的影响；通过 `/plugin` 来管理它们。

## 最佳实践

### 1. 写出具体的描述

- **糟糕（模糊）**：“协助处理文件”
- **好（具体）**：从 PDF 文件中提取文本和表格，填写表单，合并文档。适用于处理 PDF 文件的情况，或者当用户提到 PDF、表单或文档提取时。

### 2. 让每项技能专注于一件事

- 一项技能 = 一种能力
- ✅ “PDF 表格填写”
- ❌ “文件处理”（过于宽泛）

### 3. 加入触发词

在描述中添加与用户需求相符的关键词：
```yaml
description: Analyze Excel spreadsheets, generate pivot tables, create charts. Use when working with Excel files, spreadsheets, or .xlsx files. — 分析 Excel 电子表格、生成数据透视表并创建图表。处理 Excel 文件、电子表格或 .xlsx 文件时使用。
```

### 4. 将 SKILL.md 控制在 500 行以下

将详细的参考材料整理到不同的文件中，让 Claude 根据需要加载。

### 5. 引用配套文件

```markdown
## Additional resources — 补充资源

- For complete API details, see [reference.md](reference.md) — 完整 API 说明见参考文档
- For usage examples, see [examples.md](examples.md) — 用法示例见示例文件
```

### 推荐做法

- 使用清晰、描述性强的名称
- 包含全面的说明
- 添加具体例子
- 与包装相关的脚本和模板
- 基于真实场景的测试
- 文档依赖关系

### 应避免的做法

- 不要为一次性任务创建技能
- 不要重复现有的功能
- 不要把技能范围定得太宽泛
- 不要跳过描述字段
- 不要在不审核的情况下从不可信的来源安装技能

## 故障排查

### 速查表

| 问题 | 解决方案 |
|-------|----------|
| Claude 不使用技能 | 使用触发词使描述更具体 |
| 技能文件无法找到 | 验证路径：`~/.claude/skills/name/SKILL.md` |
| YAML 错误 | 检查 `---` 标记、缩进，不要使用制表符 |
| 技能冲突 | 在描述中使用不同的触发词 |
| 脚本无法运行 | 检查权限：`chmod +x scripts/*.py` |
| Claude 看不到所有技能 | 技能数量过多；检查 `/context` 是否有警告信息，然后运行 `/skill-doctor`（v2.1.252+）来查看哪些技能未被使用以及它们所消耗的资源 |

### 技能未触发

如果 Claude 没有按照预期使用你的技能：

1. 检查描述中是否包含用户自然会说的关键词
2. 当询问“有哪些技能？”时，该技能会出现
3. 尝试重新表述你的请求，使其与描述一致
4. 直接对 `/skill-name` 调用以进行测试

### 技能触发过于频繁

如果 Claude 在你不希望他使用你的技能时使用了它：

1. 让描述更具体些
2. 添加 `disable-model-invocation: true` 用于仅手动调用

### Claude 找不到部分技能

技能描述的上下文额度为**上下文窗口的 1%**（无法确定时按 **8,000 个字符**计算）。每个条目的 `description` 和 `when_to_use` 合计默认上限为 1,536 个字符（`skillListingMaxDescChars`）。运行 `/context` 可以查看因超出额度而被排除的技能。可通过环境变量 `SLASH_COMMAND_TOOL_CHAR_BUDGET` 调整总额度。

## 安全注意事项

**仅使用来自可信来源的技能。** 技能通过指令和代码为 Claude 提供功能——而恶意技能则可能引导 Claude 调用工具或以有害方式执行代码。

**关键安全注意事项：**

- **全面审计**：查看技能目录中的所有文件
- **外部来源存在风险**：从外部 URL 获取的技能可能会受到攻击
- **工具误用**：恶意技能可以以有害的方式使用各种工具
- **就像安装软件一样处理**：仅使用来自可信来源的技能

### 禁用技能中的 shell 替换功能

技能支持 `` !`command` `` 语法，在 Claude 看到之前将 shell 命令的输出结果注入到提示词中。在安全性要求高的环境里（如共享企业部署、受限的 CI 运行环境），可以通过 `disableSkillShellExecution` 设置完全禁用这种替换功能（该设置在**v2.1.91**版本中新增）：

```jsonc
// ~/.claude/settings.json or managed policy — 用户设置或托管策略
{
  "disableSkillShellExecution": true
}
```

当 `disableSkillShellExecution` 等于 `true` 时，某个技能中的每个 `` !`command` `` 标记都会被替换为 `[shell command execution disabled by policy]`，从而无法执行该技能——这样就能消除技能层面的注入攻击面，而无需禁用该技能本身。可以考虑将这一机制与 `allowedTools` 允许列表相结合，以实现更全面的防御。

### 隐藏随附技能 (`disableBundledSkills`)

`disableBundledSkills` 设置（在**v2.1.169**版本中新增）可以隐藏 Claude Code 模型中附带的各种技能、工作流和指令。当某个项目中的内置技能属于干扰因素时，或者为了减少模型的技能种类时，就可以使用此设置：

```jsonc
// ~/.claude/settings.json or project .claude/settings.json — 用户设置或项目设置
{
  "disableBundledSkills": true
}
```

等效的环境变量形式为：

```bash
export CLAUDE_CODE_DISABLE_BUNDLED_SKILLS=1
```

## 技能与其他功能的对比

| 功能 | 调用方式 | 最适合 |
|---------|------------|----------|
| **技能** | 自动或 `/name` | 可重复使用的专业知识、工作流程 |
| **斜杠命令** | 用户发起的 `/name` | 快速快捷键（合并到技能中） |
| **子代理** | 自动委派 | 独立任务执行 |
| **记忆（CLAUDE.md）** | 总是满载 | 持续的项目环境 |
| **MCP** | 实时 | 外部数据/服务获取 |
| **钩子** | 事件驱动 | 自动化副作用 |

## 随附技能

Claude Code 自带一套无需安装即可使用的内置技能（最实用的技能如下；完整列表请参考 [命令参考](https://code.claude.com/docs/en/commands)）：

| Skill | 描述 |
|-------|-------------|
| `/batch <instruction>` | 使用 git 工作树来协调代码库中的大规模并行变更 |
| `/claude-api` | 加载 Claude API/SDK 参考文档；在 `anthropic`/`@anthropic-ai/sdk` 导入时自动激活。`/claude-api api-version` 会将你的代码更新到更新的 API 版本，如 `2026-10-21`（v2.1.307+）；`/claude-api managed-agents-secure [<agent-id>]` 会根据 Anthropic 的安全指南检查托管代理的设置，而不对任何内容进行更改（需要 `ant` CLI，v2.1.304+）；`/claude-api latency-optimize` 会找出你的 Claude API 代码中导致用户等待的地方，并尝试采用更快速的设置来优化你的评估过程（v2.1.319+） |
| `/dataviz` | 图表与仪表板设计指南，包含可运行的色彩方案验证器（v2.1.198） |
| `/debug [description]` | 通过阅读调试日志来解决当前会话中的问题 |
| `/deep-research <question>` | 内置**工作流**，通过网络搜索收集资料并汇总成报告（仅从 v2.1.218 开始有明确调用——Claude 不会自动触发此行为） |
| `/fewer-permission-prompts` | 扫描文本记录，为常见的只读工具制定优先许可清单 |
| `/loop [interval] [prompt]` | 以间隔（例如 `/loop 5m check the deploy`）重复运行提示 |
| `/run` | 启动该项目的应用，即可看到变化发生——寻找“技能”项目，否则则采用各项目类型下的内置模式 |
| `/run-skill-generator` | 教 `/run`/`/verify` 如何处理特定项目，通过生成每个项目的技能来实现 |
| `/code-review [effort]` | 以选定的推理强度（例如 `/code-review high`）来审查当前的差异文件，以查找错误。如果没有指定目标，则 [本地代码审查文档](https://code.claude.com/docs/en/code-review-local#choose-what-to-review) 会审查你的分支中的提交内容以及尚未提交的更改；changelog v2.1.329 则表明，在大多数模型中，它会对整个分支与默认分支进行对比审查。将 `--comment` 的结果作为内联 PR 评论来呈现。这与 `/simplify` 的“质量/复用清理”功能不同，后者在 v2.1.154 中被拆分了。从 v2.1.246 开始，Claude 也可以独立运行，适用于任何场景。从 v2.1.218 开始，它作为后台子代理运行，因此审核工作不再占用对话空间，而“斜杠”命令则仍然属于审核范围。 |
| `/simplify` | 仅进行清理审查——重新利用、简化、提高效率、提升高度——并应用这些修复措施。在 v2.1.154 中从 `/code-review` 处重新开始 |
| `/verify` | 构建、运行并观察该应用，以确认修复方案有效（不仅仅是测试通过）——仅从 v2.1.215 开始可以明确调用此功能，因为 Claude 不会自动触发此操作 |

对于 GitHub 提交请求的自动审查，团队和企业组织可以开启 [管理式代码审查](https://code.claude.com/docs/en/code-review)。

> **注意**：如果你的项目或用户技能中包含名为 `verify` 的技能，Claude 会在提交之前直接运行该技能，不过仅包含文档和测试的提交（版本 v2.1.286）则不会运行该技能。

这些技能可以直接使用，无需安装或配置。它们的格式与自定义技能一样，都是 SKILL.md 格式。

## 分享技能

### 项目技能（团队分享）

1. `.claude/skills/` 中的创建技能
2. 提交到 git 中
3. 团队成员提交更改——技能可立即使用

### 个人技能

```bash
# Copy to personal directory — 复制到个人目录
cp -r my-skill ~/.claude/skills/

# Make scripts executable — 为脚本添加执行权限
chmod +x ~/.claude/skills/my-skill/scripts/*.py
```

### 插件分发

将技能打包到插件的 `skills/` 目录中，以便更广泛地传播。

## 进阶阅读：技能合集与技能管理器

一旦开始认真培养技能，就有两件事至关重要：一套经过验证的技能库，以及用于管理这些技能的工具。

**[luongnv89/skills](https://github.com/luongnv89/skills)** — 这些技能是我几乎在所有项目中都每天使用的。其中比较重要的技能有 `logo-designer`（能够即时生成项目标识），以及 `ollama-optimizer`（可以优化本地 LLM 在硬件上的性能）。如果你希望获得可以直接使用的技能，那么这些技能是个很好的起点。

**[luongnv89/asm](https://github.com/luongnv89/asm)** — 代理：技能管理器。负责技能的开发、重复检测与测试工作。使用 `asm link` 命令，可以在任何项目中测试某个技能，而无需复制文件——当拥有多个技能时，这一点非常重要。

## 更多资源

- [官方技能文档](https://code.claude.com/docs/en/skills)
- [Agent Skills 架构博客](https://claude.com/blog/equipping-agents-for-the-real-world-with-agent-skills)
- [技能仓库](https://github.com/luongnv89/skills) - 可直接使用的技能合集
- [斜杠命令指南](../01-slash-commands/) - 用户自定义的快捷方式
- [子代理指南](../04-subagents/) - 委托式 AI 代理
- [记忆指南](../02-memory/) - 持久化上下文
- [MCP（Model Context Protocol，模型上下文协议）](../05-mcp/) - 实时外部数据
- [钩子指南](../06-hooks/) - 事件驱动的自动化

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.341
**参考来源**：
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/slash-commands
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/model-config#adjust-effort-level
- https://code.claude.com/docs/en/settings-reference
- https://github.com/anthropics/claude-code/releases/tag/v2.1.286
- https://code.claude.com/docs/en/hooks#hooks-in-skills-and-agents
- https://code.claude.com/docs/en/skills#characters-a-skill-name-cant-hold
- https://code.claude.com/docs/en/hooks#hook-lifecycle
- https://code.claude.com/docs/en/changelog#2-1-299
- https://code.claude.com/docs/en/skills#pre-approve-tools-for-a-skill
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/memory#write-effective-instructions
- https://code.claude.com/docs/en/memory
- https://code.claude.com/docs/en/changelog#2-1-301
- https://code.claude.com/docs/en/code-review
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/changelog#2-1-307
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/commands#all-commands
- https://code.claude.com/docs/en/hooks#limits-on-skill-hooks
- https://code.claude.com/docs/en/skills#how-a-skill-gets-its-command-name
- https://code.claude.com/docs/en/skills#run-a-same-named-skill-from-an-added-directory
- https://code.claude.com/docs/en/skills#when-managed-settings-lock-hooks-to-plugins
- https://code.claude.com/docs/en/skills#frontmatter-reference
- https://code.claude.com/docs/en/skills#skill-not-triggering
- https://code.claude.com/docs/en/skills#work-on-claude-api-projects
- https://code.claude.com/docs/en/model-config#set-the-effort-level
- https://code.claude.com/docs/en/skills#angle-brackets-in-a-skill-description
- https://code.claude.com/docs/en/changelog#2-1-319
- https://code.claude.com/docs/en/skills#load-skills-in-monorepos-and-subdirectories
- https://code.claude.com/docs/en/changelog#2-1-321
- https://code.claude.com/docs/en/changelog#2-1-330
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/changelog#2-1-340
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
