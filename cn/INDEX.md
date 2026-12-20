<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

# Claude Code 示例总索引

本页按功能分类，列出所有示例文件。

## 统计概览

- **总文件数**：100+ 个文件
- **类别**：10 个功能类别
- **插件**：3 个完整的插件
- **技能**：6 项完整技能
- **钩子**：11 个例子：钩子
- **随时可用**：所有示例

---

## 01. 斜杠命令（10 个文件）

常见工作流程的用户触发快捷键。

| 文件 | 描述 | 使用场景 |
|------|-------------|----------|
| `optimize.md` | 代码优化分析器 | 发现性能问题 |
| `pr.md` | 准备拉取请求 | PR 工作流程自动化 |
| `generate-api-docs.md` | API 文档生成器 | 生成 API 文档 |
| `commit.md` | 提交消息辅助工具 | 标准化提交 |
| `setup-ci-cd.md` | CI/CD 流水线设置 | DevOps 自动化 |
| `push-all.md` | 推进所有变更 | 快速推送工作流 |
| `unit-test-expand.md` | 扩大单元测试覆盖率 | 测试自动化 |
| `doc-refactor.md` | 文档重构 | 文档改进 |
| `pr-slash-command.png` | 截图示例 | 视觉参考 |
| `README.md` | 文档 | 设置与使用指南 |

**安装路径**：`.claude/commands/`

**用法**：`/optimize`, `/pr`, `/generate-api-docs`, `/commit`, `/setup-ci-cd`, `/push-all`, `/unit-test-expand`, `/doc-refactor`

---

## 02. 记忆（6 个文件）

持久化上下文和项目规范。

| 文件 | 描述 | 作用范围 | 位置 |
|------|-------------|-------|----------|
| `project-CLAUDE.md` | 团队项目标准 | 整个项目 | `./CLAUDE.md` |
| `directory-api-CLAUDE.md` | API 特定规则 | 目录 | `./src/api/CLAUDE.md` |
| `personal-CLAUDE.md` | 个人偏好 | 用户 | `~/.claude/CLAUDE.md` |
| `memory-saved.png` | 截图：记忆已保存 | - | 视觉参考 |
| `memory-ask-claude.png` | 截图：询问 Claude | - | 视觉参考 |
| `README.md` | 文档 | - | 参考 |

**安装**：复制到合适位置

**用法**：由 Claude 自动加载

**AGENTS.md** (v2.1.277)：当工作目录中不存在 `CLAUDE.md`、`.claude/CLAUDE.md` 或 `CLAUDE.local.md` 时，则被识别为项目说明——参见 `02-memory/README.md#agentsmd`

---

## 03. 技能（23 个文件）

使用脚本和模板自动调用的功能。

### 代码审查技能（5 个文件）
```
code-review-specialist/
├── SKILL.md                          # Skill definition — 技能定义
├── scripts/
│   ├── analyze-metrics.py            # Code metrics analyzer — 代码指标分析器
│   └── compare-complexity.py         # Complexity comparison — 复杂度对比
└── templates/
    ├── review-checklist.md           # Review checklist — 审查清单
    └── finding-template.md           # Finding documentation — 问题记录
```

**用途**：全面的代码审查，包含安全性、性能与质量分析

**自动调用**：在审查代码时

---

### 品牌语气技能（4 个文件）
```
brand-voice/
├── SKILL.md                          # Skill definition — 技能定义
├── templates/
│   ├── email-template.txt            # Email format — 邮件格式
│   └── social-post-template.txt      # Social media format — 社交媒体格式
└── tone-examples.md                  # Example messages — 消息示例
```

**用途**：确保沟通中保持一致的品牌风格

**自动调用**：在创作营销文案时

---

### 文档生成器技能（2 个文件）
```
doc-generator/
├── SKILL.md                          # Skill definition — 技能定义
└── generate-docs.py                  # Python doc extractor — Python 文档提取工具
```

**用途**：根据源代码生成完整的 API 文档。

**自动调用**：在创建/更新 API 文档时

---

### 重构技能（5 个文件）
```
refactor/
├── SKILL.md                          # Skill definition — 技能定义
├── scripts/
│   ├── analyze-complexity.py         # Complexity analyzer — 复杂度分析器
│   └── detect-smells.py              # Code smell detector — 代码异味检测器
├── references/
│   ├── code-smells.md                # Code smells catalog — 代码异味目录
│   └── refactoring-catalog.md        # Refactoring patterns — 重构手法
└── templates/
    └── refactoring-plan.md           # Refactoring plan template — 重构计划模板
```

**用途**：带有复杂度分析的系统性代码重构

**自动调用**：在重构代码时

---

### Claude MD 技能（1 个文件）
```
claude-md/
└── SKILL.md                          # Skill definition — 技能定义
```

**用途**：管理和优化 CLAUDE.md 文件

---

### 博客草稿技能（3 个文件）
```
blog-draft/
├── SKILL.md                          # Skill definition — 技能定义
└── templates/
    ├── draft-template.md             # Blog draft template — 博客草稿模板
    └── outline-template.md           # Blog outline template — 博客大纲模板
```

**用途**：结构一致的博客文章草稿

**此外**：`README.md` - 技能概述与使用指南

**安装路径**：`~/.claude/skills/` 或 `.claude/skills/`

---

## 04. 子代理（10 个文件）

具有定制功能的专业人工智能助手。

| 文件 | 描述 | 工具 | 使用场景 |
|------|-------------|-------|----------|
| `code-reviewer.md` | 代码质量分析 | Read, Grep, Glob, Bash | 全面审查 |
| `test-engineer.md` | 测试覆盖度分析 | Read, Write, Bash, Grep | 测试自动化 |
| `documentation-writer.md` | 文档创建 | Read, Write, Grep | 文档生成 |
| `secure-reviewer.md` | 安全审查（只读） | Read, Grep | 安全审计 |
| `implementation-agent.md` | 全面实施 | Read, Write, Edit, Bash, Grep, Glob | 功能开发 |
| `debugger.md` | 调试专家 | Read, Edit, Bash, Grep, Glob | 漏洞调查 |
| `data-scientist.md` | 数据分析专家 | Bash, Read, Write | 数据工作流 |
| `clean-code-reviewer.md` | 干净代码标准 | Read, Grep, Glob, Bash | 代码质量 |
| `performance-optimizer.md` | 性能瓶颈分析 | Read, Edit, Bash, Grep, Glob | 优化工作 |
| `README.md` | 文档 | - | 设置与使用指南 |

**安装路径**：`.claude/agents/`

**用法**：由主代理自动委派任务

---

## 05. MCP 协议（5 个文件）

外部工具与 API 集成。

| 文件 | 描述 | 兼容 | 使用场景 |
|------|-------------|-----------------|----------|
| `github-mcp.json` | 集成 GitHub | GitHub API | PR/议题管理 |
| `database-mcp.json` | 数据库查询 | PostgreSQL/MySQL | 实时数据查询 |
| `filesystem-mcp.json` | 文件操作 | 本地文件系统 | 文件管理 |
| `multi-mcp.json` | 多台服务器 | GitHub + DB + Slack | 完全整合 |
| `README.md` | 文档 | - | 设置与使用指南 |

**安装路径**：`.mcp.json`（项目范围）或 `~/.claude.json`（用户范围）

**用法**：`/mcp__github__list_prs` 等

---

## 06. 钩子（12 个文件）

自动执行的事件驱动自动化脚本。

| 文件 | 描述 | 事件 | 使用场景 |
|------|-------------|-------|----------|
| `format-code.sh` | 自动格式化代码 | PostToolUse（matcher: Write） | 代码格式设置 |
| `pre-commit.sh` | 在提交之前进行测试 | PreToolUse（matcher: Bash） | 测试自动化 |
| `pre-tool-check.sh` | 在命令执行之前对其进行验证和审计 | PreToolUse（matcher: Bash） | 护栏，审计日志 |
| `security-scan.sh` | 安全扫描 | PostToolUse（matcher: Write） | 安全检查 |
| `dependency-check.sh` | 扫描依赖清单中的漏洞 | PostToolUse（matcher: Write） | 供应链检查 |
| `log-bash.sh` | 记录 bash 命令 | PostToolUse（matcher: Bash） | 命令日志 |
| `notify-team.sh` | 发送通知 | PostToolUse（matcher: Bash） | 团队通知 |
| `validate-prompt.sh` | 验证提示词 | UserPromptSubmit | 验证输入 |
| `session-end.sh` | 会话结束时记录进度 | SessionEnd | 进度跟踪 |
| `context-tracker.py` | 跟踪上下文窗口使用情况 | UserPromptSubmit、Stop | 上下文监控 |
| `context-tracker-tiktoken.py` | 基于 token 的上下文跟踪 | UserPromptSubmit、Stop | 精确的 token 计数 |
| `README.md` | 文档 | - | 设置与使用指南 |

**安装路径**：在 `~/.claude/settings.json` 中配置

**用法**：在设置中配置，自动执行

**钩子类型**（5 种）决定钩子的执行方式，分别为 `command`、`http`、`prompt`、`mcp_tool` 和 `agent`。

**钩子事件**（4 类共 35 个）决定钩子的触发时机：
- 工具钩子：PreToolUse, PostToolUse, PostToolUseFailure, PostToolBatch, PermissionRequest, PermissionDenied, PreSkillShellCommand
- 会话钩子：SessionStart、Setup、SessionEnd、Stop、StopFailure、Interrupt、SubagentStart、SubagentStop
- 任务钩子：UserPromptSubmit、UserPromptExpansion、MessageDisplay、TaskCompleted、TaskCreated、TeammateIdle（TaskCompleted/TaskCreated 仅在启用待办工具时才会生效——该功能默认仅适用于 Claude 3.x 模型、Opus 4 至 4.7 版本、Sonnet 4 至 4.6 版本以及 Haiku 4.5 版本）
- 生命周期钩子：ConfigChange、CwdChanged、DirectoryAdded、FileChanged、PreCompact、PostCompact、PreModelSwitch、PostModelSwitch、WorktreeCreate、WorktreeRemove、Notification、InstructionsLoaded、Elicitation、ElicitationResult

---

## 07. 插件（3 个完整插件，39 个文件）

功能的组合集。

### PR 审查插件（11 个文件）
```
pr-review/
├── .claude-plugin/
│   └── plugin.json                   # Plugin manifest — 插件清单
├── commands/
│   ├── review-pr.md                  # Comprehensive review — 全面审查
│   ├── check-security.md             # Security check — 安全检查
│   └── check-tests.md                # Test coverage check — 测试覆盖率检查
├── agents/
│   ├── security-reviewer.md          # Security specialist — 安全专家
│   ├── test-checker.md               # Test specialist — 测试专家
│   └── performance-analyzer.md       # Performance specialist — 性能专家
├── .mcp.json                         # GitHub integration — GitHub 集成
├── hooks/
│   ├── hooks.json                    # Hook registration — 注册钩子
│   └── pre-review.js                 # Pre-review validation — 审查前验证
└── README.md                         # Plugin documentation — 插件文档
```

**功能**：安全分析、测试覆盖度、性能影响

**命令**：`/pr-review:review-pr`, `/pr-review:check-security`, `/pr-review:check-tests`

**安装**：`claude --plugin-dir ./07-plugins/pr-review` （从仓库根目录开始）

---

### DevOps 自动化插件（15 个文件）
```
devops-automation/
├── .claude-plugin/
│   └── plugin.json                   # Plugin manifest — 插件清单
├── commands/
│   ├── deploy.md                     # Deployment — 部署
│   ├── rollback.md                   # Rollback — 回滚
│   ├── status.md                     # System status — 系统状态
│   └── incident.md                   # Incident response — 事件响应
├── agents/
│   ├── deployment-specialist.md      # Deployment expert — 部署专家
│   ├── incident-commander.md         # Incident coordinator — 事件协调员
│   └── alert-analyzer.md             # Alert analyzer — 告警分析器
├── hooks/
│   ├── hooks.json                    # Hook registration — 注册钩子
│   ├── pre-deploy.js                 # Pre-deployment checks — 部署前检查
│   └── post-deploy.js                # Post-deployment tasks — 部署后任务
├── scripts/
│   ├── deploy.sh                     # Deployment automation — 自动部署
│   ├── rollback.sh                   # Rollback automation — 自动回滚
│   └── health-check.sh               # Health checks — 健康检查
└── README.md                         # Plugin documentation — 插件文档
```

**功能**：Kubernetes 部署、回退、监控、事件响应

**命令**：`/devops-automation:deploy`, `/devops-automation:rollback`, `/devops-automation:status`, `/devops-automation:incident`

**安装**：`claude --plugin-dir ./07-plugins/devops-automation` （从仓库根目录开始）

---

### 文档插件（13 个文件）
```
documentation/
├── .claude-plugin/
│   └── plugin.json                   # Plugin manifest — 插件清单
├── commands/
│   ├── generate-api-docs.md          # API docs generation — 生成 API 文档
│   ├── generate-readme.md            # README creation — 创建 README
│   ├── sync-docs.md                  # Doc synchronization — 同步文档
│   └── validate-docs.md              # Doc validation — 验证文档
├── agents/
│   ├── api-documenter.md             # API doc specialist — API 文档专家
│   ├── code-commentator.md           # Code comment specialist — 代码注释专家
│   └── example-generator.md          # Example creator — 示例编写助手
├── .mcp.json                         # GitHub integration — GitHub 集成
├── templates/
│   ├── api-endpoint.md               # API endpoint template — API 端点模板
│   ├── function-docs.md              # Function doc template — 函数文档模板
│   └── adr-template.md               # ADR template — 架构决策记录模板
└── README.md                         # Plugin documentation — 插件文档
```

**功能**：API 文档，README 生成，文档同步，验证

**命令**：`/documentation:generate-api-docs`, `/documentation:generate-readme`, `/documentation:sync-docs`, `/documentation:validate-docs`

**安装**：`claude --plugin-dir ./07-plugins/documentation` （从仓库根目录开始）

**此外**：`README.md` - 插件概述与使用指南

---

## 08. 检查点与回退（2 个文件）

保存对话状态，探索替代方案。

| 文件 | 描述 | 内容 |
|------|-------------|---------|
| `README.md` | 文档 | 全面检查点指南 |
| `checkpoint-examples.md` | 实战示例 | 数据库迁移，性能优化，UI 迭代，调试 |
| | | |

**核心概念**：
- **检查点**：对话状态的快照
- **回退**：返回之前的检查点
- **分支起点**：探索多种方法

**用法**：
```
# Checkpoints are created automatically with every user prompt — 用户每次提交提示词时都会自动创建检查点
# To rewind, press Esc twice or use: — 回退时连按两次 Esc，或使用下方命令
/rewind
# Then choose: Restore code and conversation, Restore conversation, — 接着可选择恢复代码和对话、仅恢复对话、
# Restore code, Summarize from here, Summarize up to here, or Never mind — 仅恢复代码、从此处开始总结、总结至此处或取消。
```

**使用场景**：
- 尝试不同的实现方式
- 从错误中恢复
- 安全地尝试新方案
- 比较解决方案
- A/B 测试

---

## 09. 高级功能（4 个文件）

用于复杂工作流的先进能力。

| 文件 | 描述 | 功能 |
|------|-------------|----------|
| `README.md` | 完整指南 | 所有高级功能文档 |
| `config-examples.json` | 配置示例 | 10+ 特定于用例的配置 |
| `planning-mode-examples.md` | 规划示例 | REST API，数据库迁移，重构 |
| `setup-auto-mode-permissions.py` | 自动模式的种子 `permissions.allow` | 幂等性，`--dry-run` 和主动选择标志 |
| 动态工作流 | 使用 `/workflows`（v2.1.154）的确定性多代理调度 | 全面审计、迁移、扩展 |
| 定时任务 | 使用 `/loop` 和 cron 工具实现的、与会话相关的重复任务 | 自动化定期工作流 |
| 集成 Chrome | 通过 Chrome 扩展中的 Claude，在你的 Chrome 浏览器中进行浏览器自动化操作 | 网页测试与抓取 |
| 远程控制（扩展版） | 连接方式、安全性、对比表、设备卡片 | 远程会话管理（不再作为研究预览） |
| 跨会话消息 | `SendMessage` / `ListAgents`，包括 `notify_when_idle` (v2.1.236) | 协调该设备上的会话，或通过远程控制在其他设备和云端上进行的会话 |
| 键盘定制 | 自定义快捷键、和弦支持、上下文 | 个性化快捷方式 |
| 桌面应用（扩展版） | 连接器，launch.json，企业功能 | 桌面集成 |
| | | |

**包含的先进功能**：

### 规划模式
- 制定详细的实施计划
- 时间估算与风险评估
- 系统化的任务分解

### 扩展思考
- 针对复杂问题进行深入推理
- 建筑决策分析
- 权衡评估

### 后台任务
- 长时间运行的操作而不造成阻塞
- 并行开发工作流
- 任务管理与监控

### 动态工作流（v2.1.154）
- 对数十到数百个后台代理的确定性调度
- 分布式/流水线/并行阶段以实现全面覆盖
- 以 `/workflows` 模式运行；在 `/effort`（`/effort ultracode [on|off]`）中切换 Ultracode 选项可使其在会话期间开启，且不会改变难度级别（v2.1.284）；`ultracode` 设置则使其保持开启状态
- 默认规模建议为 medium（v2.1.219），Pro 套餐上则为 small（v2.1.271+）。从 v2.1.271 起，medium 的目标是使用少于 10 个代理（此前为 15 个）。可在 `/config` 中通过 **Dynamic workflow size** 调整

### 权限模式
- **手动**：在阅读之外的内容之前先询问一下（自 v2.1.200 起以“手动”形式显示；配置值仍为 `default`）
- **acceptEdits**：自动接受文件修改，邀请他人参与
- **计划**：研究并提出修改方案，但不实际执行这些修改——Claude 会读取文件、运行 Shell 命令进行探索，然后制定计划；修改内容会一直被阻塞，直到你批准该计划为止（除非是在具有绕过权限的交互式终端会话中）
- **自动**：所有内容都经过后台安全检查——分类器会审核命令以及受保护的目录写入操作（通过 `autoMode` 设置对象进行配置）
- **dontAsk**：只有经过预批准的工具——Claude 会拒绝所有那些本应被允许的调用。Claude 仍然会在工作目录中执行只读的 Bash 命令，以及那些被 `permissions.allow` 规则或 `PreToolUse` 钩子所允许的调用；你安装的模块也可以批准某些调用
- **bypassPermissions**：接受所有（通过 `--permission-mode bypassPermissions` 或等效的 `--dangerously-skip-permissions` 来启用）

### 无头模式 (`claude -p`)
- CI/CD 集成
- 自动化任务执行
- 批量处理

### 会话管理
- 多次工作会话
- 会话切换与保存
- 会话持久性

### 交互功能
- 键盘快捷键
- 命令历史
- 标签补全
- 多行输入

### 配置
- 全面设置管理
- 环境特定的配置
- 项目间个性化定制

### 定时任务
- 使用 `/loop` 命令的、按会话范围重复的任务
- Cron 工具：CronCreate、CronList、CronDelete
- 自动化定期工作流

### 集成 Chrome
- 通过 Chrome 扩展中的 Claude，在你的 Chrome 浏览器中进行浏览器自动化操作
- 网页测试与数据抓取功能
- 页面交互与数据提取

### 远程控制（扩展版）
- 连接方法和协议
- 安全考虑与最佳实践
- 远程访问选项对比表
- 根据研究预览——运行 `claude remote-control` 的机器会在 Claude 应用的“代码”选项卡中显示为设备卡

### 跨会话消息
- `SendMessage` 可以连接到这台电脑上的其他会话中；而通过带有 claude.ai 登录方式的远程控制会话，则可以连接到其他电脑或云端中的会话（云端会话无法使用 `SendMessage` 来回应）
- `notify_when_idle` — 当下一个会话空闲时，发送一份同意通知（v2.1.236）
- `ListAgents` 报告该会话的名称，并列出在线队友（v2.1.239）

### 键盘定制
- 自定义快捷键配置
- 多键快捷键的弦音支持
- 上下文感知的快捷键激活

### 桌面应用（扩展版）
- 用于 IDE 集成的连接器
- launch.json 配置
- 企业功能和部署

---

## 10. CLI 使用说明（1 个文件）

命令行界面使用习惯与参考。

| 文件 | 描述 | 内容 |
|------|-------------|---------|
| `README.md` | CLI 文档 | 标志、选项和使用模式 |

**关键 CLI 功能**：
- `claude` - 开始互动会话
- `claude -p "prompt"` - 无头/非交互模式
- `claude --cloud "task"` - 开始云（网络）会话
- `claude --model` - 所选模型（Fable 5.2、Fable 5.1、Fable 5、Opus 5.5、Sonnet 5.5、Opus 5、Sonnet 5、Sonnet 4.6、Opus 4.8、Haiku 5.5、Haiku 4.5）
- `claude --permission-mode` - 设置权限模式
- `claude --remote-control` - 开始一个会话，你也可以通过 claude.ai 或 Claude 应用来控制这个会话

---

## 文档文件（13 个文件）

| 文件 | 位置 | 描述 |
|------|----------|-------------|
| `README.md` | `/` | 主要案例概述 |
| `INDEX.md` | `/` | 这份完整的索引 |
| `QUICK_REFERENCE.md` | `/` | 速查卡 |
| `README.md` | `/01-slash-commands/` | 斜杠命令指南 |
| `README.md` | `/02-memory/` | 记忆指南 |
| `README.md` | `/03-skills/` | 技能指南 |
| `README.md` | `/04-subagents/` | 子代理指南 |
| `README.md` | `/05-mcp/` | MCP 指南 |
| `README.md` | `/06-hooks/` | 钩子导向器 |
| `README.md` | `/07-plugins/` | 插件指南 |
| `README.md` | `/08-checkpoints/` | 检查点指南 |
| `README.md` | `/09-advanced-features/` | 高级功能指南 |
| `README.md` | `/10-cli/` | CLI 指南 |

---

## 完整文件树

```
claude-howto/
├── README.md                                    # Main overview — 总览
├── INDEX.md                                     # This file — 本文件
├── QUICK_REFERENCE.md                           # Quick reference card — 速查卡
├── claude_concepts_guide.md                     # Original guide — 原始指南
│
├── 01-slash-commands/                           # Slash Commands — 斜杠命令
│   ├── optimize.md
│   ├── pr.md
│   ├── generate-api-docs.md
│   ├── commit.md
│   ├── setup-ci-cd.md
│   ├── push-all.md
│   ├── unit-test-expand.md
│   ├── doc-refactor.md
│   ├── pr-slash-command.png
│   └── README.md
│
├── 02-memory/                                   # Memory — 记忆
│   ├── project-CLAUDE.md
│   ├── directory-api-CLAUDE.md
│   ├── personal-CLAUDE.md
│   ├── memory-saved.png
│   ├── memory-ask-claude.png
│   └── README.md
│
├── 03-skills/                                   # Skills — 技能
│   ├── code-review-specialist/
│   │   ├── SKILL.md
│   │   ├── scripts/
│   │   │   ├── analyze-metrics.py
│   │   │   └── compare-complexity.py
│   │   └── templates/
│   │       ├── review-checklist.md
│   │       └── finding-template.md
│   ├── brand-voice/
│   │   ├── SKILL.md
│   │   ├── templates/
│   │   │   ├── email-template.txt
│   │   │   └── social-post-template.txt
│   │   └── tone-examples.md
│   ├── doc-generator/
│   │   ├── SKILL.md
│   │   └── generate-docs.py
│   ├── refactor/
│   │   ├── SKILL.md
│   │   ├── scripts/
│   │   │   ├── analyze-complexity.py
│   │   │   └── detect-smells.py
│   │   ├── references/
│   │   │   ├── code-smells.md
│   │   │   └── refactoring-catalog.md
│   │   └── templates/
│   │       └── refactoring-plan.md
│   ├── claude-md/
│   │   └── SKILL.md
│   ├── blog-draft/
│   │   ├── SKILL.md
│   │   └── templates/
│   │       ├── draft-template.md
│   │       └── outline-template.md
│   └── README.md
│
├── 04-subagents/                                # Subagents — 子代理
│   ├── code-reviewer.md
│   ├── test-engineer.md
│   ├── documentation-writer.md
│   ├── secure-reviewer.md
│   ├── implementation-agent.md
│   ├── debugger.md
│   ├── data-scientist.md
│   ├── clean-code-reviewer.md
│   └── README.md
│
├── 05-mcp/                                      # MCP Protocol — MCP 协议
│   ├── github-mcp.json
│   ├── database-mcp.json
│   ├── filesystem-mcp.json
│   ├── multi-mcp.json
│   └── README.md
│
├── 06-hooks/                                    # Hooks — 钩子
│   ├── format-code.sh
│   ├── pre-commit.sh
│   ├── security-scan.sh
│   ├── log-bash.sh
│   ├── validate-prompt.sh
│   ├── notify-team.sh
│   ├── context-tracker.py
│   ├── context-tracker-tiktoken.py
│   └── README.md
│
├── 07-plugins/                                  # Plugins — 插件
│   ├── pr-review/
│   │   ├── .claude-plugin/
│   │   │   └── plugin.json
│   │   ├── commands/
│   │   │   ├── review-pr.md
│   │   │   ├── check-security.md
│   │   │   └── check-tests.md
│   │   ├── agents/
│   │   │   ├── security-reviewer.md
│   │   │   ├── test-checker.md
│   │   │   └── performance-analyzer.md
│   │   ├── .mcp.json
│   │   ├── hooks/
│   │   │   ├── hooks.json
│   │   │   └── pre-review.js
│   │   └── README.md
│   ├── devops-automation/
│   │   ├── .claude-plugin/
│   │   │   └── plugin.json
│   │   ├── commands/
│   │   │   ├── deploy.md
│   │   │   ├── rollback.md
│   │   │   ├── status.md
│   │   │   └── incident.md
│   │   ├── agents/
│   │   │   ├── deployment-specialist.md
│   │   │   ├── incident-commander.md
│   │   │   └── alert-analyzer.md
│   │   ├── hooks/
│   │   │   ├── hooks.json
│   │   │   ├── pre-deploy.js
│   │   │   └── post-deploy.js
│   │   ├── scripts/
│   │   │   ├── deploy.sh
│   │   │   ├── rollback.sh
│   │   │   └── health-check.sh
│   │   └── README.md
│   ├── documentation/
│   │   ├── .claude-plugin/
│   │   │   └── plugin.json
│   │   ├── commands/
│   │   │   ├── generate-api-docs.md
│   │   │   ├── generate-readme.md
│   │   │   ├── sync-docs.md
│   │   │   └── validate-docs.md
│   │   ├── agents/
│   │   │   ├── api-documenter.md
│   │   │   ├── code-commentator.md
│   │   │   └── example-generator.md
│   │   ├── .mcp.json
│   │   ├── templates/
│   │   │   ├── api-endpoint.md
│   │   │   ├── function-docs.md
│   │   │   └── adr-template.md
│   │   └── README.md
│   └── README.md
│
├── 08-checkpoints/                              # Checkpoints — 检查点
│   ├── checkpoint-examples.md
│   └── README.md
│
├── 09-advanced-features/                        # Advanced Features — 高级功能
│   ├── config-examples.json
│   ├── planning-mode-examples.md
│   └── README.md
│
└── 10-cli/                                      # CLI Usage — CLI 用法
    └── README.md
```

---

## 按用例快速启动

### 代码质量与审查
```bash
# Install slash command — 安装斜杠命令
cp 01-slash-commands/optimize.md .claude/commands/

# Install subagent — 安装子代理
cp 04-subagents/code-reviewer.md .claude/agents/

# Install skill — 安装技能
cp -r 03-skills/code-review-specialist ~/.claude/skills/

# Or install complete plugin — 也可安装完整插件
claude --plugin-dir ./07-plugins/pr-review
```

### DevOps 与部署
```bash
# Install plugin (includes everything) — 安装包含全部功能的插件
claude --plugin-dir ./07-plugins/devops-automation
```

### 文档
```bash
# Install slash command — 安装斜杠命令
cp 01-slash-commands/generate-api-docs.md .claude/commands/

# Install subagent — 安装子代理
cp 04-subagents/documentation-writer.md .claude/agents/

# Install skill — 安装技能
cp -r 03-skills/doc-generator ~/.claude/skills/

# Or install complete plugin — 也可安装完整插件
claude --plugin-dir ./07-plugins/documentation
```

### 团队标准
```bash
# Set up project memory — 设置项目记忆
cp 02-memory/project-CLAUDE.md ./CLAUDE.md

# Edit to match your team's standards — 按团队规范修改
```

### 外部整合
```bash
# Set environment variables — 设置环境变量
export GITHUB_PERSONAL_ACCESS_TOKEN="your_token"
export DATABASE_URL="postgresql://..."
export SLACK_BOT_TOKEN="your-slack-bot-token"
export SLACK_TEAM_ID="T0000000000"

# Install MCP config (project scope) — 安装项目级 MCP 配置
cp 05-mcp/multi-mcp.json .mcp.json
```

### 自动化与验证
```bash
# Install hooks — 安装钩子
mkdir -p ~/.claude/hooks
cp 06-hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh

# Configure hooks in settings (~/.claude/settings.json) — 在用户设置中配置钩子
# See 06-hooks/README.md — 参见钩子章节
```

### 安全地尝试新方案
```bash
# Checkpoints are created automatically with every user prompt — 用户每次提交提示词时都会自动创建检查点
# To rewind: press Esc+Esc or use /rewind — 连按两次 Esc 或使用 /rewind 回退
# Then choose what to restore from the rewind menu — 然后从回退菜单中选择要恢复的内容

# See 08-checkpoints/README.md for examples — 示例见检查点章节
```

### 高级工作流
```bash
# Configure advanced features — 配置高级功能
# See 09-advanced-features/config-examples.json — 参见高级功能的配置示例

# Use planning mode — 使用规划模式
/plan Implement feature X

# Use permission modes — 使用权限模式
claude --permission-mode plan          # For code review (read-only) — 用于只读代码审查
claude --permission-mode acceptEdits   # Auto-accept edits — 自动接受编辑
claude --permission-mode auto          # Auto-approve safe actions — 自动批准安全操作

# Run in headless mode for CI/CD — 在 CI/CD 中以无界面模式运行
claude -p "Run tests and report results" --permission-mode auto

# Run background tasks — 运行后台任务
Run tests in background

# See 09-advanced-features/README.md for complete guide — 完整说明见高级功能章节
```

---

## 功能覆盖矩阵

| 类别 | 命令 | 代理 | MCP | 钩子 | 脚本 | 模板 | 文档 | 图片 | 合计 |
|----------|----------|--------|-----|-------|---------|-----------|------|--------|-------|
| **01 斜杠命令** | 8 | - | - | - | - | - | 1 | 1 | **10** |
| **02 记忆** | - | - | - | - | - | 3 | 1 | 2 | **6** |
| **03 个技能** | - | - | - | - | 5 | 7 | 11 | - | **23** |
| **04 子代理** | - | 9 | - | - | - | - | 1 | - | **10** |
| **05 MCP** | - | - | 4 | - | - | - | 1 | - | **5** |
| **06 个钩子** | - | - | - | 11 | - | - | 1 | - | **12** |
| **07 个插件** | 11 | 9 | 3 | 3 | 3 | 3 | 7 | - | **39** |
| **08 检查点** | - | - | - | - | - | - | 1 | 1 | **2** |
| **09 高级** | - | - | - | - | 1 | 1 | 2 | - | **4** |
| **10 CLI** | - | - | - | - | - | - | 1 | - | **1** |

---

## 学习路线

### 初学者（第 1 周）
1. ✅ 阅读 `README.md`
2. ✅ 安装 1-2 个斜杠命令
3. ✅ 创建项目记忆文件
4. ✅ 尝试基本指令

### 中级阶段（第 2-3 周）
1. ✅ 设置 GitHub MCP
2. ✅ 安装子代理
3. ✅ 尝试分配任务
4. ✅ 安装一项技能

### 进阶阶段（第 4 周及以上）
1. ✅ 安装完整的插件
2. ✅ 创建自定义斜杠命令
3. ✅ 创建自定义子代理
4. ✅ 创建自定义技能
5. ✅ 构建你自己的插件

### 专家（第 5 周及以上）
1. ✅ 设置钩子以实现自动化
2. ✅ 使用检查点进行实验
3. ✅ 配置规划模式
4. ✅ 有效使用权限模式
5. ✅ 为 CI/CD 设置无头模式
6. ✅ 主课程课程管理

---

## 按关键词搜索

### 性能
- `01-slash-commands/optimize.md` - 性能分析
- `04-subagents/code-reviewer.md` - 绩效评估
- `03-skills/code-review-specialist/` - 绩效指标
- `07-plugins/pr-review/agents/performance-analyzer.md` - 绩效专家

### 安全
- `04-subagents/secure-reviewer.md` - 安全审查
- `03-skills/code-review-specialist/` - 安全分析
- `07-plugins/pr-review/` - 安全检查

### 测试
- `04-subagents/test-engineer.md` - 测试工程师
- `07-plugins/pr-review/commands/check-tests.md` - 测试覆盖率

### 文档
- `01-slash-commands/generate-api-docs.md` - API 文档命令
- `04-subagents/documentation-writer.md` - 文档撰写器代理
- `03-skills/doc-generator/` - 文档生成器技能
- `07-plugins/documentation/` - 完整文档插件

### 部署
- `07-plugins/devops-automation/` - 完整的 DevOps 解

### 自动化
- `06-hooks/` - 事件驱动的自动化
- `06-hooks/pre-commit.sh` - 预提交自动化
- `06-hooks/format-code.sh` - 自动格式化
- `09-advanced-features/` - CI/CD 的无头模式

### 验证
- `06-hooks/security-scan.sh` - 安全验证
- `06-hooks/validate-prompt.sh` - 快速验证

### 实验研究
- `08-checkpoints/` - 安全的回退实验
- `08-checkpoints/checkpoint-examples.md` - 实战示例

### 规划
- `09-advanced-features/planning-mode-examples.md` - 规划模式示例
- `09-advanced-features/README.md` - 扩展思考

### 配置
- `09-advanced-features/config-examples.json` - 配置示例

---

## 备注

- 所有示例都可直接使用
- 根据你的具体需求进行修改
- 示例遵循 Claude Code 最佳实践
- 每个类别都有自己的 README 文件，其中包含详细的说明
- 脚本包含正确的错误处理机制
- 模板是可以自定义的

---

## 参与贡献

想要添加更多例子吗？遵循这个结构：
1. 创建合适的子目录
2. 包含使用中的 README.md
3. 遵循命名规范
4. 彻底测试
5. 更新此索引

---

**最后更新**：2026 年 11 月 12 日
**Claude Code 版本**：2.1.322
**参考来源**：
- https://code.claude.com/docs/en/tools-reference#task-tool-availability
- https://code.claude.com/docs/en/workflows#set-a-size-guideline
- https://code.claude.com/docs/en/memory#agents-md
- https://code.claude.com/docs/en/overview
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/permission-modes
- https://github.com/anthropics/claude-code/releases/tag/v2.1.153
- https://github.com/anthropics/claude-code/releases/tag/v2.1.154
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/workflows#let-claude-decide-with-ultracode
- https://code.claude.com/docs/en/cli-reference
- https://code.claude.com/docs/en/plugins/install
- https://code.claude.com/docs/en/checkpointing
- https://code.claude.com/docs/en/remote-control
- https://code.claude.com/docs/en/chrome
- https://code.claude.com/docs/en/headless#auto-approve-tools
- https://code.claude.com/docs/en/permission-modes#which-mode-a-non-interactive-run-starts-in
- https://code.claude.com/docs/en/scheduled-tasks
- https://code.claude.com/docs/en/permission-modes#allow-only-pre-approved-tools-with-dontask-mode
- https://code.claude.com/docs/en/cross-session-messaging
- https://code.claude.com/docs/en/whats-new/2026-w34
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
**总示例数**：100+ 个文件
**类别**：10 个特点
**钩子**：11 个自动化脚本
**配置示例**：10+ 种场景
**随时可用**：所有示例
