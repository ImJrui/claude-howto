<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

# 实用资源清单

## 官方文档

| 资源 | 描述 | 链接 |
|----------|-------------|------|
| Claude Code 文档 | 官方 Claude Code 文档 | [code.claude.com/docs/en/overview](https://code.claude.com/docs/en/overview) |
| Anthropic 文档 | 完整的 Anthropic 文档 | [docs.anthropic.com](https://docs.anthropic.com) |
| MCP 协议 | 模型上下文协议规范 | [modelcontextprotocol.io](https://modelcontextprotocol.io) |
| MCP 服务器 | 官方 MCP 服务器实现 | [github.com/modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) |
| Anthropic Cookbook | 代码示例和教程 | [github.com/anthropics/anthropic-cookbook](https://github.com/anthropics/anthropic-cookbook) |
| Claude Code 技能 | 社区技能库 | [github.com/anthropics/skills](https://github.com/anthropics/skills) |
| 代理团队 | 多代理协调与协作 | [code.claude.com/docs/en/agent-teams](https://code.claude.com/docs/en/agent-teams) |
| 定时任务 | 以会话为范围的重复任务，支持 /loop 和 cron 机制 | [code.claude.com/docs/en/scheduled-tasks](https://code.claude.com/docs/en/scheduled-tasks) |
| 集成 Chrome | 浏览器自动化 | [code.claude.com/docs/en/chrome](https://code.claude.com/docs/en/chrome) |
| 快捷键 | 键盘快捷键自定义 | [code.claude.com/docs/en/keybindings](https://code.claude.com/docs/en/keybindings) |
| 桌面应用 | 原生桌面应用 | [code.claude.com/docs/en/desktop](https://code.claude.com/docs/en/desktop) |
| 远程控制 | 远程会话控制 | [code.claude.com/docs/en/remote-control](https://code.claude.com/docs/en/remote-control) |
| 自动模式 | 自动权限管理 | [code.claude.com/docs/en/permissions](https://code.claude.com/docs/en/permissions) |
| 频道 | 多通道通信 | [code.claude.com/docs/en/channels](https://code.claude.com/docs/en/channels) |
| 语音听写 | Claude Code 的语音输入 | [code.claude.com/docs/en/voice-dictation](https://code.claude.com/docs/en/voice-dictation) |
| 代码审查 | 通过 Claude GitHub 应用（团队和企业版）管理拉取请求评审 | [code.claude.com/docs/en/code-review](https://code.claude.com/docs/en/code-review) |

## Anthropic Engineering Blog

| 条款 | 描述 | 链接 |
|---------|-------------|------|
| 使用 MCP 执行代码 | 如何通过代码执行解决 MCP 上下文冗余问题——实现 98.7% 的标记减少 | [anthropic.com/engineering/code-execution-with-mcp](https://www.anthropic.com/engineering/code-execution-with-mcp) |

---

## 在 30 分钟内掌握 Claude Code

_视频_: https://www.youtube.com/watch?v=6eBSHbLKuN0

_**所有小费**_
- **探索高级功能和快捷方式**
  - 在发布说明中定期检查 Claude 的新代码编辑和上下文功能。
  - 学习键盘快捷键，以便快速在聊天、文件和编辑器视图之间切换。

- **高效设置**
  - 创建具有清晰名称/描述的项目特定会话，以便轻松查找。
  - 将最常用的文件或文件夹固定下来，这样 Claude 就可以随时访问它们。
  - 设置 Claude 的集成功能（如 GitHub 等流行的 IDE），以简化编程流程。

- **有效代码库问答**
  - 向 Claude 询问关于建筑、设计模式以及特定模块的详细问题。
  - 在提问时使用文件和行号引用（例如：“`app/models/user.py` 中的逻辑实现了什么功能？”）。
  - 对于大型代码库，提供摘要或清单以帮助 Claude 集中注意力。
  - **提示词示例**：_你能解释一下 src/auth/AuthService.ts:45-120 中实现的认证流程吗？它又是如何与 src/middleware/auth.ts 中的中间件相连接的？_

- **代码编辑与重构**
  - 使用代码块中的内联注释或请求来获得有针对性的修改（“为清晰起见，重构此函数”）。
  - 要求进行前后对比的并排比较。
  - 让 Claude 在重大修改后生成测试或文档，以进行质量保障。
  - **提示词示例**：_将 api/users.js 中的 getUserData 函数重构为使用 async/await 而不是 promises。请展示重构前后的对比结果，并为重构后的版本编写单元测试。_

- **上下文管理**
  - 将粘贴的代码/上下文限制为与当前任务相关的内容。
  - 使用结构化的提示（“这是文件 A，这是函数 B，我的问题是 X”）可以获得最佳效果。
  - 在提示窗口中移除或折叠大文件，以避免超出上下文限制。
  - **提示词示例**：_这是来自 models/User.js 的用户模型，以及来自 utils/validation.js 的 validateUser 函数。我的问题是：如何在保持向后兼容性的同时添加电子邮件验证功能？_

- **整合团队工具**
  - 将 Claude 会话与团队的仓库和文档连接起来。
  - 使用内置模板，或针对常见的工程任务创建自定义模板。
  - 通过分享会话记录和提示与队友合作。

- **提升性能**
  - 给 Claude 明确的、有目标的指令（例如：“用五个要点概括这门课的内容”）。
  - 删除上下文窗口中的不必要的注释和模板文字。
  - 如果 Claude 的输出偏离了方向，就重置上下文或重新表述问题，以更好地匹配目标。
  - **提示词示例**：_用五点要点概括 src/db/Manager.ts 中的 DatabaseManager 类，重点说明其主要职责和关键方法。_

- **实际应用案例**
  - 调试：粘贴错误信息和堆栈跟踪信息，然后询问可能的原因及解决方案。
  - 测试生成：请求基于属性、单元或集成测试的复杂逻辑测试。
  - 代码审查：让 Claude 识别有风险的变化、边缘情况或代码不良之处。
  - **提示词示例**：
    - _我遇到了这个错误：‘TypeError：在 components/UserList.jsx 的第 42 行，无法读取未定义对象的‘map’属性。’这是堆栈跟踪信息以及相关代码。是什么导致了这个问题？我该如何解决它？_
    - _为 PaymentProcessor 类生成全面的单元测试，包括交易失败、超时以及无效输入等边界情况。_
    - _仔细查看这个提交请求的差异内容，找出潜在的安全问题、性能瓶颈以及代码不良之处。_

- **工作流自动化**
  - 使用 Claude 提示来完成重复性任务（如格式调整、清理以及重复性的重命名）。
  - 使用 Claude 根据代码差异来撰写 PR 描述、发布说明或文档。
  - **提示词示例**：_根据 git diff 的结果，编写一份详细的 Pull Request 描述，内容包括变更总结、修改文件列表、测试步骤以及可能的影响。同时生成 2.3.0 版本的发布说明。_

**提示**：为了获得最佳效果，可以结合多种方法：首先把重要的文件固定起来，并明确自己的目标；然后使用有针对性的提示以及 Claude 的重构工具来逐步优化代码库和自动化功能。


**使用 Claude Code 的推荐工作流程**

### 使用 Claude Code 推荐的工作流程

#### 对于一个新的仓库

1. **初始化 Repo 与 Claude 的集成**
   - 以必要的结构设置你的新仓库：README、LICENSE、.gitignore 以及根目录配置。
   - 创建一个 `CLAUDE.md` 文件，描述架构、高层目标以及编码指南。
   - 安装 Claude Code，并将其与你的代码库连接，以便获得代码建议、测试框架以及工作流自动化功能。

2. **使用规划模式和规格参数**
   - 使用规划模式（`shift-tab` 或 `/plan`）在实施功能之前编写详细的规范。
   - 向 Claude 咨询建筑建议和初步项目布局。
   - 保持清晰、有目标的提示顺序——要求提供组件概述、主要模块及职责。

3. **迭代开发与审查**
   - 逐步实现核心功能，引导 Claude 进行代码生成、重构和文档编写。
   - 每次升级后请求单元测试和示例。
   - 在 CLAUDE.md 中维护一个正在进行的任务列表。

4. **自动化 CI/CD 和部署**
   - 使用 Claude 来构建 GitHub 操作、npm/yarn 脚本或部署流程。
   - 通过更新 CLAUDE.md 并调用相应的命令/脚本，可以轻松适配管道。

```mermaid
graph TD
    A["Start New Repository<br/>新建仓库"] --> B["Initialize Repository Structure<br/>初始化仓库结构"]
    B --> C["Create README, LICENSE, .gitignore<br/>创建 README、LICENSE 和 .gitignore"]
    C --> D["Create CLAUDE.md<br/>创建 CLAUDE.md"]
    D --> E["Document Architecture & Guidelines<br/>记录架构和规范"]
    E --> F["Install & Link Claude Code<br/>安装并关联 Claude Code"]

    F --> G["Enter Plan Mode<br/>进入 Plan Mode"]
    G --> H["Draft Feature Specification<br/>起草功能规格"]
    H --> I["Get Architecture Suggestions<br/>获取架构建议"]
    I --> J["Define Components & Modules<br/>定义组件和模块"]

    J --> K["Implement Feature Chunk<br/>实现部分功能"]
    K --> L["Generate Code with Claude<br/>用 Claude 生成代码"]
    L --> M["Request Unit Tests<br/>请求编写单元测试"]
    M --> N["Review & Refactor<br/>审查并重构"]
    N --> O{"More Features?<br/>还有其他功能吗？"}
    O -->|"Yes · 是"| K
    O -->|"No · 否"| P["Update Task List in CLAUDE.md<br/>更新 CLAUDE.md 中的任务列表"]

    P --> Q["Setup CI/CD Pipeline<br/>配置 CI/CD 流水线"]
    Q --> R["Scaffold GitHub Actions<br/>生成 GitHub Actions 框架"]
    R --> S["Create Deployment Scripts<br/>创建部署脚本"]
    S --> T["Test Automation<br/>测试自动化"]
    T --> U["Repository Ready<br/>仓库就绪"]

    style A fill:#e1f5fe,stroke:#333,color:#333
    style G fill:#fff9c4,stroke:#333,color:#333
    style K fill:#e8f5e9,stroke:#333,color:#333
    style Q fill:#f3e5f5,stroke:#333,color:#333
    style U fill:#e8f5e9,stroke:#333,color:#333
```

#### 对于现有仓库

1. **仓库与上下文设置**
   - 将 `CLAUDE.md` 添加到文档仓库结构中、编码模式以及关键文件中。对于旧版仓库，则使用 `CLAUDE_LEGACY.md` 来包含框架信息、版本说明、使用指南、错误报告以及升级说明。
   - Claude 应该使用哪些主要文件作为上下文的标记或高亮。

2. **上下文代码问答**
   - 向 Claude 请求代码审查、漏洞说明、重构建议，或涉及特定文件/函数的迁移计划。
   - 给 Claude 明确的操作范围（例如“仅修改这些文件”或“不要添加新依赖项”）。

3. **分支、工作树和多会话管理**
   - 使用多个 Git 工作树来处理独立功能或错误修复，并为每个工作树启动独立的 Claude 会话。
   - 按分支或功能对终端标签页/窗口进行整理，以实现并行工作。

4. **团队工具与自动化**
   - 通过 `.claude/commands/` 同步自定义命令，以实现跨团队一致性。
   - 通过 Claude 的斜杠命令或钩子，实现重复性任务、PR 创建和代码格式化的自动化。
   - 与团队成员分享会话记录和上下文，以便共同排查问题并进行讨论。

```mermaid
graph TD
    A["Start with Existing Repository<br/>从现有仓库开始"] --> B{"Legacy Codebase?<br/>是旧代码库吗？"}
    B -->|"Yes · 是"| C["Create CLAUDE_LEGACY.md<br/>创建 CLAUDE_LEGACY.md"]
    B -->|"No · 否"| D["Create/Update CLAUDE.md<br/>创建或更新 CLAUDE.md"]
    C --> E["Document Frameworks & Version Maps<br/>记录框架及版本对应关系"]
    D --> F["Document Structure & Patterns<br/>记录结构与设计模式"]
    E --> G["Pin Key Files for Context<br/>固定关键文件以提供上下文"]
    F --> G

    G --> H["Identify Task Type<br/>确定任务类型"]
    H --> I{"Task Category<br/>任务类别"}
    I -->|"Bug Fix · 修复缺陷"| J["Ask Claude for Bug Analysis<br/>请 Claude 分析缺陷"]
    I -->|"Code Review · 代码审查"| K["Request Code Review<br/>请求代码审查"]
    I -->|"Refactor · 重构"| L["Plan Refactoring Strategy<br/>规划重构策略"]
    I -->|"Migration · 迁移"| M["Create Migration Plan<br/>创建迁移计划"]

    J --> N["Set Explicit Boundaries<br/>明确任务边界"]
    K --> N
    L --> N
    M --> N

    N --> O{"Multiple Features?<br/>涉及多项功能吗？"}
    O -->|"Yes · 是"| P["Create Git Worktrees<br/>创建 Git 工作树"]
    O -->|"No · 否"| Q["Work on Main Branch<br/>在主分支上工作"]
    P --> R["Launch Separate Claude Sessions<br/>启动独立的 Claude 会话"]
    R --> S["Organize Terminal Tabs<br/>整理终端标签页"]
    Q --> S

    S --> T["Setup Team Automation<br/>设置团队自动化"]
    T --> U["Sync .claude/commands/<br/>同步 .claude/commands/"]
    U --> V["Configure Slash Commands<br/>配置斜杠命令"]
    V --> W["Setup Hooks for Automation<br/>配置钩子实现自动化"]
    W --> X["Share Session Context with Team<br/>与团队共享会话上下文"]

    X --> Y{"More Tasks?<br/>还有其他任务吗？"}
    Y -->|"Yes · 是"| H
    Y -->|"No · 否"| Z["Workflow Complete<br/>工作流完成"]

    style A fill:#e1f5fe,stroke:#333,color:#333
    style C fill:#fce4ec,stroke:#333,color:#333
    style D fill:#fff9c4,stroke:#333,color:#333
    style P fill:#e8f5e9,stroke:#333,color:#333
    style T fill:#f3e5f5,stroke:#333,color:#333
    style Z fill:#e8f5e9,stroke:#333,color:#333
```

**提示**：
- 以规范与规划模式提示开始每个新功能或修复工作。
- 对于遗留系统和复杂的仓库，将详细指导存储在 CLAUDE.md/CLAUDE_LEGACY.md 中。
- 给出清晰、明确的指示，将复杂工作分解为多个阶段计划。
- 定期清理会话，修剪上下文，移除已完成的工作树，避免杂乱无章。

这些步骤涵盖了在新的和现有的代码库中实现 Claude Code 顺畅工作流程的核心建议。

---

## 新功能与特性

### 关键特性资源

| 功能 | 描述 | 了解更多 |
|---------|-------------|------------|
| **自动记忆** | Claude 能够自动学习并记住你在不同会话中的偏好设置 | [记忆指南](02-memory/) |
| **远程控制** | 通过手机、浏览器或 Claude 应用程序继续进行本地 Claude Code 会话 | [高级功能](09-advanced-features/) |
| **网页会话** | 通过基于浏览器的界面访问 Claude Code，以实现远程开发 | [CLI 参考手册](10-cli/) |
| **桌面应用** | 针对 Claude Code 的本地桌面应用，具有更先进的界面设计 | [Claude Code 文档](https://code.claude.com/docs/en/desktop) |
| **扩展思考** | 通过 `Alt+T`/`Option+T` 进行深度推理切换；Opus 4.7+、Sonnet 5+、Haiku 5.5 和 Fable 始终采用自适应推理方式，因此无需使用固定的 `MAX_THINKING_TOKENS` 预算（通过 `/effort` 控制深度） | [高级功能](09-advanced-features/) |
| **权限模式** | 精细控制：手动（配置值 `default`）、acceptEdits、计划、自动、dontAsk、bypassPermissions | [高级功能](09-advanced-features/) |
| **7 层记忆** | 管理策略、项目、项目规则、用户、用户规则、本地、自动记忆 | [记忆指南](02-memory/) |
| **钩子事件** | 35 个事件：PreToolUse、PostToolUse、PostToolUseFailure、Stop、StopFailure、SubagentStart、SubagentStop、Notification、Elicitation 等 | [钩子指南](06-hooks/) |
| **代理团队** | 协调多个代理共同处理复杂任务 | [子代理指南](04-subagents/) |
| **定时任务** | 使用 `/loop` 和 cron 工具设置会话级别的重复任务 | [高级功能](09-advanced-features/) |
| **集成 Chrome** | 通过 Chrome 扩展中的 Claude，在你的 Chrome 浏览器中进行浏览器自动化操作 | [高级功能](09-advanced-features/) |
| **键盘定制** | 自定义按键组合，包括和弦序列 | [高级功能](09-advanced-features/) |
| **监控工具** | 查看后台命令的 stdout 流，并根据事件进行响应，而非进行轮询（v2.1.98+ 版本） | [高级功能](09-advanced-features/) |
| **/goal 模式** | 注册会话级完成条件；Claude 会持续工作直到该条件满足为止（v2.1.139+） | [斜杠命令](01-slash-commands/) |
| **claude 代理（Agent View）** | 从终端列出、检查并恢复后台信息；`--json` 用于机器可读取输出（v2.1.139+ 版本，`--json` 增加了 v2.1.145） | [code.claude.com/docs/en/agent-view](https://code.claude.com/docs/en/agent-view) |
| **/run, /verify, /run-skill-generator** | 随附技能以启动项目，确认修复有效，并生成每个项目的运行/验证技能 | [技能指南](03-skills/) |

---
**最后更新**：2026 年 10 月 26 日
**Claude Code 版本**：2.1.310
**参考来源**：
- https://code.claude.com/docs/en/overview
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/agent-view
- https://code.claude.com/docs/en/permission-modes
- https://github.com/anthropics/claude-code/releases/tag/v2.1.144
- https://github.com/anthropics/claude-code/releases/tag/v2.1.145
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/chrome
- https://code.claude.com/docs/en/remote-control
- https://code.claude.com/docs/en/code-review
- https://code.claude.com/docs/en/scheduled-tasks
- https://code.claude.com/docs/en/permission-modes#available-modes
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
