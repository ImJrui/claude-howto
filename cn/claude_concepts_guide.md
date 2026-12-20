<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

# Claude 核心概念指南

本指南通过架构图、决策表和对照说明，介绍 Claude Code 中的斜杠命令、子代理、记忆、MCP、技能、插件和钩子等功能如何运作、如何配合。

> **如何使用本指南**：本页聚焦*核心概念*，说明各项功能是什么、内部如何运作以及适合哪些场景。**可直接复制的模板和完整参考资料位于各个编号模块中**（从 `01-` 到 `10-`），每一节都有对应链接。建议先在这里了解整体原理，再进入具体模块动手配置。

---

## 目录

1. [斜杠命令](#斜杠命令) — [模块](01-slash-commands/)
2. [子代理](#子代理) — [模块](04-subagents/)
3. [记忆](#记忆) — [模块](02-memory/)
4. [MCP 协议](#mcp-协议) — [模块](05-mcp/)
5. [Agent Skills](#agent-skills) — [模块](03-skills/)
6. [插件](#claude-code-插件) — [模块](07-plugins/)
7. [比较与整合](#比较与整合)
8. [汇总表](#汇总表)
9. [快速入门指南](#快速入门指南)
10. [钩子](#钩子) — [模块](06-hooks/)
11. [检查点与回退](#检查点与回退) — [模块](08-checkpoints/)
12. [高级功能](#高级功能) — [模块](09-advanced-features/)
13. [模型与推理推理强度](#模型与推理推理强度) — [模块](10-cli/)
14. [资源](#资源)

---

## 斜杠命令

### 概述

斜杠命令是用户调用的快捷方式，以 Markdown 文件的形式存储，Claude Code 可以执行这些文件。它们使得团队能够统一使用频率较高的提示词和工作流程。

### 架构

```mermaid
graph TD
    A["User Input: /command-name<br/>用户输入命令"] -->|"Triggers · 触发"| B["Search .claude/commands/<br/>搜索命令目录"]
    B -->|"Finds · 找到"| C["command-name.md"]
    C -->|"Loads · 加载"| D["Markdown Content<br/>Markdown 内容"]
    D -->|"Executes · 执行"| E["Claude Processes Prompt<br/>Claude 处理提示词"]
    E -->|"Returns · 返回"| F["Result in Context<br/>将结果写入上下文"]
```

### 文件结构

```mermaid
graph LR
    A["Project Root<br/>项目根目录"] -->|"contains · 包含"| B[".claude/commands/"]
    B -->|"contains · 包含"| C["optimize.md"]
    B -->|"contains · 包含"| D["test.md"]
    B -->|"contains · 包含"| E["docs/"]
    E -->|"contains · 包含"| F["generate-api-docs.md"]
    E -->|"contains · 包含"| G["generate-readme.md"]
```

### 指挥组织表

| 位置 | 作用范围 | 可用性 | 使用场景 | Git 跟踪 |
|----------|-------|--------------|----------|-------------|
| `.claude/commands/` | 项目特定 | 团队成员 | 团队工作流程，共享标准 | ✅ 是 |
| `~/.claude/commands/` | 个人 | 个人用户 | 跨项目的个人快捷方式 | ❌ 否 |
| 子目录 | 命名空间 | 基于父母 | 按类别分类 | ✅ 是 |

### 特点与功能

| 功能 | 示例 | 支持 |
|---------|---------|-----------|
| Shell 脚本执行 | `bash scripts/deploy.sh` | ✅ 是 |
| 文件引用 | `@path/to/file.js` | ✅ 是 |
| Bash 集成 | `$(git log --oneline)` | ✅ 是 |
| 参数 | `/pr --verbose` | ✅ 是 |
| MCP 指令 | `/mcp__github__list_prs` | ✅ 是 |

### 实用示例

八个复制粘贴命令模板存在于**[01-slash-commands/](01-slash-commands/)** — `/optimize`、`/pr`、`/commit`、`/push-all`、`/generate-api-docs`、`/doc-refactor`、`/setup-ci-cd` 和 `/unit-test-expand` 中。

**[01-slash-commands/README.md](01-slash-commands/README.md)**还包含完整的内置命令参考（60 多个命令）以及前序字段表。

### 命令生命周期图

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude as Claude Code
    participant FS as File System<br/>文件系统
    participant CLI as Shell/Bash

    User->>Claude: Types /optimize<br/>输入 /optimize
    Claude->>FS: Searches .claude/commands/<br/>搜索命令目录
    FS-->>Claude: Returns optimize.md<br/>返回 optimize.md
    Claude->>Claude: Loads Markdown content<br/>加载 Markdown 内容
    Claude->>User: Displays prompt context<br/>显示提示词上下文
    User->>Claude: Provides code to analyze<br/>提供待分析的代码
    Claude->>CLI: (May execute scripts)<br/>可能执行脚本
    CLI-->>Claude: Results<br/>结果
    Claude->>User: Returns analysis<br/>返回分析结果
```

### 最佳实践

| ✅ 推荐做法 | ❌ 应避免的做法 |
|------|---------|
| 使用清晰、以行动为导向的名称 | 为一次性任务创建命令 |
| 描述中的文档触发词 | 在命令中构建复杂的逻辑 |
| 让命令专注于单一任务 | 创建冗余命令 |
| 版本控制项目命令 | 硬编码敏感信息 |
| 按子目录进行组织 | 创建长长的命令列表 |
| 使用简单易读的提示词 | 使用简略或隐晦的措辞 |

---

## 子代理

### 概述

子代理是专门的 AI 助手，具有独立的上下文窗口和自定义的系统提示词。它们能够执行委托任务，同时保持各功能的清晰分离。

子代理可以生成自己的子代理，默认情况下最多可嵌套 3 层（v2.1.219）——因此，层级结构并不局限于下面所显示的“主代理→子代理”这一层。将 `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` 设置为可以改变嵌套限制，将 `1` 设置为关闭嵌套功能。（历史情况：v2.1.172–v2.1.216 时，默认情况下最多可嵌套 5 层，无法更改；v2.1.217 时，在深度 1 处开始允许嵌套；v2.1.219 则将默认嵌套层数设为 3。）

### 建筑图样

```mermaid
graph TB
    User["👤 User<br/>用户"]
    Main["🎯 Main Agent<br/>(Coordinator)<br/>主代理（协调者）"]
    Reviewer["🔍 Code Reviewer<br/>Subagent<br/>代码审查子代理"]
    Tester["✅ Test Engineer<br/>Subagent<br/>测试工程子代理"]
    Docs["📝 Documentation<br/>Subagent<br/>文档子代理"]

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

### 子代理配置表

| 配置 | 类型 | 用途 | 示例 |
|---------------|------|---------|---------|
| `name` | 字符串 | 代理标识符 | `code-reviewer` |
| `description` | 字符串 | 目的与触发条件 | `Comprehensive code quality analysis` |
| `tools` | List/String | 允许的工具 | `Read, Grep, Glob, Bash` |
| *（markdown 正文）* | Markdown | 系统提示/行为指示 | 自定义指南 |

### 工具访问层次结构

```mermaid
graph TD
    A["Subagent Configuration<br/>子代理配置"] -->|"Option 1 · 方案 1"| B["Inherit All Tools<br/>from Main Thread<br/>继承主线程的全部工具"]
    A -->|"Option 2 · 方案 2"| C["Specify Individual Tools<br/>逐一指定工具"]
    B -->|"Includes · 包括"| B1["File Operations<br/>文件操作"]
    B -->|"Includes · 包括"| B2["Shell Commands<br/>Shell 命令"]
    B -->|"Includes · 包括"| B3["MCP Tools<br/>MCP 工具"]
    C -->|"Explicit List · 明确列出工具"| C1["read, grep, diff"]
    C -->|"Explicit List · 明确列出工具"| C2["Bash(npm:*), Bash(test:*)"]
```

### 实用示例

九个可使用的子代理定义存在于**[04-subagents/](04-subagents/)**中——分别是 `code-reviewer`、`clean-code-reviewer`、`secure-reviewer`、`test-engineer`、`documentation-writer`、`implementation-agent`、`performance-optimizer`、`debugger` 和 `data-scientist`。

**[04-subagents/README.md](04-subagents/README.md)**文件包含了完整的文件头元数据引用信息、工具访问规则、嵌套限制以及 Agent Teams 的相关内容。

### 子代理上下文管理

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

    style A fill:#e1f5ff
    style B fill:#fff9c4
    style C fill:#fff9c4
    style D fill:#fff9c4
```

### 何时使用子代理

| 场景 | 使用子代理 | 原因 |
|----------|--------------|-----|
| 具有多步骤的复杂功能 | ✅ 是 | 分离关注点，避免无关信息占用上下文 |
| 快速代码审查 | ❌ 否 | 无需额外开销 |
| 并行任务执行 | ✅ 是 | 每个子代理都有自己的上下文 |
| 需要专业知识 | ✅ 是 | 自定义系统提示 |
| 长期分析 | ✅ 是 | 防止主要上下文耗尽 |
| 单一任务 | ❌ 否 | 无必要地增加延迟 |

### 代理团队

Agent Teams 能够协调多个负责相关任务的代理。与其每次只委托给一个子代理，Agent Teams 则让主代理能够统筹一组代理，让它们协同工作、共享中间成果，共同实现共同目标。这对于大规模任务来说非常有用，比如全栈功能开发，此时前端代理、后端代理和测试代理可以并行运作。

---

## 记忆

### 概述

记忆让 Claude 能够在不同会话和对话之间保留上下文。它有两种形式，一种是 claude.ai 中自动归纳的记忆，另一种是 Claude Code 中基于文件系统的 CLAUDE.md。

### 记忆架构

```mermaid
graph TB
    A["Claude Session<br/>Claude 会话"]
    B["User Input<br/>用户输入"]
    C["Memory System<br/>记忆系统"]
    D["Memory Storage<br/>记忆存储"]

    B -->|"User provides info<br/>用户提供信息"| C
    C -->|"Synthesizes every 24h<br/>每 24 小时归纳一次"| D
    D -->|"Loads automatically<br/>自动加载"| A
    A -->|"Uses context · 使用上下文"| C
```

### Claude Code 中的记忆层次结构（7 层）

Claude Code 从 7 个层级中加载记忆。CLAUDE.md 文件被合并成整体，而不是相互覆盖，它们的加载顺序为：管理层→用户层→项目层→本地层（之后，更具体的文件会被最后读取）：

```mermaid
graph TD
    A["1. Managed Policy<br/>Enterprise admin policies<br/>托管策略（企业管理员设置）"] --> B["2. Project Memory<br/>./CLAUDE.md<br/>项目记忆"]
    B --> C["3. Project Rules<br/>.claude/rules/*.md<br/>项目规则"]
    C --> D["4. User Memory<br/>~/.claude/CLAUDE.md<br/>用户记忆"]
    D --> E["5. User Rules<br/>~/.claude/rules/*.md<br/>用户规则"]
    E --> F["6. Local Memory<br/>./CLAUDE.local.md<br/>本地记忆"]
    F --> G["7. Auto Memory<br/>Automatically captured preferences<br/>自动记忆（自动记录偏好）"]

    style A fill:#fce4ec,stroke:#333,color:#333
    style B fill:#e1f5fe,stroke:#333,color:#333
    style C fill:#e1f5fe,stroke:#333,color:#333
    style D fill:#f3e5f5,stroke:#333,color:#333
    style E fill:#f3e5f5,stroke:#333,color:#333
    style F fill:#e8f5e9,stroke:#333,color:#333
    style G fill:#fff3e0,stroke:#333,color:#333
```

### 记忆文件位置一览

| 层级 | 位置 | 作用范围 | 优先级 | 共享 | 最适合 |
|------|----------|-------|----------|--------|----------|
| 1. 托管策略 | 企业管理员 | 组织 | 最高 | 所有组织用户 | 合规性，安全政策 |
| 2. 项目 | `./CLAUDE.md` | 项目 | 高 | 团队（Git） | 团队标准，架构 |
| 3. 项目规则 | `.claude/rules/*.md` | 项目 | 高 | 团队（Git） | 模块化项目规范 |
| 4. 用户 | `~/.claude/CLAUDE.md` | 个人 | 中 | 个人 | 个人偏好 |
| 5. 用户规则 | `~/.claude/rules/*.md` | 个人 | 中 | 个人 | 个人规则模块 |
| 6. 本地 | `./CLAUDE.local.md` | 本地 | 低 | 未分享 | 机器特定设置 |
| 7. 自动记忆 | 自动 | 用于存储的仓库 | 最低 | 个人 | 认知偏好，模式 |

### 自动记忆

自动记忆功能能够自动捕捉用户在使用过程中的偏好和习惯。Claude 会从你的交互行为中学习，并记住这些信息：

- 编码风格偏好
- 你通常进行的修正
- 框架与工具选择
- 沟通风格偏好

Auto Memory 在后台运行，无需手动配置。

### 记忆更新生命周期

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude as Claude Code
    participant Editor as File System<br/>文件系统
    participant Memory as CLAUDE.md

    User->>Claude: "Remember: use async/await"<br/>记住要使用 async/await
    Claude->>User: "Which memory file?"<br/>要写入哪个记忆文件？
    User->>Claude: "Project memory"<br/>项目记忆
    Claude->>Editor: Open ~/.claude/settings.json<br/>打开用户设置文件
    Claude->>Memory: Write to ./CLAUDE.md<br/>写入 ./CLAUDE.md
    Memory-->>Claude: File saved<br/>文件已保存
    Claude->>Claude: Load updated memory<br/>加载更新后的记忆
    Claude-->>User: "Memory saved!"<br/>记忆已保存！
```

### 实用示例

复制粘贴的记忆模板存在于**[02-memory/](02-memory/)**中：

- **`project-CLAUDE.md`** — `./CLAUDE.md` 的团队整体项目标准
- **`personal-CLAUDE.md`** — 对 `~/.claude/CLAUDE.md` 的个人偏好
- **`directory-api-CLAUDE.md`** — 子树相关的目录级标准

**[02-memory/README.md](02-memory/README.md)**涵盖了完整的层次结构、导入语法、`.claude/rules/`、自动记忆，以及如何将 CLAUDE.md 控制在 200 行以内。

### Claude 网页/桌面版中的记忆

#### 记忆合成时间线

```mermaid
graph LR
    A["Day 1: User<br/>Conversations<br/>第 1 天：用户对话"] -->|"24 hours · 24 小时"| B["Day 2: Memory<br/>Synthesis<br/>第 2 天：归纳记忆"]
    B -->|"Automatic · 自动"| C["Memory Updated<br/>Summarized<br/>更新并汇总记忆"]
    C -->|"Loaded in · 加载到"| D["Day 2-N:<br/>New Conversations<br/>第 2 天至第 N 天：新对话"]
    D -->|"Add to · 添加到"| E["Memory<br/>记忆"]
    E -->|"24 hours later · 24 小时后"| F["Memory Refreshed<br/>记忆已刷新"]
```

### 自动记忆内容

自动记忆功能会保存 Claude 在不同会话中了解到的关于你的信息，这些信息以 `MEMORY.md` 为索引存储在 `~/.claude/projects/<project>/memory/` 中。关于文件结构、加载限制以及如何启用或禁用该功能的详情，请参见**[02-memory/README.md](02-memory/README.md)**。

### 记忆特性对比

| 功能 | Claude 网页/桌面 | Claude Code (CLAUDE.md) |
|---------|-------------------|------------------------|
| 自动合成 | ✅ 每 24 小时 | ❌ 手动 |
| 跨项目 | ✅ 共享 | ❌ 项目特定 |
| 团队访问权限 | ✅ 共享项目 | ✅ Git 跟踪的 |
| 可搜索 | ✅ 内置 | ✅ 通过 `/memory` |
| 可编辑 | ✅ 在聊天中 | ✅ 直接文件编辑 |
| Import/Export | ✅ 是 | ✅ Copy/paste |
| 持续 | ✅ 24h+ | ✅ 不确定 |

---

## MCP 协议

### 概述

MCP（Model Context Protocol，模型上下文协议）为 Claude 访问外部工具、API 和实时数据源提供了标准方式。记忆用来保留上下文，MCP 则可以实时读取不断变化的数据。

### MCP 架构

```mermaid
graph TB
    A["Claude"]
    B["MCP Server<br/>MCP 服务器"]
    C["External Service<br/>外部服务"]

    A -->|"Request: list_issues<br/>请求列出问题"| B
    B -->|"Query · 查询"| C
    C -->|"Data · 数据"| B
    B -->|"Response · 响应"| A

    A -->|"Request: create_issue<br/>请求创建问题"| B
    B -->|"Action · 操作"| C
    C -->|"Result · 结果"| B
    B -->|"Response · 响应"| A
```

### MCP 生态系统

```mermaid
graph TB
    A["Claude"] -->|MCP| B["Filesystem<br/>MCP Server<br/>文件系统 MCP 服务器"]
    A -->|MCP| C["GitHub<br/>MCP Server<br/>GitHub MCP 服务器"]
    A -->|MCP| D["Database<br/>MCP Server<br/>数据库 MCP 服务器"]
    A -->|MCP| E["Slack<br/>MCP Server<br/>Slack MCP 服务器"]
    A -->|MCP| F["Google Docs<br/>MCP Server<br/>Google Docs MCP 服务器"]

    B -->|"File I/O · 文件读写"| G["Local Files<br/>本地文件"]
    C -->|API| H["GitHub Repos<br/>GitHub 仓库"]
    D -->|"Query · 查询"| I["PostgreSQL/MySQL"]
    E -->|"Messages · 消息"| J["Slack Workspace<br/>Slack 工作区"]
    F -->|"Docs · 文档"| K["Google Drive"]
```

### MCP 设置过程

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude as Claude Code
    participant Config as Config File<br/>配置文件
    participant Service as External Service<br/>外部服务

    User->>Claude: Type /mcp<br/>输入 /mcp
    Claude->>Claude: List available MCP servers<br/>列出可用的 MCP 服务器
    Claude->>User: Show options<br/>显示选项
    User->>Claude: Select GitHub MCP<br/>选择 GitHub MCP
    Claude->>Config: Update configuration<br/>更新配置
    Config->>Claude: Activate connection<br/>启用连接
    Claude->>Service: Test connection<br/>测试连接
    Service-->>Claude: Authentication successful<br/>身份验证成功
    Claude->>User: ✅ MCP connected!<br/>MCP 已连接！
```

### 可用的 MCP 服务器列表

| MCP 服务器 | 用途 | 常用工具 | 认证 | 实时 |
|------------|---------|--------------|------|-----------|
| **文件系统** | 文件操作 | 阅读、书写、删除 | 操作系统权限 | ✅ 是 |
| **GitHub** | 仓库管理 | list_prs, create_issue, 推入 | OAuth | ✅ 是 |
| **Slack** | 团队沟通 | send_message, list_channels | token | ✅ 是 |
| **数据库** | SQL 查询 | 查询，插入，更新 | 证书 | ✅ 是 |
| **Google Docs** | 文件访问权限 | 阅读、写作、分享 | OAuth | ✅ 是 |
| **Asana** | 项目管理 | create_task, update_status | API 密钥 | ✅ 是 |
| **Stripe** | 支付数据 | list_charges, create_invoice | API 密钥 | ✅ 是 |
| **记忆** | 持久记忆 | 存储、检索、删除 | 本地 | ❌ 否 |

### 实用示例

可直接使用的 MCP 服务器配置存储在**[05-mcp/](05-mcp/)**中：`github-mcp.json`、`database-mcp.json`、`filesystem-mcp.json` 和 `multi-mcp.json`（四个服务器整合在一个文件中）。

**[05-mcp/README.md](05-mcp/README.md)**涵盖了完整的 `claude mcp add` 语法、传输方式、作用域、OAuth 以及企业允许列表功能。

### MCP 与记忆：决策矩阵

```mermaid
graph TD
    A["Need external data?<br/>需要外部数据吗？"]
    A -->|"No · 否"| B["Use Memory<br/>使用记忆"]
    A -->|"Yes · 是"| C["Does it change frequently?<br/>数据经常变化吗？"]
    C -->|"No/Rarely · 否或很少"| B
    C -->|"Yes/Often · 是或经常"| D["Use MCP<br/>使用 MCP"]

    B -->|"Stores · 保存"| E["Preferences<br/>Context<br/>History<br/>偏好、上下文和历史记录"]
    D -->|"Accesses · 访问"| F["Live APIs<br/>Databases<br/>Services<br/>实时 API、数据库和服务"]

    style B fill:#e1f5ff
    style D fill:#fff9c4
```

### 请求/响应模式

```mermaid
sequenceDiagram
    participant App as Claude
    participant MCP as MCP Server<br/>MCP 服务器
    participant DB as Database<br/>数据库

    App->>MCP: Request: "SELECT * FROM users WHERE id=1"<br/>请求查询 ID 为 1 的用户
    MCP->>DB: Execute query<br/>执行查询
    DB-->>MCP: Result set<br/>结果集
    MCP-->>App: Return parsed data<br/>返回解析后的数据
    App->>App: Process result<br/>处理结果
    App->>App: Continue task<br/>继续任务

    Note over MCP,DB: Real-time access<br/>No caching<br/>实时访问，不使用缓存
```

---

## Agent Skills

### 概述

Agent Skills 是可以重复使用的；这些模型调用能力被打包在文件夹中，其中包含指令、脚本和资源。Claude 能够自动识别并使用相关的技能。

### 技能建筑学

```mermaid
graph TB
    A["Skill Directory<br/>技能目录"]
    B["SKILL.md"]
    C["YAML Metadata<br/>YAML 元数据"]
    D["Instructions<br/>指令"]
    E["Scripts<br/>脚本"]
    F["Templates<br/>模板"]

    A --> B
    B --> C
    B --> D
    E --> A
    F --> A
```

### 技能加载过程

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude as Claude
    participant System as System<br/>系统
    participant Skill as Skill<br/>技能

    User->>Claude: "Create Excel report"<br/>创建 Excel 报表
    Claude->>System: Scan available skills<br/>扫描可用技能
    System->>System: Load skill metadata<br/>加载技能元数据
    Claude->>Claude: Match user request to skills<br/>将用户请求与技能匹配
    Claude->>Skill: Load xlsx skill SKILL.md<br/>读取 xlsx 技能的 SKILL.md
    Skill-->>Claude: Return instructions + tools<br/>返回指令和工具
    Claude->>Claude: Execute skill<br/>执行技能
    Claude->>User: Generate Excel file<br/>生成 Excel 文件
```

### 技能类型与位置表

| 类型 | 位置 | 作用范围 | 共享 | 同步 | 最适合 |
|------|----------|-------|--------|------|----------|
| 预构建 | 内置 | 全局 | 所有用户 | 自动 | 文档创建 |
| 个人 | `~/.claude/skills/` | 个人 | 否 | 手动 | 个人自动化 |
| 项目 | `.claude/skills/` | 团队 | 是 | Git | 团队标准 |
| 插件 | 通过插件安装 | 不同 | 取决于 | 自动 | 集成功能 |

### 预建技能

```mermaid
graph TB
    A["Pre-built Skills<br/>预置技能"]
    B["PowerPoint (pptx)"]
    C["Excel (xlsx)"]
    D["Word (docx)"]
    E["PDF"]

    A --> B
    A --> C
    A --> D
    A --> E

    B --> B1["Create presentations<br/>创建演示文稿"]
    B --> B2["Edit slides<br/>编辑幻灯片"]
    C --> C1["Create spreadsheets<br/>创建电子表格"]
    C --> C2["Analyze data<br/>分析数据"]
    D --> D1["Create documents<br/>创建文档"]
    D --> D2["Format text<br/>设置文本格式"]
    E --> E1["Generate PDFs<br/>生成 PDF"]
    E --> E2["Fill forms<br/>填写表单"]
```

### 随附技能

Claude Code 包含一些预装的技能，这些技能可以直接使用，包括：

| Skill | 命令 | 用途 |
|-------|---------|---------|
| **批次** | `/batch` | 在多个文件或项目上运行操作 |
| **Claude API** | `/claude-api` | 为项目的语言加载 Claude API 和 Managed 代理参考材料；当代码导入 `anthropic` 或 `@anthropic-ai/sdk` 时，该功能会自动激活。子命令包括 `api-version`（v2.1.307）、`managed-agents-secure`（v2.1.304）和 `latency-optimize`（v2.1.319），这些命令可以找出 Claude API 代码中导致等待的情况，并尝试优化设置以加快处理速度 |
| **代码审查** | `/code-review` | 以选定的推理强度审查当前的差异文件，以查找错误问题。这与 `/simplify` 中的优化措施不同（即质量/复用方面的改进），这些优化措施在 v2.1.154 中又被重新整合了。从 v2.1.246 开始，Claude 也可以独立执行这些优化操作，适用于任何场景 |
| **简化** | `/simplify` | 质量、再利用与清理情况审查——与 `/code-review` 不同，因为版本为 v2.1.154 |
| **调试** | `/debug` | 开启当前会话的调试日志功能，通过阅读会话调试日志来排查问题 |
| **更少的权限提示** | `/fewer-permission-prompts` | 扫描文本记录，为常见的只读工具制定优先许可清单 |
| **循环** | `/loop` | 按计时器安排重复任务 |
| **运行** | `/run` | 启动并运行项目应用，以验证变化 |
| **运行技能生成器** | `/run-skill-generator` | 编写一个项目级技能，教授 `/run` 和 `/verify` 如何构建、启动以及管理应用 |
| **验证** | `/verify` | 确认更改确实生效。仅从 v2.1.215 开始有明确的调用说明 |

这些随附技能始终可用，无需安装或配置。

### 实用示例

六个完整的技能——包括其脚本、模板和参考文件——都存储在**[03-skills/](03-skills/)**中：

- **`code-review-specialist/`** — 审查检查表、发现模板以及两个 Python 指标脚本
- **`refactor/`** — 代码异味目录、重构目录、计划模板以及两个分析脚本
- **`doc-generator/`** — 从源代码生成 API 文档
- **`blog-draft/`** — 带有版本输出的格式化的大纲和草案模板
- **`brand-voice/`** — 语气规则与消息模板（演示 `user-invocable: false`）
- **`claude-md/`** — 创建、更新和审核 CLAUDE.md 文件

有关完整的前页参考信息以及逐步披露模式，请参见**[03-skills/README.md](03-skills/README.md)**。

### 技能发现与调用

```mermaid
graph TD
    A["User Request<br/>用户请求"] --> B["Claude Analyzes<br/>Claude 分析请求"]
    B -->|"Scans · 扫描"| C["Available Skills<br/>可用技能"]
    C -->|"Metadata check · 检查元数据"| D["Skill Description Match?<br/>与技能描述匹配吗？"]
    D -->|"Yes · 是"| E["Load SKILL.md<br/>加载技能文件"]
    D -->|"No · 否"| F["Try next skill<br/>尝试下一项技能"]
    F -->|"More skills? · 还有其他技能吗？"| D
    F -->|"No more · 已无其他技能"| G["Use general knowledge<br/>使用通用知识"]
    E --> H["Extract Instructions<br/>提取指令"]
    H --> I["Execute Skill<br/>执行技能"]
    I --> J["Return Results<br/>返回结果"]
```

### 技能与其他特性

```mermaid
graph TB
    A["Extending Claude<br/>扩展 Claude 的能力"]
    B["Slash Commands<br/>斜杠命令"]
    C["Subagents<br/>子代理"]
    D["Memory<br/>记忆"]
    E["MCP"]
    F["Skills<br/>技能"]

    A --> B
    A --> C
    A --> D
    A --> E
    A --> F

    B -->|"User-invoked · 用户调用"| G["Quick shortcuts<br/>快捷操作"]
    C -->|"Auto-delegated · 自动委派"| H["Isolated contexts<br/>隔离的上下文"]
    D -->|"Persistent · 持久保存"| I["Cross-session context<br/>跨会话上下文"]
    E -->|"Real-time · 实时"| J["External data access<br/>访问外部数据"]
    F -->|"Auto-invoked · 自动调用"| K["Autonomous execution<br/>自主执行"]
```

---

## Claude Code 插件

### 概述

Claude Code 插件可以把斜杠命令、子代理、MCP 服务器和钩子等自定义内容打包在一起，只用一条命令即可安装。它是最高层级的扩展机制，能将多项功能整合为便于共享的完整软件包。

### 架构

```mermaid
graph TB
    A["Plugin<br/>插件"]
    B["Slash Commands<br/>斜杠命令"]
    C["Subagents<br/>子代理"]
    D["MCP Servers<br/>MCP 服务器"]
    E["Hooks<br/>钩子"]
    F["Configuration<br/>配置"]

    A -->|"bundles · 打包"| B
    A -->|"bundles · 打包"| C
    A -->|"bundles · 打包"| D
    A -->|"bundles · 打包"| E
    A -->|"bundles · 打包"| F
```

### 插件加载过程

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude as Claude Code
    participant Plugin as Plugin Marketplace<br/>插件市场
    participant Install as Installation<br/>安装
    participant SlashCmds as Slash Commands<br/>斜杠命令
    participant Subagents as Subagents<br/>子代理
    participant MCPServers as MCP Servers<br/>MCP 服务器
    participant Hooks as Hooks<br/>钩子
    participant Tools as Configured Tools<br/>已配置的工具

    User->>Claude: claude --plugin-dir ./07-plugins/pr-review
    Claude->>Plugin: Download plugin manifest<br/>下载插件清单
    Plugin-->>Claude: Return plugin definition<br/>返回插件定义
    Claude->>Install: Extract components<br/>提取组件
    Install->>SlashCmds: Configure<br/>配置
    Install->>Subagents: Configure<br/>配置
    Install->>MCPServers: Configure<br/>配置
    Install->>Hooks: Configure<br/>配置
    SlashCmds-->>Tools: Ready to use<br/>可以使用
    Subagents-->>Tools: Ready to use<br/>可以使用
    MCPServers-->>Tools: Ready to use<br/>可以使用
    Hooks-->>Tools: Ready to use<br/>可以使用
    Tools-->>Claude: Plugin installed ✅<br/>插件安装完成
```

### 插件类型与分发方式

| 类型 | 作用范围 | 共享 | 权力机构 | 示例 |
|------|-------|--------|-----------|----------|
| 官方 | 全局 | 所有用户 | Anthropic | PR 审查，安全指南 |
| 社区 | 公众 | 所有用户 | 社区 | DevOps，数据科学 |
| 组织 | 内部 | 团队成员 | 公司 | 内部标准、工具 |
| 个人 | 个人 | 单个用户 | 开发者 | 自定义工作流 |

### 插件定义结构

清单文件为 JSON 格式，位于 `.claude-plugin/plugin.json` 位置。只需要使用 `name`，未识别的顶级键将被忽略：

```json
{
  "name": "plugin-name",
  "version": "1.0.0",
  "description": "What this plugin does — 说明插件的作用"
}
```

### 插件结构

```
my-plugin/
├── .claude-plugin/
│   └── plugin.json
├── commands/
│   ├── task-1.md
│   ├── task-2.md
│   └── workflows/
├── agents/
│   ├── specialist-1.md
│   ├── specialist-2.md
│   └── configs/
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── hooks/
│   └── hooks.json
├── .mcp.json
├── bin/
│   └── my-tool
├── .lsp.json
├── settings.json
├── templates/
│   └── issue-template.md
├── scripts/
│   ├── helper-1.sh
│   └── helper-2.py
├── docs/
│   ├── README.md
│   └── USAGE.md
└── tests/
    └── plugin.test.js
```

### 实用示例

三个完整的、可安装的插件存在于**[07-plugins/](07-plugins/)**中：

- **`pr-review/`** — 审核命令、三个专业代理、GitHub MCP，以及预审核钩子
- **`documentation/`** — 文档生成命令、三个代理以及可复用模板
- **`devops-automation/`** — 部署/回滚/状态/事件命令，三个代理，部署钩子，以及 shell 脚本

每个文件都包含其 `.claude-plugin/plugin.json` 清单和目录结构。

### 插件市场

```mermaid
graph TB
    A["Plugin Marketplace<br/>插件市场"]
    B["Official<br/>Anthropic<br/>Anthropic 官方"]
    C["Community<br/>Marketplace<br/>社区市场"]
    D["Enterprise<br/>Registry<br/>企业注册表"]

    A --> B
    A --> C
    A --> D

    B -->|"Categories · 类别"| B1["Development<br/>开发"]
    B -->|"Categories · 类别"| B2["DevOps"]
    B -->|"Categories · 类别"| B3["Documentation<br/>文档"]

    C -->|"Search · 搜索"| C1["DevOps Automation<br/>DevOps 自动化"]
    C -->|"Search · 搜索"| C2["Mobile Dev<br/>移动端开发"]
    C -->|"Search · 搜索"| C3["Data Science<br/>数据科学"]

    D -->|"Internal · 内部"| D1["Company Standards<br/>公司规范"]
    D -->|"Internal · 内部"| D2["Legacy Systems<br/>旧版系统"]
    D -->|"Internal · 内部"| D3["Compliance<br/>合规"]
```

### 插件安装与生命周期

```mermaid
graph LR
    A["Discover<br/>发现"] -->|"Browse · 浏览"| B["Marketplace<br/>市场"]
    B -->|"Select · 选择"| C["Plugin Page<br/>插件页面"]
    C -->|"View · 查看"| D["Components<br/>组件"]
    D -->|"Install · 安装"| E["/plugin install"]
    E -->|"Extract · 提取"| F["Configure<br/>配置"]
    F -->|"Activate · 激活"| G["Use<br/>使用"]
    G -->|"Check · 检查"| H["Update<br/>更新"]
    H -->|"Available · 可用"| G
    G -->|"Done · 完成"| I["Disable<br/>禁用"]
    I -->|"Later · 稍后"| J["Enable<br/>启用"]
    J -->|"Back · 返回"| G
```

### 插件功能对比

| 功能 | 斜杠命令 | Skill | 子代理 | 插件 |
|---------|---------------|-------|----------|--------|
| **安装** | 手动复制 | 手动复制 | 手动配置 | 一条命令 |
| **设置用时** | 5 分钟 | 10 分钟 | 15 分钟 | 2 分钟 |
| **捆绑** | 排成单行 | 排成单行 | 排成单行 | 多个 |
| **版本管理** | 手动 | 手动 | 手动 | 自动 |
| **团队分享** | 复制文件 | 复制文件 | 复制文件 | 安装 ID |
| **更新** | 手动 | 手动 | 手动 | 自动提供 |
| **依赖关系** | 无 | 无 | 无 | 可能包含 |
| **插件市场** | 否 | 否 | 否 | 是 |
| **分配** | 仓库 | 仓库 | 仓库 | 插件市场 |

### 插件使用场景

| 使用场景 | 建议 | 原因 |
|----------|-----------------|-----|
| **团队新人入职** | ✅ 使用插件 | 快速设置，所有配置都已完成 |
| **框架设置** | ✅ 使用插件 | 捆绑特定框架的命令 |
| **企业标准** | ✅ 使用插件 | 集中分发，版本控制 |
| **快速任务自动化** | ❌ 使用命令 | 过度复杂的复杂性 |
| **单一领域专长** | ❌ 使用技能 | 太重了，使用技能吧 |
| **专业分析** | ❌ 使用子代理 | 手动创建或使用技能 |
| **实时数据访问** | ❌ 使用 MCP | 独立运行，不要捆绑在一起 |

### 何时创建插件

```mermaid
graph TD
    A["Should I create a plugin?<br/>应该创建插件吗？"]
    A -->|"Need multiple components<br/>需要多个组件"| B{"Multiple commands<br/>or subagents<br/>or MCPs?<br/>涉及多个命令、子代理或 MCP 服务吗？"}
    B -->|"Yes · 是"| C["✅ Create Plugin<br/>创建插件"]
    B -->|"No · 否"| D["Use Individual Feature<br/>单独使用相应功能"]
    A -->|"Team workflow · 团队工作流"| E{"Share with<br/>team?<br/>与团队共享吗？"}
    E -->|"Yes · 是"| C
    E -->|"No · 否"| F["Keep as Local Setup<br/>保留在本地"]
    A -->|"Complex setup · 配置复杂"| G{"Needs auto<br/>configuration?<br/>需要自动配置吗？"}
    G -->|"Yes · 是"| C
    G -->|"No · 否"| D
```

### 发布插件

**发布步骤：**

1. 创建包含所有组件的插件结构
2. 编写 `.claude-plugin/plugin.json` 清单
3. 根据文档创建 `README.md`
4. 在 `claude --plugin-dir ./my-plugin` 上局部测试
5. 提交到插件市场
6. 获得审核并通过
7. 在插件市场上发布
8. 用户可以通过一条命令来安装

### 示例插件 README 文件

在**[07-plugins/](07-plugins/)**中可以看到三个完整的插件——`pr-review/`、`documentation/` 和 `devops-automation/` 都包含完整的 `README.md` 文件、清单、命令以及代理，此外还有 MCP 配置、钩子或两者都有，这些都可以直接复制使用。

### 插件与手动配置

**手动设置（2 小时以上）：**
- 逐个安装斜杠命令
- 单独创建子代理
- 分别配置 MCPs
- 手动设置钩子
- 把一切都记录下来
- 与团队分享（希望他们能正确配置）

**通过插件（2 分钟）：**
```bash
claude --plugin-dir ./07-plugins/pr-review
# ✅ Everything installed and configured — 全部安装及配置完成
# ✅ Ready to use immediately — 可立即使用
# ✅ Team can reproduce exact setup — 团队能复现相同配置
```

---

## 比较与整合

### 特性对比矩阵

| 功能 | 调用方式 | 持久性 | 作用范围 | 使用场景 |
|---------|-----------|------------|-------|----------|
| **斜杠命令** | 手动（`/cmd`） | 仅当前会话 | 单一命令 | 快捷操作 |
| **子代理** | 自动委派 | 独立上下文 | 专业任务 | 任务分配 |
| **记忆** | 自动加载 | 跨会话 | 用户或团队上下文 | 长期学习 |
| **MCP 协议** | 自动查询 | 实时外部 | 访问实时数据 | 动态信息 |
| **技能** | 自动调用 | 基于文件系统的 | 可重复使用的专业知识 | 自动化工作流 |

### 互动时间线

```mermaid
graph LR
    A["Session Start<br/>会话开始"] -->|"Load · 加载"| B["Memory (CLAUDE.md)<br/>记忆文件"]
    B -->|"Discover · 发现"| C["Available Skills<br/>可用技能"]
    C -->|"Register · 注册"| D["Slash Commands<br/>斜杠命令"]
    D -->|"Connect · 连接"| E["MCP Servers<br/>MCP 服务器"]
    E -->|"Ready · 就绪"| F["User Interaction<br/>用户交互"]

    F -->|"Type /cmd · 输入 /cmd"| G["Slash Command<br/>斜杠命令"]
    F -->|"Request · 请求"| H["Skill Auto-Invoke<br/>自动调用技能"]
    F -->|"Query · 查询"| I["MCP Data<br/>MCP 数据"]
    F -->|"Complex task · 复杂任务"| J["Delegate to Subagent<br/>委派给子代理"]

    G -->|"Uses · 使用"| B
    H -->|"Uses · 使用"| B
    I -->|"Uses · 使用"| B
    J -->|"Uses · 使用"| B
```

### 实用集成示例：客户支持自动化

#### 架构

```mermaid
graph TB
    User["Customer Email<br/>客户邮件"] -->|"Receives · 接收"| Router["Support Router<br/>客服请求分派"]

    Router -->|"Analyze · 分析"| Memory["Memory<br/>Customer history<br/>记忆中的客户历史记录"]
    Router -->|"Lookup · 查找"| MCP1["MCP: Customer DB<br/>Previous tickets<br/>客户数据库中的历史工单"]
    Router -->|"Check · 检查"| MCP2["MCP: Slack<br/>Team status<br/>通过 Slack 查询团队状态"]

    Router -->|"Route Complex · 分派复杂请求"| Sub1["Subagent: Tech Support<br/>Context: Technical issues<br/>技术支持子代理：处理技术问题"]
    Router -->|"Route Simple · 分派简单请求"| Sub2["Subagent: Billing<br/>Context: Payment issues<br/>账单子代理：处理付款问题"]
    Router -->|"Route Urgent · 分派紧急请求"| Sub3["Subagent: Escalation<br/>Context: Priority handling<br/>升级处理子代理：优先处置"]

    Sub1 -->|"Format · 设置格式"| Skill1["Skill: Response Generator<br/>Brand voice maintained<br/>回复生成技能：保持品牌语气"]
    Sub2 -->|"Format · 设置格式"| Skill2["Skill: Response Generator<br/>回复生成技能"]
    Sub3 -->|"Format · 设置格式"| Skill3["Skill: Response Generator<br/>回复生成技能"]

    Skill1 -->|"Generate · 生成"| Output["Formatted Response<br/>已排版的回复"]
    Skill2 -->|"Generate · 生成"| Output
    Skill3 -->|"Generate · 生成"| Output

    Output -->|"Post · 发布"| MCP3["MCP: Slack<br/>Notify team<br/>通过 Slack 通知团队"]
    Output -->|"Send · 发送"| Reply["Customer Reply<br/>回复客户"]
```

#### 请求流程

```markdown
## Customer Support Request Flow — 客服请求处理流程

### 1. Incoming Email — 收到邮件
"I'm getting error 500 when trying to upload files. This is blocking my workflow!" — 我上传文件时出现 500 错误，工作没法继续了！

### 2. Memory Lookup — 查询记忆
- Loads CLAUDE.md with support standards — 加载记录客服规范的 CLAUDE.md
- Checks customer history: VIP customer, 3rd incident this month — 检查客户历史：VIP 客户，本月第 3 次报告问题

### 3. MCP Queries — MCP 查询
- GitHub MCP: List open issues (finds related bug report) — 用 GitHub MCP 列出未关闭的问题，找到相关缺陷报告
- Database MCP: Check system status (no outages reported) — 用数据库 MCP 查看系统状态，未发现服务中断报告
- Slack MCP: Check if engineering is aware — 用 Slack MCP 确认工程团队是否知情

### 4. Skill Detection & Loading — 识别并加载技能
- Request matches "Technical Support" skill — 请求与 Technical Support 技能匹配
- Loads support response template from Skill — 从技能加载客服回复模板

### 5. Subagent Delegation — 委派给子代理
- Routes to Tech Support Subagent — 分派给 Tech Support 子代理
- Provides context: customer history, error details, known issues — 提供客户历史、错误详情和已知问题等上下文
- Subagent has full access to: read, bash, grep tools — 子代理可完整使用所列工具

### 6. Subagent Processing — 子代理处理
Tech Support Subagent: — 技术支持子代理
- Searches codebase for 500 error in file upload — 在代码库中搜索文件上传时出现的 500 错误
- Finds recent change in commit 8f4a2c — 找到提交 8f4a2c 中的近期改动
- Creates workaround documentation — 编写临时解决办法的文档

### 7. Skill Execution — 执行技能
Response Generator Skill: — 回复生成技能
- Uses Brand Voice guidelines — 遵循 Brand Voice 规范
- Formats response with empathy — 以体谅用户处境的语气组织回复
- Includes workaround steps — 列出临时解决步骤
- Links to related documentation — 附上相关文档链接

### 8. MCP Output — MCP 输出
- Posts update to #support Slack channel — 向 Slack 的 #support 频道发布进展
- Tags engineering team — 提及工程团队
- Updates ticket in Jira MCP — 通过 Jira MCP 更新工单

### 9. Response — 响应
Customer receives: — 客户收到以下内容
- Empathetic acknowledgment — 表达理解并确认问题
- Explanation of cause — 说明原因
- Immediate workaround — 可立即采用的临时办法
- Timeline for permanent fix — 永久修复的时间安排
- Link to related issues — 相关问题的链接
```

### 完整功能编排

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude as Claude Code
    participant Memory as Memory<br/>CLAUDE.md<br/>记忆文件
    participant MCP as MCP Servers<br/>MCP 服务器
    participant Skills as Skills<br/>技能
    participant SubAgent as Subagents<br/>子代理

    User->>Claude: Request: "Build auth system"<br/>请求构建身份验证系统
    Claude->>Memory: Load project standards<br/>加载项目规范
    Memory-->>Claude: Auth standards, team practices<br/>身份验证规范与团队惯例
    Claude->>MCP: Query GitHub for similar implementations<br/>在 GitHub 查询类似实现
    MCP-->>Claude: Code examples, best practices<br/>示例代码和最佳实践
    Claude->>Skills: Detect matching Skills<br/>查找匹配的技能
    Skills-->>Claude: Security Review Skill + Testing Skill<br/>安全审查技能和测试技能
    Claude->>SubAgent: Delegate implementation<br/>委派实现任务
    SubAgent->>SubAgent: Build feature<br/>开发功能
    Claude->>Skills: Apply Security Review Skill<br/>应用安全审查技能
    Skills-->>Claude: Security checklist results<br/>安全检查清单结果
    Claude->>SubAgent: Delegate testing<br/>委派测试任务
    SubAgent-->>Claude: Test results<br/>测试结果
    Claude->>User: Complete system delivered<br/>交付完整系统
```

### 何时使用各项功能

```mermaid
graph TD
    A["New Task<br/>新任务"] --> B{"Type of Task?<br/>任务类型？"}

    B -->|"Repeated workflow<br/>重复执行的工作流"| C["Slash Command<br/>斜杠命令"]
    B -->|"Need real-time data<br/>需要实时数据"| D["MCP Protocol<br/>MCP 协议"]
    B -->|"Remember for next time<br/>下次继续使用"| E["Memory<br/>记忆"]
    B -->|"Specialized subtask<br/>专业子任务"| F["Subagent<br/>子代理"]
    B -->|"Domain-specific work<br/>特定领域的工作"| G["Skill<br/>技能"]

    C --> C1["✅ Team shortcut<br/>团队快捷操作"]
    D --> D1["✅ Live API access<br/>实时访问 API"]
    E --> E1["✅ Persistent context<br/>持久上下文"]
    F --> F1["✅ Parallel execution<br/>并行执行"]
    G --> G1["✅ Auto-invoked expertise<br/>自动调用专业能力"]
```

### 选择决策树

```mermaid
graph TD
    Start["Need to extend Claude?<br/>需要扩展 Claude 的能力吗？"]

    Start -->|"Quick repeated task<br/>快速重复的任务"| A{"Manual or Auto?<br/>手动还是自动？"}
    A -->|"Manual · 手动"| B["Slash Command<br/>斜杠命令"]
    A -->|"Auto · 自动"| C["Skill<br/>技能"]

    Start -->|"Need external data<br/>需要外部数据"| D{"Real-time?<br/>需要实时数据吗？"}
    D -->|"Yes · 是"| E["MCP Protocol<br/>MCP 协议"]
    D -->|"No/Cross-session<br/>否，跨会话使用"| F["Memory<br/>记忆"]

    Start -->|"Complex project · 复杂项目"| G{"Multiple roles?<br/>需要多个角色吗？"}
    G -->|"Yes · 是"| H["Subagents<br/>子代理"]
    G -->|"No · 否"| I["Skills + Memory<br/>技能与记忆"]

    Start -->|"Long-term context · 长期上下文"| J["Memory<br/>记忆"]
    Start -->|"Team workflow · 团队工作流"| K["Slash Command +<br/>Memory<br/>斜杠命令与记忆"]
    Start -->|"Full automation · 全自动化"| L["Skills +<br/>Subagents +<br/>MCP<br/>技能、子代理和 MCP"]
```

---

## 汇总表

| 方面 | 斜杠命令 | 子代理 | 记忆 | MCP | 技能 | 插件 |
|--------|---|---|---|---|---|---|
| **设置难度** | 简单 | 中 | 简单 | 中 | 中 | 简单 |
| **学习曲线** | 低 | 中 | 低 | 中 | 中 | 低 |
| **团队福利** | 高 | 高 | 中 | 高 | 高 | 极高 |
| **自动化程度** | 低 | 高 | 中 | 高 | 高 | 极高 |
| **上下文管理** | 单次会话 | 孤立的 | 持续 | 实时 | 持续 | 全部功能 |
| **维护负担** | 低 | 中 | 低 | 中 | 中 | 低 |
| **可扩展性** | 正例 | 优秀 | 正例 | 优秀 | 优秀 | 优秀 |
| **可分享性** | 公平 | 公平 | 正例 | 正例 | 正例 | 优秀 |
| **版本管理** | 手动 | 手动 | 手动 | 手动 | 手动 | 自动 |
| **安装** | 手动复制 | 手动配置 | N/A | 手动配置 | 手动复制 | 一条命令 |

---

## 快速入门指南

### 周 1：简单开始
- 为常见任务创建 2-3 个斜杠命令
- 在设置中启用记忆
- CLAUDE.md 文档团队标准

### 周 2：添加实时访问
- 设置 1 个 MCP（GitHub 或数据库）
- 使用 `/mcp` 进行配置
- 查询你工作流程中的实时数据

### 周 3：分配工作
- 首先为特定角色创建子代理
- 让 Claude 来创建它，或者添加一个 `.claude/agents/<name>.md` 文件（`/agents` 向导已被移除）
- 具有简单任务的测试小组

### 周 4：自动化一切
- 首先创建用于重复自动化的技能
- 使用技能市场或打造定制产品
- 整合所有功能以实现完整工作流程

### 正在进行中
- 每月对记忆进行查看与更新
- 随着模式出现，添加新的技能
- 优化 MCP 查询
- 优化子代理提示词

---

## 钩子

### 概述

钩子是一种由事件驱动的 shell 命令，会在 Claude Code 发生特定事件时自动执行。它们能够实现自动化操作、验证以及自定义工作流程，而无需人工干预。

### 钩子事件

Claude Code 支持**35 种钩子事件**，涵盖五种不同的钩子类型（命令、HTTP、mcp_tool、提示词、代理）：

| 钩子事件 | 触发条件 | 使用场景 |
|------------|---------|-----------|
| **SessionStart** | 会话启动、恢复、清空或压缩时 | 环境设置，初始化 |
| **Setup** | 以 `--init-only` 启动，或者使用 `--init`/`--maintenance` 时以 `-p` 启动（非正常启动方式） | 配置工具并安装依赖 |
| **InstructionsLoaded** | CLAUDE.md 或规则文件已加载 | 验证、转化、增强 |
| **UserPromptSubmit** | 用户提交提示词时 | 输入验证，提示过滤 |
| **UserPromptExpansion** | 类型化的斜杠命令（技能、自定义命令、MCP 提示词）会扩展成一种提示词；它可以阻止它 | 禁用或记录直接 `/command` 使用，按技能添加上下文 |
| **PreSkillShellCommand** | 加载技能或命令时，在执行其注入的 shell 命令之前（v2.1.332） | 记录或阻止技能中的内联 shell 命令 |
| **PreToolUse** | 在任何工具运行之前 | 验证、审批关卡、日志记录 |
| **PermissionRequest** | 显示权限对话框时 | 自动审批/拒绝流程 |
| **PermissionDenied** | 自动模式会拒绝工具调用（手动模式则不会拒绝） | 记录日志、分析和执行策略 |
| **PostToolUse** | 工具成功执行后 | 自动格式化、通知、清理 |
| **PostToolUseFailure** | 工具执行失败时 | 处理错误并记录日志 |
| **PostToolBatch** | 一批工具调用完成后 | 汇总报告、批量验证 |
| **Notification** | 发送通知时 | 提醒，外部集成 |
| **MessageDisplay** | 显示助手消息文本时 | 转换或隐藏显示的消息文本 |
| **SubagentStart** | 创建子代理时 | 上下文注入，初始化 |
| **SubagentStop** | 子代理完成任务时 | 结果验证，记录 |
| **Stop** | Claude 完成回复时 | 摘要生成，清理任务 |
| **StopFailure** | API 错误导致本轮结束时 | 从错误中恢复、记录日志 |
| **Interrupt** | 因 `Esc` 等中断操作结束主对话的当前轮次时（v2.1.335） | 在本轮中断后记录日志或执行清理 |
| **TeammateIdle** | 代理团队中的成员空闲时 | 工作分配，协调 |
| **TaskCompleted** | 任务已完成。只有在启用待办工具时才会触发——该功能默认仅适用于 Claude 3.x 模型、Opus 4 至 4.7、Sonnet 4 至 4.6 以及 Haiku 4.5 版本；`CLAUDE_CODE_ENABLE_TODO_TOOLS=1` 可以恢复这些功能（版本 v2.1.233） | 任务完成后处理 |
| **TaskCreated** | 通过 TaskCreate 创建的任务。只有在启用待办工具时才会触发——该功能在 Claude 3.x 模型、Opus 4 至 4.7、Sonnet 4 至 4.6 以及 Haiku 4.5 上默认可用；`CLAUDE_CODE_ENABLE_TODO_TOOLS=1` 可以恢复这些任务（版本 v2.1.233） | 跟踪任务、记录日志 |
| **ConfigChange** | 配置文件变更时 | 验证，传播 |
| **CwdChanged** | 工作目录变更时 | 应用特定目录的设置 |
| **DirectoryAdded** | 在会话中通过 `/add-dir` 或 SDK `register_repo_root` 控制请求注册了新的工作目录 | 为新添加的目录配置工具 |
| **FileChanged** | 受监控的文件发生变化时 | 文件监控，重建触发条件 |
| **PreCompact** | 压缩上下文之前 | 国家保护 |
| **PostCompact** | 上下文压缩完成后 | 执行压缩后的操作 |
| **PreModelSwitch** | 在应用所请求的模型切换之前 | 检查或阻止模型切换 |
| **PostModelSwitch** | 会话模式发生变化后 | 记录或响应模型变更 |
| **WorktreeCreate** | 创建工作树时 | 替换默认的 git 工作树创建方式；必须输出工作树的路径 |
| **WorktreeRemove** | 移除工作树时 | 清理，资源释放 |
| **Elicitation** | MCP 服务器请求用户输入时 | 验证输入 |
| **ElicitationResult** | 用户回应信息征询时 | 处理回复 |
| **SessionEnd** | 会话结束 | 清理，最终记录 |

### 普通钩子

钩子以 `~/.claude/settings.json`（用户级）或 `.claude/settings.json`（项目级）形式配置：

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write",
        "hooks": [
          {
            "type": "command",
            "command": "jq -r '.tool_input.file_path' | xargs npx prettier --write"
          }
        ]
      }
    ],
    "PreToolUse": [
      {
        "matcher": "Edit",
        "hooks": [
          {
            "type": "command",
            "command": "jq -r '.tool_input.file_path' | xargs npx eslint"
          }
        ]
      }
    ]
  }
}
```

### 钩子环境变量

- 钩子输入以 JSON 格式通过标准输入传递（`session_id`, `tool_name`, `tool_input.file_path`, …）——使用 `jq` 来读取它
- `$CLAUDE_CODE_SESSION_ID` - 当前会话标识符
- `$CLAUDE_PROJECT_DIR` - 项目目录路径

### 最佳实践

✅ **推荐做法：**
- 固定钩子牢固（< 1 秒）
- 使用钩子进行验证和自动化
- 优雅地处理错误
- 使用绝对路径

❌ **应避免的做法：**
- 让钩子具有互动性
- 使用钩子来处理长时间运行的任务
- 硬编码凭据

**见**：[06-hooks/](06-hooks/) 详细示例

---

## 检查点与回退

### 概述

检查点允许你保存对话状态并回到之前的状态，从而能够安全地进行实验并探索多种方法。

### 核心概念

| 概念 | 描述 |
|---------|-------------|
| **检查点** | 对话状态的快照，包含消息、文件和上下文 |
| **回退** | 回到先前的检查点，放弃之后的更改 |
| **分支起点** | 以此为起点尝试多种方案的检查点 |

### 访问检查点

检查点会在每个用户提示词时自动创建。为了回退：

```bash
# Press Esc twice to open the checkpoint browser — 连按两次 Esc 打开检查点浏览器
Esc + Esc

# Or use the /rewind command — 也可以使用 /rewind 命令
/rewind
```

当你选择检查点时，可以从六个选项中选择：
1. 恢复代码和对话——将两者都恢复到那个状态
2. **恢复对话** -- 回退消息，保留当前代码
3. **恢复代码**——撤销文件更改，保留对话记录
4. **从这里总结**——将对话压缩成摘要
5. **总结到此处为止**——将此前的所有内容压缩成一个总结
6. **不用在意**——取消

### 使用场景

| 场景 | 工作流程 |
|----------|----------|
| **探索方法** | 保存 → 尝试 A → 保存 → 回退 → 尝试 B → 对比 |
| **安全重构** | 保存 → 重构 → 测试 → 如果失败：回退 |
| **A/B 测试** | 保存 → 设计 A → 保存 → 回退 → 设计 B → 对比 |
| **错误恢复** | 发布通知 → 恢复到最佳状态 |

### 配置

默认情况下启用检查点功能；`fileCheckpointingEnabled` 负责控制它：

```json
{
  "fileCheckpointingEnabled": true
}
```

**见**：[08-checkpoints/](08-checkpoints/) 详细示例

---

## 高级功能

### 规划模式

在编码之前制定详细的实施计划。

**激活：**
```bash
/plan Implement user authentication system
```

**优点：**
- 清晰的路线图，包含时间预估
- 风险评估
- 系统化的任务分解
- 可供审查和修改的机会

### 扩展思考

对复杂问题的深入推理。

**激活：**
- 在会话期间使用 `Alt+T`（在 macOS 上则为 `Option+T`）切换
- Opus 4.7+、Sonnet 5+、Haiku 5.5 以及 Fable 都采用自适应推理方式，因此无法使用固定的 `MAX_THINKING_TOKENS` 预算；控制深度由 `/effort` 决定
- 通过 Anthropic API 使用 Opus 5.5、Sonnet 5.5、Haiku 5.5、Fable 5.2（v2.1.321+）和 Fable 5.1 时，可在提示词中输入 `ultrathink`，让当前这一轮使用 `xhigh` 推理强度（终端 v2.1.311+，VS Code v2.1.316+）。使用 `CLAUDE_CODE_DISABLE_ULTRATHINK` 可禁用该关键词

```bash
# Control reasoning depth with the effort level — 用推理强度控制思考深度
/effort high
```

**优点：**
- 对权衡的深入分析
- 更合理的建筑决策
- 对边缘情况的考虑
- 系统性评估

### 后台任务

长时间运行操作而不中断对话。

**用法：**
```bash
User: Run tests in background

Claude: Started task bg-1234

/tasks               # View and manage background work (alias: /bashes) — 查看和管理后台任务，别名为 /bashes
```

### 权限模式

控制 Claude 能做什么。

| 模式 | 描述 | 使用场景 |
|------|-------------|----------|
| **手动** | 针对敏感操作的标准权限及提示词（从 v2.1.200 起显示为“手动”；配置值仍为 `default`，相关信息由钩子和 SDK 报告） | 一般发展 |
| **acceptEdits** | 自动接受文件编辑内容，无需确认 | 可信编辑工作流 |
| **计划** | 仅进行分析与规划，不修改文件 | 代码审查，架构规划 |
| **自动** | 分类器会批准安全操作，并阻止危险操作；提示只有在连续 3 次或总共 20 次后才会出现 | 平衡的自主性与安全性 |
| **dontAsk** | 自动拒绝所有可能引发操作的选项；只运行经过预批准的工具和读取操作 | 被锁定的 CI 和脚本 |
| **bypassPermissions** | 完全无限制访问，无需安全检查 | CI/CD 流水线，可信脚本 |

**用法：**
```bash
claude --permission-mode plan          # Read-only analysis — 只读分析
claude --permission-mode acceptEdits   # Auto-accept edits — 自动接受编辑
claude --permission-mode auto          # Auto-approve safe actions — 自动批准安全操作
claude --permission-mode dontAsk       # Pre-approved tools only; deny the rest — 仅运行已预先批准的工具，其他一律拒绝
```

### 无头模式 (Print Mode)

使用 `-p`（打印）标志，在无需交互输入的情况下运行 Claude Code，以实现自动化和 CI/CD。

**用法：**
```bash
# Run specific task (-p starts in Manual mode since v2.1.302, so pass a permission mode or --allowedTools) — 运行指定任务。自 v2.1.302 起，-p 默认进入手动模式，请指定权限模式或 --allowedTools。
claude -p "Run all tests" --permission-mode auto

# Pipe input for analysis — 通过管道传入待分析内容
cat error.log | claude -p "explain this error"

# CI/CD integration (GitHub Actions) — 通过 GitHub Actions 集成 CI/CD
- name: AI Code Review
  run: claude -p "Review PR changes and report issues"

# JSON output for scripting — 输出 JSON 供脚本使用
claude -p --output-format json "list all functions in src/"
```

### 定时任务

使用 `/loop` 命令按重复日程运行会话级任务。对于超出会话范围的日程，可以使用 `/schedule` 的云计划任务或桌面计划任务。

**用法：**
```bash
/loop every 30m "Run tests and report failures"
/loop every 2h "Check for dependency updates"
/loop every 1d "Generate daily summary of code changes"
```

计划任务在后台运行，完成后会报告结果。它们适用于持续监控、定期检查以及自动化维护流程。

### 集成 Chrome

Claude Code 可以与 Chrome 浏览器结合使用，从而完成网页自动化任务。这样就能在开发流程中直接实现浏览网页、填写表单、截图以及从网站中提取数据等功能。

### 会话管理

管理多个工作时段。

**命令：**
```bash
/resume                # Resume a previous conversation — 恢复之前的对话
/rename "Feature"      # Name the current session — 为当前会话命名
/fork                  # Fork into a new session — 派生新会话
claude -c              # Continue most recent conversation — 继续最近一次对话
claude -r "Feature"    # Resume session by name/ID — 按名称或 ID 恢复会话
```

### 交互功能

**键盘快捷键：**
- `Ctrl + R` - 搜索命令历史
- `Tab` - 自动补全
- `↑ / ↓` - 命令历史
- `Ctrl + L` - 清除屏幕

**多行输入：** 按下 `\` + Enter、Option+Enter（macOS 系统）、Shift+Enter 或 Ctrl+J 即可开始新行。没有 `\end` 终止符。

### 配置

完整配置示例：

```json
{
  "alwaysThinkingEnabled": true,
  "showThinkingSummaries": true,
  "permissions": {
    "defaultMode": "manual"
  }
}
```

没有用于后台任务的 `settings.json` 块——该特性由 `CLAUDE_CODE_DISABLE_BACKGROUND_TASKS` 环境变量控制，并发性则由 `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`（默认为 `20`）控制。

**见**：[09-advanced-features/](09-advanced-features/) 作为综合指南

---

## 模型与推理推理强度

Claude Code 支持以下具有自适应推理能力的模型：

| 模型 | 上下文窗口 | 推理强度 | 违约推理强度（Claude Code） |
|-------|----------------|---------------|------------------------------|
| Claude Fable 5.2 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `medium` — 自 v2.1.321 起使用的默认 Fable 模型（需要 Claude Code v2.1.321+） |
| Claude Fable 5.1 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `high` （需要 Claude Code v2.1.257+ 版本） |
| Claude Fable 5 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `high` |
| Claude Opus 5.5 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `medium` — 默认模型和默认 Opus 模型，自 v2.1.280 起（需要 Claude Code v2.1.280+） |
| Claude Sonnet 5.5 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `medium` — 自 v2.1.284 起的 Anthropic API 上的默认 Sonnet 模型（需要 Claude Code v2.1.284+） |
| Claude Haiku 5.5 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `medium` — 自 v2.1.293 起的 Anthropic API 上的默认 Haiku 模型（需要 Claude Code v2.1.293+） |
| Claude Opus 5 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `high` — 从 v2.1.219 到 v2.1.280 的默认 Opus 模型（需要 Claude Code v2.1.219+） |
| Claude Sonnet 5 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `high` — 从 v2.1.197 到 v2.1.280 的 Pro/Team Standard 默认模型（现为 Opus 5.5） |
| Claude Opus 4.8 | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `high` （自 v2.1.154 起） |
| Claude Opus 4.7（旧版） | 1M token（原生） | `low`, `medium`, `high`, `xhigh`, `max` | `xhigh` （自 Opus 4.7 版本发布以来，2026-04-16） |
| Claude Sonnet 4.6 | 1M token | `low`, `medium`, `high`, `max` | `high`（v2.1.117 将 Pro/Max 订阅用户的默认值从 `medium` 提升至此级别） |
| Claude Haiku 4.5 | 200K token | —（不支持设置推理强度） | — |

> **注意**：`xhigh` 可以在 Fable 模型、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8 和 Opus 4.7 上使用；`max` 则适用于 Fable 模型、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8/4.7/4.6 以及 Sonnet 4.6（仅限会话使用）。Haiku 4.5 不支持推理强度设置。

> **注意**：v2.1.117 修复了 `/context` 误按 200K 窗口计算 Opus 4.7 会话用量的问题。要用足 Opus 4.7 原生的 1M 上下文窗口，请升级至 v2.1.117 或更高版本。Opus 5 和 Opus 4.8 也具备原生 1M token 窗口。

> **注意**：在 v2.1.118 中，`/cost` 和 `/stats` 合并为 `/usage`。现在，`/usage` 成为标准命令，带有用于显示成本/统计等信息的标签页；`/cost` 和 `/stats` 则仍然作为快捷别名，可以打开相应的标签页。从 v2.1.149 开始，成本查看功能还能按类别来细分支出情况（包括技能、子代理、插件以及每个 MCP 服务器的成本）。

## 资源

- [Claude Code 文档](https://code.claude.com/docs/en/overview)
- [Claude Code 更新日志](https://code.claude.com/docs/en/changelog)
- [MCP GitHub 服务器](https://github.com/modelcontextprotocol/servers)
- [Anthropic Cookbook](https://github.com/anthropics/anthropic-cookbook)

---
**最后更新**：2026 年 11 月 12 日
**Claude Code 版本**：2.1.322
**参考来源**：
- https://code.claude.com/docs/en/plugins/manifest-reference
- https://code.claude.com/docs/en/plugins/create
- https://code.claude.com/docs/en/plugins/install
- https://code.claude.com/docs/en/settings-reference
- https://code.claude.com/docs/en/interactive-mode
- https://code.claude.com/docs/en/checkpointing
- https://code.claude.com/docs/en/memory
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/tools-reference#task-tool-availability
- https://www.anthropic.com/news/claude-sonnet-5
- https://code.claude.com/docs/en/cli-reference
- https://code.claude.com/docs/en/model-config
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/permission-modes
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/remote-control
- https://code.claude.com/docs/en/hooks#userpromptexpansion
- https://code.claude.com/docs/en/headless#auto-approve-tools
- https://code.claude.com/docs/en/permission-modes#which-mode-a-non-interactive-run-starts-in
- https://code.claude.com/docs/en/routines
- https://code.claude.com/docs/en/scheduled-tasks
- https://code.claude.com/docs/en/changelog#2-1-307
- https://code.claude.com/docs/en/skills#work-on-claude-api-projects
- https://code.claude.com/docs/en/model-config#adjust-effort-level
- https://code.claude.com/docs/en/model-config#use-ultrathink-for-one-off-deep-reasoning
- https://code.claude.com/docs/en/changelog#2-1-319
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
