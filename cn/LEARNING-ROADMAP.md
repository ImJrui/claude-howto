<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

# 📚 Claude Code 学习路线图

**刚开始使用 Claude Code？** 你可以按照自己的节奏学习各项功能。无论是初次接触 Claude Code，还是已经具备开发经验，都可以先完成下面的自测，找到合适的学习路线。

---

## 🧭 评估自己的水平

每个人的起点都不同。花几分钟完成自测，找到适合你的起点。

**请根据实际情况回答以下问题：**

- [ ] 我能启动 Claude Code 并与它对话（`claude`）
- [ ] 我创建或编辑过 CLAUDE.md 文件
- [ ] 我至少使用过 3 个内置斜杠命令（例如 /help、/compact、/model）
- [ ] 我创建过自定义斜杠命令或技能（SKILL.md）
- [ ] 我配置过 MCP 服务器（例如 GitHub 或数据库服务器）
- [ ] 我在 ~/.claude/settings.json 中配置过钩子
- [ ] 我创建或使用过自定义子代理（.claude/agents/）
- [ ] 我在脚本或 CI/CD 中使用过打印模式（`claude -p`）

**你的水平：**

| 已勾选项数 | 级别 | 建议起点 | 预计用时 |
|--------|-------|----------|------------------|
| 0-2 | **级别 1：初级** — 快速入门 | [里程碑 1A](#里程碑-1a首次指令与记忆) | ~3 小时 |
| 3-5 | **级别 2：中级** — 构建工作流 | [里程碑 2A](#里程碑-2a自动化技能--钩子) | ~5 小时 |
| 6-8 | **级别 3：高级** — 高级用户与团队主管 | [里程碑 3A](#里程碑-3a高级功能) | ~5 小时 |

> **提示**：如果你不确定，就从低一个层次开始学习。与其错过基础概念，不如快速复习已经掌握的内容。

> **互动版**：在 Claude Code 中运行 `/self-assessment`，即可进行一个引导式的互动测验，该测验能评估你在 10 个领域的掌握程度，并生成个性化的学习路径。

---

## 🎯 学习理念

这个仓库中的文件夹按照**推荐的学习顺序**进行编号，该顺序基于三个关键原则：

1. **依赖关系** - 先确立基础概念
2. **复杂性** - 更简单的功能排在更先进的功能之前
3. **使用频率** - 最常见的功能在早期就被教授

这种方法能让你建立稳固的基础，同时立即获得生产力提升。

---

## 🗺️ 你的学习路径

```mermaid
graph TD
    Q["🧭 Self-Assessment Quiz<br/>Find Your Level<br/>自测，确定当前水平"] --> L1
    Q --> L2
    Q --> L3

    subgraph L1["🟢 Level 1: Beginner — Getting Started<br/>一级：初学者入门"]
        direction LR
        A["1A: First Commands & Memory<br/>Slash Commands + Memory<br/>初次使用斜杠命令和记忆"] --> B["1B: Safe Exploration<br/>Checkpoints + CLI Basics<br/>安全探索：检查点与 CLI 基础"]
    end

    subgraph L2["🔵 Level 2: Intermediate — Building Workflows<br/>二级：构建工作流"]
        direction LR
        C["2A: Automation<br/>Skills + Hooks<br/>自动化：技能与钩子"] --> D["2B: Integration<br/>MCP + Subagents<br/>集成：MCP 与子代理"]
    end

    subgraph L3["🔴 Level 3: Advanced — Power User<br/>三级：进阶用户"]
        direction LR
        E["3A: Advanced Features<br/>Planning + Permissions<br/>高级功能：规划与权限"] --> F["3B: Team & Distribution<br/>Plugins + CLI Mastery<br/>团队协作与分发：插件和 CLI 进阶"]
    end

    L1 --> L2
    L2 --> L3

    style Q fill:#6A1B9A,color:#fff,stroke:#9C27B0,stroke-width:2px
    style A fill:#2E7D32,color:#fff
    style B fill:#2E7D32,color:#fff
    style C fill:#1565C0,color:#fff
    style D fill:#F57C00,color:#fff
    style E fill:#C62828,color:#fff
    style F fill:#B71C1C,color:#fff
```

**颜色说明：**
- 💜 紫色：自我评估测验
- 🟢 绿色：一级——初学者路径
- 🔵 蓝色 / 🟡 金色：二级——中级路径
- 🔴 红色：3 级——高级路径

---

## 📊 完整路线图表

| 步骤 | 功能 | 复杂性 | 时间 | 级别 | 依赖关系 | 为什么学习这个 | 主要优势 |
|------|---------|-----------|------|-------|--------------|----------------|--------------|
| **1** | [斜杠命令](01-slash-commands/) | ⭐ 初级 | 30 分钟 | 级别 1 | 无 | 快速生产力优势（60 多种内置命令 + 附带技能） | 即时自动化，团队标准 |
| **2** | [记忆](02-memory/) | ⭐⭐ 初级+ | 45 分钟 | 级别 1 | 无 | 对所有功能来说都是必不可少的 | 持续上下文，偏好 |
| **3** | [检查点](08-checkpoints/) | ⭐⭐ 中级 | 45 分钟 | 级别 1 | 会话管理 | 安全探索 | 实验，恢复 |
| **4** | [CLI 基础](10-cli/) | ⭐⭐ 初级+ | 30 分钟 | 级别 1 | 无 | 核心 CLI 使用方式 | 交互式与打印模式 |
| **5** | [技能](03-skills/) | ⭐⭐ 中级 | 1 小时 | 级别 2 | 斜杠命令 | 自动专业知识 | 可重复使用性，一致性 |
| **6** | [钩子](06-hooks/) | ⭐⭐ 中级 | 1 小时 | 级别 2 | 工具，命令 | 工作流自动化（35 个事件，5 种类型） | 验证，质量检查点 |
| **7** | [MCP](05-mcp/) | ⭐⭐⭐ 中级+ | 1 小时 | 级别 2 | 配置 | 访问实时数据 | 实时集成，API |
| **8** | [子代理](04-subagents/) | ⭐⭐⭐ 中级+ | 1.5 小时 | 级别 2 | 记忆，指令 | 复杂任务处理（6 种内置功能，包括探索与规划） | 代表团，专业 expertise |
| **9** | [高级功能](09-advanced-features/) | ⭐⭐⭐⭐⭐ 高级 | 2-3 小时 | 级别 3 | 所有之前 | 权力用户工具 | 规划，自动模式，频道，语音输入，权限 |
| **10** | [插件](07-plugins/) | ⭐⭐⭐⭐ 高级 | 2 小时 | 级别 3 | 所有之前 | 完整解决方案 | 团队入职，分配 |
| **11** | [CLI 精通](10-cli/) | ⭐⭐⭐ 高级 | 1 小时 | 级别 3 | 推荐：全部 | 主命令行使用说明 | 脚本编写、CI/CD、自动化 |

**总学习时间**：~11-13 小时（或直接跳到适合你的水平以节省时间）

---

## 🟢 级别 1：初学者——入门指南

**对于**：有 0-2 次测验得分的用户
**时间**：~3 小时
**专注**：即时生产力，理解基础原理
**结果**：舒适的日常用户，已准备好进入二级状态

### 里程碑 1A：首次指令与记忆

**话题**：斜杠命令 + 记忆
**时间**：1-2 小时
**复杂性**：⭐ 初级
**目标**：通过自定义命令和持久上下文，能立即提升生产力

#### 你将实现的目标
✅ 为重复任务创建自定义斜杠命令
✅ 为团队标准设置项目记忆
✅ 配置个人偏好设置
✅ 了解 Claude 如何自动加载上下文

#### 实践练习

```bash
# Exercise 1: Install your first slash command — 练习 1：安装第一个斜杠命令
mkdir -p .claude/commands
cp 01-slash-commands/optimize.md .claude/commands/

# Exercise 2: Create project memory — 练习 2：创建项目记忆
cp 02-memory/project-CLAUDE.md ./CLAUDE.md

# Exercise 3: Try it out — 练习 3：动手试用
# In Claude Code, type: /optimize — 在 Claude Code 中输入 /optimize
```

#### 成功标准
- [ ] 成功调用 `/optimize` 命令
- [ ] Claude 还记得你项目的标准来自 CLAUDE.md
- [ ] 你明白何时使用斜杠命令，还是靠记忆呢

#### 后续步骤
一旦舒适，就阅读：
- [01-slash-commands/README.md](01-slash-commands/README.md)
- [02-memory/README.md](02-memory/README.md)

> **检查你的理解情况**：在 Claude Code 中运行 `/lesson-quiz slash-commands` 或 `/lesson-quiz memory`，以检验你所学的内容。

---

### 里程碑 1B：安全探索

**话题**：检查点 + CLI 基础
**时间**：1 小时
**复杂性**：⭐⭐ 初级+
**目标**：学会安全地进行实验，并使用核心 CLI 命令

#### 你将实现的目标
✅ 创建和恢复检查点，以便安全实验
✅ 了解交互模式与打印模式的区别
✅ 使用基本的 CLI 标志和选项
✅ 通过管道处理文件

#### 实践练习

```bash
# Exercise 1: Try checkpoint workflow — 练习 1：尝试检查点工作流
# In Claude Code: — 在 Claude Code 中操作
# Make some experimental changes, then press Esc+Esc or use /rewind — 先尝试修改代码，再连按两次 Esc 或使用 /rewind
# Select the checkpoint before your experiment — 选择实验前的检查点
# Choose "Restore code and conversation" to go back — 选择恢复代码和对话以回到之前的状态

# Exercise 2: Interactive vs Print mode — 练习 2：对比交互模式与打印模式
claude "explain this project"           # Interactive mode — 交互模式
claude -p "explain this function"       # Print mode (non-interactive) — 打印模式，非交互式

# Exercise 3: Process file content via piping — 练习 3：通过管道处理文件内容
cat error.log | claude -p "explain this error"
```

#### 成功标准
- [ ] 创建并恢复到某个检查点
- [ ] 同时使用了交互模式和打印模式
- [ ] 将文件传输给 Claude 进行分析
- [ ] 了解何时使用检查点进行安全实验

#### 后续步骤
- 阅读：[08-checkpoints/README.md](08-checkpoints/README.md)
- 阅读：[10-cli/README.md](10-cli/README.md)
- **已准备好进入第二阶段！** 继续推进到 [里程碑 2A](#里程碑-2a自动化技能--钩子)

> **检查你的理解情况**：运行 `/lesson-quiz checkpoints` 或 `/lesson-quiz cli` 以确认你已经准备好进入二级阶段。

---

## 🔵 级别 2：中级——构建工作流程

**对于**：有 3-5 次测验的用户
**时间**：~5 小时
**专注**：自动化、集成、任务分配
**结果**：自动化工作流、外部集成，已准备好进入三级阶段

### 先决条件检查

在开始第二级之前，确保你已经熟悉了这些第一级的概念：

- [ ] 可以创建和使用斜杠命令（[01-slash-commands/](01-slash-commands/)）
- [ ] 已通过 CLAUDE.md（[02-memory/](02-memory/)）设置项目记忆
- [ ] 知道如何创建和恢复检查点 ([08-checkpoints/](08-checkpoints/))
- [ ] 可以在命令行（[10-cli/](10-cli/)）中使用 `claude` 和 `claude -p`

> **空白处？** 在继续之前，请先查看上面的相关教程。

---

### 里程碑 2A：自动化（技能 + 钩子）

**话题**：技能 + 钩子
**时间**：2-3 小时
**复杂性**：⭐⭐ 中级
**目标**：自动化常见的工作流程和质量检查

#### 你将实现的目标
✅ 使用 YAML 文件头元数据（包含 `effort` 和 `shell` 字段）自动调用特定功能
✅ 在 35 种钩子事件上实现事件驱动的自动化
✅ 使用所有 5 种钩子类型（命令、http、mcp_tool、提示词、代理）
✅ 执行代码质量标准
✅ 为你的工作流程创建自定义钩子

#### 实践练习

```bash
# Exercise 1: Install a skill — 练习 1：安装一项技能
cp -r 03-skills/code-review-specialist ~/.claude/skills/

# Exercise 2: Set up hooks — 练习 2：设置钩子
mkdir -p ~/.claude/hooks
cp 06-hooks/pre-tool-check.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/pre-tool-check.sh

# Exercise 3: Configure hooks in settings — 练习 3：在设置中配置钩子
# Add to ~/.claude/settings.json: — 添加到用户设置文件
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/pre-tool-check.sh"
          }
        ]
      }
    ]
  }
}
```

#### 成功标准
- [ ] 当相关时，代码审查技能会自动被调用
- [ ] PreToolUse 钩子在工具执行前运行
- [ ] 你明白技能自动调用与钩子事件触发的区别吗

#### 后续步骤
- 创建你自己的自定义技能
- 为你的工作流程设置额外的钩子
- 阅读：[03-skills/README.md](03-skills/README.md)
- 阅读：[06-hooks/README.md](06-hooks/README.md)

> **检查你的理解情况**：运行 `/lesson-quiz skills` 或 `/lesson-quiz hooks` 来检验你的知识，然后再继续。

---

### 里程碑 2B：集成（MCP + 子代理）

**话题**：MCP + 子代理
**时间**：2-3 小时
**复杂性**：⭐⭐⭐ 中级+
**目标**：整合外部服务，分配复杂任务

#### 你将实现的目标
✅ 访问来自 GitHub、数据库等的实际数据。
✅ 将工作委托给专业的 AI 代理
✅ 了解何时使用 MCP 与子代理
✅ 构建集成工作流

#### 实践练习

```bash
# Exercise 1: Set up GitHub MCP — 练习 1：设置 GitHub MCP
claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"

# Exercise 2: Test MCP integration — 练习 2：测试 MCP 集成
# In Claude Code: /mcp__github__list_prs — 在 Claude Code 中运行列出 PR 的命令

# Exercise 3: Install subagents — 练习 3：安装子代理
mkdir -p .claude/agents
cp 04-subagents/*.md .claude/agents/
```

#### 整合练习
试试这个完整的流程：
1. 使用 MCP 来获取 GitHub PR
2. 让 Claude 将审核工作委托给 code-reviewer 子代理
3. 使用钩子来自动运行测试

#### 成功标准
- [ ] 通过 MCP 成功查询了 GitHub 数据
- [ ] Claude 将复杂任务委托给子代理
- [ ] 你明白 MCP 和子代理之间的区别
- [ ] 工作流中的组合 MCP + 子代理 + 钩子

#### 后续步骤
- 设置额外的 MCP 服务器（数据库、Slack 等）
- 为你的域名创建自定义子代理
- 阅读：[05-mcp/README.md](05-mcp/README.md)
- 阅读：[04-subagents/README.md](04-subagents/README.md)
- **已准备好进入第 3 级！** 继续前进至 [里程碑 3A](#里程碑-3a高级功能)

> **检查你的理解情况**：运行 `/lesson-quiz mcp` 或 `/lesson-quiz subagents`，以确认你已经准备好进入第 3 级。

---

## 🔴 级别 3：高级——权力用户与团队主管

**对于**：有 6-8 项测验得分的用户
**时间**：~5 小时
**专注**：团队工具、CI/CD、企业功能、插件开发
**结果**：权力用户可以设置团队工作流和 CI/CD

### 先决条件检查

在开始第三级之前，确保你已经熟悉了第二级的这些概念：

- [ ] 能够创建和使用自动调用技能（[03-skills/](03-skills/)）
- [ ] 已设置用于事件驱动自动化的钩子（[06-hooks/](06-hooks/)）
- [ ] 可以配置 MCP 服务器来处理外部数据（[05-mcp/](05-mcp/)）
- [ ] 了解如何使用子代理进行任务分配（[04-subagents/](04-subagents/)）

> **空白处？** 在继续之前，请先查看上面的相关教程。

---

### 里程碑 3A：高级功能

**话题**：高级功能（规划、权限、扩展思考、自动模式、通道、语音输入、远程/桌面/网页）
**时间**：2-3 小时
**复杂性**：⭐⭐⭐⭐⭐ 高级
**目标**：掌握高级工作流和高级用户工具

#### 你将实现的目标
✅ 复杂功能的规划模式
✅ 细粒度权限控制，包含 6 种模式（手动——以前为默认模式，acceptEdits、计划、自动、dontAsk、bypassPermissions）
✅ 扩展思考控制：在始终使用扩展思考的模型中，使用 `/effort`；在可以关闭思维的模型中，使用 Alt+T / Option+T
✅ 后台任务管理
✅ 对学习到的偏好的自动记忆
✅ 自动模式，带有后台安全分类器
✅ 将事件（CI 结果、聊天消息、Webhook）推入运行会话的渠道
✅ 语音听写，实现免手操作交互
✅ 远程控制（目前仅处于研究预览阶段——你的设备会在 Claude 应用中以设备卡片的形式出现）、桌面应用以及网络会话
✅ Agent Teams 以实现多代理协作

#### 实践练习

```bash
# Exercise 1: Use planning mode — 练习 1：使用规划模式
/plan Implement user authentication system

# Exercise 2: Try permission modes (6 available: manual [formerly default], acceptEdits, plan, auto, dontAsk, bypassPermissions) — 练习 2：试用列出的六种权限模式，其中 manual 旧称 default
claude --permission-mode plan "analyze this codebase"
claude --permission-mode acceptEdits "refactor the auth module"
claude --permission-mode auto "implement the feature"

# Exercise 3: Control extended thinking — 练习 3：控制扩展思考
# Run /effort and pick a level; Opus 5.5, Sonnet 5.5, Haiku 5.5 and the Fable models always use extended thinking — 运行 /effort 选择级别。Opus 5.5、Sonnet 5.5、Haiku 5.5 和 Fable 系列始终启用扩展思考。
# Alt+T (Option+T on macOS) toggles thinking only on models that allow it, e.g. claude-opus-5 — 仅支持切换的模型可用 Alt+T 开关思考，macOS 上用 Option+T

# Exercise 4: Advanced checkpoint workflow — 练习 4：高级检查点工作流
# 1. Start from a clean state (Claude Code checkpoints every prompt automatically; checkpoints can't be named) — 从干净的状态开始，每次提交提示词会自动创建检查点，检查点不能命名
# 2. Use planning mode to design a feature — 用规划模式设计功能
# 3. Implement with subagent delegation — 委派子代理实现功能
# 4. Run tests in background — 在后台运行测试
# 5. If tests fail, /rewind to the checkpoint before step 2 — 测试失败时，用 /rewind 回到第 2 步之前的检查点
# 6. Try alternative approach — 尝试其他方案

# Exercise 5: Try auto mode (background safety classifier) — 练习 5：尝试自动模式，使用后台安全分类器
claude --permission-mode auto "implement user settings page"

# Exercise 6: Enable agent teams — 练习 6：启用代理团队
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
# Ask Claude: "Implement feature X using a team approach" — 请 Claude 以团队协作的方式实现功能 X

# Exercise 7: Scheduled tasks — 练习 7：定时任务
/loop 5m /check-status
# Tasks are session-scoped; for persistent scheduling use cloud scheduled tasks (formerly routines, via /schedule) or Desktop scheduled tasks — 任务仅在本次会话内有效。持久调度可使用 /schedule 创建云端定时任务，或使用 Desktop 定时任务。

# Exercise 8: Channels (research preview) — 练习 8：频道功能（研究预览）
# A channel is an MCP server that pushes events into your running session — 频道是向正在运行的会话推送事件的 MCP 服务器

# Exercise 9: Voice Dictation — 练习 9：语音听写
# Use voice input for hands-free interaction with Claude Code — 使用语音输入与 Claude Code 交互，无需打字
```

#### 成功标准
- [ ] 用于复杂功能的已使用规划模式
- [ ] 配置好的权限模式（计划、acceptEdits、自动、dontAsk）
- [ ] 通过 `/effort` 设定思维深度（如果模型支持的话，还可以使用 Alt+T / Option+T 来切换思维模式）
- [ ] 使用过带有后台安全分类器的自动模式
- [ ] 用于长时间操作的已使用后台任务
- [ ] 探索了将外部事件引入会话的通道
- [ ] 尝试了语音听写以实现免手输入
- [ ] 了解远程控制、桌面应用和网络会话
- [ ] 在另一个会话空闲时，使用 `notify_when_idle` 对跨会话的 `SendMessage` 进行通知
- [ ] 启用并使用了代理 Teams 来完成协作任务
- [ ] 将 `/loop` 用于重复任务或定时监控

#### 后续步骤
- 阅读：[09-advanced-features/README.md](09-advanced-features/README.md)

> **检查你的理解情况**：运行 `/lesson-quiz advanced` 以测试你对权力用户功能的掌握程度。

---

### 里程碑 3B：团队与分发（插件 + CLI 熟练运用）

**话题**：插件 + CLI 精通 + CI/CD
**时间**：2-3 小时
**复杂性**：⭐⭐⭐⭐ 高级
**目标**：构建团队工具，创建插件，掌握 CI/CD 集成

#### 你将实现的目标
✅ 安装并创建完整的插件包
✅ 用于脚本编写和自动化的 Master CLI
✅ 建立与 `claude -p` 的 CI/CD 集成
✅ 用于自动化流程的 JSON 输出
✅ 会话管理和批处理

#### 实践练习

```bash
# Exercise 1: Install a complete plugin — 练习 1：安装完整插件
claude --plugin-dir ./07-plugins/pr-review  # from the repo root — 在仓库根目录执行

# Exercise 2: Print mode for CI/CD — 练习 2：在 CI/CD 中使用打印模式
claude -p "Run all tests and generate report" --permission-mode auto

# Exercise 3: JSON output for scripts — 练习 3：输出 JSON 供脚本使用
claude -p --output-format json "list all functions"

# Exercise 4: Session management and resumption — 练习 4：管理和恢复会话
claude -r "feature-auth" "continue implementation"

# Exercise 5: CI/CD integration with constraints — 练习 5：在设置限制条件的情况下集成 CI/CD
claude -p --max-turns 3 --output-format json "review code"

# Exercise 6: Batch processing — 练习 6：批量处理
for file in *.md; do
  claude -p --output-format json "summarize this: $(cat $file)" > ${file%.md}.summary.json
done
```

#### CI/CD 集成练习
创建一个简单的 CI/CD 脚本：
1. 使用 `claude -p` 来审查已修改的文件
2. 以 JSON 格式输出结果
3. 针对特定问题采用 `jq` 处理方式
4. 集成到 GitHub Actions 工作流中

#### 成功标准
- [ ] 安装了并使用了插件
- [ ] 为团队构建或修改了插件
- [ ] 在 CI/CD 中使用的打印模式（`claude -p`）
- [ ] 为脚本编写生成的 JSON 输出
- [ ] 成功恢复了之前的会话
- [ ] 编写了批处理脚本
- [ ] 将 Claude 集成到 CI/CD 工作流中

#### CLI 在现实世界中的应用案例
- **代码审查自动化**：在 CI/CD 流水线中执行代码审查
- **日志分析**：分析错误日志和系统输出
- **生成文档**：批量生成文档
- **测试洞察**：分析测试失败原因
- **性能分析**：审查绩效指标
- **数据处理**：转换和分析数据文件

#### 后续步骤
- 阅读：[07-plugins/README.md](07-plugins/README.md)
- 阅读：[10-cli/README.md](10-cli/README.md)
- 创建全团队范围的 CLI 快捷方式和插件
- 设置批处理脚本

> **检查你的理解情况**：运行 `/lesson-quiz plugins` 或 `/lesson-quiz cli` 以确认你的掌握程度。

---

## 🧪 测试你的知识

这个仓库包含两种交互式技能，你可以在 Claude Code 中随时使用它们来检验你的理解程度：

| Skill | 命令 | 用途 |
|-------|---------|---------|
| **自我评估** | `/self-assessment` | 评估你在所有 10 项技能方面的整体水平。可以选择快速模式（2 分钟）或深度模式（5 分钟），以得到个性化的技能报告和学习路径。 |
| **课后测验** | `/lesson-quiz [lesson]` | 通过 10 道问题来测试你对特定课程的理解程度。可以在课程前进行预测试，在课程进行中进行进度检查，也可以在课程结束后进行掌握情况验证。 |

**示例：**
```
/self-assessment                  # Find your overall level — 评估整体水平
/lesson-quiz hooks                # Quiz on Lesson 06: Hooks — 第 06 课测验：钩子
/lesson-quiz 03                   # Quiz on Lesson 03: Skills — 第 03 课测验：技能
/lesson-quiz advanced-features    # Quiz on Lesson 09 — 第 09 课测验
```

---

## ⚡ 快速启动路径

### 如果你只有 15 分钟时间
**目标**：获得你的第一个胜利

1. 复制一个斜杠命令：`cp 01-slash-commands/optimize.md .claude/commands/`
2. 在 Claude Code 中尝试：`/optimize`
3. 阅读：[01-slash-commands/README.md](01-slash-commands/README.md)

**结果**：你将拥有能正常使用的斜杠命令，并掌握基本用法

---

### 如果你有 1 小时时间
**目标**：安装必要的生产力工具

1. **斜杠命令** (15 分钟): 复制并测试 `/optimize` 和 `/pr`
2. **项目记忆**（15 分钟）：根据项目标准创建 CLAUDE.md
3. **安装技能** (15 分钟): 配置代码审查专家技能
4. **一起尝试它们**（15 分钟）：看看它们如何和谐地协同工作

**结果**：通过指令、记忆和自动技能提升基本生产力

---

### 如果你有周末时间
**目标**：熟练掌握大多数功能

**周六上午**（3 小时）：
- 完成里程碑 1A：斜杠命令 + 记忆
- 完成阶段 1B：检查点 + CLI 基础操作

**周六下午**（3 小时）：
- 完成里程碑 2A：技能 + 钩子
- 完成阶段 2B：MCP + 子代理

**周日**（4 小时）：
- 完成第 3A 阶段：高级功能
- 完成阶段 3B：插件 + CLI 熟练使用 + CI/CD
- 为你的团队构建自定义插件

**结果**：你将成为一名熟练的 Claude Code 用户，能够教导他人，并自动化复杂的工作流程

---

## 💡 学习技巧

### ✅ 推荐做法

- **先参加测验**，以确定你的起始位置
- 每个里程碑对应的完整实践练习
- **从简单开始**，逐步增加复杂性
- 在进入下一个步骤之前，先测试每个功能
- 记录下对你的工作流程有效的做法
- 在学习高级主题时，请回顾之前的概念
- **安全进行实验**使用检查点
- 与团队分享知识

### ❌ 应避免的做法

- 在跳到更高层次时，跳过前提条件检查
- **尽量一次性学会所有内容** - 太令人难以承受了
- **不理解就复制配置** - 你不会知道如何调试
- **忘记测试了** - 始终确认功能能够正常运作
- **快速完成各项里程碑** - 花时间去理解
- **忽略文档内容** - 每个 README 中都有有价值的细节
- **单独工作** - 与队友讨论

---

## 🎓 学习风格

### 视觉型学习者
- 研究每个 README 文件中的美人鱼图
- 观察命令执行流程
- 自己绘制工作流程图
- 使用上述的视觉学习路径

### 实践型学习者
- 完成所有动手练习
- 尝试各种变化
- 破坏东西再修复它们（使用检查点！）
- 创建你自己的示例

### 阅读学习者
- 仔细阅读每个 README 文件
- 研究代码示例
- 查看对比表
- 阅读资源中链接的博客文章

### 社交型学习者
- 安排结对编程会话
- 向队友传授概念
- 加入 Claude Code 社区讨论
- 分享你的自定义配置

---

## 📈 进度跟踪

使用这些检查表按级别跟踪你的进度。随时运行 `/self-assessment` 以获取最新的技能状况，每次完成教程后运行 `/lesson-quiz [lesson]` 以确认你的理解程度。

### 🟢 级别 1：初级
- [ ] 完成 [01-slash-commands](01-slash-commands/)
- [ ] 完成 [02-memory](02-memory/)
- [ ] 首先创建了自定义斜杠命令
- [ ] 设置项目记忆
- [ ] **里程碑 1A 已达成**
- [ ] 完成 [08-checkpoints](08-checkpoints/)
- [ ] 完成 [10-cli](10-cli/) 基础工作
- [ ] 创建并恢复到某个检查点
- [ ] 使用交互和打印模式
- [ ] **里程碑 1B 已达成**

### 🔵 级别 2：中级
- [ ] 完成 [03-skills](03-skills/)
- [ ] 完成 [06-hooks](06-hooks/)
- [ ] 首先安装的技能
- [ ] 设置 PreToolUse 钩子
- [ ] **里程碑 2A 已达成**
- [ ] 完成 [05-mcp](05-mcp/)
- [ ] 完成 [04-subagents](04-subagents/)
- [ ] 连接 GitHub MCP
- [ ] 创建自定义子代理
- [ ] 工作流中的组合集成
- [ ] **里程碑 2B 已达成**

### 🔴 级别 3：高级
- [ ] 完成 [09-advanced-features](09-advanced-features/)
- [ ] 使用的规划模式成功
- [ ] 配置好的权限模式（包括 6 种模式，其中包含自动模式）
- [ ] 使用过带有安全分类器的自动模式
- [ ] 使用扩展思考切换功能
- [ ] 探索通道和语音听写
- [ ] **里程碑 3A 已达成**
- [ ] 完成 [07-plugins](07-plugins/)
- [ ] 完成 [10-cli](10-cli/) 高级使用
- [ ] 设置打印模式（`claude -p`）CI/CD
- [ ] 创建了 JSON 输出以用于自动化操作
- [ ] 将 Claude 集成到 CI/CD 流程中
- [ ] 创建团队插件
- [ ] **里程碑 3B 已经实现**

---

## 🆘 常见的学习挑战

### 挑战 1：“同时涉及太多概念”
**解决方案**：一次只专注于一个里程碑。完成所有练习后再继续下一步。

### 挑战 2：“不知道该使用哪个功能”
**解决方案**：参阅首页的[使用场景对照表](README.md#你能用这些功能做什么)。

### 挑战 3：“配置不起作用”
**解决方案**：检查 [故障排查](README.md#troubleshooting) 部分并确认文件位置。

### 挑战 4：“各种概念似乎有重叠”
**解决方案**：查看 [功能对比](README.md#feature-comparison) 表以了解差异。

### 挑战 5：“难以记住所有内容”
**解决方案**：自己制作学习手册。使用检查点来安全地进行实验。

### 挑战 6：“我有经验，但不确定从何开始”
**解决方案**：请参考上面的 [自我评估测试](#-评估自己的水平) 内容。回到自己的水平线，通过前提条件检查来发现任何不足之处。

---

## 🎯 完成后接下来怎么办？

一旦你完成了所有里程碑：

1. **创建团队文档** - 记录团队中的 Claude Code 设置情况
2. **构建自定义插件** - 整理团队的工作流程，包括新的清单字段（`workflows`、`channels`、`dependencies`）
3. **试试 `/design`** - 在设计画布上绘制 UI 原型、界面流程或登录页面，而非手动编写 HTML 代码（v2.1.265+）
4. **探索远程控制** - 可以通过手机、浏览器或 Claude 应用程序继续进行本地 Claude Code 会话，或者通过 Claude 应用程序中的设备卡片在手机上开始会话
5. **尝试网络会话** - 通过基于浏览器的界面使用 Claude Code 进行远程开发
6. **使用桌面应用** - 通过原生桌面应用程序使用 Claude Code 功能
7. **使用自动模式** - 让 Claude 在后台安全分类器的辅助下自主工作
8. **利用自动记忆** - 让 Claude 随着时间自动学习你的偏好
9. **设置代理 Teams** - 协调多个代理处理复杂、多方面的任务
10. **使用渠道** - 连接一个能够将事件（CI 结果、聊天消息、Webhook）推送到当前会话中的 MCP 服务器
11. **尝试语音输入** - 使用免手语音输入与 Claude Code 进行交互
12. **使用计划任务** - 使用 `/loop` 和 cron 工具实现重复任务的自动化处理（以会话为范围），或使用 `/schedule` 进行云级定时任务
13. **提供示例** - 与社区分享
14. **指导他人** - 帮助队友学习
15. **优化工作流程** - 根据使用情况不断改进
16. **保持更新** - 关注 Claude Code 的发布及新功能

---

## 📚 更多资源

### 官方文档
- [Claude Code 文档](https://code.claude.com/docs/en/overview)
- [Anthropic 文献](https://docs.anthropic.com)
- [MCP 协议规范](https://modelcontextprotocol.io)

### 博客文章
- [探索 Claude Code 斜杠命令](https://medium.com/@luongnv89/discovering-claude-code-slash-commands-cdc17f0dfb29)

### 社区
- [Anthropic Cookbook](https://github.com/anthropics/anthropic-cookbook)
- [MCP 服务器仓库](https://github.com/modelcontextprotocol/servers)

---

## 💬 反馈与支持

- **发现问题了吗？**在仓库中提交问题报告
- **有建议吗？** 提交一个 pull request
- **需要帮助吗？** 查看相关文档或向社区提问

---

**最后更新**：2026 年 11 月 12 日
**Claude Code 版本**：2.1.322
**参考来源**：
- https://code.claude.com/docs/en/overview
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/permission-modes
- https://github.com/anthropics/claude-code/releases/tag/v2.1.144
- https://github.com/anthropics/claude-code/releases/tag/v2.1.145
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/agent-teams
- https://code.claude.com/docs/en/mcp
- https://code.claude.com/docs/en/plugins/install
- https://code.claude.com/docs/en/channels
- https://code.claude.com/docs/en/remote-control
- https://code.claude.com/docs/en/scheduled-tasks
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/routines#where-the-name-routines-still-appears
- https://code.claude.com/docs/en/headless#auto-approve-tools
- https://code.claude.com/docs/en/permission-modes#which-mode-a-non-interactive-run-starts-in
- https://code.claude.com/docs/en/whats-new/2026-w34
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
**由……维护**：Claude 操作贡献者
**许可证**：用于教育目的，可自由使用与调整

---

[← 返回主 README](README.md)
