<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

<p align="center">
  <a href="https://github.com/trending">
    <img src="https://img.shields.io/badge/GitHub-🔥%20%231%20Trending-purple?style=for-the-badge&logo=github"/>
  </a>
</p>

[![GitHub Stars](https://img.shields.io/github/stars/luongnv89/claude-howto?style=flat&color=gold)](https://github.com/luongnv89/claude-howto/stargazers)
[![GitHub Forks](https://img.shields.io/github/forks/luongnv89/claude-howto?style=flat)](https://github.com/luongnv89/claude-howto/network/members)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-2.1.346-brightgreen)](CHANGELOG.md)
[![Claude Code](https://img.shields.io/badge/Claude_Code-2.1+-purple)](https://code.claude.com)

🌐 **语言**：[English](../README.md) | **简体中文**

# 用一个周末掌握 Claude Code

从第一次输入 `claude` 开始，跟着图解教程和学习路线，用可以直接复制的模板，一步步学会协调代理、钩子、技能和 MCP 服务器。

**[15 分钟快速上手](#15-分钟快速上手)** | **[评估自己的水平](#不知道从哪里开始)** | **[浏览功能目录](CATALOG.md)**

---

## 目录

- [初学者常遇到的难题](#初学者常遇到的难题)
- [Claude How To 如何帮你解决这些问题](#claude-how-to-如何帮你解决这些问题)
- [如何使用本教程](#如何使用本教程)
- [不知道从哪里开始？](#不知道从哪里开始)
- [15 分钟快速上手](#15-分钟快速上手)
- [你能用这些功能做什么？](#你能用这些功能做什么)
- [常见问题](#常见问题)
- [参与贡献](#参与贡献)
- [许可证](#许可证)

---

## 初学者常遇到的难题

你已经安装了 Claude Code，也试过几条提示词。接下来该做什么？

- **官方文档介绍了各项功能，却很少演示如何组合使用。** 你知道有斜杠命令，却不知道怎样把它与钩子、记忆和子代理串起来，搭建一个能为你省下几小时的工作流。
- **学习路线不够清晰。** 应该先学 MCP 还是钩子？先学技能还是子代理？翻遍了所有章节，最后可能每项功能都只懂一点。
- **示例过于简单。** 学会用斜杠命令输出“hello world”之后，离搭建能在生产环境中使用的代码审查流程还很远。这样的流程需要读取记忆、把任务分派给专业代理，还要能自动运行安全扫描。

Claude Code 还有 90% 的能力没有发挥出来，而你甚至不知道自己错过了哪些用法。

---

## Claude How To 如何帮你解决这些问题

这份指南**循序渐进，用图解和实例讲清每项功能**。教程中的模板都取自实际场景，今天就能复制到自己的项目里使用。

| | 官方文档 | 本教程 |
|--|---------------|------------|
| **格式** | 参考文档 | 配有 Mermaid 图表的教程 |
| **深度** | 功能说明 | 解释背后的工作原理 |
| **示例** | 基础代码片段 | 可直接用于生产环境的模板 |
| **结构** | 按功能组织 | 从入门到进阶的学习路线 |
| **上手方式** | 自主探索 | 提供路线图和预计用时 |
| **自我评估** | 无 | 用互动测验找出知识盲点，定制学习路线 |

### 你将获得：

- **10 个教程模块**，涵盖从斜杠命令到自定义代理团队的所有 Claude Code 功能
- **可直接复制的配置** — 斜杠命令、CLAUDE.md 模板、钩子脚本、MCP 配置、子代理定义和完整的插件包
- **Mermaid 图表**，展示各项功能的内部工作原理，让你既知道*怎么用*，也理解*为什么*
- **循序渐进的学习路线**，用 11–13 小时从新手成长为熟练用户
- **内置自测** — 直接在 Claude Code 中运行 `/self-assessment` 或 `/lesson-quiz hooks`，找出需要补习的内容

**[开始学习  ->](LEARNING-ROADMAP.md)**

---

## 如何使用本教程

### 1. 评估自己的水平

完成 [自测题](LEARNING-ROADMAP.md#-评估自己的水平)，或在 Claude Code 中运行 `/self-assessment`。系统会根据你已掌握的知识生成个性化学习路线图。

### 2. 按照路线学习

按顺序学习 10 个模块，每个模块都以上一模块为基础。学习时可以直接把模板复制到自己的项目里。

### 3. 将多项功能组合成工作流

组合使用各项功能，才能充分发挥它们的作用。你将学会把斜杠命令、记忆、子代理和钩子串联成自动化流程，用于代码审查、部署和文档生成。

### 4. 检验学习成果

每学完一个模块就运行一次 `/lesson-quiz [topic]`。测验会指出遗漏的知识点，方便你及时查漏补缺。

**[15 分钟快速上手](#15-分钟快速上手)**

---

## 开发者的认可

- 每天使用 Claude Code 的开发者为项目点亮了 **GitHub Star**
- 许多团队 **Fork 了这个项目**，根据自己的工作流程调整教程
- **持续维护** — 随 Claude Code 的每次发布同步更新（教程对应版本为 2026 年 12 月的 v2.1.346）
- **社区共建** — 开发者分享自己在实际项目中使用的配置

[![Star History Chart](https://api.star-history.com/svg?repos=luongnv89/claude-howto&type=Date)](https://star-history.com/#luongnv89/claude-howto&Date)

---

## 不知道从哪里开始？

可以先做自测，也可以直接选择适合自己的级别：

| 级别 | 你已经会…… | 建议从这里开始 | 时间 |
|-------|-----------|------------|------|
| **初级** | 启动 Claude Code 并对话 | [斜杠命令](01-slash-commands/) | ~2.5 小时 |
| **中级** | 使用 CLAUDE.md 和自定义命令 | [技能](03-skills/) | ~3.5 小时 |
| **高级** | 配置 MCP 服务器和钩子 | [高级功能](09-advanced-features/) | ~5 小时 |

**涵盖全部 10 个模块的学习路线：**

| 顺序 | 模块 | 级别 | 时间 |
|-------|--------|-------|------|
| 1 | [斜杠命令](01-slash-commands/) | 初级 | 30 分钟 |
| 2 | [记忆](02-memory/) | 初级+ | 45 分钟 |
| 3 | [检查点](08-checkpoints/) | 中级 | 45 分钟 |
| 4 | [CLI 基础](10-cli/) | 初级+ | 30 分钟 |
| 5 | [技能](03-skills/) | 中级 | 1 小时 |
| 6 | [钩子](06-hooks/) | 中级 | 1 小时 |
| 7 | [MCP](05-mcp/) | 中级+ | 1 小时 |
| 8 | [子代理](04-subagents/) | 中级+ | 1.5 小时 |
| 9 | [高级功能](09-advanced-features/) | 高级 | 2-3 小时 |
| 10 | [插件](07-plugins/) | 高级 | 2 小时 |

**[完整学习路线图 ->](LEARNING-ROADMAP.md)**

---

## 15 分钟快速上手

> **安装说明**：从 v2.1.113 开始，Claude Code 为 macOS、Linux 和 Windows 分别提供原生二进制文件。推荐使用原生安装程序（`curl -fsSL https://claude.ai/install.sh | bash`）。官方 README 已将通过 npm 安装的方式标记为弃用，建议优先选择原生安装程序、Homebrew（`brew install --cask claude-code`）或 WinGet（`winget install Anthropic.ClaudeCode`）。作为参考，`npm install -g @anthropic-ai/claude-code` 会在安装时通过对应平台的可选依赖下载同一个原生二进制文件。npm 12 默认跳过 Claude Code 的 postinstall 步骤，安装结束时会出现 `Error: claude native binary not installed.`。此时请改用原生安装程序，或按 [修复 npm 12 安装问题](https://code.claude.com/docs/en/troubleshoot-install#fix-an-npm-12-install) 中的说明操作。从 v2.1.116 起，下载地址改为 `https://downloads.claude.ai/claude-code-releases`，企业代理必须将该主机加入允许列表。

```bash
# 1. Clone the guide — 克隆教程仓库
git clone https://github.com/luongnv89/claude-howto.git
cd claude-howto

# 2. Copy your first slash command — 复制第一条斜杠命令
mkdir -p /path/to/your-project/.claude/commands
cp 01-slash-commands/optimize.md /path/to/your-project/.claude/commands/

# 3. Try it — in Claude Code, type: — 在 Claude Code 中输入下方命令试用
# /optimize

# 4. Ready for more? Set up project memory: — 下一步可设置项目记忆
cp 02-memory/project-CLAUDE.md /path/to/your-project/CLAUDE.md

# 5. Install a skill: — 安装一项技能
cp -r 03-skills/code-review-specialist ~/.claude/skills/
```

想把基础环境一次配好？可以按下面的步骤完成**一小时基础配置**：

```bash
# Slash commands (15 min) — 斜杠命令（15 分钟）
cp 01-slash-commands/*.md .claude/commands/

# Project memory (15 min) — 项目记忆（15 分钟）
cp 02-memory/project-CLAUDE.md ./CLAUDE.md

# Install a skill (15 min) — 安装技能（15 分钟）
cp -r 03-skills/code-review-specialist ~/.claude/skills/

# Weekend goal: add hooks, subagents, MCP, and plugins — 周末目标：添加钩子、子代理、MCP 和插件
# Follow the learning path for guided setup — 按照学习路线逐步配置
```

**[查看完整安装说明](#15-分钟快速上手)**

---

## 你能用这些功能做什么？

| 使用场景 | 需要组合的功能 |
|----------|------------------------|
| **自动化代码审查** | 斜杠命令 + 子代理 + 记忆 + MCP |
| **团队新人入职** | 记忆 + 斜杠命令 + 插件 |
| **CI/CD 自动化** | CLI 参考手册 + 钩子 + 后台任务 |
| **生成文档** | 技能 + 子代理 + 插件 |
| **安全审计** | 子代理 + 技能 + 钩子（只读模式） |
| **DevOps 流水线** | 插件 + MCP + 钩子 + 后台任务 |
| **复杂重构** | 检查点 + 规划模式 + 钩子 |

---

## 常见问题

**教程免费吗？**
免费。项目采用 MIT 许可证，永久免费。个人、工作和团队项目均可使用，只需保留许可声明。

**教程还在维护吗？**
一直在维护。教程随 Claude Code 的每次发布同步更新。当前版本为 v2.1.346（2026 年 12 月），兼容 Claude Code 2.1 及以上版本。

**这份教程与官方文档有什么区别？**
官方文档便于查阅各项功能，本教程则通过图表、可用于生产环境的模板和循序渐进的学习路线带你实操。两者相辅相成，建议从这里入门，需要了解具体细节时再查阅官方文档。

**学完全部内容需要多久？**
完整学习路线需要 11–13 小时。只要复制一个斜杠命令模板并试用，15 分钟内就能看到效果。

**Claude Sonnet、Haiku 和 Opus 都能用吗？**
可以。所有模板都兼容 Claude Fable 5.2、Claude Fable 5.1、Claude Fable 5、Claude Opus 5.5、Claude Opus 5、Claude Sonnet 5.5、Claude Sonnet 5、Claude Sonnet 4.6、Claude Opus 4.8、Claude Haiku 5.5 和 Claude Haiku 4.5。

**我能参与贡献吗？**
当然可以。贡献指南见 [CONTRIBUTING.md](CONTRIBUTING.md)。欢迎补充示例、修复错误、改进文档或分享社区模板。

**可以离线阅读吗？**
可以。运行 `uv run scripts/build_epub.py` 即可生成 EPUB 电子书，包含全部内容和渲染好的图表。

---

## 今天就开始学习 Claude Code

你已经装好了 Claude Code。想把工作效率提升十倍，下一步就是学会充分利用它。本指南会提供清晰的学习路线、图解说明和可直接复制的模板。

采用 MIT 许可证，永久免费。你可以克隆或 Fork 这个项目，按自己的需求改造它。

**[开始学习 ->](LEARNING-ROADMAP.md)** | **[浏览功能目录](CATALOG.md)** | **[15 分钟快速上手](#15-分钟快速上手)**

---

<details>
<summary>快速导航 · 全部功能</summary>

| 功能 | 描述 | 文件夹 |
|---------|-------------|--------|
| **功能目录** | 含安装命令的完整参考手册 | [CATALOG.md](CATALOG.md) |
| **斜杠命令** | 由用户触发的快捷操作 | [01-slash-commands/](01-slash-commands/) |
| **记忆** | 持久化上下文 | [02-memory/](02-memory/) |
| **技能** | 可复用的功能 | [03-skills/](03-skills/) |
| **子代理** | 分工明确的 AI 助手 | [04-subagents/](04-subagents/) |
| **MCP 协议** | 访问外部工具 | [05-mcp/](05-mcp/) |
| **钩子** | 事件驱动的自动化 | [06-hooks/](06-hooks/) |
| **插件** | 打包发布的功能 | [07-plugins/](07-plugins/) |
| **检查点** | 会话快照与回退 | [08-checkpoints/](08-checkpoints/) |
| **高级功能** | 规划、思考、后台任务 | [09-advanced-features/](09-advanced-features/) |
| **CLI 参考手册** | 命令、标志和选项 | [10-cli/](10-cli/) |
| **博客文章** | 实际应用示例 | [博客文章](https://medium.com/@luongnv89) |

</details>

<details>
<summary><a id="feature-comparison"></a>功能对比</summary>

| 功能 | 调用方式 | 持久性 | 最适合 |
|---------|-----------|------------|----------|
| **斜杠命令** | 手动（`/cmd`） | 仅当前会话 | 快捷操作 |
| **记忆** | 自动加载 | 跨会话 | 长期学习 |
| **技能** | 自动调用 | 文件系统 | 自动化工作流 |
| **子代理** | 自动委派 | 独立上下文 | 任务分配 |
| **MCP 协议** | 自动查询 | 实时 | 访问实时数据 |
| **钩子** | 事件触发 | 取决于配置 | 自动化与验证 |
| **插件** | 一条命令 | 全部功能 | 完整解决方案 |
| **检查点** | Manual/Auto | 按会话保存 | 安全地尝试新方案 |
| **规划模式** | Manual/Auto | 规划阶段 | 复杂的实现任务 |
| **后台任务** | 手动 | 任务时长 | 长时间运行的操作 |
| **CLI 参考手册** | 终端命令 | Session/Script | 自动化与脚本编写 |

</details>

<details>
<summary>安装速查表</summary>

```bash
# Slash Commands — 斜杠命令
cp 01-slash-commands/*.md .claude/commands/

# Memory — 记忆
cp 02-memory/project-CLAUDE.md ./CLAUDE.md

# Skills — 技能
cp -r 03-skills/code-review-specialist ~/.claude/skills/

# Subagents — 子代理
cp 04-subagents/*.md .claude/agents/

# MCP
claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"

# Hooks — 钩子
mkdir -p ~/.claude/hooks
cp 06-hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh

# Plugins (load a local plugin from the repo root) — 插件，从仓库根目录加载本地插件
claude --plugin-dir ./07-plugins/pr-review

# Checkpoints (auto-enabled, configure in settings) — 检查点，默认启用，可在设置中配置
# See 08-checkpoints/README.md — 参见检查点章节

# Advanced Features (configure in settings) — 高级功能，可在设置中配置
# See 09-advanced-features/config-examples.json — 参见高级功能的配置示例

# CLI Reference (no installation needed) — CLI 参考，无需安装
# See 10-cli/README.md for usage examples — 用法示例见 CLI 章节
```

</details>

<details>
<summary>01. 斜杠命令</summary>

**位置**：[01-slash-commands/](01-slash-commands/)

**内容**：以 Markdown 文件形式保存、由用户主动调用的快捷命令

**示例**：
- `optimize.md` - 代码优化分析
- `pr.md` - 准备拉取请求
- `generate-api-docs.md` - API 文档生成器

**安装**：
```bash
cp 01-slash-commands/*.md /path/to/project/.claude/commands/
```

**用法**：
```
/optimize
/pr
/generate-api-docs
```

**了解更多**：[探索 Claude Code 斜杠命令](https://medium.com/@luongnv89/discovering-claude-code-slash-commands-cdc17f0dfb29)

</details>

<details>
<summary>02. 记忆</summary>

**位置**：[02-memory/](02-memory/)

**内容**：跨会话保留的上下文

**示例**：
- `project-CLAUDE.md` - 团队共用的项目规范
- `directory-api-CLAUDE.md` - 针对特定目录的规则
- `personal-CLAUDE.md` - 个人偏好

**安装**：
```bash
# Project memory — 项目记忆
cp 02-memory/project-CLAUDE.md /path/to/project/CLAUDE.md

# Directory memory — 目录记忆
cp 02-memory/directory-api-CLAUDE.md /path/to/project/src/api/CLAUDE.md

# Personal memory — 个人记忆
cp 02-memory/personal-CLAUDE.md ~/.claude/CLAUDE.md
```

**用法**：由 Claude 自动加载

</details>

<details>
<summary>03. 技能</summary>

**位置**：[03-skills/](03-skills/)

**内容**：包含说明和脚本、可自动调用的复用功能

**示例**：
- `code-review-specialist/` - 借助脚本进行全面的代码审查
- `brand-voice/` - 检查品牌文风是否一致
- `doc-generator/` - API 文档生成器

**安装**：
```bash
# Personal skills — 个人技能
cp -r 03-skills/code-review-specialist ~/.claude/skills/

# Project skills — 项目技能
cp -r 03-skills/code-review-specialist /path/to/project/.claude/skills/
```

**用法**：在相关场景下自动调用

</details>

<details>
<summary>04. 子代理</summary>

**位置**：[04-subagents/](04-subagents/)

**内容**：拥有独立上下文和自定义提示词的专业 AI 助手

**示例**：
- `code-reviewer.md` - 全面分析代码质量
- `test-engineer.md` - 测试策略与覆盖率
- `documentation-writer.md` - 技术文档
- `secure-reviewer.md` - 专项安全审查（只读）
- `implementation-agent.md` - 实现完整功能

**安装**：
```bash
cp 04-subagents/*.md /path/to/project/.claude/agents/
```

**用法**：由主代理自动委派任务

</details>

<details>
<summary>05. MCP 协议</summary>

**位置**：[05-mcp/](05-mcp/)

**内容**：用于访问外部工具和 API 的 Model Context Protocol（模型上下文协议）

**示例**：
- `github-mcp.json` - 集成 GitHub
- `database-mcp.json` - 数据库查询（将 `DATABASE_URL` 指向仅具备 SELECT 权限的用户，参见 [只读配置](05-mcp/README.md#示例-2数据库-mcp-设置)）
- `filesystem-mcp.json` - 文件操作
- `multi-mcp.json` - 多个 MCP 服务器

**安装**：
```bash
# Set environment variables — 设置环境变量
export DATABASE_URL="postgresql://..."

# Add MCP server via CLI — 通过 CLI 添加 MCP 服务器
claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"

# Or add to project .mcp.json manually (see 05-mcp/ for examples) — 也可手动添加到项目的 .mcp.json，示例见 05-mcp/
```

**用法**：配置完成后，Claude 即可直接使用这些 MCP 工具

</details>

<details>
<summary>06. 钩子</summary>

**位置**：[06-hooks/](06-hooks/)

**内容**：响应 Claude Code 事件并自动执行的 shell 命令

**示例**：
- `format-code.sh` - 写入后自动格式化代码
- `pre-commit.sh` - 提交前运行测试
- `security-scan.sh` - 扫描安全问题
- `log-bash.sh` - 记录所有 Bash 命令
- `validate-prompt.sh` - 验证用户提示词
- `notify-team.sh` - 事件发生时发送通知

**安装**：
```bash
mkdir -p ~/.claude/hooks
cp 06-hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh
```

在 `~/.claude/settings.json` 中配置钩子：
```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write",
        "hooks": [
          { "type": "command", "command": "~/.claude/hooks/format-code.sh" },
          { "type": "command", "command": "~/.claude/hooks/security-scan.sh" }
        ]
      }
    ]
  }
}
```

**用法**：事件发生时自动执行钩子

**钩子类型**（5 种）决定钩子的执行方式，分别为 `command`、`http`、`prompt`、`mcp_tool` 和 `agent`。

**钩子事件**（4 类共 35 个）决定钩子的触发时机：
- **工具钩子**：`PreToolUse`, `PostToolUse`, `PostToolUseFailure`, `PostToolBatch`, `PermissionRequest`, `PermissionDenied`, `PreSkillShellCommand`
- **会话钩子**：`SessionStart`, `Setup`, `SessionEnd`, `Stop`, `StopFailure`, `Interrupt`, `SubagentStart`, `SubagentStop`
- **任务钩子**：`UserPromptSubmit`、`UserPromptExpansion`、`MessageDisplay`、`TaskCompleted`、`TaskCreated`、`TeammateIdle`。其中 `TaskCompleted` 和 `TaskCreated` 仅在启用待办事项工具时触发。只有 Claude 3.x 系列、Opus 4 至 4.7、Sonnet 4 至 4.6 和 Haiku 4.5 默认启用这些工具（可用 `CLAUDE_CODE_ENABLE_TODO_TOOLS=1` 恢复）
- **生命周期钩子**：`ConfigChange`, `CwdChanged`, `DirectoryAdded`, `FileChanged`, `PreCompact`, `PostCompact`, `PreModelSwitch`, `PostModelSwitch`, `WorktreeCreate`, `WorktreeRemove`, `Notification`, `InstructionsLoaded`, `Elicitation`, `ElicitationResult`

</details>

<details>
<summary>07. 插件</summary>

**位置**：[07-plugins/](07-plugins/)

**内容**：将命令、代理、MCP 和钩子打包在一起的功能集合

**示例**：
- `pr-review/` - 完整的 PR 审查工作流
- `devops-automation/` - 部署和监控
- `documentation/` - 生成文档

**安装**：
```bash
# From the repo root (this repo ships no marketplace, so /plugin install does not apply) — 从仓库根目录运行。本仓库未提供插件市场，因此不适用 /plugin install。
claude --plugin-dir ./07-plugins/pr-review
claude --plugin-dir ./07-plugins/devops-automation
claude --plugin-dir ./07-plugins/documentation
```

**用法**：使用插件内置的斜杠命令和功能

</details>

<details>
<summary>08. 检查点与回退</summary>

**位置**：[08-checkpoints/](08-checkpoints/)

**内容**：保存对话状态，随时回到之前的节点，尝试其他方案

**核心概念**：
- **检查点**：对话状态的快照
- **回退**：返回之前的检查点
- **分支起点**：从同一检查点出发，探索多种方案

**用法**：
```
# Checkpoints are created automatically with every user prompt — 用户每次提交提示词时都会自动创建检查点
# To rewind, press Esc twice or use: — 回退时连按两次 Esc，或使用下方命令
/rewind

# Then choose from six options: — 然后从以下六项中选择
# 1. Restore code and conversation — 恢复代码和对话
# 2. Restore conversation — 恢复对话
# 3. Restore code — 恢复代码
# 4. Summarize from here — 从此处开始总结
# 5. Summarize up to here — 总结至此处
# 6. Never mind — 取消
```

**使用场景**：
- 尝试不同的实现方式
- 从错误中恢复
- 安全地尝试新方案
- 对比备选方案
- 对不同设计进行 A/B 测试

</details>

<details>
<summary>09. 高级功能</summary>

**位置**：[09-advanced-features/](09-advanced-features/)

**内容**：面向复杂工作流和自动化任务的高级功能

**包含的功能**：
- **规划模式** — 编写代码前，先制订详细的实施计划
- **扩展思考** — 针对复杂问题进行深入推理（用 `Alt+T` / `Option+T` 切换）
- **后台任务** — 在后台执行耗时操作，不阻塞当前任务
- **权限模式** — `manual`（配置值为 `default`）、`acceptEdits`、`plan`、`auto`、`dontAsk`、`bypassPermissions`
- **无头模式** — 在 CI/CD 中运行 Claude Code：`claude -p "Run tests and generate report" --permission-mode auto`
- **会话管理** — `/resume`, `/rename`, `/fork`, `/branch`, `claude -c`, `claude -r`
- **配置** — 在 `~/.claude/settings.json` 中自定义行为

完整配置请参阅 [config-examples.json](09-advanced-features/config-examples.json)。

</details>

<details>
<summary>10. CLI 参考手册</summary>

**位置**：[10-cli/](10-cli/)

**内容**：Claude Code 命令行界面完整参考手册

**快速示例**：
```bash
# Interactive mode — 交互模式
claude "explain this project"

# Print mode (non-interactive) — 打印模式，非交互式
claude -p "review this code"

# Process file content — 处理文件内容
cat error.log | claude -p "explain this error"

# JSON output for scripts — 为脚本输出 JSON
claude -p --output-format json "list functions"

# Resume session — 恢复会话
claude -r "feature-auth" "continue implementation"
```

**使用场景**：集成 CI/CD 流水线、编写自动化脚本、批处理、多会话工作流和自定义代理配置

</details>

<details>
<summary>工作流示例</summary>

### 完整的代码审查工作流

```markdown
# Uses: Slash Commands + Subagents + Memory + MCP — 用到斜杠命令、子代理、记忆和 MCP

User: /review-pr — 用户发起 PR 审查

Claude:
1. Loads project memory (coding standards) — 加载项目记忆中的编码规范
2. Fetches PR via GitHub MCP — 通过 GitHub MCP 获取 PR
3. Delegates to code-reviewer subagent — 委派给 code-reviewer 子代理
4. Delegates to test-engineer subagent — 委派给 test-engineer 子代理
5. Synthesizes findings — 汇总发现
6. Provides comprehensive review — 给出全面审查结果
```

### 自动生成文档

```markdown
# Uses: Skills + Subagents + Memory — 用到技能、子代理和记忆

User: "Generate API documentation for the auth module" — 用户：为身份验证模块生成 API 文档

Claude:
1. Loads project memory (doc standards) — 加载项目记忆中的文档规范
2. Detects doc generation request — 识别生成文档的请求
3. Auto-invokes doc-generator skill — 自动调用 doc-generator 技能
4. Delegates to api-documenter subagent — 委派给 api-documenter 子代理
5. Creates comprehensive docs with examples — 生成包含示例的完整文档
```

### DevOps 部署

```markdown
# Uses: Plugins + Subagents + Hooks — 用到插件、子代理和钩子

User: /devops-automation:deploy production — 用户发起生产环境部署

Claude:
1. Runs pre-deploy hook (validates environment) — 运行部署前钩子，验证环境
2. Delegates to deployment-specialist subagent — 委派给 deployment-specialist 子代理
3. Runs the deploy script (kubectl) — 运行使用 kubectl 的部署脚本
4. Monitors progress — 监控进度
5. Runs post-deploy hook (health checks) — 运行部署后钩子，执行健康检查
6. Reports status — 报告状态
```

</details>

<details>
<summary>目录结构</summary>

```
├── 01-slash-commands/
│   ├── optimize.md
│   ├── pr.md
│   ├── generate-api-docs.md
│   └── README.md
├── 02-memory/
│   ├── project-CLAUDE.md
│   ├── directory-api-CLAUDE.md
│   ├── personal-CLAUDE.md
│   └── README.md
├── 03-skills/
│   ├── code-review-specialist/
│   │   ├── SKILL.md
│   │   ├── scripts/
│   │   └── templates/
│   ├── brand-voice/
│   │   ├── SKILL.md
│   │   └── templates/
│   ├── doc-generator/
│   │   ├── SKILL.md
│   │   └── generate-docs.py
│   └── README.md
├── 04-subagents/
│   ├── code-reviewer.md
│   ├── test-engineer.md
│   ├── documentation-writer.md
│   ├── secure-reviewer.md
│   ├── implementation-agent.md
│   └── README.md
├── 05-mcp/
│   ├── github-mcp.json
│   ├── database-mcp.json
│   ├── filesystem-mcp.json
│   ├── multi-mcp.json
│   └── README.md
├── 06-hooks/
│   ├── format-code.sh
│   ├── pre-commit.sh
│   ├── security-scan.sh
│   ├── log-bash.sh
│   ├── validate-prompt.sh
│   ├── notify-team.sh
│   └── README.md
├── 07-plugins/
│   ├── pr-review/
│   ├── devops-automation/
│   ├── documentation/
│   └── README.md
├── 08-checkpoints/
│   ├── checkpoint-examples.md
│   └── README.md
├── 09-advanced-features/
│   ├── config-examples.json
│   ├── planning-mode-examples.md
│   └── README.md
├── 10-cli/
│   └── README.md
└── README.md (this file) — 本文件
```

</details>

<details>
<summary>最佳实践</summary>

### 推荐做法
- 从简单的斜杠命令入手
- 逐步添加功能
- 用记忆保存团队规范
- 先在本地测试配置
- 为自定义实现编写文档
- 将项目配置纳入版本控制
- 与团队共享插件

### 应避免的做法
- 不要重复实现已有功能
- 不要将凭据硬编码到代码里
- 不要省略文档
- 不要把简单任务复杂化
- 不要忽视安全最佳实践
- 不要提交敏感数据

</details>

<details>
<summary><a id="troubleshooting"></a>故障排查</summary>

### 功能未加载
1. 检查文件位置和命名
2. 检查文件头的 YAML 语法
3. 检查文件权限
4. 检查 Claude Code 版本是否兼容

### MCP 连接失败
1. 核对环境变量
2. 检查 MCP 服务器是否安装正确
3. 测试凭据
4. 检查网络连接

### 任务未委派给子代理
1. 检查工具权限
2. 确认代理描述是否清晰
3. 评估任务复杂度
4. 单独测试该代理

</details>

<details>
<summary>测试</summary>

本项目包含完整的自动化测试：

- **单元测试**：使用 pytest 运行 Python 测试（Python 3.10、3.11、3.12）
- **代码质量**：使用 Ruff 检查并格式化代码
- **安全**：使用 Bandit 扫描漏洞
- **类型检查**：使用 mypy 进行静态类型分析
- **构建验证**：测试 EPUB 生成过程
- **跟踪测试覆盖率**：集成 Codecov

```bash
# Install development dependencies — 安装开发依赖
uv pip install -r scripts/requirements-dev.txt

# Run all unit tests — 运行全部单元测试
pytest scripts/tests/ -v

# Run tests with coverage report — 运行测试并生成覆盖率报告
pytest scripts/tests/ -v --cov=scripts --cov-report=html

# Run code quality checks — 运行代码质量检查
ruff check scripts/
ruff format --check scripts/

# Run security scan — 运行安全扫描
bandit -c scripts/pyproject.toml -r scripts/ --exclude scripts/tests/

# Run type checking — 运行类型检查
mypy scripts/ --ignore-missing-imports
```

每次向 `main`/`develop` 推送代码或向 `main` 提交 PR 时都会自动运行测试。详情请参阅 [TESTING.md](../.github/TESTING.md)。

</details>

<details>
<summary>生成 EPUB</summary>

想离线阅读本指南？可以生成一本 EPUB 电子书：

```bash
uv run scripts/build_epub.py
```

这会生成 `claude-howto-guide.epub`，其中包含全部内容和已渲染的 Mermaid 图表。

更多选项请参阅 [scripts/README.md](scripts/README.md)。

</details>

<details>
<summary>参与贡献</summary>

发现了问题，或想贡献示例？欢迎参与！

**请阅读 [CONTRIBUTING.md](CONTRIBUTING.md)，了解以下事项：**
- 贡献类型（示例、文档、功能、错误和反馈）
- 如何搭建开发环境
- 目录结构及添加内容的方法
- 写作指南和最佳实践
- 提交代码和发起 PR 的流程

**我们的社区规范：**
- [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) - 成员之间的相处准则
- [SECURITY.md](SECURITY.md) - 安全政策和漏洞报告

### 报告安全问题

如果发现安全漏洞，请以负责任的方式报告：

1. **使用 GitHub 的私密漏洞报告功能**：https://github.com/luongnv89/claude-howto/security/advisories
2. **或阅读** [.github/SECURITY_REPORTING.md](../.github/SECURITY_REPORTING.md)，了解详细步骤
3. **不要**通过公开的 Issue 报告安全漏洞

快速上手：
1. Fork 并克隆仓库
2. 创建名称清晰的分支（`add/feature-name`、`fix/bug`、`docs/improvement`）
3. 按照指南修改内容
4. 提交拉取请求，并清楚说明改动

**需要帮助？** 可以发起 Issue 或讨论，我们会指引你完成整个流程。

</details>

<details>
<summary>更多资源</summary>

- [Claude Code 文档](https://code.claude.com/docs/en/overview)
- [MCP 协议规范](https://modelcontextprotocol.io)
- [技能仓库](https://github.com/luongnv89/skills) - 可直接使用的技能合集
- [Anthropic Cookbook](https://github.com/anthropics/anthropic-cookbook)
- [Boris Cherny 的 Claude Code 工作流](https://x.com/bcherny/status/2007179832300581177) - Claude Code 的创建者分享了他的系统化工作流，涵盖并行代理、共享 CLAUDE.md、规划模式、斜杠命令、子代理，以及支持长时间自主运行会话的验证钩子。

</details>

---

## 参与贡献

欢迎参与贡献！请参阅 [贡献指南](CONTRIBUTING.md)，了解如何开始。

---

## 许可证

MIT 许可证，详见 [许可证](LICENSE)。你可以自由使用、修改和分发，只需保留许可声明。

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.346
**参考来源**：
- https://code.claude.com/docs/en/tools-reference#task-tool-availability
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/overview
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/permission-modes
- https://platform.claude.com/docs/en/about-claude/models/overview
- https://github.com/anthropics/claude-code/releases
- https://github.com/anthropics/claude-code/releases/tag/v2.1.154
- https://code.claude.com/docs/en/model-config
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://github.com/anthropics/claude-code/releases/tag/v2.1.296
- https://code.claude.com/docs/en/setup
- https://code.claude.com/docs/en/mcp
- https://code.claude.com/docs/en/plugins/install
- https://code.claude.com/docs/en/checkpointing
- https://github.com/anthropics/claude-code
- https://code.claude.com/docs/en/changelog#2-1-302
- https://code.claude.com/docs/en/changelog#2-1-310
- https://code.claude.com/docs/en/headless#auto-approve-tools
- https://code.claude.com/docs/en/permission-modes#which-mode-a-non-interactive-run-starts-in
- https://code.claude.com/docs/en/mcp#example-query-your-postgresql-database
- https://code.claude.com/docs/en/troubleshoot-install#fix-an-npm-12-install
- https://code.claude.com/docs/en/model-config#work-with-fable
- https://www.npmjs.com/package/@anthropic-ai/claude-code
- https://code.claude.com/docs/en/changelog#2-1-323
- https://code.claude.com/docs/en/changelog#2-1-325
- https://code.claude.com/docs/en/changelog#2-1-330
- https://code.claude.com/docs/en/hooks
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
