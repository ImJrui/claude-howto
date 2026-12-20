---
name: claude-md
description: "Create or update CLAUDE.md files following best practices for optimal AI agent onboarding — 按照最佳实践创建或更新 CLAUDE.md 文件，帮助 AI 代理快速熟悉项目。"
---

## User Input · 用户输入

```text
$ARGUMENTS
```

You **MUST** consider the user input before proceeding (if not empty). User may specify:<br>在继续操作之前，**必须**考虑用户输入的内容（如果不为空）。用户可能会指定：
- `create` — Create new CLAUDE.md from scratch / 从零开始创建新的 CLAUDE.md
- `update` — Improve existing CLAUDE.md / 改进现有的 CLAUDE.md
- `audit` — Analyze and report on current CLAUDE.md quality<br>分析并报告当前 CLAUDE.md 的质量
- A specific path to create/update (e.g., `src/api/CLAUDE.md` for directory-specific instructions)<br>创建/更新的特定路径（例如，`src/api/CLAUDE.md` 用于特定目录的指令）

## Core Principles · 核心原则

**LLMs are stateless / 大型语言模型没有状态**：CLAUDE.md is the main project file loaded into every conversation (alongside auto memory and unscoped rules). It serves as the primary onboarding document for AI agents into your codebase.<br>CLAUDE.md 是加载到每个对话中的主要项目文件（与自动记忆和未限定作用域的规则一起使用）。它作为人工智能代理进入你的代码库时的主要入门文档。

### The Golden Rules · 黄金法则

1. **Less is More / 少即是多**：Frontier LLMs can follow ~150-200 instructions. Claude Code's system prompt already uses ~50. Keep your CLAUDE.md focused and concise.<br>前沿大型语言模型能够遵循约 150-200 条指令。Claude Code 的系统提示则已经使用了约 50 条指令。请保持 CLAUDE.md 的表述简洁明了。

2. **Universal Applicability / 普遍适用性**：Only include information relevant to EVERY session. Task-specific instructions belong in separate files.<br>只包含与每次会话相关的信息。任务特定的说明应放在单独的文件中。

3. **Don't Use Claude as a Linter / 不要将 Claude 用作代码检查工具**：Style guidelines bloat context and degrade instruction-following. Use deterministic tools (prettier, eslint, etc.) instead.<br>代码风格规范会占用大量上下文，还会降低模型遵循指令的能力。应该使用确定性工具（如 prettier、eslint 等）来替代。

4. **Never Auto-Generate / 不要自动生成**：CLAUDE.md is the highest leverage point of the AI harness. Craft it manually with careful consideration.<br>在 AI 代理的运行环境中，CLAUDE.md 对代理行为的影响尤其大。请仔细斟酌并亲自编写。

## Execution Flow · 执行流程

### 1. Project Analysis · 项目分析

First, analyze the current project state: / 首先，分析当前项目状态：

1. Check for existing CLAUDE.md files / 检查是否存在 CLAUDE.md 文件：
   - Root level: `./CLAUDE.md` or `.claude/CLAUDE.md`<br>根级：`./CLAUDE.md` 或 `.claude/CLAUDE.md`
   - Directory-specific: `**/CLAUDE.md` / 特定目录：`**/CLAUDE.md`
   - Global user config: `~/.claude/CLAUDE.md`<br>用户全局配置：`~/.claude/CLAUDE.md`

2. Identify the project structure / 确定项目结构：
   - Technology stack (languages, frameworks) / 技术栈（语言、框架）
   - Project type (monorepo, single app, library) / 项目类型（单代码库、单一应用、库）
   - Development tools (package manager, build system, test runner)<br>开发工具（包管理器、构建系统、测试运行器）

3. Review existing documentation / 审查现有文件：
   - README.md
   - CONTRIBUTING.md
   - package.json, pyproject.toml, Cargo.toml, etc.<br>package.json, pyproject.toml, Cargo.toml 等

### 2. Content Strategy (WHAT, WHY, HOW) · 内容策略（什么、为什么、如何）

Structure CLAUDE.md around three dimensions: / 从三个方面组织 CLAUDE.md 的内容：

#### WHAT - Technology & Structure · 什么——技术与结构
- Technology stack overview / 技术栈概述
- Project organization (especially important for monorepos)<br>项目组织（对单体仓库来说尤其重要）
- Key directories and their purposes / 关键目录及其用途

#### WHY - Purpose & Context · 为什么——目的与上下文
- What the project does / 该项目做什么
- Why certain architectural decisions were made / 为什么做出某些架构决策
- What each major component is responsible for / 每个主要组件负责什么

#### HOW - Workflow & Conventions · 如何 – 工作流程与规范
- Development workflow (bun vs node, pip vs uv, etc.)<br>开发流程（bun 与 node、pip 与 uv 等）
- Testing procedures and commands / 测试程序和指令
- Verification and build methods / 验证与构建方法
- Critical "gotchas" or non-obvious requirements / 关键的“陷阱”或不易察觉的要求

### 3. Progressive Disclosure Strategy · 渐进式披露策略

For larger projects, recommend creating an `agent_docs/` folder:<br>对于较大的项目，建议创建 `agent_docs/` 文件夹：

```
agent_docs/
  |- building_the_project.md
  |- running_tests.md
  |- code_conventions.md
  |- architecture_decisions.md
```

In CLAUDE.md, reference these files with instructions like:<br>在 CLAUDE.md 中，参照这些文件并遵循类似说明：
```markdown
For detailed build instructions, refer to `agent_docs/building_the_project.md` — 详细构建说明见此文档
```

**Important / 重要**：Use `file:line` references instead of code snippets to avoid outdated context.<br>使用 `file:line` 引用而非代码片段，以避免上下文过时。

### 4. Quality Constraints · 质量限制

When creating or updating CLAUDE.md: / 在创建或更新 CLAUDE.md 时：

1. **Target Length / 目标长度**：Keep it under 200 lines; shorter is better / 控制在 200 行以内，越短越好
2. **No Style Rules / 没有风格规则**：Remove any linting/formatting instructions / 去除所有绒毛/排版说明
3. **No Task-Specific Instructions / 没有任务特定的指示**：Move to separate files / 移动到独立文件中
4. **No Code Snippets / 没有代码片段**：Use file references instead / 使用文件引用 instead
5. **No Redundant Information / 无冗余信息**：Don't repeat what's in package.json or README<br>不要重复 package.json 或 README 中的内容

### 5. Essential Sections · 重要章节

A well-structured CLAUDE.md should include:<br>结构合理的 CLAUDE.md 应该包含：

```markdown
# Project Name — 项目名称

Brief one-line description. — 用一句话简述项目。

## Tech Stack — 技术栈
- Primary language and version — 主要语言及版本
- Key frameworks/libraries — 主要框架和库
- Database/storage (if any) — 数据库或存储方式（如有）

## Project Structure — 项目结构
[Only for monorepos or complex structures] — [仅适用于单体仓库或结构复杂的项目]
- `apps/` - Application entry points — 应用入口
- `packages/` - Shared libraries — 共享库

## Development Commands — 开发命令
- Install: `command` — 安装命令
- Test: `command` — 测试命令
- Build: `command` — 构建命令

## Critical Conventions — 重要约定
[Only non-obvious, high-impact conventions] — [仅列出不易察觉且影响较大的约定]
- Convention 1 with brief explanation — 约定 1 及简要说明
- Convention 2 with brief explanation — 约定 2 及简要说明

## Known Issues / Gotchas — 已知问题和注意事项
[Things that consistently trip up developers] — [开发者经常遇到的难题]
- Issue 1 — 问题 1
- Issue 2 — 问题 2
```

### 6. Anti-Patterns to Avoid · 需要避免的反模式

**DO NOT include / 不要包含**：
- Code style guidelines (use linters) / 代码风格指南（使用检查器）
- Documentation on how to use Claude / 关于如何使用 Claude 的文档
- Long explanations of obvious patterns / 对明显现象的冗长解释
- Copy-pasted code examples / 复制粘贴的代码示例
- Generic best practices ("write clean code") / 通用最佳实践（“编写简洁的代码”）
- Instructions for specific tasks / 特定任务的说明
- Auto-generated content / 自动生成的内容
- Extensive TODO lists / 大量的待办事项列表

### 7. Validation Checklist · 验证检查表

Before finalizing, verify / 在最终确定之前，先核实一下：

- [ ] Kept under 200 lines; shorter is better / 控制在 200 行以内，越短越好
- [ ] Every line applies to ALL sessions / 每一条规则都适用于所有会话
- [ ] No style/formatting rules / 没有风格/格式规则
- [ ] No code snippets (use file references) / 没有代码片段（使用文件引用）
- [ ] Commands are verified to work / 已验证命令可以正常执行
- [ ] Progressive disclosure used for complex projects / 复杂项目采用渐进式披露
- [ ] Critical gotchas are documented / 关键注意事项已得到记录
- [ ] No redundancy with README.md / 与 README.md 没有冗余

## Output Format · 输出格式

### For `create` or default: · 对于 `create` 或默认值：

1. Analyze the project / 分析项目
2. Draft a CLAUDE.md following the structure above<br>按照上述结构起草 CLAUDE.md
3. Present the draft for review / 提交草稿以供审查
4. Write to the appropriate location after approval / 获得批准后写在相应位置

### For `update`: · 对于 `update`：

1. Read existing CLAUDE.md / 阅读现有的 CLAUDE.md
2. Audit against best practices / 按照最佳实践进行审计
3. Identify / 识别：
   - Content to remove (style rules, code snippets, task-specific)<br>需要删除的内容（样式规则、代码片段、特定任务相关内容）
   - Content to condense / 需要精简的内容
   - Missing essential information / 缺失重要信息
4. Present changes for review / 展示拟议改动，供用户审阅
5. Apply changes after approval / 审批后应用更改

### For `audit`: · 对于 `audit`：

1. Read existing CLAUDE.md / 阅读现有的 CLAUDE.md
2. Generate a report with / 生成一份报告：
   - Current line count vs target / 当前行数与目标值
   - Percentage of universally-applicable content / 普遍适用内容的占比
   - List of anti-patterns found / 发现的反模式列表
   - Recommendations for improvement / 改进建议
3. Do NOT modify the file, only report / 不要修改文件，只需报告即可

## AGENTS.md Handling · AGENTS.md 处理

If the user requests AGENTS.md creation/update:<br>如果用户请求创建/更新 AGENTS.md：

**Since v2.1.277, Claude Code reads `AGENTS.md` directly as project instructions** — but only when the working directory and every directory above it contain no `CLAUDE.md`, `.claude/CLAUDE.md`, or `CLAUDE.local.md`. `~/.claude/CLAUDE.md`, managed CLAUDE.md, and `.claude/rules/` do not count for that check and keep loading alongside. Which files are read is controlled by **Project instructions** in `/config`: `claude-md-or-agents-md` (default), `claude-md-and-agents-md`, `claude-md`, or `managed-only`. Where direct reading is unavailable — versions before v2.1.277 (before v2.1.281 on Bedrock/Vertex/Foundry, LLM gateways, or with telemetry disabled), with the built-in plugin that reads `AGENTS.md` disabled in `/plugin`, or in some cases the first session after upgrading from v2.1.276 or earlier — fall back to importing it from CLAUDE.md with `@AGENTS.md`, or symlinking `CLAUDE.md` to it.<br>**从 v2.1.277 开始，Claude Code 直接将 `AGENTS.md` 视为项目指令** — 但只有在工作目录及其上方的所有目录中都不存在 `CLAUDE.md`、`.claude/CLAUDE.md` 或 `CLAUDE.local.md` 时，才会进行这种检查。`~/.claude/CLAUDE.md`、被管理的 CLAUDE.md 和 `.claude/rules/` 则不会受到此检查的影响，仍然可以继续被加载。哪些文件会被读取，则由 `/config` 中的**项目指令**来决定：`claude-md-or-agents-md`（默认）、`claude-md-and-agents-md`、`claude-md` 或 `managed-only`。在以下情况下，系统无法直接读取此文件：版本低于 v2.1.277（对于 Bedrock、Vertex、Foundry、LLM 网关或禁用遥测的环境，低于 v2.1.281），读取 `AGENTS.md` 的内置插件在 `/plugin` 中被禁用，或在某些情况下，从 v2.1.276 及更早版本升级后首次开启会话。此时可在 CLAUDE.md 中用 `@AGENTS.md` 导入，或将 `CLAUDE.md` 设为指向它的符号链接。

AGENTS.md is a cross-tool project-context file — the same *category* of document as CLAUDE.md, not an agent-definition format. It exists so several coding agents can share one set of project conventions:<br>AGENTS.md 是一份可供多个工具共用的项目上下文文件——属于与 CLAUDE.md 相同的文档类别，并非代理定义格式。它的存在是为了让多个编码代理能够共享一套项目规范：
- Build, test, and lint commands / 构建、测试和静态检查命令
- Code style and architectural conventions / 代码风格与架构规范
- Repository layout and where things live / 仓库结构和各类文件的位置

Subagents are defined separately, in `.claude/agents/*.md` — not in AGENTS.md.<br>子代理是单独定义的，在 `.claude/agents/*.md` 中——不在 AGENTS.md 中。

Apply similar principles / 应用类似原则：
- Keep focused and concise / 保持专注且简洁
- Use progressive disclosure / 采用渐进式披露方式
- Reference external docs instead of embedding content<br>参考外部文档，而非嵌入内容

## Notes · 备注

- Always verify commands work before including them<br>在将命令纳入使用之前，务必确认其能够正常运行
- When in doubt, leave it out - less is more / 如果有疑问，就别放进去——少一点更好
- The system reminder tells Claude that CLAUDE.md "may or may not be relevant" - the more noise, the more it gets ignored<br>系统提示告诉 Claude，CLAUDE.md“可能相关，也可能不相关”——噪音越大，就越容易被忽视
- Monorepos benefit most from clear WHAT/WHY/HOW structure<br>单库存储最受益于清晰的 WHAT/WHY/HOW 结构
- Directory-specific CLAUDE.md files should be even more focused<br>针对特定目录的 CLAUDE.md 文件应该更加聚焦

---

**Last Updated / 最后更新**：2026 年 10 月 18 日
**Claude Code Version / Claude Code 版本**：2.1.302
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/memory#agents-md
- https://code.claude.com/docs/en/memory#when-agents-md-support-is-unavailable
- https://code.claude.com/docs/en/memory
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
