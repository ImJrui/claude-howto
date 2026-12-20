<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# 高级功能

本章全面介绍 Claude Code 的高级功能，包括规划模式、扩展思考、自动模式、后台任务、权限模式、打印模式（非交互式）、会话管理、交互功能、频道、语音听写、远程控制、网页会话、桌面应用、任务列表、提示词建议、Git 工作树、沙箱隔离、托管设置和其他配置。

## 目录

1. [概述](#概述)
2. [规划模式](#规划模式)
3. [扩展思考](#扩展思考)
4. [自动模式](#自动模式)
5. [后台任务](#后台任务)
6. [Monitor 工具（事件驱动的数据流）](#monitor-工具事件驱动的数据流)
7. [动态工作流](#动态工作流)
8. [定时任务](#定时任务)
9. [权限模式](#权限模式)
10. [无头模式](#无头模式)
11. [会话管理](#会话管理)
12. [跨会话消息](#跨会话消息)
13. [交互功能](#交互功能)
14. [输出样式](#输出样式)
15. [状态栏](#状态栏)
16. [TUI 模式（全屏）](#tui-模式全屏)
17. [语音听写](#语音听写)
18. [频道](#频道)
19. [集成 Chrome](#集成-chrome)
20. [远程控制](#远程控制)
21. [网页会话](#网页会话)
22. [桌面应用](#桌面应用)
23. [任务列表](#任务列表)
24. [提示词建议](#提示词建议)
25. [Git 工作树](#git-工作树)
26. [沙箱隔离](#沙箱隔离)
27. [托管设置（企业版）](#托管设置企业版)
28. [配置与设置](#配置与设置)
29. [信任与权限的作用范围](#信任与权限的作用范围)
30. [代理团队](#代理团队)
31. [最佳实践](#最佳实践)
32. [更多资源](#更多资源)

---

## 概述

Claude Code 在核心功能的基础上，提供了规划、推理、自动化和控制机制。通过组合这些功能，你可以设计复杂的工作流，处理开发、代码审查、自动化和多会话管理任务。

**主要的高级功能包括：**
- **规划模式**：编写代码前，先制订详细的实施计划
- **扩展思考**：针对复杂问题进行深入推理
- **自动模式**：后台安全分类器在每次操作执行前进行审查
- **后台任务**：运行耗时操作，同时保持对话畅通
- **Code Mode**（实验性功能，默认关闭）：Claude 编写 JavaScript，在一个步骤中完成多次工具调用。在 shell 或用户设置中使用 `CLAUDE_CODE_EXPERIMENTAL_CODE_MODE=1` 开启，项目设置无法启用此功能。需要 v2.1.323+、交互式终端会话，以及 Claude 订阅或 Console 账户。自 v2.1.331 起也支持 Amazon Bedrock、Google Cloud 的 Agent Platform 或 Microsoft Foundry 等云服务（不支持网关或 Claude for Government）。可用模型包括 Opus 5.5、Sonnet 5.5、Haiku 5.5 和 Fable 5.2。如果已启用 OpenTelemetry 追踪，则需要 v2.1.333+。部分设置会阻止 Code Mode 启动，例如直连 Anthropic 时使用 API 密钥辅助程序，详见 [Code Mode](https://code.claude.com/docs/en/code-mode)。[Code Mode 文档](https://code.claude.com/docs/en/code-mode#code-mode-limitations) 将 Remote Control 列为不可用，并说明会话无法转入后台，`/fork` 也无法启动后台副本。v2.1.339 的更新日志则称 Code Mode 已新增对 Remote Control、`/background` 和 `/fork` 的支持。
- **权限模式**：控制 Claude 能做什么（`manual`——以前是 `default`、`acceptEdits`、`plan`、`auto`、`dontAsk`、`bypassPermissions`）
- **打印模式**：以非交互方式运行 Claude Code，用于自动化和 CI/CD（`claude -p`）
- **会话管理**：管理多个工作时段
- **交互功能**：键盘快捷键、多行输入和命令历史
- **语音听写**：按住快捷键即可说话，支持 20 种语言的语音转文字（STT）功能
- **频道**：MCP 服务器将消息推送到正在运行的会话中（研究预览版）
- **远程控制**：控制来自 Claude.ai 或 Claude 应用程序的 Claude Code
- **网页会话**：在 claude.ai/code 处通过浏览器运行 Claude Code
- **桌面应用**：用于视觉差异对比和多会话的独立应用
- **任务列表**：在上下文合并过程中持续的任务跟踪
- **提示词建议**：基于上下文的智能指令建议
- **Git 工作树**：隔离的工作树分支用于并行工作
- **沙箱隔离**：操作系统级文件系统和网络隔离
- **托管设置**：通过 PLIST、注册表或管理文件进行企业部署
- **配置**：使用 JSON 配置文件自定义行为

---

## 规划模式

规划模式让 Claude 能够在实施之前思考复杂的任务，从而制定出详细的计划，供你审核并批准。

### 什么是规划模式？

规划模式是一种两阶段方法：
1. **规划阶段**：Claude 分析了任务，并制定了详细的实施计划
2. **实施阶段**：获得批准后，克洛德执行计划

### 何时使用规划模式

✅ 使用规划模式：
- 复杂的多文件重构
- 新功能实现
- 建筑变化
- 数据库迁移
- 主要 API 重新设计

❌ 不要使用规划模式：
- 简单的漏洞修复
- 格式更改
- 单文件编辑
- 快速查询

### 启用规划模式

**斜杠命令**：
```bash
/plan Implement user authentication system
```

**CLI 标志**：
```bash
claude --permission-mode plan
```

**设为默认**：
```json
{
  "permissions": {
    "defaultMode": "plan"
  }
}
```

**键盘快捷键**：
- `Shift + Tab` - 切换权限模式（包括计划）
- `Alt + M` - 切换权限模式（仅限 Windows 系统，当运行时未启用 VT 输入模式时）

### 规划模式的优势

- **结构化实施方法**：实施步骤的详细分解
- **审议与批准**：在执行前批准或调整计划
- **风险识别**：在实施之前识别潜在问题
- **清晰阶段**：有序的实施阶段与里程碑

### 示例：功能实现

```
User: /plan Add a real-time notification system

Claude: I'll create a plan for implementing real-time notifications.

## Implementation Plan

### Phase 1: Infrastructure Setup
1. Install WebSocket libraries (socket.io)
2. Set up WebSocket server
3. Configure connection management

### Phase 2: Backend Implementation
4. Create notification service
5. Implement notification queue
6. Add database schema for notifications
7. Create API endpoints

### Phase 3: Frontend Integration
8. Set up WebSocket client
9. Create notification UI components
10. Implement notification state management
11. Add notification permissions

### Phase 4: Testing & Deployment
12. Write unit tests
13. Write integration tests
14. Update documentation
15. Deploy to staging

Estimated time: 3-4 hours
Files to modify: 12
New files to create: 8

Ready to proceed? (yes/no/modify plan)

User: yes

Claude: [Begins implementation following the plan]
```

### 计划修改

```
User: Modify the plan - skip the queue for now, we'll add it later

Claude: Updated plan:
[Shows modified plan with queue removed]

User: Looks good, proceed

Claude: [Implements modified plan]
```

### 规划模式配置

规划模式通过 CLI 标志或斜杠命令被激活：

```bash
# Activate plan mode via CLI — 从 CLI 启用规划模式
claude --permission-mode plan

# Or use the /plan slash command inside the REPL — 也可以在交互界面使用 /plan
/plan Implement user authentication system
```

**用于规划的模型别名**：将 `opusplan` 作为模型别名，使用 Opus 进行规划，使用 Sonnet 进行执行：

```bash
claude --model opusplan "design and implement the new API"
```

**外部编辑计划**：按 `Ctrl+G` 键，在外部编辑器中打开当前计划，以便进行详细的修改。

> **v2.1.111 更新版**：现在，计划文件以生成它们的提示词命名，比如 `fix-auth-race-snug-otter.md`，而不是纯随机的单词，这样更容易浏览和复用。

> **v2.1.136 更新——规划模式写入块为无条件写入**：现在，规划模式会阻止所有文件写入操作，即使 `permissions.allow` 中存在符合要求的 `Edit(...)` 规则也是如此。之前，允许的 `Edit(...)` 规则可以使得写入操作在规划模式下顺利进行；现在这种通道已经关闭了。如果某个工作流程依赖于旧的行为模式，那么在编辑之前就应退出规划模式（`Shift+Tab`）。

---

## 扩展思考

扩展思考让 Claude 能够在提出解决方案之前，花更多时间思考复杂的问题。

### 什么是扩展思考？

发散性思维是一种有意识的、逐步的推理过程，Claude：
- 分解复杂问题
- 考虑多种方法
- 评估权衡
- 通过边缘案例来探讨原因

### 启用扩展思考

**键盘快捷键**：
- `Option + T`（macOS）/`Alt + T`（Windows/Linux）——用于切换扩展思考功能。在 Opus 5.5 系统中（自 v2.1.280 起成为默认模型），Sonnet 5.5、Haiku 5.5 以及 Fable 模型中，思维功能无法被关闭——`alwaysThinkingEnabled` 和 `MAX_THINKING_TOKENS=0` 开关则对此无效。

**自动激活**：
- 所有模型默认都支持此功能（Opus 5.5、Sonnet 5.5、Haiku 5.5、Fable 模型、Opus 5、Sonnet 5、Opus 4.8、Opus 4.7、Sonnet 4.6、Haiku 4.5）
- Opus 5 / Opus 4.8 支持自适应推理，推理强度分为 `low`（○）、`medium`（◐）、`high`（●）、`xhigh` 和 `max`。Fable 5.2、Opus 5.5（自 v2.1.280 起为默认模型）、Sonnet 5.5 和 Haiku 5.5 默认使用 `medium`。Fable 5.1、Fable 5、Opus 5（v2.1.219）、Sonnet 5、Opus 4.8（v2.1.154）、Opus 4.6 和 Sonnet 4.6 默认使用 `high`。Opus 4.7 默认使用 `xhigh`。Fable 系列、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8 和 Opus 4.7 支持 `xhigh`（在 Opus 4.6 / Sonnet 4.6 上会回退到 `high`）。`max` 适用于 Fable 系列、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8/4.7/4.6 和 Sonnet 4.6（仅对当前会话生效）。Haiku 4.5 不支持设置推理强度。Opus 5、Opus 4.8 和 Opus 4.7 的原生上下文窗口为 1M token。v2.1.117 修复了 1M 上下文的计量问题，此前 `/context` 误按 200K 窗口计算 Opus 4.7 的使用量，导致过早触发自动压缩。自 v2.1.129 起，`/context` 的图表仅在界面中显示，ASCII 图不再进入对话上下文，每次调用约节省 1.6k token，可以随时使用 `/context`。
- Opus 4.6 / Sonnet 4.6 中的 Pro/Max 订阅用户：在 v2.1.117 中，默认推理强度值从 `medium` 提升到了 `high`。
- 其他模型：固定预算最高为 31,999 标记

**配置方法**：
- 切换：`Alt+T` / `Option+T`，或通过 `/config`
- 查看推理：`Ctrl+O`（详细模式）
- 设置推理强度：`/effort` 命令或 `--effort` 标志

**自定义预算**：
```bash
export MAX_THINKING_TOKENS=1024
```

**推理强度**（基于 Fable 模型，包括 Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8、Opus 4.7、Opus 4.6 以及 Sonnet 4.6——不包括 Haiku 4.5）：
```bash
export CLAUDE_CODE_EFFORT_LEVEL=high   # low (○), medium (◐), high (●), xhigh (Fable models, Opus 5.5, Sonnet 5.5, Haiku 5.5, Opus 5, Sonnet 5, Opus 4.8/4.7), or max — default is high on Opus 5 and Opus 4.8 — 按所列级别选择推理强度，xhigh 限指定模型，Opus 5 与 Opus 4.8 默认使用 high
```

**CLI 标志**：
```bash
claude --effort high "complex architectural review"
```

**斜杠命令**：
```
/effort high
```

> **注意：** 提示中的关键词“ultrathink”会激活深度推理模式。从 v2.1.311 起，在交互式终端键入该词时，如果通过 Anthropic API 使用 Opus 5.5、Sonnet 5.5、Haiku 5.5、Fable 5.2（v2.1.321+）或 Fable 5.1，本轮也会采用 `xhigh` 推理强度（生效时该词呈彩虹色。在 Claude 工作时键入，可提高本轮剩余部分的推理强度。VS Code 自 v2.1.316 起支持）。在 Bedrock 上或使用其他模型时，请直接设置推理强度。`CLAUDE_CODE_DISABLE_ULTRATHINK=1` (v2.1.316)会禁用该关键词。`low`、`medium`、`high` 和 `max` 这些参数则适用于 Fable 模型、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8、Opus 4.7、Opus 4.6 以及 Sonnet 4.6 模型（Haiku 4.5 则没有这些参数）。`xhigh` 则适用于 Fable 模型、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8 和 Opus 4.7 模型。在 Fable 5.2、Opus 5.5、Sonnet 5.5 和 Haiku 5.5 中，默认推理强度值为 `medium`；在 Fable 5.1、Fable 5、Opus 5、Sonnet 5、Opus 4.8（以及 Opus 4.6/Sonnet 4.6）中，默认推理强度值为 `high`；而在 Opus 4.7 中，默认推理强度值为 `xhigh`。与 Opus 4.8 和 Opus 4.7 不同，它们将默认推理强度值固定在第一次运行时，而 Opus 5 则没有这种限制——之前设定的推理强度会继续保留下来。`/effort` 滑块还带有**Ultracode**切换功能（Tab 或 `/effort ultracode [on|off]`），这并非模型的推理强度设置——它只是让 Claude 根据会话所处的实际推理强度来管理动态工作流。从 v2.1.284 开始，系统不再强制使用 `xhigh` 级别，当改变推理强度时则保持当前级别不变；而 `--effort ultracode` 以及 Agent SDK 的 `effortLevel: "ultracode"` 则仍然会设置为 `xhigh`。

### Opus 5 上的安全分类器回退机制

与处理过载和不可用情况的 [`fallbackModel` 设置](#备用模型fallbackmodel) 不同，当安全分类器标记出某个请求时，Claude Code 会采用**基于类别的回退机制**。使用此功能需要 Claude Code 版本为 v2.1.219 或更高版本。

- **Opus 5**：带有网络安全问题的请求会在 Opus 4.8 中重新处理。而带有生物学问题的请求则会被拒绝，因为 Opus 5 使用自己的生物学分类器，没有备用模型。这些被拒绝的情况出现在第一个带有问题的请求中。
- 在攻击性安全或生物学领域的工作负载——如渗透测试、Capture the Flag（CTF）练习以及与生物学相关的代码库——常常会在第一次请求时触发回退机制。

为什么这很重要：如果你在 Opus 5 上运行 [安全审查子代理](../04-subagents/README.md) 或 CTF/渗透测试任务，那么在 Opus 4.8 上就会出现无提示的重复运行现象（因为两种系统的推理强度上限和上下文窗口不同），而对于与生物学相关的任务则会被直接拒绝。如果这种行为造成困扰，那就选择不同的模型来应对。

**控制开关** — `switchModelsOnFlag` 设置值（v2.1.170+ 版本，默认为 `true`）决定了是否以静默方式执行回退操作。将其设置为 `false` 后，Claude Code 会暂停运行，此时你可以选择是切换模型，还是直接编辑提示词。这种暂停仅适用于主对话：子代理不会暂停，因此使用**每次询问**（`false`）时，被标记的子代理请求会失败，而不是切换模型（v2.1.318；早期版本则会在备用模型上重新运行）。在 `/config` 中，这一情况被标记为**当消息被标记时切换模型**。

```json
{
  "switchModelsOnFlag": false
}
```

### 扩展思考的益处

- **深入推理**：花更多时间思考复杂问题
- **更合理的建筑决策**：进行有依据的选择，进行全面评估
- **对边缘情况的考虑**：思考潜在的问题和情况
- **全面分析**：解决复杂问题的结构化方法

### 示例：架构决策

```
User: ultrathink Should we use microservices or a monolith for our e-commerce platform?

Claude: Let me think through this architectural decision carefully...

<extended_thinking>
## Context Analysis
- Team size: 5 developers
- Expected traffic: 10k daily users initially
- Need to scale to 100k+ users
- Limited DevOps resources
- 6-month timeline to MVP

## Approach 1: Microservices
Pros:
+ Independent scaling
+ Technology flexibility
+ Team independence
+ Fault isolation

Cons:
- Operational complexity
- Network overhead
- Distributed tracing needed
- Requires DevOps expertise
- Slower initial development

## Approach 2: Monolith
Pros:
+ Simpler deployment
+ Faster initial development
+ Easier debugging
+ Lower operational overhead
+ Single codebase

Cons:
- Scaling challenges later
- All-or-nothing deployments
- Technology lock-in
- Potential for tight coupling

## Decision Factors — 决策因素
1. Team size (5 devs) → Favors monolith — 团队有 5 名开发者 → 更适合单体架构
2. DevOps resources (limited) → Favors monolith — DevOps 资源有限 → 更适合单体架构
3. Timeline (6 months) → Favors monolith — 工期为 6 个月 → 更适合单体架构
4. Future scale (100k users) → Achievable with monolith + caching — 未来规模为 10 万用户 → 单体架构加缓存即可支撑
5. Complexity budget → Limited — 可承受的复杂度有限

## Recommendation
Start with a **modular monolith**:
- Single deployment unit
- Clear module boundaries
- Clean interfaces between modules
- Prepare for future extraction to microservices if needed

This gives you:
✓ Fast initial development
✓ Low operational complexity
✓ Option to extract services later
✓ Clear architecture

Migration path: When you reach 50k+ users or specific modules need independent scaling, extract those modules into microservices.
</extended_thinking>

**Recommendation**: Implement a modular monolith with clean module boundaries.

This approach balances your current constraints (team size, timeline, DevOps resources) with future scalability needs. You can migrate specific modules to microservices later when there's a clear business need.
```

### 扩展思考配置

扩展思考可以通过环境变量、键盘快捷键和 CLI 标志来控制：

```bash
# Set thinking token budget — 设置思考过程的 token 预算
export MAX_THINKING_TOKENS=16000

# Set effort level (Fable models, Opus 5.5, Sonnet 5.5, Haiku 5.5, Opus 5, Sonnet 5, Opus 4.8, Opus 4.7, Opus 4.6, Sonnet 4.6): low (○), medium (◐), high (●), xhigh (Fable models, Opus 5.5, Sonnet 5.5, Haiku 5.5, Opus 5, Sonnet 5, Opus 4.8/4.7), or max — default is high on Opus 5 and Opus 4.8 — 为支持的模型设置推理强度。xhigh 仅适用于括号内的型号，Opus 5 和 Opus 4.8 默认为 high
export CLAUDE_CODE_EFFORT_LEVEL=high
```

在使用 `Alt+T`/`Option+T` 进行操作的过程中进行切换，通过 `/effort` 设置力度，或通过 `/config` 进行配置。

> **精益系统提示（v2.1.154）：** 现在，精简系统提示成为所有模型的**默认设置**，除了 Haiku 4.5、Sonnet 5、Opus 4.7 以及那些系列中更早的模型（Haiku 5.5 和 Sonnet 5.5 也采用该设置）。这减少了 Opus 5 和 Opus 4.8 中的基础标记开销。

---

## 自动模式

自动模式是一种权限模式，它使用后台安全分类器在操作执行前对每一项操作进行审核。这样能够让 Claude 自主运行，同时阻止危险操作的发生。该功能适用于所有套餐，但需要使用符合要求的模型——Claude Opus 4.6 或更高版本、Sonnet 4.6 或更高版本、Haiku 5.5，或者基于 Anthropic API 的 Claude 模型、AWS 上的 Claude Platform，以及 Google Cloud 上的 Claude 模型（由 Anthropic 管理）。此外，Sonnet 5 或更高版本、Opus 4.7 或更高版本、Haiku 5.5，或者基于 Bedrock、Vertex、Foundry 的 Fable 模型，以及已登录的 Claude 应用网关会话也可以使用该功能。相关说明请参考文档中的更新日志 v2.1.328，其中也包含了 Opus 4.6 和 Sonnet 4.6 的版本信息，详见 [要求](#要求)）。在 `ANTHROPIC_BASE_URL` 节点的网关后面，除了 `claude-haiku-5-5` 之外，其他模型的自动模式都会拒绝使用包含“haiku”的网关名称，因为该模型使用的是 Haiku 4.5（v2.1.323）版本。在 Team 和 Enterprise 中，这一设置是默认开启的——管理员可以在管理设置中关闭该设置，以让整个组织都遵循这一规则。

### 要求

自动模式仅在你的账户满足所有这些要求时可用：

- **Plan**：所有计划。
- **组织**：在团队和企业模式下，自动模式默认处于开启状态。管理员可以通过在管理设置中将 `permissions.disableAutoMode` 设置为 `"disable"` 来关闭该模式，以适用于整个组织。
- **模型**：关于 Anthropic API、AWS 上的 Claude 平台以及 Google Cloud 上的 Claude 模型（由 Anthropic 管理）——需要 Claude Opus 4.6 或更高版本、Sonnet 4.6 或更高版本、Haiku 5.5，或者 Fable 模型。在 Amazon Bedrock、Google Cloud 的 Agent Platform（Vertex AI）、Microsoft Foundry 和已登录的 Claude 应用网关会话中，按 [权限模式文档](https://code.claude.com/docs/en/permission-modes#auto-mode-on-bedrock-agent-platform-or-foundry) 的说明，仅支持 Claude Sonnet 5 及以上版本、Opus 4.7 及以上版本、Haiku 5.5（v2.1.293+）和 Fable 系列。v2.1.328 更新日志指出，Amazon Bedrock、Google Cloud 的 Agent Platform、Microsoft Foundry 和 Claude 应用网关也新增了对 Claude Opus 4.6 和 Sonnet 4.6 自动模式的支持。那些较旧的模型——Sonnet 4.5、Opus 4.5、Haiku 4.5 以及 claude-3 模型——在任何服务商上都无法使用。
- **提供方**：默认情况下，这些资源可在 Anthropic API、AWS 上的 Claude 平台、Google Cloud 上的 Claude 模型（由 Anthropic 管理）、Amazon Bedrock、Google Cloud 的代理平台（Vertex AI）、Microsoft Foundry 以及已登录的 Claude 应用网关会话中获取。在 v2.1.158 到 v2.1.206 中，除了 AWS 上的 Anthropic API 和 Claude 平台外，所有设备都处于自动模式关闭状态，直到用户设置 `CLAUDE_CODE_ENABLE_AUTO_MODE=1` 为止；v2.1.207 则取消了这一要求。该变量仍然被接受以保持兼容性，但从 v2.1.207 开始，它便不再具有任何作用了。
- **分类器**：会增加额外的 token 成本，不过在企业计划和 Claude API 账户上，v2.1.278+ 版本会在服务器端免费执行该检查

> **内置检查结束功能（v2.1.339，更新日志）**：现在，那些直接连接到 Anthropic 或通过网关连接的会话，无法获得替代它的服务器端检查功能了。Claude Code 现在警告说，自动模式的内置安全检查功能即将终止；对于那些直接连接到 Anthropic 或通过网关连接的会话来说，它还会提示一旦该功能终止后，编辑工具中的“钩子”会发生变化。文档中仍说明，当服务器不审查会话时，Claude Code 可以回退到其自身的分类器请求。

### 启用自动模式

```bash
# Interactive sessions start in auto mode when no permission mode is configured (v2.1.284+) — 没有配置权限模式时，交互式会话以自动模式启动
# To pick it explicitly, for example when your settings default to another mode: — 如果设置中默认使用其他模式，可显式指定自动模式
claude --permission-mode auto

# Or cycle to it with Shift+Tab in the REPL — 也可在交互界面按 Shift+Tab 循环切换
```

> **v2.1.111 更新版**：自动模式不再需要 `--enable-auto-mode` 标志。最多订阅者可以在 Opus 4.7 版本中直接使用它。

> **v2.1.158 更新版**：在 Bedrock、Vertex 和 Foundry 平台上，Opus 4.7/4.8 版本中已支持自动模式，但需依赖 `CLAUDE_CODE_ENABLE_AUTO_MODE=1` 环境才能使用。
>
> **v2.1.207 更新版**：那种主动同意的要求已经被取消了。现在，在 Bedrock、Vertex AI、Microsoft Foundry 以及已登录的 Claude 应用网关会话中，Claude Sonnet 5、Opus 4.7、Opus 4.8 和 Fable 5（以及 v2.1.219 中的 Opus 5）默认都支持自动模式——无需任何标志或环境变量即可实现。管理员可以在管理设置中通过 `disableAutoMode` 来禁用它。`CLAUDE_CODE_ENABLE_AUTO_MODE` 仍然被接受以保持兼容性，但从 v2.1.207 开始则没有任何效果。

或者将其设定为默认权限模式：

```bash
claude --permission-mode auto
```

通过配置设置：
```json
{
  "permissions": {
    "defaultMode": "auto"
  }
}
```

### 分类器的工作原理

后台分类器按照以下决策顺序对每个动作进行评估：

1. **允许/拒绝规则**——首先检查明确的权限规则
2. **只读/编辑内容自动通过**——文件读取和编辑操作会自动被批准
3. **分类器**——后台分类器会审查该动作
4. **回退**——在连续 3 个或总共 20 个块后，回退到提示状态

> **自动模式下会暂时取消广泛的允许规则**：进入自动模式后，Claude Code 会取消那些允许任意代码执行的规则，例如 `Bash(*)` 这种通用规则、`Bash(python*)` 这种通配符式解释器、以通配符开头的 shell 规则、某些通配符路径如 `Bash($HOME/bin/*)`、包管理器的运行命令，以及 `Agent` 和 `Monitor` 所允许的规则。像 `Bash(npm test)` 这样的严格规则仍然有效；而那些被取消的规则则会在你退出自动模式后重新生效。更新日志中还列出了更多规则：v2.1.326 也忽略了某些通配符 shell 规则，比如那些不指向具体程序的规则；而 v2.1.327 则忽略了那些适用于所有包的规则，比如 `Bash(pnpm dlx *)`。此外，它还忽略了那些以路径或版本形式出现的规则（`/usr/bin/npm run:*`）。此时，安全检查机制会负责处理这些命令。

### 默认阻止的操作

自动模式默认会阻止以下操作：

| 阻塞操作 | 示例 |
|----------------|---------|
| 管道到shell安装 | `curl \| bash` |
| 向外部发送敏感数据 | API 密钥、网络上的凭据 |
| 生产部署 | 执行针对生产环境的命令 |
| 批量删除 | 大型目录中的 `rm -rf` |
| IAM 变更 | 权限与角色调整 |
| 强制推入主通道 | `git push --force origin main` |

> **更多决策被移交给分类器（v2.1.218）**：该分类器还会决定对文件系统根目录或主目录的删除操作，比如 `rm -rf /` 和 `rm -rf ~`，包括那些发生在命令或进程替换操作中的删除情况。在 v2.1.218 之前，使用的是简单的提示形式来请求批准；而在 v2.1.208 到 v2.1.217 期间，则使用替换形式来提示用户操作。后台检查-`&` 以及可疑的 Windows 路径检查同样不再弹出权限对话框了——由分类器来做出判断。从 v2.1.281 开始，这类关键路径的删除操作在自动模式下会再次被提示，终端中会显示 2 分钟的倒计时，其他地方则立即被拒绝；分类器仅通过 `CLAUDE_CODE_DISABLE_DANGEROUS_RM_TIMEOUT=1` 来做出这些判断。

### 默认允许的操作

| 允许的操作 | 示例 |
|----------------|---------|
| 本地文件操作 | Read、写作、编辑项目文件 |
| 声明依赖项被安装 | 清单中的 `npm install`、`pip install` |
| 只读 HTTP | `curl` 用于获取文档 |
| 推到当前分支 | `git push origin feature-branch` |

### 配置自动模式

**以 JSON 格式打印默认规则**：
```bash
claude auto-mode defaults
```

**恢复默认自动模式配置**（v2.1.212），带有确认提示（输入 `--yes` 可跳过）：
```bash
claude auto-mode reset
claude auto-mode reset --yes
```

对于企业部署，可通过 `autoMode.environment` 管理设置来配置可信基础设施。这样，管理员就能定义可信的 CI/CD 环境、部署目标以及基础设施模式。

**包含 `/auto-mode-setup` 的环境条目草案**：该引导工具会读取你的项目以及最近的会话记录，然后提出 `autoMode.environment`（有时还有规则）条目；如果你同意，它就会将这些条目写入 `~/.claude/settings.json` 中。Pro、Max、Ultra 和 Team 版本需要 v2.1.228+ 版本（原生 Windows 系统上需要 v2.1.233+ 版本）；Enterprise 和 Claude Console API 密钥则需要 v2.1.283+ 版本。从 v2.1.304 开始，该工具也可以在 Bedrock、Vertex、Foundry 平台上使用，且无需开启遥测功能。

#### 使用 `"$defaults"` 扩展默认设置（v2.1.118）

从 v2.1.118 开始，`autoMode.allow`、`autoMode.soft_deny` 和 `autoMode.environment` 可以接受 `"$defaults"`token，该 token 会将你的规则添加到内置列表中，而不是替换它们。在 v2.1.118 之前，任何用户定义的数组都会悄悄破坏内置数组的功能。没有 `"$defaults"` 的数组仍然会替换该部分的内置数组，不过从 v2.1.316 开始，没有 `allow` 的列表也能保持内置规则在定时任务提示中的效果。

#### 使用 `autoMode.hard_deny` 无条件阻止操作（v2.1.136）

`autoMode.hard_deny`（v2.1.136+）是一组分类规则数组，这些规则会阻止某种行为的执行，**而不考虑用户意图如何**。适用于那些绝对不能在自动模式下运行的行为——例如，在根路径上使用 `rm -rf`，或在受保护的分支中使用 `git push --force`。与 `soft_deny` 不同，这些禁止规则无法被分类器协商更改。

```json
{
  "autoMode": {
    "hard_deny": ["Bash(rm -rf /:*)", "Bash(git push --force*)"]
  }
}
```

**没有 `"$defaults"`（替代该部分的内置函数——这是 v2.1.118 之前的唯一行为）：**

```json
{
  "autoMode": {
    "allow": ["Bash(gh pr list:*)"]
  }
}
```

**之后（扩展内置函数——v2.1.118+）：**

```json
{
  "autoMode": {
    "allow": ["$defaults", "Bash(gh pr list:*)"],
    "soft_deny": ["$defaults", "Bash(kubectl delete:*)"],
    "environment": ["$defaults", "trusted-ci.internal"]
  }
}
```

使用 `"$defaults"` 来保持已发布的基准规则，同时再叠加组织或项目特定的附加内容。

#### 使用 `autoMode.classifyAllShell`（v2.1.193）对每个 shell 命令进行分类

`autoMode.classifyAllShell`（布尔值，v2.1.193+）允许所有 Bash/PowerShell 命令通过自动模式分类器进行处理。当你希望分类器能够检查会话中的每个 shell 命令时，就启用此选项。

```json
{
  "autoMode": {
    "classifyAllShell": true
  }
}
```

当自动模式阻止某个操作时，也会显示相同的拒绝原因——这一点在记录中、拒绝提示信息中，以及 `/permissions` 下的“最近被阻止”选项卡中都能看到（在 v2.1.314 之前称为“最近被拒绝”，在 v2.1.193+ 版本中则如此）。

#### 内置的意图识别保护机制（v2.1.183）

与用户配置的 `hard_deny` 不同，自动模式默认会阻止执行以下破坏性命令，除非你在本次会话中明确请求了这些命令：

- `git reset --hard`, `git checkout -- .`, `git clean -fd`, `git stash drop`
- `git commit --amend` （当该提交不是由该会话的代理完成的时）
- `terraform destroy`、`pulumi destroy`、`cdk destroy`（除非你特别要求列出所有变量）

这是一种由推断意图驱动的内置默认保护机制——你无需自行将这些功能添加到 `hard_deny` 中。

### 降级行为

当分类器不确定时，自动模式会回退到提示用户操作：
- 在**连续 3 个**分类器块之后
- 在一次会话中完成**20 个**分类器块后

这样就能确保，当分类器无法自信地批准某个操作时，用户仍然能够保持控制。

### 预先配置与自动模式等效的权限

如果你希望采用更简单的方案，无需使用后台分类器，可以将 `~/.claude/settings.json` 的初始状态设定为保守的安全许可规则。该脚本首先实施只读和本地检查规则，之后只有在你希望时，才允许进行编辑、测试、本地 git 操作、软件包安装以及 GitHub 写入操作。

**文件：** `09-advanced-features/setup-auto-mode-permissions.py`

```bash
# Preview what would be added (no changes written) — 仅预览将添加的内容，不写入更改
python3 09-advanced-features/setup-auto-mode-permissions.py --dry-run

# Apply the conservative baseline — 应用保守的基础权限
python3 09-advanced-features/setup-auto-mode-permissions.py

# Add more capability only when you need it — 按需增加权限
python3 09-advanced-features/setup-auto-mode-permissions.py --include-edits --include-tests
python3 09-advanced-features/setup-auto-mode-permissions.py --include-git-write --include-packages
```

脚本在这些类别中添加了规则：

| 类别 | 示例 |
|----------|---------|
| 核心只读工具 | `Read(*)`, `Grep(*)`, `Agent(*)`, `WebSearch(*)`, `WebFetch(*)` |
| 现场检查 | `Bash(git status:*)`, `Bash(git log:*)`, `Bash(git diff:*)`, `Bash(cat:*)` |
| 可选编辑 | `Edit(*)` |
| 可选测试/构建 | `Bash(pytest:*)`, `Bash(python3 -m pytest:*)`, `Bash(cargo test:*)` |
| 可选的 git 写入操作 | `Bash(git add:*)`, `Bash(git commit:*)`, `Bash(git checkout:*)`, `Bash(git switch:*)`, `Bash(git stash:*)`, `Bash(git tag:*)` |
| 包管理器 | `Bash(npm ci:*)`, `Bash(npm install:*)`, `Bash(pip install:*)`, `Bash(pip3 install:*)` |
| 构建与测试 | `Bash(make:*)`, `Bash(pytest:*)`, `Bash(go test:*)` |
| 普通壳 | `Bash(ls:*)`, `Bash(cat:*)`, `Bash(wc:*)` |
| GitHub CLI | `Bash(gh pr view:*)`, `Bash(gh pr create:*)`, `Bash(gh issue list:*)` |

危险操作（`rm -rf`、`sudo`、力推操作、`DROP TABLE`、`terraform destroy` 等）被特意排除。该脚本具有幂等性——运行两次并不会产生重复的规则。

---

## 后台任务

后台任务使得长时间运行的操作能够执行，而不会阻塞你的对话。

### 什么是后台任务？

后台任务以异步方式运行，而你可以继续工作：
- 长的测试套件
- 构建流程
- 数据库迁移
- 部署脚本
- 分析工具

**基本用法：**
```bash
User: Run tests in background

Claude: Started task bg-1234

/tasks    # View and manage background work (shells and subagents); stop a task from here — 查看和管理后台 Shell 与子代理，也可在此停止任务
Ctrl+B    # Move a running Bash command or agent to the background — 将正在运行的 Bash 命令或代理转入后台
```

### 启动后台任务

```
User: Run the full test suite in the background

Claude: Starting tests in background (task-id: bg-1234)
You can continue working while tests run.

[You can continue the conversation]

User: Meanwhile, let's refactor the auth module

Claude: [Works on auth module while tests run in background]

[Later, when tests complete]

Claude: 📢 Background task bg-1234 completed:
✅ 245 tests passed
❌ 3 tests failed
View results: /tasks
```

### 管理后台任务

运行 `/tasks`（别名 `/bashes`）以列出正在运行的 shell 和子代理；打开其中一个来查看其输出结果，或者停止其运行。从 v2.1.319 开始，“此会话中更早的”这一行会列出已完成的子代理，这些子代理可以在重启后重新打开并继续使用。从 v2.1.321 开始，对于长度超过 1,000 个字符的命令，后台命令通知和 `TaskStop` 结果中仅显示命令的起始和结束部分，从而节省上下文信息。没有 `/task` 子命令。

```text
User: /tasks

[Opens the background-work view: running shells and subagents,
 including subagents that have finished. Select one to see its
 output, or stop it from here.]
```

### 示例：并行开发

```
User: Run the build in the background

Claude: Starting build... (task-id: bg-5001)

User: Also run the linter in background

Claude: Starting linter... (task-id: bg-5002)

User: While those run, let's implement the new API endpoint

Claude: [Implements API endpoint while build and linter run]

[10 minutes later]

Claude: 📢 Build completed successfully (bg-5001)
📢 Linter found 12 issues (bg-5002)

User: Show me the linter issues

Claude: [Shows linter output from bg-5002]
```

### 配置

没有用于后台任务的 `settings.json` 块。该功能由环境变量控制：

```bash
# Turn off background Bash/subagent runs and Ctrl+B (MCP tasks and the Monitor tool still run in the background) — 关闭 Bash 和子代理的后台运行及 Ctrl+B，MCP 任务与 Monitor 工具仍在后台运行
export CLAUDE_CODE_DISABLE_BACKGROUND_TASKS=1
```

并发也不是一种后台任务设置——同时运行的代理数量由 `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`（默认 `20`）决定。

后台 Bash 和 PowerShell 命令仅在无人值守会话中有时间限制（v2.1.288）。在 `-p`、Agent SDK 会话、CI 或云会话中，通过 `run_in_background` 启动的命令会在达到 `timeout` 后停止，Claude 会收到通知。默认时限为 30 分钟（以 `-p` 运行且直接传入文本提示词、未使用 `--input-format stream-json` 时为 10 分钟），上限为 2 小时。在终端、桌面应用或 VS Code 会话中，后台命令没有时间限制（在 v2.1.285–v2.1.287 中，每个会话都有限制）。

---

## Monitor 工具（事件驱动的数据流）

> **v2.1.98 新功能**：Monitor 工具让 Claude 能够监控后台命令的 stdout 输出，并在出现相应事件时立即作出反应——从而替代了轮询循环和 `sleep` 机制，用于等待长时间运行的进程。

监控器会附加到任何向标准输出文件写入内容的 shell 命令。该命令中的每一行标准输出内容都会成为通知，从而唤醒会话。Claude 负责指定命令；工具框架则负责流式传输输出内容，并在事件发生时将其传递过来。关于如何启动底层进程，请参阅相关的 [后台任务](#后台任务) 部分。

监控器还可以打开 WebSocket，将每个传入的消息视为一个事件来处理。从 v2.1.319 开始，针对每个 Bash 命令（`Bash` 或 `Bash(*)`）的拒绝规则会阻止这些监控操作；在这种模式下，系统会不断询问用户——无论是监控器的允许规则、`bypassPermissions` 模式还是自动模式分类器，都无法批准该操作。如果代理后的手表在 `could not resolve <host>` 时失败，则使用 `CLAUDE_CODE_PROXY_RESOLVES_HOSTS=1` 重新启动。

> **截止日期（v2.1.271）**：现在，每个监视器都有一个截止时间——最多为 30 分钟，或者在单次提示 `-p` 运行中为 10 分钟。当截止时间到时，Claude 就会收到通知，从而可以重新启动监视器。已经无法再让一个不会超时的监视器继续运行了。

> **可用性（v2.1.310）**：在 Amazon Bedrock、AWS 上的 Claude 平台、Google Cloud 的代理平台或 Microsoft Foundry 上，或者当设置为 `DISABLE_TELEMETRY` 或 `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` 时，监控工具需要 Claude Code v2.1.310 或更高版本。在 Windows 系统上则需要 Git Bash。

> **钩子 (v2.1.314)**：现在，与 `Bash` 相匹配的钩子也适用于监控工具所执行的 Shell 命令——它们可以阻止或询问，但不能批准或修改这些命令。而像 `if` 这样的条件，比如 `Monitor(tail *)`，则能像 `Bash(tail *)` 那样与监控工具的命令相匹配，也能与 Bash 的命令相匹配。

### 为什么重要

使用 `/loop` 或 `sleep` 进行轮询时，无论是否发生任何变化，每周期都会消耗一次完整的 API 往返操作。在命令处于静默状态时，监控器会保持沉默，不会消耗任何“token”。当事件发生时，Claude 会立即做出反应——无需等待下一次轮询时间来发现事件。对于那些持续时间超过几分钟的情况，这种方式比轮询循环更经济且更高效。

### 两种常见模式

**流过滤器**会持续监控来自长期运行的源的输出。该命令会一直运行下去；每一行匹配的内容都被视为一个事件。

```bash
tail -f /var/log/app.log | grep --line-buffered "ERROR"
```

**轮询并过滤输出**的方式会定期检查数据源，只有检测到变化时才输出结果。适合 API、数据库及其他不原生支持流式传输的数据源。

```bash
last=$(date -u +%Y-%m-%dT%H:%M:%SZ)
while true; do
  gh api "repos/owner/repo/issues/123/comments?since=$last" || true
  last=$(date -u +%Y-%m-%dT%H:%M:%SZ)
  sleep 30
done
```

### 具体例子

“启动我的开发服务器，并监控其是否出现错误。”Claude 将服务器作为后台任务启动，同时设置了监控过滤器（`tail -F server.log | grep --line-buffered -E "ERROR|FATAL"`），之后会话就处于安静状态。一旦日志中出现错误信息，Claude 就会立刻响应——重新启动服务器、修复漏洞，或者将错误情况告知你，而无需你进行汇报。

> **警告**：通过管道把数据传给 `grep` 时，**务必**使用 `grep --line-buffered`。否则 grep 会以 4 KB 为单位缓冲标准输出，在低流量数据流上可能导致事件延迟几分钟。这是实践中 Monitor 最常见的故障原因。如果过滤器意外没有输出，请先检查 `--line-buffered` 选项。

---

## 动态工作流

> **v2.1.154 新功能**

动态工作流使得 Claude 能够确定性地管理数十到数百个后台 [子代理](../04-subagents/README.md) 任务——这些任务通过脚本来安排，而非由模型自行处理。当单个代理只能处理一个上下文窗口时，工作流则会将任务分配给多个代理，然后让它们的结果进行整合。

从 v2.1.219 开始，动态工作流默认采用**中等规模设置（代理数量少于 10 个）**；如果你使用的是 Pro 计划，则默认为**小规模设置**。直到 v2.1.271 才会支持其他规模选择——或者完全不受限制的模式。你可以通过 `/config` 中的“动态工作流规模”功能来选择不同的规模，或者直接在设置文件中设置 `workflowSizeGuideline` 键。运行中的工作流状态栏会显示当前使用的规模，而更改该规模则需要通过 `/config` 来操作。

### 何时使用它们

- **全面覆盖** — 同时对多个文件/维度进行审计或审查。
- **信心** — 生成独立的观点，然后在做出提交前通过对立方式验证结果。
- **超越一个上下文的尺度** — 大规模的迁移、广泛的探索，或是无法由单一上下文来承载的研究。

对于那种一次性任务，既然你已经能够理解，那么使用单一代理方式（或直接编辑）就是最合适的做法——当工作量变得可观时，工作流程才会有实际价值。

### 启动与查看

- **启动**：让 Claude 为当前任务创建工作流（例如“运行工作流，审查 `src/` 中的所有文件”）。Claude 会编写编排脚本并在后台运行。
- **查看**：`/workflows` 命令可以显示正在运行且已完成的工作流程，同时还会显示实时进度。[工作流程文档](https://code.claude.com/docs/en/workflows#resume-after-a-pause) 则允许通过选择该流程并按下 `p` 来恢复暂停状态的工作流程；通过向 Claude 下达指令，还可以重新启动被停止的工作流程。changelog v2.1.345 还指出，`p` 能够恢复失败或被停止的工作流程，而已经完成的流程则不会再次运行。
- **`ultracode`**：使用 `/effort` 滑块里的 Ultracode 开关（Tab）或 `/effort ultracode [on|off]` 启用。Claude 随后会默认以当前会话的推理强度编排动态工作流。从 v2.1.284 起，切换开关时推理强度保持不变（此前会强制使用 `xhigh`）。`--effort ultracode` 和 Agent SDK 的 `effortLevel: "ultracode"` 仍会设置 `xhigh`。`/effort ultracode` 会持续整个会话；在设置中将 `ultracode` 键设置为以该键开始每个会话（`effortLevel` 和 `CLAUDE_CODE_EFFORT_LEVEL` 无法使用 `ultracode`）。（从 v2.1.160 开始，触发关键词为 `ultracode`；单纯的“workflow”一词不再能触发会话启动。）

工作流程基于子代理模型——关于各个代理是如何定义和界定范围的，可参考 [子代理](../04-subagents/README.md)。

---

## 定时任务

计划任务允许你按照固定的时间表自动执行某些操作，或者作为一次性提醒来执行。这些任务是会话级别的——它们仅在 Claude Code 运行时生效。当你通过 `--resume` 或 `--continue` 重新开始时，Claude Code 会恢复那些尚未过期的任务，不过那些一次性任务已经过期了，而自定节奏的 `/loop` 任务则可以通过再次运行 `/loop` 来重新开始。该功能从 v2.1.72 开始支持。

> **“常规任务”现在称为“云计划任务”（2026 年 10 月）**：Anthropic 将那些由 `/schedule`（又名 `/routines`，详见下文）创建的云任务，重新命名为**云定时任务（以前称为 Routines）**，而此页面上的 `/loop` 和 cron 任务则被称为**会话级定时任务**。旧名称仍然存在于 `claude.ai/code/routines` URL、`/fire` API 以及管理界面中的“定时任务”选项中。Claude Code 在 v2.1.332 中使用的表述也是这样的：`/schedule`、权限提示以及 `/loop` 的云服务选项都使用“云定时任务”这一表述，而不使用“常规任务”或“云计划”这样的表述；而 `/routines` 则仍然按照原来的名称使用。

### `/loop` 命令

```bash
# Explicit interval — 明确指定间隔
/loop 5m check if the deployment finished

# Natural language — 用自然语言描述
/loop check build status every 30 minutes
```

也支持标准的 5 字段 cron 表达式，以实现精确的调度。

### 一次性提醒

设置在指定时间触发一次的提醒：

```
remind me at 3pm to push the release branch
in 45 minutes, run the integration tests
```

### 管理定时任务

| 工具 | 描述 |
|------|-------------|
| `CronCreate` | 创建新的计划任务 |
| `CronList` | 列出所有正在运行的计划任务。从 v2.1.136 开始，输出结果中还会包含任务描述以及执行提示内容，这样即使不打开任务文件，也能查看每个任务将执行什么内容。 |
| `CronDelete` | 删除计划任务 |

**限制与行为**：
- 每次会话最多可安排**50 个任务**
- 会话级 — 在 `--resume`/`--continue` 上恢复，除非已过期
- 重复任务在创建后**30 天**内自动失效（在 v2.1.330 中则是 7 天；在那些版本中使用 `CronCreate` 创建的重复任务仍遵循此限制）。它们会最后一次执行任务后自行删除
- 自定步长的 `/loop` 模式（无间隔）也可以在迭代结束时停止，无需 Claude 安排下一次迭代；将 `CLAUDE_CODE_LOOP_KEEPALIVE=1` 设置为在大约 20 分钟后进行额外一次迭代，此时交互式自定步长循环的第二次或后续迭代结束，且没有安排下一次迭代
- 任务仅在 Claude Code 运行时触发——错过触发的情况无法补上

> **声明 `allowed-tools` 或钩子的技能需要优先处理（v2.1.325）**：更新日志还指出，现在在执行那些声明 `allowed-tools` 或钩子的技能之前，计划任务和 `/loop` 会先询问用户意见；同时，将 `Skill(name)` 和 `permissions.allow` 结合起来后，就可以无需用户干预地执行该技能了。在桌面、IDE 和 SDK 环境中， “始终允许” 选项现在只提供一条规则，而一旦保存该规则，就会允许再次执行该命令；因此，依赖该命令的计划任务现在可以等待用户的指示了。不过，计划任务相关文档中还没有列出这些变更内容。

### 行为细节

| 方面 | 细节 |
|--------|--------|
| **重复抖动** | 运行时间最多比下一次运行提前一半，即 30 分钟；`*/5 * * * *` 任务（由 `/loop 5m` 创建的任务）不会延迟，会提前 15 秒开始 |
| **单次抖动** | 在预定 `:00` 或 `:30` 时间前最多 90 秒 |
| **错失机会** | 无法补回——如果 Claude Code 没有运行，则被跳过 |
| **持久性** | 在 `--resume`/`--continue` 上恢复，不过已过期的任务、逾期未完成的单次任务以及自定节奏的 `/loop` 任务则被忽略；错过的时间点不会被补上；在回合之间退出时选择**退出并停止任务**，就能结束本次会话中的任务，使其不会在重新启动时再次出现（v2.1.329） |

### 云端定时任务

使用 `/schedule` 来创建在 Anthropic 基础设施上运行的云定时任务：

```
/schedule daily at 9am run the test suite and report failures
```

云端的计划任务在重启后仍然有效，无需在本地运行 Claude Code。每次执行都以自动模式开始，除非自动模式不可用，此时分类器会批准或阻止操作；当请求规则匹配或达到自动模式的重复阻止阈值时，执行过程会停止并等待响应。在使用自定义角色的企业计划中，还需要一个具有计划任务权限的角色。

### 禁用定时任务

```bash
export CLAUDE_CODE_DISABLE_CRON=1
```

> **`/schedule` 通过 API 密钥层级被自动禁用（v2.1.139）**：当 `ANTHROPIC_API_KEY`、`ANTHROPIC_AUTH_TOKEN` 或 `apiKeyHelper` 中的任何一个被设置时，Cloud `/schedule` 就会无法使用——即使你同时使用了 claude.ai 进行登录也是如此。相同的条件会使 [远程控制](#禁用远程控制disableremotecontrolv21128)、claude.ai MCP 连接器以及通知设置功能失效。需要取消 API 密钥设置（或选择 Pro/Max/Ultra OAuth 级别），才能使用 `/schedule` 功能。而本地 `CronCreate` 功能则不受影响。

### 示例：监控部署过程

```
/loop 5m check the deployment status of the staging environment.
        If the deploy succeeded, notify me and stop looping.
        If it failed, show the error logs.
```

> **提示**：计划任务是以会话为范围的。若需要能够持续运行且不受重启影响的自动化功能，建议使用 CI/CD 流水线、GitHub Actions 或桌面应用计划任务。

---

## 权限模式

权限模式控制着 Claude 在未经明确批准的情况下可以执行哪些操作。

### 可用的权限模式

| 模式 | 行为 |
|---|---|
| `manual` | 只允许直接读取文件，其他操作均需确认。v2.1.200 从 `default` 更名，仍接受 `default` 作为别名 |
| `acceptEdits` | 读取和编辑文件。[权限模式文档](https://code.claude.com/docs/en/permission-modes#auto-approve-file-edits-with-acceptedits-mode) 版本还自动批准常见的文件系统命令（`mkdir`、`touch`、`rm`、`rmdir`、`mv`、`cp`、`sed`），对于其他命令则会提示用户执行；changelog v2.1.340 则会在执行每个 `mv` 命令之前询问用户意见。在这种模式下，无界面、后台运行或定时运行则需要设置相应的许可规则，如 `Bash(mv *)` 所提到的那样 |
| `plan` | 仅读取文件（研究模式，不编辑） |
| `auto` | 所有带有后台安全分类器检查的操作。需要受支持的模型和服务提供商。所有提供商均支持 Sonnet 5 及以上版本、Opus 4.7 及以上版本、Haiku 5.5 和 Fable 系列。文档说明 Anthropic API、Claude Platform on AWS 和 Claude Models on Google Cloud（由 Anthropic 托管）还支持 Opus 4.6 和 Sonnet 4.6。v2.1.328 更新日志将这两个模型的支持范围扩展到 Bedrock、Agent Platform、Foundry 和 Claude 应用网关。所有套餐均可使用，详见 [自动模式](#自动模式) |
| `bypassPermissions` | 所有操作无需提示，除了那些无模式自动批准的操作，例如关键路径中的 `rm` 删除操作（危险情况） |
| `dontAsk` | 只有预先批准的工具才能执行；其他所有均被拒绝 |

> **注意**：在 v2.1.200 中，`default` 权限模式被重新命名为**手动**模式（适用于 CLI、`--help`、VS Code 和 JetBrains）。当该模式处于激活状态时，页脚会显示灰色⏸符号标识（v2.1.203）。`--permission-mode manual` 和 `--permission-mode default` 都可以使用，`"defaultMode": "manual"` 和 `"defaultMode": "default"` 在设置模式下也能正常工作。请注意，设置键是 `permissions.defaultMode`——没有 `permissions.mode` 键，因此下面的示例采用了标准的拼写方式。

在 CLI 中通过 `Shift+Tab` 来切换不同模式。可以使用 `--permission-mode` 标志或 `permissions.defaultMode` 设置来设定默认模式。当没有配置权限模式时，从 v2.1.284 开始，交互式终端和 VS Code 会话会在所有计划及提供方上以自动模式启动（v2.1.283 中，这种行为仅发生在第三方提供方上，如 Bedrock、Google Cloud 的代理平台以及 Foundry，且此时 telemetry 功能被关闭）；不过 `permissions.defaultMode` 仍然可以覆盖这种自动模式。当 `--permission-mode` 标志、设置文件或默认选项选择为 `auto`，但会话中无法使用自动模式时，会话将以手动模式启动；v2.1.323 修复了 `--permission-mode auto` 和设置 `defaultMode: auto` 的问题，使得此类会话能够以更合理的模式进行。从 v2.1.302 开始，没有设置权限模式的 `claude -p` 或 Agent SDK 会以手动模式运行（配置值为 `default`），并拒绝需要审批的工具调用；需输入 `--permission-mode`（例如 `auto` 或 `acceptEdits`）或 `--allowedTools`。

> **规划模式将 shell 命令延迟到分类器处执行（v2.1.218）**：当 [自动模式](#自动模式) 可用且 `useAutoModeDuringPlan` 设置处于开启状态时——默认就是如此——分类器会在规划阶段审查 shell 命令，而不会主动提示用户。被批准的命令会执行，被拒绝的则会被阻止。规划模式仍然会无条件地阻止文件写入操作。

从 v2.1.160 开始，即使是在编写 shell 启动文件之前的 `acceptEdits` 提示（`.zshenv`、`.zlogin`、`.bash_login`、`~/.config/git/`），以及代码执行构建配置（`.npmrc`、`.yarnrc*`、`bunfig.toml`、`.bazelrc`、`.pre-commit-config.yaml`、`.devcontainer/` 等）也需要注意了，因为这些操作可能会导致意外的命令执行。

> **`--dangerously-skip-permissions` 扩展路径覆盖（v2.1.121，v2.1.126）**：`--dangerously-skip-permissions` CLI 标志（以及相应的 `bypassPermissions` 模式）现在可以绕过写入时的提示，能够写入更广泛的允许列表——包括 `.claude/skills/`、`.claude/agents/`、`.claude/commands/`、`.claude/`、`.git/`、`.vscode/` 以及 shell 配置文件。在这种模式下，灾难性删除命令（`rm -rf /` 等）仍然会被识别为提示词——从 v2.1.281 开始，终端会等待 2 分钟，然后拒绝该命令并给出重新输入的提示，这样无需人工干预的会话就能继续运行；而从 v2.1.309 开始，桌面应用和 VS Code 会立即拒绝该命令，除非有 `PermissionRequest` 钩子允许其执行（`CLAUDE_CODE_DISABLE_DANGEROUS_RM_TIMEOUT=1` 则取消终端的等待时间限制，让 VS Code 面板来提示用户）。自动模式以相同的方式处理这些关键路径的删除操作——在终端中输入 2 分钟的提示信息，其他地方则立即拒绝——只有当该变量被设置时，才会将其发送给分类器。标记为 `Dangerous rm operation not ruled out` 的命令（shell 对它们的处理方式可能与解析时的方式不同），会得到相同的处理方式；同时没有 `Bash(*)` 允许规则、沙箱自动允许机制，也没有 `PreToolUse` 或 `"allow"` 对它们的批准。从 v2.1.311 开始，在启动环境中使用 `CLAUDE_CODE_EVEN_MORE_DANGEROUSLY_SKIP_PERMISSIONS=1` 来启动 Claude Code（该设置被忽略在 `env` 设置中），就可以让这些操作在 `bypassPermissions` 模式下进行，而不需要任何提示词——既不在规划模式下，也不在 VS Code 面板或桌面中，更不会在 `PermissionRequest` 钩子、Bash、Edit 或 Read 中的拒绝或询问规则，以及 `--permission-prompt-tool` 生效时进行。从 v2.1.304 开始，对于像 `/Volumes/USB` 或 WSL 的 `/mnt/c/Users` 这样的挂载路径，即使有 `rm` 允许规则，其递归 `rm` 也会受到同样的处理；使用 `CLAUDE_CODE_DISABLE_MOUNTED_DRIVE_RM_PROMPT=1` 启动 Claude Code 即可关闭该提示（设置中的 `env` 选项则被忽略）。将该标志视为一种更强大的工具；只应在临时沙箱环境中使用它。

> **Windows shell检测（v2.1.120，v2.1.126）**：现在不再需要 Windows 版 Git/Git Bash。当没有 Git Bash 时，Claude Code 会使用 PowerShell 作为 Shell 工具。从 v2.1.126 开始，当启用 PowerShell 工具时，PowerShell 就是*主要*的 Shell；该检测功能也适用于通过 Microsoft Store 安装的 PowerShell、没有 PATH 的 MSI 文件，以及 `.NET global tool` 格式的文件。

> **在 Windows 上使用 Bedrock、Vertex 或 Foundry 时默认启用 PowerShell 工具（v2.1.143）**：从 v2.1.143 开始，对于 Bedrock、Vertex 和 Foundry 用户来说，PowerShell 工具在 Windows 系统上**默认处于启用状态**。Claude Code 使用 `-ExecutionPolicy Bypass` 来调用 PowerShell，因此即使系统执行策略为 `Restricted`，脚本仍然可以运行。若希望 Claude Code 遵循系统执行策略，则设置 `CLAUDE_CODE_POWERSHELL_RESPECT_EXECUTION_POLICY=1`。若想完全禁用 PowerShell 工具，则设置 `CLAUDE_CODE_USE_POWERSHELL_TOOL=0`。

### 激活方法

**键盘快捷键**：
```bash
Shift + Tab  # Cycle default → acceptEdits → plan, then bypassPermissions/auto when available (dontAsk never appears in the cycle) — 依次切换默认模式、acceptEdits、plan，再切到可用的 bypassPermissions 或 auto，循环中不含 dontAsk
```

**斜杠命令**：
```bash
/plan                  # Enter plan mode — 进入规划模式
```

**CLI 标志**：
```bash
claude --permission-mode plan
claude --permission-mode auto
```

**设置项**：
```json
{
  "permissions": {
    "defaultMode": "auto"
  }
}
```

### 权限模式示例

#### 默认模式
Claude 请求确认重大行动：

```
User: Fix the bug in auth.ts

Claude: I need to modify src/auth.ts to fix the bug.
The change will update the password validation logic.

Approve this change? (yes/no/show)
```

#### 规划模式
执行前审查实施计划：

```
User: /plan Implement user authentication system

Claude: I'll create a plan for implementing authentication.

## Implementation Plan
[Detailed plan with phases and steps]

Ready to proceed? (yes/no/modify)
```

#### 接受编辑模式
自动接受文件修改：

```
User: acceptEdits
User: Fix the bug in auth.ts

Claude: [Makes changes without asking]
```

### 使用场景

**代码审查**：
```
User: claude --permission-mode plan
User: Review this PR and suggest improvements

Claude: [Reads code, provides feedback, but cannot modify]
```

**结对编程**：
```
User: claude --permission-mode default
User: Let's implement the feature together

Claude: [Asks for approval before each change]
```

**自动化任务**：
```
User: claude --permission-mode acceptEdits
User: Fix all linting issues in the codebase

Claude: [Auto-accepts file edits without asking]
```

---

## 无头模式

打印模式（`claude -p`）允许 Claude Code 无需交互输入即可运行，非常适合自动化和 CI/CD 场景。这是非交互模式，取代了旧的 `--headless` 标志。

### 什么是打印模式？

打印模式启用：
- 自动化脚本执行
- CI/CD 集成
- 批量处理
- 定时任务

### 以打印模式运行（非交互式）

```bash
# Run specific task — 运行指定任务
claude -p "Run all tests" --permission-mode auto

# Process piped content — 处理管道传入的内容
cat error.log | claude -p "Analyze these errors"

# CI/CD integration (GitHub Actions) — 通过 GitHub Actions 集成 CI/CD
- name: AI Code Review
  run: claude -p "Review PR"
```

从 v2.1.319 开始，以自动模式运行的 `-p` 程序因没有安全检查而被拒绝执行，此时会输出代码 1（文本和 JSON 格式输出），而不是代码 0。

### 附加打印模式使用示例

```bash
# Run a specific task with output capture — 运行指定任务并捕获输出
claude -p "Run all tests and generate coverage report" --permission-mode auto

# With structured output — 使用结构化输出
claude -p --output-format json "Analyze code quality"

# With input from stdin — 从标准输入读取内容
echo "Analyze code quality" | claude -p "explain this"
```

### 示例：CI/CD 集成

**GitHub Actions**：
```yaml
# .github/workflows/code-review.yml
name: AI Code Review

on: [pull_request]

jobs:
  review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Install Claude Code
        run: npm install -g @anthropic-ai/claude-code

      - name: Run Claude Code Review
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          claude -p --output-format json \
            --max-turns 3 \
            "Review this PR for:
            - Code quality issues
            - Security vulnerabilities
            - Performance concerns
            - Test coverage
            Output results as JSON" > review.json

      - name: Post Review Comment
        uses: actions/github-script@v7
        with:
          script: |
            const fs = require('fs');
            const review = JSON.parse(fs.readFileSync('review.json', 'utf8'));
            github.rest.issues.createComment({
              issue_number: context.issue.number,
              owner: context.repo.owner,
              repo: context.repo.repo,
              body: JSON.stringify(review, null, 2)
            });
```

### 打印模式配置

打印模式（`claude -p`）支持多种用于自动化的标志：

```bash
# Limit autonomous turns — 限制自主执行的轮数
claude -p --max-turns 5 "refactor this module"

# Structured JSON output — 输出结构化 JSON
claude -p --output-format json "analyze this codebase"

# With schema validation — 使用 schema 校验
claude -p --json-schema '{"type":"object","properties":{"issues":{"type":"array"}}}' \
  "find bugs in this code"

# Disable session persistence — 禁用会话持久化
claude -p --no-session-persistence "one-off analysis"
```

### 安全模式（故障排除）

`--safe-mode`（以及 `CLAUDE_CODE_SAFE_MODE` 环境变量，如 `CLAUDE_CODE_SAFE_MODE=1`）以“所有自定义设置都禁用”的状态启动 Claude Code——此时 CLAUDE.md、插件、技能、钩子以及 MCP 服务器都处于关闭状态。

```bash
# Launch with every customization disabled — 启动时禁用全部自定义设置
claude --safe-mode

# Equivalent via environment variable — 通过环境变量实现同样的效果
CLAUDE_CODE_SAFE_MODE=1 claude
```

这是一种故障排除工具：当自定义配置导致问题时，可以进入安全模式，以判断问题出在设置方面还是 Claude Code 软件本身。

---

## 会话管理

有效管理多个 Claude Code 会话。

### 会话管理命令

| 命令 | 描述 |
|---------|-------------|
| `/resume` | 通过编号或姓名恢复对话 |
| `/rename` | 命名当前会话 |
| `/fork [prompt]` | 将对话复制到一个新的独立后台会话中，继续在此处工作（v2.1.212+） |
| `/subtask <task>` | 生成一个具有分叉结构的子代理，该子代理继承完整的对话内容，并将其结果报告到这里（v2.1.212+ 版本） |
| `/branch [name]` | 此时切换到对话的副本，保留原始内容 |
| `claude -c` | 继续最近的对话 |
| `claude -r "session"` | 按名称或 ID 恢复会话 |

### 恢复会话

**继续上一次对话**：
```bash
claude -c
```

**恢复一个已命名的会话**：
```bash
claude -r "auth-refactor" "finish this PR"
```

**重命名当前会话**（在 REPL 中）：
```
/rename auth-refactor
```

> **v2.1.212 更新版**：在代理视图中输入 `/resume`（不传递任何参数），会打开一个用于选择过去会话的界面——包括从可见列表中移除的会话——然后会重新启动所选的会话作为后台会话。

> **v2.1.304 更新版**：在 Pro、Max 和 Ultra 套餐下，重新开启之前长时间未进行的对话会消耗掉你 5 小时使用限制中的大量时间，此时会出现**“是否重新开启此对话？”**的对话框：可以选择继续重新开启该对话，或者开始新的对话（如果你指的是之前的对话，Claude 仍然可以查询到它）。

### 创建会话副本与分支

三个命令可以复制对话内容，它们在“复制的存储位置”上有所不同：

`/subtask <task>` 会生成一个分叉的代理，该代理会继承完整的对话内容，并在你继续处理任务时继续工作——它在 `claude agents` 中拥有自己的行，当该代理完成工作后，结果会返回到你的对话中：

```
/subtask Investigate why the auth tests are flaky
```

`/fork [prompt]` 则把对话复制到一个新的**后台会话**中。这个副本从之前的所有内容开始，可以独立运行——没有任何内容会回到这个对话中：

```
/fork Try the OAuth approach end to end
```

要自己进行复制操作，而不是完全委托他人，可以使用 `/branch [name]`，它能保留原始内容，让你能够借助 `/resume` 重新使用它：

```
/branch try-oauth-instead
```

> **注意**：`/fork` 和 `/subtask` 在 **v2.1.212** 中互换了功能。v2.1.161 之前，`/fork` 是 `/branch` 的别名。从 v2.1.161 到 v2.1.211，它会启动派生子代理，这一功能现在由 `/subtask` 提供。关闭代理视图后，`/subtask` 不可用，`/fork` 仍会启动派生子代理。

或者从 CLI 使用叉号：
```bash
claude --resume auth-refactor --fork-session "try OAuth instead"
```

### 会话持久性

会话记录会自动保存，可以重新开始：

```bash
# Continue last conversation — 继续上次对话
claude -c

# Resume specific session by name or ID — 按名称或 ID 恢复指定会话
claude -r "auth-refactor"

# Resume and fork for experimentation — 恢复会话后创建分支用于实验
claude --resume auth-refactor --fork-session "alternative approach"
```

### 达到用量限制后自动继续（v2.1.234）

从**v2.1.234**开始，当 claude.ai 使用量达到上限时被阻塞的会话会在该上限重置后自动继续——无需手动重新提示。在“使用量达到上限时自动继续”选项中，可以切换为 `/config` 模式。

### 会话总结 (v2.1.108)

当你离开后回到会话时，Claude 会简要回顾一下已完成的内容。这是所有计划和提供商的默认设置；要关闭此功能，请选择 `/config` → **会话回顾**。

> **OTEL 遥测 — 重新启用反馈调查（v2.1.136+）**：收集 OpenTelemetry 数据的组织可以设置 `CLAUDE_CODE_ENABLE_FEEDBACK_SURVEY_FOR_OTEL=1`，重新启用 Anthropic 的会话质量调查。由于这项调查此前会绕过遥测管道，因此默认在 OTEL 部署中关闭。

> **OTEL 遥测 — `assistant_response` 日志事件（v2.1.193+）**：Claude Code 会生成包含模型回复文本的 `claude_code.assistant_response` OpenTelemetry 日志事件。这样，OTEL 管道在收集工具和事件遥测数据的同时，也可以记录 Claude 的回复。

> **OTEL 遥测 — 缓存和 GenAI 属性（v2.1.300）**：`api_request` 事件新增 `cache_creation_5m_tokens` 和 `cache_creation_1h_tokens`。追踪中的 span 也会携带符合 GenAI 语义约定的属性，例如 `gen_ai.provider.name`。

> **OTEL 遥测 — `tool_decision` 属性（v2.1.301）**：`tool_decision` 事件新增 `classifier_verdict` 和 `permission_mode` 属性。

> **OTEL 遥测 — `safety_event`（v2.1.307 引入，自 v2.1.312 起停止发送）**：当权限规则、自动模式、安全检查、钩子或沙箱拒绝某次工具调用、要求用户确认或将调用退回时，都会触发一个 `claude_code.safety_event` 日志事件。事件包含 `category`、`decision`（`accept`/`reject`/`sent_back`）和 `decision_source` 属性，不包含命令文本、文件路径或主机名。虽然监控文档中仍列有此事件，但据 v2.1.312 更新日志，Claude Code 已停止发送。

> **OTEL 遥测 — 关联属性（v2.1.310）**：`tool_decision` 和 `tool_result` 事件新增 `request_id`，可用于将工具调用与 API 响应关联起来。子代理事件则会携带 `parent_agent_id`。

> **OTEL 遥测 — 套餐和服务提供商属性（v2.1.317）**：指标、事件和 span 现在都带有 `anthropic.plan`、`anthropic.seat_type`、`anthropic.provider` 和 `anthropic.custom_base_url`。

**控制行为回顾：**

```bash
/recap                                 # manually trigger a recap — 手动生成回顾
/config                                # toggle auto-recap on/off — 开启或关闭自动回顾
```

或者通过环境变量：
```bash
CLAUDE_CODE_ENABLE_AWAY_SUMMARY=0 claude   # disable recap — 禁用回顾
CLAUDE_CODE_ENABLE_AWAY_SUMMARY=1 claude   # force enable recap — 强制启用回顾
```

---

## 跨会话消息

> **在 v2.1.224 中添加**，并在 v2.1.239 中得到扩展。可在 **macOS、Linux 以及（从 v2.1.239 起）Windows 上使用**。

以前各个会话彼此独立。有了跨会话消息，一个 Claude Code 会话就能与另一个会话通信，后者可以位于其他设备或云端。你可以直接向已有相关上下文的会话提问，省去重复说明的麻烦。

### 查找会话

`ListAgents` 列出了所有你可以访问的实体：你创建的子代理、这台机器上的其他本地会话、你的云会话，以及（当连接了远程控制功能时）其他机器上的会话。每一行都标有相应的类型标签；从 v2.1.229 开始，每行还带有 `offline` 和 `cloud` 标签，这样就能区分可访问的会话与不活跃的会话了。

每行中的**名称就是地址**——这就是你要发送的内容。

### 发送消息

`SendMessage` 接收目标与消息：

```text
SendMessage({ to: "<session name>", message: "What did you conclude about the retry logic?" })
```

从 v2.1.232 开始，使用简单的名称就足够了——除非两行数据真的具有相同的名称，否则无需再添加额外的标识。

### 等待会话处于空闲状态（`notify_when_idle`，v2.1.236）

当正在进行的会话处于任务执行过程中时，你通常希望知道该任务何时结束，而不是反复查询。`SendMessage` 正是通过接收 `notify_when_idle` 的输入来做到这一点的：

```text
SendMessage({
  to: "auth-refactor",
  message: "ping me when the migration finishes",
  notify_when_idle: true
})
```

这是**自愿选择且一次性**的——目标会话在下次处于空闲状态时会发送一次通知，之后订阅就完成了。没有轮询机制，如果会话再次处于忙碌状态，也不会再次收到通知。

两个相关的 v2.1.239 更新：`ListAgents` 现在还会显示**会话自身的名称**（这样会话就可以告诉其他人如何称呼它），同时还会显示其在线队友的信息；此外，跨会话消息功能在**Windows 系统**上也可以使用了。

### `@` 提及的简写方式（v2.1.232）

你可以直接在提示词中用 `@` 提及目标会话，无需显式调用工具：

```text
@auth-refactor did the migration tests pass?
```

### 控制传入内容：`crossSessionInbound`

入站消息由 `crossSessionInbound` 设置管理（v2.1.224+）：

| 值 | 行为 |
|---|---|
| `"accept"` | 本次会话中，入站消息会被传递给 Claude |
| `"hold"` | 你看到一则通知，说明有消息到达了；但消息并未被送达 |
| `"refuse"` | 入站消息被丢弃了 |

各取值按严格程度从低到高排列，即 `accept < hold < refuse`。**项目设置和本地设置
只有比用户级设置更严格时才会生效**。项目可以收紧
消息接收限制，但不能放宽。从 v2.1.232 起，`/config` 中也新增了对应的设置项，
名为“Messages from your other sessions”。

### 适用范围与限制

- 同一机器上的本地会话，以及你的云会话。
- 其他设备上的远程控制会话，可按名称指定（v2.1.225）。
- 云会话**接收**了你的消息，但还无法将消息发送回本地会话——请在其记录中查看其回复。
- macOS 和 Linux 从 v2.1.224 起；Windows 从 v2.1.239 起。

---

## 交互功能

### 键盘快捷键

Claude Code 支持键盘快捷键以提升效率。以下是来自官方文档的完整说明：

| 快捷键 | 描述 |
|----------|-------------|
| `Ctrl+C` | 取消当前的输入/产出 |
| `Ctrl+D` | 退出 Claude Code |
| `Ctrl+G` | 外部编辑器中编辑计划 |
| `Ctrl+L` | 重新绘制屏幕（仅重新着色——在 v2.1.238 中删除了双击 `/clear` 的快捷方式） |
| `Ctrl+O` | 切换详细输出（查看推理过程） |
| `Ctrl+R` | 反向搜索历史记录。默认为**所有项目中的所有提示**（v2.1.129+ 版本及以上）；在选择器中按 `Ctrl+S` 键可缩小到当前项目。早期版本则仅针对单个项目。 |
| `Ctrl+T` | 切换任务列表视图 |
| `Ctrl+B` | 后台运行任务 |
| `Esc+Esc` | 回退代码/对话 |
| `Shift+Tab` / `Alt+M` | 切换权限模式 |
| `Option+P` / `Alt+P` | 切换模型 |
| `Option+T` / `Alt+T` | 切换扩展思考 |
| `Option+O` / `Alt+O` | 切换快速模式（`/fast`） |
| `Ctrl+X` `Ctrl+K` | 停止所有后台子代理 |
| `Ctrl+Enter`（或 `Ctrl+X` `Ctrl+S`） | 立即发送——一次性发送所有待发送的消息。从 v2.1.281 开始，运行中的工具和子代理会进入后台状态，而不会取消任务。已发送和待发送的消息会保持灰色状态，直到模型接收它们为止（v2.1.275） |
| `Ctrl+S` | 隐藏当前提示；再次点击以恢复它 |
| `Ctrl+_` | 撤销对提示输入的最后编辑内容 |
| `:` | 在单词开头输入 `:` 以开启表情符号短代码补全功能，例如 `:heart:`（v2.1.217+） |

**行编辑（标准 readline 快捷键）：**

| 快捷键 | 操作 |
|----------|--------|
| `Ctrl + A` | 移动到行首 |
| `Ctrl + E` | 移动到行尾 |
| `Ctrl + K` | 到行尾为止 |
| `Ctrl + U` | 切换到行开始处 |
| `Ctrl + W` | 反向删除单词 |
| `Ctrl + Y` | 粘贴（拉取） |
| `Tab` | 自动补全 |
| `↑ / ↓` | 命令历史 |

### 无障碍功能

屏幕阅读器模式（v2.1.208+）会将命令行界面转换为适合屏幕阅读器的纯文本显示模式。可以通过命令行参数、环境变量，或用户设置中的 `axScreenReader` 键（`~/.claude/settings.json`）、管理设置，以及通过 `--settings` 传递的文件来启用该模式——因为从 v2.1.305 开始，Claude Code 会忽略该键，而在 `env` 块中的 `CLAUDE_AX_*` 变量则会在项目和本地设置中被考虑：

```bash
claude --ax-screen-reader
```

```bash
export CLAUDE_AX_SCREEN_READER=1
```

```json
{
  "axScreenReader": true
}
```

### 自定义快捷键

运行 `/keybindings` 以创建自定义快捷键。此命令会打开 `~/.claude/keybindings.json` 供你编辑（v2.1.18+）。

**配置格式**：

```json
{
  "$schema": "https://www.schemastore.org/claude-code-keybindings.json",
  "bindings": [
    {
      "context": "Chat",
      "bindings": {
        "ctrl+e": "chat:externalEditor",
        "ctrl+u": null,
        "ctrl+k ctrl+s": "chat:stash"
      }
    },
    {
      "context": "Confirmation",
      "bindings": {
        "ctrl+a": "confirmation:yes"
      }
    }
  ]
}
```

在 `null` 上设置绑定以解除默认快捷键。

### 可用上下文

快捷键绑定仅限于特定的用户界面环境：

| 上下文 | 关键行动 |
|---------|-------------|
| **聊天** | `submit`, `cancel`, `cycleMode`, `modelPicker`, `thinkingToggle`, `undo`, `externalEditor`, `stash`, `imagePaste` |
| **确认** | `yes`, `no`, `previous`, `next`, `nextField`, `cycleMode`, `toggleExplanation` |
| **全局** | `interrupt`, `exit`, `toggleTodos`, `toggleTranscript` |
| **自动补全** | `accept`, `dismiss`, `next`, `previous` |
| **HistorySearch** | `search`, `previous`, `next` |
| **设置** | 特定上下文下的设置导航 |
| **标签** | 标签页切换与管理 |
| **帮助** | 帮助面板导航 |

总共有 18 种上下文，包括 `Transcript`、`Task`、`ThemePicker`、`Attachments`、`Footer`、`MessageSelector`、`DiffDialog`、`ModelPicker` 和 `Select`。

### 支持多段组合键

支持连续按下多组快捷键：

```
"ctrl+k ctrl+s"   → Two-key sequence: press ctrl+k, then ctrl+s — 依次按下两组快捷键，先按 ctrl+k，再按 ctrl+s
"ctrl+shift+p"    → Simultaneous modifier keys — 同时按下组合键
```

**按键语法**：
- **修饰词**：`ctrl`（或 `control`）、`alt`（或 `opt`、`option`、`meta`）、`shift` 以及 `cmd`（或 `command`、`super`、`win`）——`cmd` 是一个独立的修饰符，并非 `meta` 的别名，它仅在那些能够显示超级键的终端中被检测到
- **大写表示 Shift 键**：`K` 等同于 `shift+k`
- **特殊按键**：`escape`、`enter`、`return`、`tab`、`space`、`backspace`、`delete`、方向键

### 保留按键与快捷键冲突

| 键 | 状态 | 备注 |
|-----|--------|-------|
| `Ctrl+C` | 保留 | 无法被中断 |
| `Ctrl+D` | 保留 | 无法重新绑定（退出） |
| `Ctrl+B` | 终端冲突 | tmux 前缀键 |
| `Ctrl+A` | 终端冲突 | GNU Screen 前缀键 |
| `Ctrl+Z` | 终端冲突 | 流程暂停 |

> **提示**：如果快捷方式无法使用，请检查是否与终端仿真器或多路复用器存在冲突。

### Tab 补全

Claude Code 提供智能 Tab 补全功能：

```
User: /rew<TAB> — 用户输入命令前缀并按 Tab
→ /rewind

User: /plu<TAB> — 用户输入插件命令前缀并按 Tab
→ /plugin

User: /plugin <TAB> — 在插件命令后按 Tab，列出可用的子命令
→ /plugin install
→ /plugin enable
→ /plugin disable
```

### 命令历史

访问之前的命令：

```
User: <↑>  # Previous command — 上一条命令
User: <↓>  # Next command — 下一条命令
User: Ctrl+R  # Search history — 搜索历史记录

(reverse-i-search)`test': run all tests
```

### 多行输入

对于复杂的查询，可以使用 `\` + Enter、Option+Enter（macOS）、Shift+Enter 或 Ctrl+J 来开始新行。没有 `\end` 终止符——直接按 Enter 即可发送：

```bash
User: Long complex prompt \
spanning multiple lines
```

**示例：**

```
User: Implement a user authentication system \
with the following requirements: \
- JWT tokens \
- Email verification \
- Password reset \
- 2FA support

Claude: [Processes the multi-line request]
```

### 内联编辑

发送前的编辑指令：

```
User: Deploy to prodcution<Backspace><Backspace>uction

[Edit in-place before sending]
```

### Vim 模式

启用 Vi/Vim 键绑定以进行文本编辑：

**激活**：
- 在 `/config` 中打开“Editor / Vim mode”，或在 `~/.claude/settings.json` 中设置 `editorMode: "vim"`。独立的 `/vim` 斜杠命令已移除（见 [issue #43370](https://github.com/anthropics/claude-code/issues/43370)），现在通过配置控制 Vim 模式。
- 切换模式时，按 `Esc` 进入普通模式（NORMAL），按 `i/a/o` 进入插入模式（INSERT），按 `v` 进入可视模式（VISUAL），按 `V` 进入行可视模式（VISUAL-LINE，v2.1.118+）。

**导航键**：
- `h` / `l` - 左右移动
- `j` / `k` - 向下/向上移动
- `w` / `b` / `e` - 按词移动
- `0` / `$` - 移动到行开始/行结束处
- `gg` / `G` - 直接跳到文本的开头/结尾
- `%` - 跳到对应的括号；与 `d`、`c`、`y` 结合（v2.1.301）

**文本对象**：
- `iw` / `aw` - 选中单词本身或连同相邻空白一起选中
- `i"` / `a"` - 选中双引号内的内容或连同双引号一起选中
- `i(` / `a(` - 选中圆括号内的内容或连同圆括号一起选中

**可视模式（v2.1.118+）**

| 键 | 模式 | 行为 |
|-----|------|----------|
| `v` | Visual（按字符选择） | 逐字符选择并高亮显示，可用移动键扩大选区 |
| `V` | Visual-line（按行选择） | 始终选中整行 |
| `y` | Yank（复制） | 复制当前选区的内容 |
| `d` / `x` | Delete（删除） | 删除当前选区的内容 |
| `c` | Change（修改） | 删除选中内容并进入插入模式（INSERT） |
| `Esc` | Exit（退出） | 返回普通模式（NORMAL） |

输入框会高亮显示选区，方便你在执行操作前确认即将复制、删除或修改的内容。

### Bash 模式

使用 `!` 前缀直接执行 shell 命令：

```bash
! npm test
! git status
! cat src/index.js
```

用于快速执行命令，无需切换上下文。

**自 v2.1.193 起：** Bash 模式（`!`）具有实时文件路径自动补全功能，因此你可以在输入 shell 命令时实时完成路径输入，而无需离开提示词。

**自 v2.1.186 起：** 现在，`!` 命令的输出会自动被发送到 Claude，然后 Claude 会对此作出响应。若希望保持之前那种输出仅被添加到上下文中而不产生响应的行为，请将 `settings.json` 中的 `"respondToBashCommands": false` 设置为相应值。

---

## 输出样式

输出风格决定了 Claude 的回应方式，而非它所知道的内容。这些风格可以调整系统提示，从而设定角色、语气以及默认回应格式。当每次都需要用相同的语气来重新提示时，或者希望 Claude 扮演与软件工程师不同的角色时，就可以使用这些输出风格。

关于你的项目或代码库的说明，请使用 [CLAUDE.md](../02-memory/)——这是一种不同的机制，具有不同的权衡。

### 内置样式

| 风格 | 行为 |
|-------|----------|
| **默认值** | 用于高效完成软件工程任务的标准系统提示 |
| **主动的** | Claude 会立即执行操作，并做出合理的假设，不会为了做常规决策而等待。其自主执行能力比自动模式更强，但并不会改变你的权限模式——你仍然会看到权限提示 |
| **说明** | 在各个步骤之间添加教育性“见解”，解释实现选择和代码库模式 |
| **学习** | 协作式实践学习。Claude 分享见解，同时留下 `TODO(human)` 个标记，供你自行实施一些小的、有策略性的行动 |
| **简洁版** (v2.1.237) | Claude 以结果作为开头，省略了前言和叙述部分。完整性保持不变——只是去掉了围绕答案的框架结构。可以在 `/config`→输出样式中选中它，或者设置 `"outputStyle": "Concise"` |

### 选择输出样式

运行 `/config` 并选择**输出样式**，或者运行 `/output-style <style>` 直接切换——不输入参数时，系统会列出所有可用的样式，并标记当前使用的样式。无论哪种方式，选择结果都会保存到 `.claude/settings.local.json` 中。若不想通过菜单设置，可以直接编辑相关设置：

```json
{
  "outputStyle": "Explanatory"
}
```

> **注意**：在 v2.1.73 中，独立的 `/output-style` 命令被废弃了，在 v2.1.91 中更是被移除。不过，它在 v2.1.269 中又重新出现，并且在 v2.1.278 中仍然可用。该命令可以在无服务器和远程控制会话中运行。`/config` 和 `outputStyle` 设置仍然有效。

从 v2.1.251 开始，在会话过程中切换风格会影响到下一个消息；Claude Code 会将新风格的规则以消息的形式显示在对话中。早期版本则需要在 `/clear` 之后或开始新的会话时才能应用新风格。在终端中，风格文件会在启动时被读取，因此创建或编辑完风格文件后，需要重新启动 Claude Code。

### 自定义输出样式

自定义样式是一种带有前导信息的 Markdown 文件，它存储在三个层级中的某一个位置：

- 用户：`~/.claude/output-styles/`
- 项目：`.claude/output-styles/`
- 管理策略：在管理设置目录中为 `.claude/output-styles/`

项目样式是从工作目录与仓库根目录之间的每个 `.claude/output-styles/` 位置加载的。在 v2.1.178 中，当嵌套目录具有相同的样式名称时，距离工作目录最近的那个样式名称会优先被采用。

```markdown
---
name: Diagrams first
description: Lead every explanation with a diagram — 每次讲解都先给出一张图
keep-coding-instructions: true
---

When explaining code, architecture, or data flow, start with a Mermaid diagram — 讲解代码、架构或数据流时，先用 Mermaid 图
showing the structure, then explain in prose. — 展示结构，再用文字解释。
```

| 文件头元数据 | 用途 | 默认值 |
|-------------|---------|---------|
| `name` | 样式名称，如果不是文件名的话 | 从文件名继承而来 |
| `description` | 显示在 `/config` 选择器中 | 无 |
| `keep-coding-instructions` | 保留 Claude Code 的内置软件工程指南 | `false` |
| `force-for-plugin` | 仅针对插件样式：当插件被启用时自动应用，从而覆盖用户的 `outputStyle` 设置 | `false` |

当你更改 Claude 的通信方式，但仍希望其以相同方式进行编码时，设置 `keep-coding-instructions: true`。而当 Claude 完全不从事软件工程工作——比如担任写作助手或数据分析师时，则无需设置该选项。

### 范围与成本

输出样式仅适用于**主要对话**。子代理则运行自己的提示词系统，因此这些样式不会影响子代理的响应方式；不过“分叉”情况除外，因为分叉会继承父代的完整提示词系统。

添加说明会增加输入标记数，不过在第一次请求之后，提示词缓存会吸收大部分标记。解释性说明和学习式回复都是设计上会生成更长的回复，从而增加输出标记数。

### 与其他功能的比较

| 功能 | 工作原理 | 使用时 |
|---------|--------------|-------------|
| 输出样式 | 修改了系统提示 | 你希望每次都有不同的角色、语气或形式 |
| [CLAUDE.md](../02-memory/) | 在系统提示之后添加用户消息 | Claude 应该始终了解你的项目规范 |
| `--append-system-prompt` | 添加到系统提示中，而不移除任何内容 | 单次调用时的一次性添加 |
| [子代理](../04-subagents/) | 运行时带有自己的系统提示、模型和工具 | 你需要一个具有独立范围的辅助工具 |
| [技能](../03-skills/) | 在被调用时加载特定任务的指令 | 你有一个可重复使用的工作流程 |

---

## 状态栏

状态栏是一个自定义命令，其输出内容会显示在会话的底部。可以通过 `/statusline` 来配置它，或者直接设置它：

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/statusline.sh",
    "padding": 0
  }
}
```

`padding` 默认值为 `0`。Claude Code 将 JSON 对象通过标准输入传递给命令，因此脚本决定显示的内容。

### 可用的输入字段

| 小组 | 字段 |
|-------|--------|
| 会话 | `session_id`, `session_name`, `prompt_id`, `transcript_path`, `cwd`, `version` |
| 模型 | `model.id`, `output_style.name`, `effort.level`, `fast_mode`, `thinking.enabled` |
| Agent | `agent.name`, `vim.mode` |
| 成本 | `cost.total_cost_usd`, `cost.total_duration_ms`, `cost.total_api_duration_ms`, `cost.total_lines_added` |
| 上下文 | `context_window.context_window_size`, `.current_usage`, `.remaining_percentage`, `.total_input_tokens`, `.used_percentage` |
| 限制 | `rate_limits.five_hour.used_percentage`, `.resets_at` |
| 回购 | `pr.number`, `pr.review_state`, `workspace.project_dir`, `workspace.added_dirs`, `workspace.git_worktree`, `workspace.repo.host` |
| 工作树 | `worktree.name`, `.branch`, `.path`, `.original_branch`, `.original_cwd` |

> **`used_percentage` 会影响自动压缩窗口（v2.1.336）**：在本地会话中，`context_window.used_percentage` 表示 `total_input_tokens` 占自动压缩窗口的百分比。关闭自动压缩时，分母改为 `context_window_size`。`remaining_percentage` 等于 `100` 减去这个百分比。更新日志还指出，这与 `/context` 相符。为了跟踪模型的完整上下文窗口，需要计算 `total_input_tokens * 100 / context_window_size`。在 v2.1.336 之前，`used_percentage` 是 `context_window_size` 的一定比例。

### 示例

```bash
#!/bin/bash
# ~/.claude/statusline.sh — model, context usage, and cost — 状态栏脚本，显示模型、上下文用量和费用
input=$(cat)
model=$(echo "$input" | jq -r '.model.id')
used=$(echo "$input" | jq -r '.context_window.used_percentage')
cost=$(echo "$input" | jq -r '.cost.total_cost_usd')
printf '%s | ctx %.0f%% | $%.2f' "$model" "$used" "$cost"
```

> **注意**：`statusLine` 需要工作区信任。状态栏脚本在环境中也会接收到 `COLUMNS` 和 `LINES`（v2.1.153 及以上版本），这样它们就能将输出内容显示在终端上。

---

## TUI 模式（全屏）

> **v2.1.110 新功能**

TUI（文本用户界面）模式能够以全屏模式、无闪烁的方式显示 Claude Code——非常适合像 tmux 或 iTerm2 这样的终端多窗口系统使用。

### 启用 TUI 模式

使用 `/tui` 命令切换渲染器，或在启动前设置 `CLAUDE_CODE_NO_FLICKER=1`：

```bash
/tui fullscreen               # switch to fullscreen from within a session — 在会话内切换到全屏模式
/tui classic                  # switch back to the classic renderer (v2.1.327+; /tui default also works) — 切回经典渲染器，也可使用 /tui default
CLAUDE_CODE_NO_FLICKER=1 claude  # start directly in fullscreen — 直接以全屏模式启动
```

### 配置

| 设置项 | 描述 | 默认值 |
|---------|-------------|---------|
| `autoScrollEnabled` | 自动滚动到最新消息 | `true` |

通过 `/config` 或 `settings.json` 禁用自动滚动：

```json
{
  "autoScrollEnabled": false
}
```

### 专注视图

`/focus` 命令可以切换焦点视图——这是一种无干扰的显示方式，仅展示最相关的内容。而 `Ctrl+O` 则仅能在普通显示和详细记录之间切换（焦点视图由 `/focus` 来实现）。

---

## 语音听写

语音听写为 Claude Code 提供了即按即说语音输入功能，让你可以直接说话而不是输入文字。

### 激活语音听写

```
/voice
```

### 功能

| 功能 | 描述 |
|---------|-------------|
| **按住说话** | 按住快捷键录音，松开发送 |
| **20 种语言** | 语音转文字支持 20 种语言 |
| **自定义快捷键** | 通过 `/keybindings` 设置按住说话的快捷键 |
| **账户要求** | 进行 STT 处理需要 Claude.ai 账户 |

### 配置

在快捷键配置文件（`/keybindings`）中自定义按住说话的快捷键。语音听写会使用你的 Claude.ai 账户进行语音转文字处理。

---

## 频道

“Channels”是一种研究预览功能，它可以通过 MCP 服务器将来自外部服务的事件引入正在运行的 Claude Code 会话中。来源包括 Telegram、Discord、iMessage 以及任意的 Webhook，这样 Claude 就能无需轮询即可响应实时通知。

> **认证 (v2.1.128+)**：`--channels` 现在**同时**支持 Pro/Max/Ultra OAuth 和 API 密钥（Console）身份验证。早期版本必须使用 OAuth。

### 订阅频道

```bash
# Subscribe to a channel plugin at startup — 启动时订阅一个频道插件
claude --channels plugin:telegram@claude-plugins-official

# Subscribe to multiple sources (space-separated) — 订阅多个来源，用空格分隔
claude --channels plugin:discord@claude-plugins-official plugin:telegram@claude-plugins-official
```

### 支持的集成

| 集成 | 描述 |
|-------------|-------------|
| **Discord** | 在会话中接收并回复 Discord 消息 |
| **Telegram** | 在会话中接收并回复 Telegram 消息 |
| **iMessage** | 在会话中接收 iMessage 通知 |
| **Webhooks** | 从任意 webhook 来源接收事件 |

### 配置

在启动时设置带有 `--channels` 标志的通道。对于企业部署，使用管理设置来控制允许使用的通道插件：

```json
{
  "channelsEnabled": true,
  "allowedChannelPlugins": [
    { "marketplace": "claude-plugins-official", "plugin": "discord" },
    { "marketplace": "claude-plugins-official", "plugin": "telegram" }
  ]
}
```

`allowedChannelPlugins` 管理设置用于控制组织内允许使用的通道插件。它取代了由 Anthropic 维护的允许列表，并需要 `channelsEnabled: true` 来实施。

### 工作原理

1. MCP 服务器充当通道插件，用于连接外部服务
2. 传入的消息和事件会被推送到正在使用的 Claude Code 会话中
3. Claude 能够阅读并在会话范围内回复消息
4. 当管理员设置时，通道插件必须位于 Anthropic 维护的允许列表中，或者位于你组织的 `allowedChannelPlugins` 列表中
5. 无需投票 — 活动信息会实时推送

---

## 集成 Chrome

Chrome Integration 功能可将 Claude Code 与你的 Chrome 或 Microsoft Edge 浏览器连接在一起，从而实现实时网页自动化和调试。这是自 v2.0.73 起提供的测试版功能（需要 Claude 扩展版本为 v1.0.36+）。

### 启用 Chrome 集成

**启动时**：

```bash
claude --chrome      # Enable Chrome connection — 启用 Chrome 连接
claude --no-chrome   # Disable Chrome connection — 禁用 Chrome 连接
```

**在会话期间**：

```
/chrome
```

选择“默认启用”即可使 Chrome 集成功能在所有后续会话中生效。Claude Code 会共享浏览器的登录状态，从而能够与已认证的网页应用进行交互。

> **注意**：从 v2.1.290 开始，项目的设置文件无法开启 Chrome 集成功能——请使用 `--chrome`、`/chrome` 或自定义用户设置。

### 能力

| 能力 | 描述 |
|------------|-------------|
| **实时调试** | 阅读控制台日志，检查 DOM 元素，实时调试 JavaScript |
| **设计验证** | 将渲染出的页面与设计模型进行对比 |
| **表单验证** | 测试表单提交、输入验证和错误处理 |
| **网页应用测试** | 与已验证的应用程序（Gmail、Google Docs、Notion 等）进行交互 |
| **数据提取** | 从网页中抓取并处理内容 |
| **会话记录** | 将浏览器交互记录为 GIF 文件 |

### 站点级权限

Chrome 扩展可以管理每个网站的访问权限。通过扩展程序弹窗，可以随时为特定网站授予或取消访问权限。Claude Code 只会与你明确允许访问的网站进行交互。

### 工作原理

Claude Code 在可见窗口中控制浏览器，你可以实时查看每一步操作。遇到登录页面或验证码（CAPTCHA）时，Claude 会暂停，等你手动处理后再继续。

### 已知的局限性

- **浏览器支持**：Chrome 和 Edge；Claude Code 也可以在其他基于 Chromium 的浏览器中运行，如 Brave、Arc、Vivaldi 和 Opera
- **WSL**：在 Windows Subsystem for Linux 中不可用
- **第三方供应商**：不支持 Bedrock、Vertex 或 Foundry API 提供程序
- **Service Worker 空闲**：长时间会话中，Chrome 扩展的 Service Worker 可能会进入空闲状态

> **提示**：Chrome 集成是一个测试版功能。浏览器支持可能在后续版本中得到扩展。

---

## 远程控制

远程控制功能允许你通过手机、平板电脑或任何浏览器继续在本地运行的 Claude Code 会话。你的本地会话仍会在本地设备上继续运行——数据不会传输到云端。该功能适用于 Pro、Max、Ultra、Team 和 Enterprise 计划（版本 v2.1.51 及以上）。如果你的访问权限由 Enterprise 自定义角色管理，那么你需要一个同时具备云端会话权限和**Claude Code 远程控制**权限的角色。

远程控制已经**不再属于研究阶段**了——这一标签在 2026 年第 34 周被取消。现在，任何运行 `claude remote-control` 的机器在 Claude 应用程序的“代码”选项卡中都会以“设备卡”的形式出现，这样你就可以直接从手机上启动该机器的会话，而无需先在该机器上启动会话后再进行连接。

### 开始远程控制

**通过命令行**：

```bash
# Start with default session name — 使用默认会话名启动
claude remote-control

# Start with a custom name — 使用自定义名称启动
claude remote-control --name "Auth Refactor"
```

**在会话中**：

```
/remote-control
/remote-control "Auth Refactor"
```

**可用的标志**：

| 选项 | 描述 |
|------|-------------|
| `--name "title"` | 便于识别的自定义会话标题 |
| `--verbose` | 显示详细的连接日志 |
| `--settings <file>` | 在服务器启动的每个会话中应用设置文件（v2.1.321）。如果文件发生变化，则直到你重启 `claude remote-control` 之前都不会开始新的会话。将文件放在 `remote-control` 之后：在动词前放置 `--settings` 会导致 Remote Control 拒绝启动 |

> **注释（v2.1.300）**：`claude remote-control` 不再接受 `--sandbox` 或 `--no-sandbox`（它们根本没有任何效果；现在传递任何值都会引发错误）。若要对远程控制会话进行沙箱处理，就在设置文件中设置 `sandbox.enabled`。

> **退出状态与分享链接（v2.1.325）**：更新日志还指出，当 `claude remote-control` 自行停止运行时，其状态为 4（单会话运行时仍为 0）；当无法注册时，状态为 69，因此服务管理器可以重新启动它；不过远程控制文档中尚未列出这些状态代码。如果连接的会话有共享链接，而 Claude Code 无法检测到该链接，那么当 `/resume` 和 `/teleport` 打开新的对话时，远程控制功能就会失效，而拥有该链接的人则仍能看到这些对话；此时可以运行 `/remote-control` 来建立新的对话。远程控制文档中，共享链接的检测版本为 v2.1.324；更新日志中则指出该功能在 v2.1.325 中才被支持。

### 连接到会话

从其他设备连接的三种方式：

1. **会话链接地址** — 会话开始时被打印到终端上；可在任何浏览器中打开
2. **二维码** — 开始显示可扫描的二维码后按下 `spacebar` 键
3. **按名字查找** — 在 claude.ai/code 或 Claude 移动应用（iOS/Android）中浏览你的会话

在 claude.ai/code（v2.1.345）版本中：在大多数新的云控制和远程控制会话中，运行中的子代理会拥有自己的消息框；而远程控制功能则需要使用 v2.1.339 或更高版本的 Claude Code（更新日志）。在支持快速模式的会话中，模型菜单中有“快速模式”开关，该功能要求会话版本为 v2.1.340 或更高。在服务器模式或桌面应用中，使用该开关代替 `/fast on`，并且先检查成本，因为该设置会立即生效（[远程控制限制](https://code.claude.com/docs/en/remote-control#limitations)）。

### 安全

- 你的机器上没有打开任何入站端口
- **仅通过 TLS 的出站 HTTPS**
- **范围化凭据** — 多个短暂且范围有限的标记
- **会话隔离** — 每个远程会话都是独立的

### Remote Control 与 Claude Code 网页版

| 方面 | 远程控制 | Claude Code 网络代码 |
|--------|---------------|-------------------|
| **执行** | 在你的机器上运行 | 在 Anthropic 云端运行 |
| **本地工具** | 完全访问本地 MCP 服务器、文件和 CLI | 没有本地依赖 |
| **使用场景** | 从其他设备继续进行本地工作 | 从任何浏览器重新开始 |

### 限制

- 每个交互式 Claude Code 进程可以远程连接一次——服务器模式（`claude remote-control`）可以同时处理多个连接（`--capacity`，默认 32 个）
- 终端必须在主机上保持开启状态
- 如果网络无法连接，服务器模式会在约 10 分钟后退出；交互式会话会继续重试，并在网络恢复时重新连接
- 会话会保留在启动它的文件夹中；连接的客户端无法将其移动到其他文件夹中（v2.1.321）

### 使用场景

- 在远离办公桌的地方，通过手机或平板电脑控制 Claude Code
- 使用更丰富的 claude.ai 界面，同时保持本地工具运行
- 利用完整的本地开发环境，随时进行快速代码审查

### 推送通知（v2.1.110）

当远程控制功能处于开启状态，且 `/config` 中的“Claude 决定后推送”功能被启用时，Claude 就可以向你的手机发送移动推送通知——例如，当某个长期任务完成或需要你输入意见时。

为了实现：
1. 激活远程控制：`/remote-control` 或 `claude --rc`
2. 打开 `/config`，并启用**当 Claude 决定时推送**功能

推送通知需要订阅 Claude 服务以及 Claude 移动应用。

### 禁用远程控制（`disableRemoteControl`，v2.1.128+）

团队或企业计划下的管理员可以通过 `disableRemoteControl` 设置完全禁用远程控制功能。当 `true` 被设置为 1 时，`claude remote-control` 和 `/remote-control` 都无法启动。

```json
{
  "disableRemoteControl": true
}
```

将其设置为**管理/策略**设置（例如在 macOS 中为 `/Library/Application Support/ClaudeCode/managed-settings.json`），以实现针对每个设备的强制执行。从 v2.1.339 开始，即使更高层级设置中指定了 `false`，任何设置范围内设定的 `true` 仍然有效。因此，若希望恢复远程控制原来的功能，就需从设置文件中移除 `disableRemoteControl: true`（参见设置说明与更新日志）。当需要在整个组织范围内强制实现仅本地执行时，此功能非常有用。

> **Auto-connect 优先处理（v2.1.339）**：当适用于你的自动连接功能处于开启状态时，Claude Code 会在终端会话中提示用户开启远程控制功能。即使某些管理员在 MDM 策略或 `managed-settings.json` 文件中将 `remoteControlAtStartup` 设置为 `true`，他们仍然会开启该功能；而那些选择关闭该功能的开发者同样会看到远程控制功能被开启。该设置仅在服务器管理模式下存在，对于选择关闭自动连接的开发者来说，自动连接功能将被关闭；而对于那些没有选择关闭的开发者来说，自动连接功能则仍然可用（参见远程控制说明）。

> **当远程控制通过 API 密钥等级被自动禁用时（v2.1.139）**：当满足其中任何一项条件时，远程控制就会**被悄悄禁用**，即使你同时使用了 claude.ai 登录方式：
>
> - `ANTHROPIC_API_KEY`
> - `ANTHROPIC_AUTH_TOKEN`
> - `apiKeyHelper` (settings.json)
>
> 相同的条件会使 [`/schedule`](#定时任务)、claude.ai MCP 连接器以及通知设置功能失效——四个与 claude.ai 相连的界面都会关闭，因为 OAuth 登录是有效的认证方式。需要取消 API 密钥的设置（或选择 Pro/Max/Ultra OAuth 级别），才能使用这些功能。

---

## 网页会话

Web 会话允许你在 claude.ai/code 浏览器中直接运行 Claude Code，或者通过 CLI 创建 Web 会话。

### 创建网页会话

```bash
# Create a new web session from the CLI — 从 CLI 新建网页会话
claude --cloud "implement the new API endpoints"   # --remote is a deprecated alias — 该别名已弃用
```

这将启动一个在 claude.ai 上的 Claude Code 会话，你可以通过任何浏览器访问该会话。

### 在本地恢复网页会话

如果你在网页上开始了一个会话，想在本地继续它：

```bash
# Resume a web session in the local terminal — opens a picker of your web sessions — 在本地终端恢复网页会话，打开网页会话选择器
claude --teleport
```

或者从交互式 REPL 中进入：

```text
/teleport
```

`/tp` 是 `/teleport` 的别名。两者都需要订阅 claude.ai 服务。云会话
显示 `/teleport` 提示，说明如何继续本地操作（v2.1.223）。如果云会话被压缩了，那么只有摘要信息会显示出来——之前所包含的消息则不会被复制到你的终端中（自 v2.1.311 起，Claude Code 会提醒这一点）。如果 `claude --teleport` 输出 `was not checked out`，那么停止 Claude 在你的 checkout 过程中仍在执行的所有命令，然后在自己的终端中运行它输出的 git 命令；从 v2.1.330 开始，它只是输出命令，而不实际执行这些命令。使用 `-p` 时，系统会直接退出，直到你更改设置为止（更新日志）。

> **来自更新日志**：v2.1.223 更新日志中提到了一种名为 `claude --teleport <session id>` 的参数形式，该参数会直接指向一个已知的会话。CLI 参考文档中仅描述了最基本的参数形式，因此除非你已持有会话 ID，否则建议使用 `claude --teleport`。

### 使用场景

- 开始操作一台机器，然后继续处理另一台机器
- 与团队成员分享会话链接
- 使用网页界面进行可视化差异审查，然后切换到终端进行执行

---

## 桌面应用

Claude Code Desktop 是独立的桌面应用，支持以可视化方式审查差异、并行运行多个会话以及集成连接器。提供 macOS 和 Windows 版本，另有 Linux 测试版（Pro、Max、Ultra、Team 和 Enterprise 套餐）。

### 安装

从 [claude.ai](https://claude.ai) 下载，适用于你的平台：
- **macOS**：通用版本（Apple Silicon 和 Intel）
- **Windows**：提供 x64 和 ARM64 安装程序
- **Linux**（测试版）：使用 apt 安装；参见 [Linux 上的 Claude 桌面](https://code.claude.com/docs/en/desktop-linux)

请参阅 [桌面快速入门](https://code.claude.com/docs/en/desktop-quickstart) 以获取设置说明。

### 从 CLI 移交会话

将当前的 CLI 会话转移到桌面应用上：

```
/desktop
```

`/desktop` 和 `claude --desktop` 需要从你的终端中获取，需要订阅 Claude 服务，并且在 WSL 之外在 macOS、Windows 和 Linux 上运行。针对 Arm64 架构的 Windows 系统，需要版本 v2.1.334 以上；而 Linux 系统则需要版本 v2.1.335 以上，并且需要图形化桌面界面。在 Linux 上，这些功能无法通过 Docker、SSH 或后台会话来实现。此外，这些功能也无法通过 API 密钥认证、Amazon Bedrock、Google Cloud 的代理平台或 Microsoft Foundry 来使用。

### 核心特性

| 功能 | 描述 |
|---------|-------------|
| **不同视角** | 逐文件进行可视化审查，并附有内嵌评论；Claude 会阅读这些评论并进行修改 |
| **应用预览** | 自动启动开发服务器，并内置浏览器以便实时验证 |
| **监控 PR** | **Auto-fix** 让 Claude 修复未通过的 CI 检查并处理审查意见。**Merge when ready** 会开启 GitHub 自动合并（在本地会话中默认采用 squash 合并，除非目标分支使用合并队列）。这两个选项都在会话 **Changes** 卡片中拉取请求的 **⋮** 菜单里 |
| **并行会话** | 侧边栏中有多个会话；在提示词框下方点击**工作树**按钮，即可为某个会话创建独立的 Git 工作树（默认情况下是关闭的） |
| **定时任务** | 在应用打开时持续运行的重复任务（每小时、每天、工作日、每周） |
| **丰富的渲染效果** | 代码、Markdown 格式以及带有语法高亮的图表显示；GitHub-Flavored-Markdown 任务列表复选框（`- [ ]` / `- [x]`）在版本 v2.1.149 及以上版本中会以复选框的形式呈现 |

### 应用预览配置

配置 `.claude/launch.json` 中的开发服务器行为：

```json
{
  "version": "0.0.1",
  "configurations": [
    {
      "name": "my-app",
      "runtimeExecutable": "npm",
      "runtimeArgs": ["run", "dev"],
      "port": 3000
    }
  ]
}
```

### 连接器

连接外部服务以获得更丰富的上下文：

| 连接器 | 能力 |
|-----------|------------|
| **GitHub** | PR 监控、问题跟踪、代码审查 |
| **Slack** | 通知，渠道上下文 |
| **Linear** | 问题跟踪，冲刺管理 |
| **Notion** | 文档管理，知识库访问 |
| **Asana** | 任务管理，项目跟踪 |
| **日历** | 了解日程安排和会议背景 |

> **注意**：远程（云）会话无法使用连接器。

### 远程和 SSH 会话

- **远程会话**：在 Anthropic 云基础设施上运行；即使应用关闭也能继续使用。可通过 claude.ai/code 或 Claude 移动应用访问
- **SSH 会话**：通过 SSH 连接到远程机器，同时能够完全访问远程文件系统和相关工具。必须在远程机器上安装 Claude Code

### 桌面应用中的权限模式

桌面应用程序支持与 CLI 相同的权限模式：

| 模式 | 行为 |
|------|----------|
| **手动**（默认） | 审核并批准每一项编辑和指令 |
| **接受修改** | 文件编辑自动通过；命令需要手动审批 |
| **Plan** | 在做出任何更改之前，需进行审查程序 |
| **自动** | 无需常规提示即可运行；后台分类器会先对操作进行检测 |
| **旁路权限** | 自动执行（仅限沙箱环境，由管理员控制） |

### 企业功能

- **管理控制台**：组织的控制代码选项卡访问与权限设置
- **MDM 部署**：在 macOS 上通过 MDM 部署，在 Windows 上通过 MSIX 部署
- **SSO 集成**：组织成员需要单点登录
- **托管设置**：集中管理团队配置和模型可用性

---

## 任务列表

任务列表功能能够实现持续的任务跟踪，即使对话历史被压缩以适应上下文窗口时，任务跟踪仍然有效。

### 切换任务列表

按下 `Ctrl+T` 可以在会话期间开启或关闭任务列表视图。

### 持久任务

任务在上下文合并过程中仍然有效，这样在对话上下文被裁剪时，长期运行的工作项就不会丢失。这对于复杂的多步骤实现来说特别有用。

### 命名任务目录

使用 `CLAUDE_CODE_TASK_LIST_ID` 环境变量来创建可在不同会话间共享的命名任务目录：

```bash
export CLAUDE_CODE_TASK_LIST_ID=my-project-sprint-3
```

这使得多个会话能够共享同一个任务列表，因此适用于团队工作流程或多会话项目。

---

## 提示词建议

提示词建议会根据你的 Git 历史记录和当前对话上下文，显示灰色的示例命令。

### 工作原理

- 建议会以灰色文字的形式出现在输入提示下方
- 按 `Tab` 或 `Right arrow` 将建议输入到提示框中，然后按 `Enter` 提交
- 开始输入以取消它
- 这些建议是考虑到上下文的，它们基于 git 历史记录和对话状态来制定
- **VS Code (v2.1.325)**：当 Claude 回复后，扩展面板会在空白提示框中以灰色斜体显示建议的下一个提示内容。点击 `Tab` 即可将其转换为可编辑文本，然后发送；如果在接受之前点击 `Enter`，则不会发送该建议。每个建议都包含一段简短的后台请求，该请求会计入你的计划使用限制或 API 费用中

### 禁用提示词建议

```bash
export CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION=false
```

或者将 `promptSuggestionEnabled` 设置为 `false`，通过设置文件来实现；或者关闭 `/config` 中的**提示词建议**功能。在 VS Code 中，则通过 `~/.claude/settings.json` 来设置：这样新的对话就不会再显示建议了，而打开的对话则需要在运行**开发者：重新加载窗口**后才会显示建议。`CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION` 的设定优先级高于其他设置，因此如果将其设置为 `true`，那么就可以将其改回 `false`。

---

## Git 工作树

Git 工作树允许你在独立的工作树中启动 Claude Code，从而可以在不同分支上并行工作，而无需进行暂存或切换操作。

### 从工作树开始

```bash
# Start Claude Code in an isolated worktree — 在独立工作树中启动 Claude Code
claude --worktree
# or — 或者
claude -w
```

### 工作树位置

工作树被创建了：
```
<repo>/.claude/worktrees/<name>
```

### 用稀疏检出处理 monorepo

使用 `worktree.sparsePaths` 设置在单仓库中执行稀疏检查点操作，从而减少磁盘占用和克隆时间：

```json
{
  "worktree": {
    "sparsePaths": [".claude", "packages/my-package", "shared/"]
  }
}
```

包含 `.claude`，这样每个工作树就能获得仓库的 `.claude/settings.json` 和 `.claude/rules/`。

### 基础分支引用（`worktree.baseRef`）

**`worktree.baseRef`**（版本 v2.1.133） — 控制 `claude --worktree` 是从 `origin/<default>` 分支，还是从本地 `HEAD` 分支。

- `"fresh"`（默认设置）——从 `origin/<default-branch>` 分支出发，忽略未推送的本地提交。**这相当于恢复了 v2.1.128 中的行为**，因此那些在 v2.1.128 之后依赖本地-HEAD 分支的用户必须重新选择使用本地分支方式。
- `"head"` — 从本地 `HEAD` 分支出发，保留未推送到远程的提交。

位于 `~/.claude/settings.json` 处：

```json
{ "worktree": { "baseRef": "head" } }
```

### 后台会话隔离（`worktree.bgIsolation`）

**`worktree.bgIsolation`**（版本 v2.1.143）用于控制后台会话（例如来自 `/bg`、`claude --bg` 或 Agent View 的会话）是创建自己的工作树，还是直接编辑前景工作副本。

- *(默认)* — 后台会话在 `<repo>/.claude/worktrees/` 下创建一个独立的工作树，与 `--worktree` 的方式相同。
- `"none"` — 后台会话可以直接编辑当前工作副本。当工作树不太实用时（例如，有大量的原生构建文件），或者需要后台代理来协调与前景会话的编辑操作时，就可以使用这种方式。

```json
{ "worktree": { "bgIsolation": "none" } }
```

权衡点：`"none"` 消除了工作树隔离带来的安全机制——来自后台和前台会话的并发编辑可能会在实时工作副本中引发合并冲突。

### 工作树工具与钩子

| 项目 | 描述 |
|------|-------------|
| `EnterWorktree` | 用于进入工作树的工具；在 v2.1.157 中，可以在会话过程中在 Claude 管理的工作树之间切换 |
| `ExitWorktree` | 用于退出并清理当前工作树的工具 |
| `WorktreeCreate` | 当工作树被创建时，钩子事件会被触发。让钩子打印出真实的路径：Claude Code 会拒绝那些经过仓库根目录下的符号链接的路径，从 v2.1.325 开始，`EnterWorktree` 也如此 |
| `WorktreeRemove` | 当工作树被移除时，钩子事件被触发 |

从 v2.1.157 开始，由 Claude 管理的工作树在代理任务完成后会被解锁，因此 `git worktree remove`/`prune` 可以清理这些工作树。对于由 `-p` 进行的非交互式运行，[工作树文档](https://code.claude.com/docs/en/worktrees#clean-up-worktrees) 表示 Claude 不会清理这些工作树；Claude Code 则会保持在创建时施加的锁定状态，直到后续会话中的“陈旧锁定清理”操作将其解除。

> **独立工作树拒绝执行某些 git 命令（v2.1.325）**：更新日志还指出，现在对于孤立的工作树会话或代理，将拒绝执行 `git bisect run`、`git maintenance register|start` 和 `scalar` 的设置命令，同时会告知哪些命令仍然有效。不过工作树的文档中并未提及这一点。

### 自动清理

当你退出交互式工作树会话，且工作树没有任何更改时，Claude 会自动删除该工作树及其分支（优先保留有名称的会话）。如果工作树有更改或新的提交，或者该工作树中还有另一个带有新提交的分支（自 v2.1.304 起），Claude 会询问是否保留该工作树。非交互式的 `-p` 运行方式则会让工作树保持原状。

### 使用场景

- 在特性分支上工作，同时保持主分支不变
- 独立运行测试，而不影响工作目录
- 在临时环境中尝试实验性改变
- 在单仓库中设置特定于稀疏结账的包，以加快启动速度

---

## 沙箱隔离

沙箱机制为 Claude Code 执行的 Bash 命令提供了操作系统级别的文件系统和网络隔离功能。这与权限规则相辅相成，从而又增加了一层安全保障。

### 启用沙箱环境

**斜杠命令**（在**模式**选项卡上选择自动允许或常规权限；本次项目会将你的选择保存至 `.claude/settings.local.json`）：
```text
/sandbox
```

**设置文件**（所有项目）：将 `"sandbox": { "enabled": true }` 设置为 `~/.claude/settings.json`。

**每次会话时**，无需编写设置文件：
```bash
claude --settings '{"sandbox": {"enabled": true}}'
```

> 没有 `claude --sandbox` / `--no-sandbox` 标志。从 v2.1.300 开始，将其传递给 `claude remote-control` 会引发错误。

> **开启沙箱后，不再出现提示信息了（根据设置说明，这是 v2.1.324 的新功能；更新日志中则标注为 v2.1.325）**：现在，`sandbox.autoAllowBashIfSandboxed` 默认值为 `false`，因此沙箱中的 Bash 命令会遵循常规的权限流程，其权限设置则由允许规则和权限模式来决定。`/sandbox` 的**模式**选项卡就代表这种常规权限模式；上述设置文件和每个会话的示例都基于这种模式来配置。要在没有权限提示的情况下运行沙箱环境中的命令（自动允许模式），也需要在 `sandbox` 块中设置 `"autoAllowBashIfSandboxed": true`，比如 `claude --settings '{"sandbox": {"enabled": true, "autoAllowBashIfSandboxed": true}}'`。在管理设置中，将其添加到最高级别的管理源的 `sandbox` 块中。
>
> 自动允许仍有限制。无法在沙箱中运行的命令会走常规权限流程。`deny` 规则和 `Bash(git push *)` 等限定内容的 `ask` 规则仍然有效。对沙箱内的命令，系统会跳过仅指定 `Bash` 的询问规则，但规划模式例外，从 v2.1.345 起自动模式也例外。从 v2.1.345 起，如果命令指向 `Read` 或 `Edit` 拒绝规则覆盖的路径，即使该路径已列入 `allowRead`，也可能需要确认或被阻止。对关键路径执行 `rm` 或 `rmdir` 时适用常规权限流程。Monitor 工具执行的命令不会自动获批。`CLAUDE_CODE_SUBPROCESS_ENV_SCRUB` 会关闭自动允许。一些沙箱模式下的命令，比如 `FOO=bar npm test`、`make CC=clang` 或 `eval "ls"`，同样会经过常规的权限审批流程，具体由你的允许规则和权限模式来决定。在规划模式下，自动允许并不会增加审批的复杂度。[自动允许的命令仍然可以询问](https://code.claude.com/docs/en/sandbox-reference#commands-auto-allow-can-still-ask-about) 的详细列表可以参考相关说明。
>
> **自动允许和自动模式（v2.1.345）**：“自动允许”是一种沙箱模式，而“自动模式”则是一种权限模式。从 v2.1.345 开始，“自动允许”模式不再对命令进行审批：分类器会像处理其他命令一样处理这些沙箱中的 Bash 命令，而每个 Bash 命令都适用基本的 `Bash` 询问规则。如果所有命令都处于自动模式，那就取消该规则，或者将命令范围限定为特定的命令，比如 `Bash(git push *)`。在之前的版本中，那些自动允许通过的命令可以跳过分类器（[权限与沙箱机制如何相互作用](https://code.claude.com/docs/en/permissions#how-permissions-interact-with-sandboxing)）。

### 沙箱配置

| 设置项 | 描述 |
|---------|-------------|
| `sandbox.enabled` | 启用或禁用沙箱模式 |
| `sandbox.failIfUnavailable` | 当沙箱环境无法启动时，就不启动 Claude，而是继续无沙箱运行——不过在 Anthropic 托管的环境中，会话仍然可以启动（参见相关设置）。Claude Code 在网页上、云端的计划任务以及 Cowork 云会话则能够正常启动（版本 v2.1.325）：这种托管容器没有命令沙箱限制。没有这个密钥的话，[设置参考](https://code.claude.com/docs/en/settings-reference#sandbox-failifunavailable) 表示 Claude Code 会执行未受沙箱保护的命令；changelog v2.1.328 指出，下一个受沙箱保护的 Bash 命令无法执行，且该沙箱在当前会话中处于关闭状态 |
| `sandbox.autoAllowBashIfSandboxed` | 在没有权限提示的情况下运行沙箱化的 Bash 命令（自动允许模式）。根据设置说明，从 v2.1.324 开始就采用默认 `false` 模式（更新日志中在 v2.1.325 中也有提及），因此沙箱化的命令会经过你的允许规则和权限设置；关于仍然会显示 `true` 提示的情况，请参考上面的说明。从 v2.1.345 开始，自动模式下不再会批准这些命令 |
| `sandbox.filesystem.allowWrite` | 允许写入访问的路径 |
| `sandbox.filesystem.allowRead` | 允许读取访问的路径 |
| `sandbox.filesystem.denyRead` | 无法获得读取权限的路径 |
| `sandbox.network.allowedDomains` | Bash 启动的进程可以访问这些域（支持 `*.` 通配符） |
| `sandbox.network.deniedDomains` | 即使使用 `allowedDomains` 通配符也能阻止的域名（v2.1.113+） |
| `sandbox.network.strictAllowlist` | (v2.1.219) 在无需提示的情况下，拒绝执行沙箱命令的非允许主机 |
| `sandbox.enableWeakerNetworkIsolation` | 在 macOS 上启用更弱的网络隔离 |
| `sandbox.bwrapPath` | (v2.1.133+，Linux/WSL) `bubblewrap` 二进制文件的路径。仅包含管理设置；应使用绝对路径，因为 Claude Code 会使用相对路径。默认情况下为未设置状态，因此 Claude Code 会在 `PATH` 上找到 `bwrap`（[设置参考](https://code.claude.com/docs/en/settings-reference#sandbox-bwrappath)）；changelog v2.1.346 指出，在 Linux 上，沙箱会启动系统的 `bwrap`，即使其他进程先使用 `PATH`，而这种管理设置会选择另一个选项。 |
| `sandbox.socatPath` | (v2.1.133+，Linux/WSL) `socat` 二进制文件的路径。仅包含管理设置；应使用绝对路径，因为 Claude Code 会使用相对路径。默认情况下为未设置状态，因此 Claude Code 会在 `PATH` 上找到 `socat`（[设置参考](https://code.claude.com/docs/en/settings-reference#sandbox-socatpath)）；changelog v2.1.346 指出，在 Linux 上，沙箱会启动系统的 `socat`，即使其他进程先使用 `PATH`，而这种管理设置会选择另一个选项。 |
| `sandbox.credentials` | (v2.1.187+) 阻止从凭据文件和秘密环境变量中读取沙箱化的命令。自 v2.1.341 起，Claude Code 默认还会隐藏常见的凭据存储位置；`preset` 键可以控制这些存储位置（详见 [默认隐藏的凭据](#默认隐藏的凭据v21341)）。 |
| `sandbox.allowAppleEvents` | (v2.1.181+，macOS) 选择启用功能，让沙箱中的命令能够发送 Apple 事件。 |
| `sandbox.filesystem.disabled` | (v2.1.216+) 完全跳过文件系统的隔离机制，同时仍保持网络隔离功能——当文件沙箱机制导致工具无法正常运行时，这种设置非常有用，因为网络流量控制仍需生效。该设置只能由用户设置、管理设置或 `--settings` 来启用；项目设置无法设置它。 |
| `sandbox.excludedCommands` | `Bash(...)` 规则语法中的命令模式，比如 `"docker compose *"`，这些命令在沙箱之外执行，并遵循常规的权限流程——但前提是你的输入包含了 Bash 调用中的所有命令（单独的 `docker compose *` 输入则会使 `npm ci && docker compose build` 处于沙箱状态）。还有一些模式，比如 `sudo`、`cd`、重定向或 heredoc 等，即便如此仍会处于沙箱状态（v2.1.314 修正了相关描述）。从 v2.1.309 开始，当沙箱处于启用状态但无法运行时，在将内容写入沙箱的写入列表路径之前，会询问用户 |
| `sandbox.allowNestedUserNamespaces` | (v2.1.305+，Linux/WSL2) 允许沙箱化的命令创建用户命名空间（如 Chromium/Electron 沙箱、嵌套的包装层、`unshare`）。这会消除安全边界；该机制仅可在用户设置或管理设置中生效，或采用 `--settings` 方式实现。对于无 root 的 Podman，则使用 `excludedCommands` |
| `sandbox.allowManagedExcludedCommandsOnly` | (v2.1.345，管理设置）通过此功能，只有管理员才能将命令从沙箱中排除（来自更新日志；当前设置中尚未列出此选项） |
| `sandbox.allowNewRepositories` | (v2.1.346+ 版本，macOS 系统；由用户或系统管理设置）允许沙箱化的命令在工作目录内新建两个层级的新文件夹中克隆或创建 Git 仓库，比如 `lib` 或 `vendor/lib`；而以点开头的路径，比如 `.build/lib`，则会被阻止。开启此功能会削弱沙箱效果。默认设置为 `false`，此时将沙箱化的 `git clone` 放入工作目录中的新文件夹时可能会失败，失败原因为 `Operation not permitted` |

**Linux/WSL 二进制路径**（v2.1.133+）—在管理模式下，将 Claude Code 指向非标准安装位置：

```json
{
  "sandbox": {
    "bwrapPath": "/opt/bubblewrap/bin/bwrap",
    "socatPath": "/opt/socat/bin/socat"
  }
}
```

> **当沙箱无法启动时（Linux 和 WSL，v2.1.341）**：Claude Code 现在会说明具体原因（据更新日志）。输入 `/status`，查看 **Sandbox not running** 一行列出的原因（v2.1.327+）。当沙箱缺少必需程序时，`/sandbox` 只显示 **Dependencies** 选项卡，其中会标出缺失的程序，也可能报告 Ubuntu 对 bubblewrap 的 AppArmor 限制。安装所需程序或解决限制问题后，重启 Claude Code。

> **v2.1.345 和 v2.1.346 的沙箱变更（更新日志）**：在 macOS 和 Linux 上，沙箱机制会使 Claude Code 自身的程序处于只读状态。因此，如果你的项目安装了 Claude Code 或 Agent SDK，请在外沙箱环境中运行 `npm ci` 或更新该软件包（v2.1.346）。沙箱机制还会在你的 `PATH` 上查找 `@anthropic-ai/sandbox-runtime`；如果 Java 工具无法连接网络，则使用 `--prefix ~/.npm-global` 重新安装它（v2.1.345）。

`deniedDomains` 覆盖宽泛通配符的示例（v2.1.113+）：

```json
{
  "sandbox": {
    "network": {
      "allowedDomains": ["*.example.com"],
      "deniedDomains": ["evil.example.com"]
    }
  }
}
```

通配符可以允许 `example.com` 上的所有内容通过，但 `deniedDomains` 仍然会阻止那些被明确指定的主机。

> **注意**（v2.1.243）：沙箱化的 Bash 工具中的权限提示**不再列出允许的网络主机**。Claude 会直接尝试执行请求，而你需要逐个批准新出现的每个主机——因此不要期望提示信息会提前显示允许列表。同一份发布说明还停止了网络违规详情的显示，当被阻止的命令成功执行后，`0` 退出，因此看似成功的操作仍然会报告被阻止的内容。

### 默认隐藏的凭据（v2.1.341）

在 macOS、Linux 和 WSL2 上，沙箱模式默认会隐藏那些被沙箱命令使用的常见凭据位置：`~/.ssh`（除了 `known_hosts`、`allowed_signers` 以及最多 100 个 `*.pub` 文件）、`~/.aws`、`~/.config/gcloud`、`~/.azure`、`~/.okta`、`~/.vault-token`、Terraform 的 `~/.terraform.d/credentials.tfrc.json` 和 `~/.terraformrc`、`~/.gnupg`，以及 Claude Code 自身的登录 token 文件。对于 npm、GitHub CLI、HTTPS 下的 Git、Docker 和 Kubernetes 的凭据信息仍然可以清晰阅读，不过环境变量则未被包含在内。

- 该列表仅适用于沙箱中的命令。Claude 的 Read 工具以及未处于沙箱中的重试操作仍然可以访问这些位置；若需阻止 Read 工具访问，可添加如 `Read(~/.aws/**)` 这样的拒绝规则。
- 如果通过 `sandbox.filesystem.disabled` 禁用文件系统隔离，或者在 Linux 和 WSL2 中设置 `CLAUDE_CODE_SUBPROCESS_ENV_SCRUB`，那么该列表就不适用了。如果通过 `filesystem.allowWrite` 或 `--add-dir` 赋予该位置读写权限，或者让 Claude Code 在其中运行，那么该位置也可以被读取。在 Linux 和 WSL2 中，命令可以读取在命令执行后创建或替换过的位置。
- 在 Linux 上，从 v2.1.346 开始，对隐藏的 `~/.ssh`、`~/.aws` 或 `~/.okta` 进行大多数沙箱命令写入操作都会引发错误；在此之前，这些操作则会被默默地忽略（更新日志）。
- 如果希望沙箱中的命令再次读取某个位置，就在用户设置中将该位置的路径明确指定为 `sandbox.filesystem.allowRead`。若要完全关闭该功能，则将 `sandbox.credentials.preset` 设置为 `"none"`（默认值为 `"standard"`；仅由用户或系统管理设置决定）。
- Claude Desktop 的**代码**选项卡中的某些功能会让这些位置变得可阅读，即使使用 `"standard"` 模式也是如此。例如，从 v2.1.345 开始，当只有 Claude Desktop 的 `allowedWorkspaceFolders` 模式开启沙箱时，位于沙箱中的命令就可以再次读取保存的 SSH 和云登录信息了（更新日志）。哪些桌面会话会隐藏这些位置可能发生变化。因此，请在 `~/.claude/settings.json` 中，将需要隐藏的位置逐个以 `deny` 条目的形式添加到 `sandbox.credentials.files`，并将需要读取的位置逐个添加到 `sandbox.filesystem.allowRead`（参见 [Claude 桌面中的隐藏凭据](https://code.claude.com/docs/en/sandbox-reference#hidden-credentials-in-claude-desktop)）。

### 凭据掩码（v2.1.221、v2.1.224）

> **来自更新日志**：这些 `sandbox.credentials` 选项来自 v2.1.221 和 v2.1.224 的更新日志条目；相关设置参考内容尚未详细说明它们。

在 v2.1.221 之前，`sandbox.credentials` 对凭据文件只能执行 `deny`，因此沙箱内需要该凭据的命令会直接失败。`mode: "mask"` 让命令在不暴露密钥的前提下正常运行。沙箱中的进程读取的是用**哨兵值**替换了敏感信息的文件副本，沙箱代理在请求发往网络时才会换回真实值。

```json
{
  "sandbox": {
    "network": { "tlsTerminate": true },
    "credentials": {
      "files": [
        { "path": "~/.aws/credentials", "mode": "mask" }
      ]
    }
  }
}
```

| 能力 | 起始版本 | 功能说明 |
|---|---|---|
| `mode: "mask"` 用于凭据**文件** | v2.1.221 | 沙箱中的命令会读取一个哨兵值；代理服务器在出口时则替换成实际值。**仅适用于 Linux 和 WSL**——在 macOS 上，文件掩蔽功能会回退到 `deny` 方式。 |
| `extract` / `onExtractNoMatch` | v2.1.224 | 在结构化环境中，只屏蔽某个字段的值，而不是整个变量，然后确定当模式不匹配时会发生什么。 |
| `decode: "jwt"` 与 `maskClaims` | v2.1.224 | 解码 JWT，仅隐藏指定的声明，其余部分保持可读取。 |
| `awsPairs` / `sigv4` | v2.1.224 | 在替换真实访问密钥后，在代理服务器上重新签署 AWS SigV4 请求。 |

**两个容易被忽视的约束条件：**

- 所有掩码操作都需要 `network.tlsTerminate`——代理程序必须能够查看请求内部以替换相应值。
- 这些选项**仅**由用户设置、管理设置或 `--settings` 来启用。项目设置无法开启遮罩功能，也无法更改被遮罩的内容。

### 配置示例

```json
{
  "sandbox": {
    "enabled": true,
    "failIfUnavailable": true,
    "filesystem": {
      "allowWrite": ["/Users/me/project"],
      "allowRead": ["/Users/me/project", "/usr/local/lib"],
      "denyRead": ["/Users/me/.ssh", "/Users/me/.aws"]
    }
  }
}
```

### 工作原理

- Bash 命令在受限文件系统访问权限的沙箱环境中运行
- 网络访问可以被隔离，以防止意外的外部连接
- 与许可规则一起用于多层防御
- 在 `.claude` 设置、技能、代理、命令和钩子相关的写入操作被拒绝，这些目录也位于启动文件夹中（v2.1.325 中更新日志提到了这一点，而沙箱机制文档中的受保护路径列表目前还没有包含这些新增目录）
- 在 macOS 上，Seatbelt 会阻断所有网络连接，除了与沙箱代理的连接；而 `sandbox.enableWeakerNetworkIsolation` 则会削弱这种隔离效果，它仅适用于在 MITM `httpProxyPort` 代理下的 Go CLIs 等工具

### 使用场景

- 安全运行不可信或生成的代码
- 防止项目之外文件被意外修改
- 在自动化任务期间限制网络访问

---

## 托管设置（企业版）

管理设置使得企业管理员能够利用平台原生管理工具在整个组织中部署 Claude Code 配置。

### 部署方式

| 平台 | 方法 | 起始版本 |
|----------|--------|-------|
| macOS | 管理式 PLIST 文件（MDM） | v2.1.51+ |
| Windows | Windows 注册表 | v2.1.51+ |
| 跨平台 | 管理配置文件 | v2.1.51+ |
| 跨平台 | 管理式嵌入内容（`managed-settings.d/` 目录） | v2.1.83+ |

### 托管配置片段

从 v2.1.83 开始，管理员可以将多个管理设置文件部署到 `managed-settings.d/` 目录中。这些文件按字母顺序合并，从而让不同团队能够进行模块化配置。该目录位于系统目录中的 `managed-settings.json` 旁边（在 macOS 系统中为 `/Library/Application Support/ClaudeCode/`，在 Linux 系统中为 `/etc/claude-code/`，在 Windows 系统中为 `C:\Program Files\ClaudeCode\`）：

```
/etc/claude-code/managed-settings.d/
  00-org-defaults.json
  10-team-policies.json
  20-project-overrides.json
```

### 可用的托管设置

| 设置项 | 描述 |
|---------|-------------|
| `permissions.disableBypassPermissionsMode` | 设置为 `"disable"`，以防止用户启用绕过权限 |
| `availableModels` | 限制用户可以选择的模型种类 |
| `enforceAvailableModels` | (v2.1.175) 当 `true`、`availableModels` 允许列表也适用于“默认”模型时，如果配置的默认模型不在该列表中，Claude Code 就会回退到第一个被允许的模型。用户和项目设置无法再扩展管理的 `availableModels` 列表了。 |
| `allowedChannelPlugins` | 允许使用哪些通道插件的控制机制 |
| `autoMode.environment` | 配置可信基础设施以进入自动模式 |
| `workflowSizeGuideline` | (v2.1.219) 设置建议值 [动态工作流规模指南](#动态工作流)。可以从任何设置文件中读取，而不只是通过管理设置来设置；当设置该值后，**动态工作流大小**这一列将不会在 `/config` 上显示 |
| `wslInheritsWindowsSettings` | 仅适用于 Windows/WSL（v2.1.118+）：当 `true`、在 WSL 中运行的 Claude Code 继承来自 Windows 主机的管理设置时，通过注册表/MDM 部署的企业策略就能在 Windows 和 WSL 环境之间统一应用 |
| `parentSettingsBehavior` | (v2.1.133+，管理员模式) 控制 SDK 的 `managedSettings` 如何与父进程设置进行合并。`"first-wins"` 保留原有的优先级（冲突时以较早的设置为准）；`"merge"` 则进行深度合并。 |
| `permissions.webFetchAllowRulesSkipAsk` | (v2.1.345) Claude 能够无需询问即可获取你允许的网站，即使有规则要求必须询问其他网站的情况（来自更新日志；目前设置参考中并未提及这一点） |
| 定制政策 | 特定组织的权限和工具政策 |

> **在受管理的 `sandbox` 块中存在的无效值（自 v2.1.283 起无效，该版本在 v2.1.345 中发布）**：Claude Code 不再忽略它们，因此它们可以限制命令执行或阻止启动；`claude doctor` 列出了大多数此类值（更新日志）。它分别检查每个字段：被引号的 `"true"` 或 `"false"` 视为该布尔值，而 `/status` 则要求去掉引号；任何无效的布尔值，如果它改变了沙箱环境或其限制条件，比如 `enabled`，则视为 `true`；如果它使限制条件更宽松，比如 `allowUnsandboxedCommands`，则视为 `false`；无效的 `failIfUnavailable` 则被忽略；在 `credentials` 之外的列表中，比如 `excludedCommands`，无效的条目会被忽略，而其余条目则被保留。当 `network.deniedDomains` 或其中的任何条目无效时，被管理的 `network.allowedDomains` 则不会提供任何帮助；而当 `filesystem.denyRead`、`filesystem.denyWrite` 或其中的任何条目无效时，`filesystem.allowRead` 和 `filesystem.allowWrite` 则会被保留，直到你修正拒绝列表（[`sandbox` 中的无效值](https://code.claude.com/docs/en/managed-settings#invalid-values-inside-sandbox)）为止。

### 示例：macOS Plist

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
  "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>permissions</key>
  <dict>
    <key>disableBypassPermissionsMode</key>
    <string>disable</string>
  </dict>
  <key>availableModels</key>
  <array>
    <string>claude-sonnet-4-6</string>
    <string>claude-haiku-4-5</string>
  </array>
</dict>
</plist>
```

> **钥匙在个人资料中处于什么位置**：使用与 `com.anthropic.claudecode` 域中的 `managed-settings.json` 相同的顶级键（[文档](https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy)）。从 v2.1.341 开始，Claude Code 也能读取位于 `Settings` 键下的设置，但到了 v2.1.345 后，它又像在 v2.1.341 之前一样，不再考虑 `cleanupPeriodDays` 和 `desktopSessionCleanupPeriodDays` 了；请将这两个设置设置在 `Settings` 之外（更新日志）。

---

## 配置与设置

### 配置文件位置

1. **用户设置**：`~/.claude/settings.json`
2. **项目设置**：`.claude/settings.json` （登记入住）
3. **本地项目设置**：`.claude/settings.local.json` （未登记入住）
4. **托管设置**：系统目录中的 `managed-settings.json`（参见 [托管设置](#托管设置企业版)）

### 完整配置示例

**核心高级功能配置** (`.claude/settings.json`)：

```json
{
  "permissions": {
    "defaultMode": "manual"
  },
  "hooks": {
    "PreToolUse": [
      { "matcher": "Edit", "hooks": [{ "type": "command", "command": "~/.claude/hooks/eslint-fix.sh" }] }
    ],
    "PostToolUse": [
      { "matcher": "Write", "hooks": [{ "type": "command", "command": "~/.claude/hooks/security-scan.sh" }] }
    ]
  }
}
```

钩子脚本通过标准输入接收以 JSON 格式表示的工具输入（例如 `tool_input.file_path`）；不存在 `${file_path}` 的替换机制。MCP 服务器并非设置键——应在项目根目录的 `.mcp.json` 中定义它们：

```json
{
  "mcpServers": {
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": { "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}" }
    }
  }
}
```

**扩展配置示例：**

```json
{
  "permissions": {
    "defaultMode": "manual",
    "allow": ["Bash(git log:*)", "Read"],
    "deny": ["Bash(rm -rf:*)"]
  },

  "hooks": {
    "PreToolUse": [{ "matcher": "Edit", "hooks": [{ "type": "command", "command": "~/.claude/hooks/eslint-fix.sh" }] }],
    "PostToolUse": [{ "matcher": "Write", "hooks": [{ "type": "command", "command": "~/.claude/hooks/security-scan.sh" }] }],
    "Stop": [{ "hooks": [{ "type": "command", "command": "~/.claude/hooks/notify.sh" }] }]
  }
}
```

这种设置下的 GitHub MCP 服务器被置于 `.mcp.json` 中，如上图所示。

### 额外的用户设置

这些键被输入到 `~/.claude/settings.json`（或项目 `.claude/settings.json`）中，用于控制单个用户的互动行为：

| 设置项 | 描述 |
|---------|-------------|
| `askUserQuestionTimeout` | 在空闲时间后自动继续未响应的 `AskUserQuestion` 对话框。在**v2.1.200**版本中，对话框默认不再自动继续——将此选项设置为可以重新启用定时自动继续功能。 |
| `enableArtifact` | 用户对 Artifact 工具的启用/禁用功能（v2.1.196）。 |
| `crossSessionInbound` | (v2.1.224) 如何处理传入的 [跨会话消息](#跨会话消息) 值——可以是 `"accept"`、`"hold"` 或 `"refuse"`。项目和本地值仅在 `accept < hold < refuse` 层级上采用更严格的处理方式时才会生效。从 v2.1.232 开始，这些值在 `/config` 中以“来自其他会话的消息”的形式呈现。 |
| `dialogExpiry` | (v2.1.224) 未回复的对话可以保持打开状态的时间长度。默认值为 `"5m"`；接受 `"60s"`、`"5m"`、`"10m"` 或 `"never"` 作为参数。由 `CLAUDE_CODE_USER_DIALOG_TIMEOUT_MS` 进行覆盖。自 v2.1.232 起，该参数以“对话过期时间”的形式在 `/config` 中显示。 |
| `modelPicker` | (v2.1.243) 选择 `/model` 选择器所显示的模型，可以按照自己的顺序和标签来排列。这是少数几种能够“替换”而非“合并”不同设置层值的设置方式——在比较中，范围最近的选项会优先被选中。 |
| `promptCacheTtl` | (v2.1.243) 选择主对话的提示词缓存生命周期。 |
| `subagentPromptCacheTtl` | (v2.1.243) 对于子代理的选择，以及主对话之外的其他请求也是如此。 |
| `modelPricing` | (v2.1.243) **管理设置。** 提供组织所约定的价格，因此 `/cost` 状态栏以及遥测信息中显示的也是这些价格，而非标价。 |
| `keybindingFlavor` | **自 v2.1.261 起被废弃，不再生效。** 提示词的词编辑键始终遵循 readline 的规范，就像 Bash 一样：`Ctrl+W` 会把字符删除到空白字符处；`Alt+F` 和 `Alt+D` 则会在单词末尾停止；标点符号则用于分隔单词。Claude Code 仍然接受这些键，因此设置该键的配置文件仍然有效。（在 v2.1.238 到 v2.1.260 中，它选择使用 `"classic"` 或 `"readline"`。） |
| `spellcheck` | (v2.1.235) 使用 `PATH` 中对应的 `aspell`、`hunspell` 或 `ispell` 来修正输入文本中的拼写错误，按此顺序尝试。对象值——`{"enabled": true, "language": "en_GB"}`——默认情况下会被忽略。**仅从用户设置、`--settings` 标志以及管理设置中获取信息**：项目中的 `.claude/settings.json` 或 `.claude/settings.local.json` 中的 `spellcheck` 块则被忽略。 |
| `bashOutputMaxChars` | (v2.1.261) Claude 能够直接接收的**成功**的 Bash 或 PowerShell 命令输出字符数最多为 128K。超过这个限制后，Claude 会将输出内容保存到文件中，同时 Claude 还能获得一个简短的预览以及文件路径。设置这个选项后，Claude Code 就会忽略 `BASH_MAX_OUTPUT_LENGTH` 参数。 |
| `taskOutputMaxChars` | （v2.1.261）**已在 v2.1.278 中被取代，现已失效。** 此设置原本限制 Claude 通过 `TaskOutput` 工具读取**后台任务**输出时，能以内联方式接收的字符数。v2.1.278 移除了 `TaskOutput` 工具，Claude 现在用 `Read` 读取后台任务的输出文件，因此该键和 `TASK_MAX_OUTPUT_LENGTH` 均不再生效。Claude Code 仍然接受该密钥，因此设置该密钥的设置文件仍然有效。 |
| `maxEffortLevel` | （v2.1.267）限制 Claude Code 可使用的最高推理强度，适用于所有服务提供商，包括 Bedrock、Vertex 和 Foundry。可以在顶层设置，也可以在 `modelSettings` 下为每个模型单独设置。用户仍可选择更低的级别。 |
| `bashEditDiffEnabled` | (v2.1.269) Bash 工具结果包含该命令修改过的文件的差异内容。 |
| `syncClaudeAiSkills` / `syncClaudeAiPlugins` | (v2.1.275) 将其设置为 `false`，即可选择不将你在 claude.ai 账户上启用的技能或插件同步到终端会话中。 |

### 备用模型（`fallbackModel`）

`fallbackModel` 设置允许你配置**最多三个**备用模型，在主模型过载或无法使用时按顺序尝试这些模型。

```json
{
  "fallbackModel": ["claude-opus-4-8", "claude-sonnet-4-6", "claude-haiku-4-5"]
}
```

从**v2.1.166**开始，`--fallback-model` 标志也适用于交互式会话（而不仅仅是无客户端的情况）。在出现问题时，Claude Code 会重试一次非可重试的错误；而认证、速率限制、请求大小以及传输相关错误则仍然会立即失败。

### 环境变量

通过环境变量覆盖配置：

```bash
# Model selection — 模型选择
export ANTHROPIC_MODEL=claude-opus-4-8
export ANTHROPIC_DEFAULT_MODEL=claude-opus-4-8   # (v2.1.236) Model new sessions start on. Unlike ANTHROPIC_MODEL, a /model pick still overrides it — and that pick persists across restarts — 新会话的初始模型。使用 /model 仍可覆盖此值，选择在重启后保留。ANTHROPIC_MODEL 的行为不同。
export ANTHROPIC_DEFAULT_OPUS_MODEL=claude-opus-4-8
export ANTHROPIC_DEFAULT_SONNET_MODEL=claude-sonnet-4-6
export ANTHROPIC_DEFAULT_HAIKU_MODEL=claude-haiku-4-5

# API configuration — API 配置
export ANTHROPIC_API_KEY=sk-ant-...

# Thinking configuration — 思考设置
export MAX_THINKING_TOKENS=16000
export CLAUDE_CODE_EFFORT_LEVEL=high   # low, medium, high, xhigh (Fable models, Opus 5.5, Sonnet 5.5, Haiku 5.5, Opus 5, Sonnet 5, Opus 4.8/4.7), or max — default is high on Opus 5 and Opus 4.8 (supported on Fable models, Opus 5.5, Sonnet 5.5, Haiku 5.5, Opus 5, Sonnet 5, Opus 4.8, Opus 4.7, Opus 4.6, Sonnet 4.6) — 为支持的型号选择推理强度，xhigh 仅适用于列出的部分模型，Opus 5 和 Opus 4.8 默认为 high

# Feature toggles — 功能开关
export CLAUDE_CODE_DISABLE_AUTO_MEMORY=1    # Disable auto memory (no auto memory files are created or loaded) — 禁用自动记忆，不创建或加载自动记忆文件
export CLAUDE_CODE_DISABLE_BACKGROUND_TASKS=true
export CLAUDE_CODE_DISABLE_CRON=1
export CLAUDE_CODE_DISABLE_GIT_INSTRUCTIONS=true
export CLAUDE_CODE_DISABLE_TERMINAL_TITLE=true
export CLAUDE_CODE_DISABLE_1M_CONTEXT=true
export CLAUDE_CODE_DISABLE_NONSTREAMING_FALLBACK=true
export CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION=false
export CLAUDE_CODE_ENABLE_TASKS=0          # Task tools are the default; 0 reverts to the legacy TodoWrite tool — 默认使用任务工具，设为 0 切回旧版 TodoWrite
export CLAUDE_CODE_SIMPLE=true              # Set by --bare flag — 由 --bare 参数设置

# MCP configuration — MCP 配置
export MAX_MCP_OUTPUT_TOKENS=50000
export ENABLE_TOOL_SEARCH=true

# Prompt caching — 提示词缓存
export ENABLE_PROMPT_CACHING_1H=1      # Request 1-hour cache TTL for all requests (default: 1h for the main conversation on a subscription, 5 min on API key / cloud providers) — 请求所有调用使用 1 小时缓存。默认情况下，订阅账户的主对话为 1 小时，API 密钥或云服务为 5 分钟。

# Task management — 任务管理
export CLAUDE_CODE_TASK_LIST_ID=my-project-tasks

# Agent teams (experimental) — 代理团队（实验性功能）
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1

# Subagent and plugin configuration — 子代理和插件配置
export CLAUDE_CODE_SUBAGENT_MODEL=sonnet
export CLAUDE_CODE_PLUGIN_SEED_DIR=./my-plugins
export CLAUDE_CODE_NEW_INIT=1

# Subprocess and streaming — 子进程与流式传输
export CLAUDE_CODE_SUBPROCESS_ENV_SCRUB="SECRET_KEY,DB_PASSWORD"
export CLAUDE_AUTOCOMPACT_PCT_OVERRIDE=80
export CLAUDE_STREAM_IDLE_TIMEOUT_MS=30000
export ANTHROPIC_CUSTOM_MODEL_OPTION=my-custom-model
export SLASH_COMMAND_TOOL_CHAR_BUDGET=50000

# Output and package manager (v2.1.129+) — 输出与包管理器
export CLAUDE_CODE_FORCE_SYNC_OUTPUT=1                      # Force synchronous output for terminals where auto-detect misses (Emacs eat, etc.) — 在自动检测失效的终端强制同步输出，例如 Emacs eat
export CLAUDE_CODE_PACKAGE_MANAGER_AUTO_UPDATE=1            # Enable background upgrades for Homebrew/WinGet installs — 为通过 Homebrew 或 WinGet 安装的版本开启后台升级
export CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY=1         # Opt in to /v1/models gateway discovery when ANTHROPIC_BASE_URL is set — 设置 ANTHROPIC_BASE_URL 时允许通过 /v1/models 发现网关模型

# Windows PowerShell tool (v2.1.143+) — default-on for Bedrock/Vertex/Foundry on Windows — Windows 上使用 Bedrock、Vertex 或 Foundry 时默认启用 PowerShell 工具
export CLAUDE_CODE_USE_POWERSHELL_TOOL=0                    # Disable the PowerShell tool entirely — 完全禁用 PowerShell 工具
export CLAUDE_CODE_POWERSHELL_RESPECT_EXECUTION_POLICY=1    # Honor system ExecutionPolicy instead of `-ExecutionPolicy Bypass` — 遵循系统的 ExecutionPolicy，不绕过执行策略

# Workload identity federation (v2.1.141+) — 工作负载身份联合
export ANTHROPIC_WORKSPACE_ID=ws_abc123                     # Scope the federated token to a specific workspace when the rule covers multiple — 一条规则覆盖多个工作区时，将联合令牌限制在指定工作区

# Stop hook safety cap (v2.1.143+) — Stop 钩子安全上限
export CLAUDE_CODE_STOP_HOOK_BLOCK_CAP=8                    # Max consecutive Stop-hook blocks before the session ends with a warning. Set 0 to disable the cap. — 达到 Stop 钩子连续阻止次数上限时，会话显示警告并结束。设为 0 取消上限。

# Session-wide spawn caps (v2.1.212) — 整个会话的创建数量上限
export CLAUDE_CODE_MAX_WEB_SEARCHES_PER_SESSION=200         # Cap on WebSearch tool calls per session, to stop runaway search loops. Default 200. — 每个会话最多调用 WebSearch 的次数，防止搜索无限循环，默认 200 次
export CLAUDE_CODE_WEB_SEARCH_REFILLS_PER_HOUR=100       # (v2.1.290) Refill rate for that budget, in calls/hour. Default 100 interactive, 0 (no refill) with -p. — 每小时补充的调用次数。交互模式默认 100 次，使用 -p 时默认 0 次，即不补充。

# Accessibility (v2.1.208) — 无障碍功能
export CLAUDE_AX_SCREEN_READER=1                            # Enable plain-text screen reader rendering mode. Same effect as --ax-screen-reader or "axScreenReader": true in user or managed settings (ignored in project/local settings since v2.1.305). — 启用适合屏幕阅读器的纯文本渲染。等同于所列启动参数或用户、托管设置。自 v2.1.305 起忽略项目和本地设置中的此项。

# Newer variables (v2.1.221–v2.1.234) — changelog-sourced; the CLI reference has no env-var section — 更新日志中新增的变量，CLI 参考手册没有环境变量章节
export CLAUDE_CODE_ENABLE_TODO_TOOLS=1                      # (v2.1.233) Restore the todo/task-tracking tools (TaskCreate/Get/Update/List, TodoWrite), which are available by default only on Claude 3.x models, Opus 4 through 4.7, Sonnet 4 through 4.6, and Haiku 4.5 (v2.1.268) — 恢复待办和任务跟踪工具。从 v2.1.268 起，只有原文列出的型号默认提供这些工具。
export CLAUDE_CODE_WEBFETCH_CACHE_TTL_MS=900000             # (v2.1.233) WebFetch URL cache TTL. Default 15 minutes. — WebFetch 的 URL 缓存有效期，默认 15 分钟
export CLAUDE_CODE_TOOL_MEMORY_LIMIT=2G                     # (v2.1.233, Linux) Opt-in memory cgroup applied to Bash commands — 在 Linux 中按需为 Bash 命令应用内存 cgroup 限制
export ANTHROPIC_BEDROCK_REGION_PREFIX=us                   # (v2.1.224) Prefer a specific Bedrock cross-region inference profile — 优先使用指定的 Bedrock 跨区域推理配置
export CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT=1  # (v2.1.223) Restore pre-v2.1.223 auto-compact behavior on unrecognized model IDs — 对无法识别的模型 ID 恢复 v2.1.223 之前的自动压缩行为
export CLAUDE_CODE_WORKFLOW_PREFIX_STAGGER_MS=0             # (v2.1.229) Disable prefix staggering on dynamic-workflow fan-out — 禁用动态工作流并行分发时的前缀错峰处理
export CLAUDE_CODE_USER_DIALOG_TIMEOUT_MS=300000            # (v2.1.224) Overrides the dialogExpiry setting — 覆盖 dialogExpiry 设置
export CLAUDE_CODE_PROJECT_DIR_NAME=my-app                  # (v2.1.234) Short name for the per-project transcript directory, for hosts that give each session its own config directory — 若宿主为各会话分配独立配置目录，可为每个项目的会话记录目录指定短名称
export CLAUDE_CODE_GOAL_CHECKIN_MINUTES=30                  # (v2.1.234) Minutes a background task may stall before Claude checks in while a /goal is active. Set 0 to disable check-ins. — 使用 /goal 时，后台任务停滞多少分钟后由 Claude 跟进。设为 0 关闭跟进。

# Newer variables (v2.1.268-v2.1.278) - changelog-sourced — 更新日志中新增的变量
export CLAUDE_CODE_MCP_STARTUP_WAIT_MS=5000                 # (v2.1.274) How long the first non-interactive turn waits for MCP servers that are still connecting. 0 = do not wait, except for servers named by --allowedTools or an mcp_tool hook (still up to 2s, v2.1.284+). — 非交互式首轮等待 MCP 服务器连接的时长。0 表示不等待，但由 --allowedTools 或 mcp_tool 钩子指定的服务器仍最多等待 2 秒。
export CLAUDE_CODE_WEBFETCH_DEADLINE_MS=300000              # (v2.1.268) Overrides WebFetch's new 300-second deadline. 0 disables the deadline. — 覆盖 WebFetch 的 300 秒时限，设为 0 取消时限
export CLAUDE_CODE_WORKFLOW_MAX_CONCURRENT_AGENTS=32        # (v2.1.269) Raises the Workflow tool's per-run concurrent agent limit. Accepts 1-256. — 提高 Workflow 每次运行可并发使用的代理数上限，范围为 1–256
export CLAUDE_CODE_AUTO_MODE_SERVER=0                       # (v2.1.278; direct Anthropic API since v2.1.281) Opt out of server-side auto-mode classifier review — 关闭自动模式下的服务端分类器审查，直连 Anthropic API 从 v2.1.281 起支持

# Newer variables (v2.1.299-v2.1.300) — 新增变量
export CLAUDE_CODE_DISABLE_FILE_MENTIONS=1                  # (v2.1.299) Don't expand @ file/directory mentions; Claude gets the paths and reads them with its file tools. Ignored in project/local settings. — 保留文件和目录的 @ 引用，由 Claude 通过文件工具按路径读取。在项目和本地设置中无效。
export CLAUDE_CODE_IDLE_COMPACT_MIN_TOKENS=200000           # (v2.1.299, needs v2.1.290+) Context size at which idle compaction applies. Default 200000, minimum 100000. "idleCompaction": false turns it off. — 触发空闲压缩的上下文大小。默认 200000，最小 100000。将 idleCompaction 设为 false 可关闭。
export CLAUDE_CODE_GZIP_REQUEST_BODIES=0                    # (v2.1.300) Turn off gzip of large request bodies to api.anthropic.com (use if a TLS-inspecting proxy mishandles them). — 若检查 TLS 的代理处理压缩请求异常，可关闭发往 api.anthropic.com 的大型请求体的 gzip 压缩
export CLAUDE_CODE_ARTIFACT_PUBLISH_EDITS=0                 # (v2.1.300) Edit artifact files with file tools, then publish as a separate step, instead of in-publish edits. — 先用文件工具编辑产物，再单独发布，避免在发布中修改

# Newer variables (v2.1.301-v2.1.302) — 新增变量
export CLAUDE_CODE_AUTO_MODE_MODEL=claude-sonnet-4-6  # client-side auto mode classifier model (v2.1.302); ignored for Opus 5, Sonnet 5.5, Opus 5.5 or a model your policy excludes; works in managed settings for Claude Desktop sessions on third-party providers since v2.1.323 (takes effect once Claude Desktop includes that version) — 指定自动模式的客户端分类模型。所列型号及策略排除的模型会忽略此项。Claude Desktop 集成 v2.1.323 后，第三方服务会话支持通过托管设置配置。
export CLAUDE_CODE_RETRY_WATCHDOG_MAX_USAGE_LIMIT_WAIT_MS=3600000  # stop waiting on far-off usage-limit resets (v2.1.301) — 若用量额度很久以后才重置，停止等待

# Newer variables (v2.1.304-v2.1.310) — set in the launching shell — 新增变量，需在启动程序的 Shell 中设置
export CLAUDE_CODE_AUTO_COMPACT_WINDOW=200k                 # (v2.1.304) Auto-compact window, 100000-1000000 tokens; k/M suffixes need v2.1.304+, a bare number is read as tokens — 自动压缩窗口为 100000 至 1000000 个 token。纯数字按 token 计，k 和 M 后缀要求 v2.1.304+。
export CLAUDE_CODE_DISABLE_MOUNTED_DRIVE_RM_PROMPT=1        # (v2.1.304) Turn off the recursive-rm prompt for mounted drives such as /Volumes/USB or /mnt/c; ignored in a settings env block — 关闭挂载盘上递归删除操作的提示。设置文件中的 env 区块会忽略此项。
export CLAUDE_CODE_WARN_DISK_FREE_GIB=10                    # (v2.1.304) Warn Claude when free disk space on the working directory's filesystem drops below N GiB — 工作目录所在文件系统的可用空间低于 N GiB 时提醒 Claude
export CLAUDE_CODE_DISABLE_MCP_TASK_BACKGROUND=1            # (v2.1.304) Make Claude wait for an MCP task's result in an interactive session — 让 Claude 在交互式会话中等待 MCP 任务返回结果
export CLAUDE_CODE_RETRY_WATCHDOG_USAGE_LIMIT_RECHECK_MS=600000  # (v2.1.305) With CLAUDE_CODE_RETRY_WATCHDOG, re-check a usage limit this often (60000-10800000 ms) so a lifted limit resumes early — 配合 CLAUDE_CODE_RETRY_WATCHDOG 使用，每隔指定毫秒数复查用量限制，以便限制解除后尽早恢复
export CLAUDE_CODE_DISABLE_ULTRAREVIEW_TRUST_CHECK=1        # (v2.1.309) Let `claude ultrareview` run in an untrusted folder it can't ask about (CI); only where you trust the checkout — 允许在无法弹出信任提示的 CI 目录运行 ultrareview，仅用于你信任的代码副本

# Newer variables (v2.1.333+) — 新增变量
export CLAUDE_CODE_WEBFETCH_SILENCE_MS=30000                # (v2.1.333) Fail a WebFetch after this long with no data arriving; default 30000 since v2.1.336, 0 turns the limit off (with 0 or over 60000, a fetch can still time out after 60s with no data) — WebFetch 在指定时长内没有收到数据就失败。自 v2.1.336 起默认 30000 毫秒，0 表示关闭；设为 0 或超过 60000 时，连续 60 秒无数据仍可能超时。
```

> **v2.1.223 扩大了 `CLAUDE_CODE_DISABLE_1M_CONTEXT` 的适用范围**。该变量通过自动压缩，将**所有**原生窗口为 1M token 的 Claude 模型限制在 200K 范围内。此前仅适用于一组固定的模型 ID。

> **v2.1.108**：`ENABLE_PROMPT_CACHING_1H=1` — 要求主对话及其他请求的 1 小时提示词缓存 TTL 时间。如果没有这个设置，使用 Claude 订阅计划时，主对话可获得 1 小时的时长；使用 API 密钥、使用积分或云服务提供商服务时则可获得 5 分钟时长；`FORCE_PROMPT_CACHING_5M=1` 设置则强制为 5 分钟。（v2.1.129 修复了之前 1 小时 TTL 时间被悄悄降为 5 分钟的缺陷问题。）

> **v2.1.129**：`CLAUDE_CODE_FORCE_SYNC_OUTPUT=1` 能够为那些自动检测能力失效的终端提供同步输出（例如 Emacs `eat`）。`CLAUDE_CODE_PACKAGE_MANAGER_AUTO_UPDATE=1` 则支持 Homebrew/WinGet 安装系统的后台升级，否则这些系统不会自动更新。

### 配置管理命令

```
User: /config
[Opens interactive configuration menu]
```

`/config` 命令提供了一个交互式菜单，用于切换各种设置，例如：
- 延伸性思维开合
- 冗长输出
- 权限模式
- 模型选择
- 动态工作流大小（v2.1.219）——当在设置文件中设置 `workflowSizeGuideline` 时，该值会被隐藏，参见 [动态工作流](#动态工作流)
- 空闲压缩（v2.1.302）

在交互菜单中，按 Enter 或 Space 键可更改所选设置，按 Esc 键可保存并关闭（v2.1.183+）。

你也可以直接从提示界面设置参数，无需打开菜单：

```bash
/config thinking=false      # set a single setting inline (v2.1.181+) — 在命令行直接指定一项设置
/config --help              # list available shorthand keys (v2.1.183+) — 列出可用的设置简写键
```

`key=value` 简写在交互式会话中、`-p` 以及远程控制中均有效。

### 项目级配置

在项目中创建 `.claude/settings.json`：

```json
{
  "hooks": {
    "PreToolUse": [{ "matcher": "Bash", "hooks": [{ "type": "command", "command": "npm test && npm run lint" }] }]
  },
  "permissions": {
    "defaultMode": "manual"
  }
}
```

将项目的 MCP 服务器置于项目根目录的 `.mcp.json` 位置：

```json
{
  "mcpServers": {
    "project-db": {
      "command": "mcp-postgres",
      "env": {
        "DATABASE_URL": "${PROJECT_DB_URL}"
      }
    }
  }
}
```

使用只读数据库用户来操作 `PROJECT_DB_URL`；关于 [MCP → 数据库示例](../05-mcp/README.md) 中的只读设置，请参考相关说明。

---

## 信任与权限的作用范围

> **从 Changelog 获取（v2.1.222，v2.1.232）**：这些调整来自更新日志；相关设置参考内容尚未详细说明。

近期发布的作品中有一个共同特点：与安全性相关的设置无法再通过克隆的仓库来扩展。有六处变化需要关注。

**嵌套仓库需要单独确认信任（v2.1.232）。** 位于受信任父目录中的 git 仓库不再继承该信任。例如，即使你已信任 `~/work/monorepo`，如果这个目录中有随项目引入的子模块，Claude Code 第一次进入子模块工作时，仍会要求你单独确认是否信任它。

**`sandbox.ripgrep` 仅属于用户范围设置（v2.1.232）。**沙箱用于识别 ripgrep 二进制文件的设置，只能从用户设置、管理设置或 `--settings` 中得到应用。项目设置无法让沙箱指向不同的二进制文件。

**远程控制自动启动仅适用于用户设置（版本 v2.1.222）。** 仓库本地设置无法启用远程控制自动启动功能；该功能只能通过 `/config` 在用户层面进行开启。

`--add-dir` 市场需要该目录的信任机制（v2.1.319）。使用 `--add-dir` 注册插件添加的目录，只有在该目录的信任对话框被接受后，才会被计入市场列表中。

自动模式的服务器端检查功能仍然处于关闭状态（v2.1.319）。一旦在项目外部关闭了该功能，项目设置文件或插件就无法再重新开启自动模式的服务器端检查功能了。

**`CLAUDE_CODE_PROXY_RESOLVES_HOSTS` 仅在受管理的网络中属于环境相关参数（v2.1.319）。**
设置文件无法再设定 `CLAUDE_CODE_PROXY_RESOLVES_HOSTS` 的值，而主机无法做到这一点
管理网络——将其置于过程环境中。

请记住这条规律：如果一项设置允许已提交到仓库的文件扩大 Claude Code 在你电脑上的操作权限，就应假定现在只能在用户级别配置它。

---

## 代理团队

“代理 Teams”是一种实验性功能，它允许多个 Claude Code 实例协同完成某项任务。该功能默认处于禁用状态。

### 启用 Agent Teams

通过环境变量或设置来启用：

```bash
# Environment variable — 环境变量
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
```

或者添加到你的设置 JSON 中：

```json
{
  "env": {
    "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1"
  }
}
```

### Agent Teams 的工作原理

- **团队负责人**负责协调整体任务，并将子任务分配给团队成员
- **队友**各自独立工作，每人的上下文窗口各不相同
- **共享任务列表**使得团队成员能够相互协调
- 使用子代理定义（`.claude/agents/` 或 `--agents` 标志）来定义队友的角色与专长

### 显示模式

代理 Teams 支持两种显示模式，这些模式通过 `--teammate-mode` 标志进行配置：

| 模式 | 描述 |
|------|-------------|
| `in-process` （默认值） | 队友们在同一个流程中运行 |
| `tmux` | 每个队友都会获得一个独立的分割窗口（需要使用 tmux 或 iTerm2） |
| `auto` | 自动选择最佳显示模式 |

```bash
# Use tmux split panes for teammate display — 用 tmux 分窗显示队友
claude --teammate-mode tmux

# Explicitly use in-process mode — 显式使用进程内模式
claude --teammate-mode in-process
```

### 使用场景

- 大型重构任务，不同团队成员负责不同的模块
- 并行代码审查与实现
- 对代码库中的多个文件进行协调一致的修改

> **注意**：“代理 Teams”目前处于试验阶段，未来版本可能会发生变化。有关完整参考信息，请参见 [code.claude.com/docs/en/agent-teams](https://code.claude.com/docs/en/agent-teams)。

---

## 最佳实践

### 规划模式
- ✅ 用于复杂的多步骤任务
- ✅ 在批准前审查计划
- ✅ 必要时修改计划
- ❌ 不要用于简单任务

### 扩展思考
- ✅ 用于建筑决策
- ✅ 用于复杂问题解决
- ✅ 回顾思维过程
- ❌ 不要用于简单的查询

### 后台任务
- ✅ 用于长期运行的操作
- ✅ 监控任务进度
- ✅ 优雅地处理任务失败
- ❌ 不要启动太多同时进行的任务

### 权限
- ✅ 使用 `plan` 进行代码审查（只读）
- ✅ 使用 `default` 进行交互式开发
- ✅ 在自动化工作流程中使用 `acceptEdits`
- ✅ 使用 `auto` 进行具有安全护栏的自主作业
- ❌ 除非绝对必要，否则不要使用 `bypassPermissions`

### 会话
- ✅ 为不同的任务使用不同的会话
- ✅ 保存重要的会话状态
- ✅ 清理旧会话
- ❌ 不要在同一阶段处理不相关的工作

---

## 更多资源

关于 Claude Code 及相关功能的更多信息：

- [官方互动模式文档](https://code.claude.com/docs/en/interactive-mode)
- [官方无头模式文档](https://code.claude.com/docs/en/headless)
- [CLI 参考手册](https://code.claude.com/docs/en/cli-reference)
- [检查点指南](../08-checkpoints/) - 会话管理与回放功能
- [斜杠命令](../01-slash-commands/) - 指令参考
- [记忆指南](../02-memory/) - 持久化上下文
- [技能指南](../03-skills/) - 自主能力
- [子代理指南](../04-subagents/) - 委托任务执行
- [MCP 指南](../05-mcp/) - 外部数据访问
- [钩子指南](../06-hooks/) - 事件驱动的自动化
- [插件指南](../07-plugins/) - 捆绑式扩展程序
- [官方计划任务文档](https://code.claude.com/docs/en/scheduled-tasks)
- [官方 Chrome 集成文档](https://code.claude.com/docs/en/chrome)
- [官方遥控器说明书](https://code.claude.com/docs/en/remote-control)
- [官方快捷键文档](https://code.claude.com/docs/en/keybindings)
- [官方桌面应用文档](https://code.claude.com/docs/en/desktop)
- [官方 Agent Teams 文档](https://code.claude.com/docs/en/agent-teams)

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.346
**参考来源**：
- https://code.claude.com/docs/en/permission-modes#turn-off-the-critical-path-removal-prompt-in-bypasspermissions-mode
- https://github.com/anthropics/claude-code/releases/tag/v2.1.314
- https://code.claude.com/docs/en/desktop#run-a-session-in-its-own-worktree
- https://code.claude.com/docs/en/settings-reference#worktree-sparsepaths
- https://code.claude.com/docs/en/model-config#use-ultrathink-for-one-off-deep-reasoning
- https://code.claude.com/docs/en/feature-availability#ultra-plan
- https://code.claude.com/docs/en/changelog#2-1-312
- https://code.claude.com/docs/en/auto-mode-config#override-the-block-and-allow-rules
- https://code.claude.com/docs/en/changelog#2-1-314
- https://code.claude.com/docs/en/changelog#2-1-316
- https://code.claude.com/docs/en/claude-code-on-the-web#continue-a-cloud-session-in-your-terminal
- https://code.claude.com/docs/en/output-styles
- https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md
- https://code.claude.com/docs/en/permissions
- https://code.claude.com/docs/en/workflows#set-a-size-guideline
- https://code.claude.com/docs/en/tools-reference#task-tool-availability
- https://code.claude.com/docs/en/auto-mode-classifier-billing
- https://code.claude.com/docs/en/env-vars
- https://code.claude.com/docs/en/settings
- https://code.claude.com/docs/en/sandboxing
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/cli-reference
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/permission-modes
- https://code.claude.com/docs/en/settings.md
- https://code.claude.com/docs/en/settings-reference
- https://code.claude.com/docs/en/whats-new/2026-w34
- https://code.claude.com/docs/en/model-config#adjust-effort-level
- https://code.claude.com/docs/en/interactive-mode
- https://code.claude.com/docs/en/keybindings#modifiers
- https://code.claude.com/docs/en/model-config#extended-thinking
- https://github.com/anthropics/claude-code/releases/tag/v2.1.281
- https://github.com/anthropics/claude-code/releases/tag/v2.1.283
- https://code.claude.com/docs/en/permission-modes#critical-paths
- https://code.claude.com/docs/en/settings-reference#ultracode
- https://code.claude.com/docs/en/permission-modes#which-mode-a-session-starts-in
- https://code.claude.com/docs/en/permission-modes#eliminate-prompts-with-auto-mode
- https://github.com/anthropics/claude-code/releases/tag/v2.1.284
- https://github.com/anthropics/claude-code/releases/tag/v2.1.285
- https://code.claude.com/docs/en/tools-reference
- https://code.claude.com/docs/en/chrome
- https://github.com/anthropics/claude-code/releases/tag/v2.1.288
- https://github.com/anthropics/claude-code/releases/tag/v2.1.290
- https://github.com/anthropics/claude-code/releases/tag/v2.1.293
- https://code.claude.com/docs/en/remote-control
- https://code.claude.com/docs/en/changelog#2-1-299
- https://code.claude.com/docs/en/changelog#2-1-300
- https://code.claude.com/docs/en/settings-reference#sandbox-enabled
- https://code.claude.com/docs/en/prompt-caching
- https://code.claude.com/docs/en/agent-teams
- https://code.claude.com/docs/en/monitoring-usage
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/managed-settings
- https://code.claude.com/docs/en/channels
- https://code.claude.com/docs/en/desktop
- https://code.claude.com/docs/en/fullscreen
- https://code.claude.com/docs/en/changelog#2-1-301
- https://code.claude.com/docs/en/changelog#2-1-302
- https://code.claude.com/docs/en/permission-modes#which-mode-a-non-interactive-run-starts-in
- https://code.claude.com/docs/en/permission-modes#choose-the-classifier-model
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/permission-modes#critical-path-removals-in-each-permission-mode
- https://code.claude.com/docs/en/permission-modes#the-mounted-drive-prompt
- https://code.claude.com/docs/en/permission-modes#time-limits-and-denials-in-auto-and-bypasspermissions-modes
- https://code.claude.com/docs/en/changelog#2-1-307
- https://code.claude.com/docs/en/settings-reference#axscreenreader
- https://code.claude.com/docs/en/routines#where-the-name-routines-still-appears
- https://code.claude.com/docs/en/scheduled-tasks
- https://code.claude.com/docs/en/desktop#monitor-pull-request-status
- https://code.claude.com/docs/en/changelog#2-1-281
- https://code.claude.com/docs/en/mcp#example-query-your-postgresql-database
- https://code.claude.com/docs/en/routines#permission-prompts-during-a-run
- https://code.claude.com/docs/en/changelog#2-1-310
- https://code.claude.com/docs/en/tools-reference#monitor-tool
- https://code.claude.com/docs/en/monitoring-usage#safety-event
- https://code.claude.com/docs/en/monitoring-usage#standard-attributes
- https://code.claude.com/docs/en/monitoring-usage#tool-decision-event
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/sessions#the-resume-this-conversation-dialog
- https://code.claude.com/docs/en/worktrees#clean-up-worktrees
- https://code.claude.com/docs/en/sandboxing#run-commands-outside-the-sandbox-with-excludedcommands
- https://code.claude.com/docs/en/settings-reference#sandbox-allownestedusernamespaces
- https://code.claude.com/docs/en/env-vars#variables
- https://code.claude.com/docs/en/model-config#values-and-warnings-for-claude_code_auto_compact_window
- https://code.claude.com/docs/en/auto-mode-config#generate-environment-entries-with-auto-mode-setup
- https://code.claude.com/docs/en/remote-control#requirements
- https://code.claude.com/docs/en/cli-reference#cli-flags
- https://code.claude.com/docs/en/scheduled-tasks#recurring-task-expiry
- https://code.claude.com/docs/en/scheduled-tasks#jitter
- https://code.claude.com/docs/en/scheduled-tasks#limitations
- https://code.claude.com/docs/en/model-config#subagents-switch-or-fail-without-asking
- https://code.claude.com/docs/en/changelog#2-1-318
- https://code.claude.com/docs/en/tools-reference#time-limit-for-background-commands
- https://code.claude.com/docs/en/changelog#2-1-321
- https://code.claude.com/docs/en/changelog#2-1-319
- https://code.claude.com/docs/en/errors#not-carried-over-to-the-sessions-remote-control-starts
- https://code.claude.com/docs/en/changelog#2-1-317
- https://code.claude.com/docs/en/permissions#what-runs-before-you-trust-a-folder
- https://code.claude.com/docs/en/headless
- https://code.claude.com/docs/en/tools-reference#bash-rules-that-deny-or-prompt-for-websocket-watches
- https://code.claude.com/docs/en/tools-reference#addresses-and-hosts-denied-to-websocket-watches
- https://code.claude.com/docs/en/changelog#2-1-323
- https://code.claude.com/docs/en/settings-reference#sandbox-autoallowbashifsandboxed
- https://code.claude.com/docs/en/sandbox-setup#choose-a-sandbox-mode
- https://code.claude.com/docs/en/changelog#2-1-325
- https://code.claude.com/docs/en/interactive-mode#prompt-suggestions
- https://code.claude.com/docs/en/vs-code#use-or-turn-off-suggested-prompts
- https://code.claude.com/docs/en/settings-reference#promptsuggestionenabled
- https://code.claude.com/docs/en/remote-control#what-connected-devices-see
- https://code.claude.com/docs/en/settings-reference#sandbox-failifunavailable
- https://code.claude.com/docs/en/code-mode
- https://code.claude.com/docs/en/changelog#2-1-327
- https://code.claude.com/docs/en/scheduled-tasks#stop-a-loop
- https://code.claude.com/docs/en/changelog#2-1-329
- https://code.claude.com/docs/en/claude-code-on-the-web
- https://code.claude.com/docs/en/changelog#2-1-330
- https://code.claude.com/docs/en/code-mode#requirements
- https://code.claude.com/docs/en/desktop#coming-from-the-cli
- https://code.claude.com/docs/en/desktop-linux
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/changelog#2-1-339
- https://code.claude.com/docs/en/changelog#2-1-341
- https://code.claude.com/docs/en/permission-modes#server-side-classifier-review
- https://code.claude.com/docs/en/statusline#context-window-fields
- https://code.claude.com/docs/en/settings-reference#disableremotecontrol
- https://code.claude.com/docs/en/remote-control#enable-remote-control-for-all-sessions
- https://code.claude.com/docs/en/sandbox-reference#credentials-hidden-by-default
- https://code.claude.com/docs/en/settings-reference#sandbox-credentials-preset
- https://code.claude.com/docs/en/sandbox-setup
- https://code.claude.com/docs/en/sandbox-troubleshooting#commands-run-unsandboxed-with-bash-sandboxing-on
- https://code.claude.com/docs/en/env-vars
- https://code.claude.com/docs/en/sandbox-reference#hidden-credentials-in-claude-desktop
- https://code.claude.com/docs/en/sandbox-reference#commands-auto-allow-can-still-ask-about
- https://code.claude.com/docs/en/permissions#how-permissions-interact-with-sandboxing
- https://code.claude.com/docs/en/settings-reference#sandbox-allownewrepositories
- https://code.claude.com/docs/en/settings-reference#sandbox-bwrappath
- https://code.claude.com/docs/en/managed-settings#invalid-values-inside-sandbox
- https://code.claude.com/docs/en/managed-settings#where-each-mechanism-stores-the-policy
- https://code.claude.com/docs/en/remote-control#limitations
- https://code.claude.com/docs/en/fast-mode#use-fast-mode-in-cloud-sessions
- https://code.claude.com/docs/en/changelog#2-1-345
- https://code.claude.com/docs/en/changelog#2-1-346
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
