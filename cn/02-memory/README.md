<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# 记忆指南

记忆让 Claude 能够在不同会话和对话之间保留上下文。它有两种形式，一种是 claude.ai 中自动归纳的记忆，另一种是 Claude Code 中基于文件系统的 CLAUDE.md。

## 概述

在 Claude Code 中，记忆可以跨会话和对话持续提供上下文。上下文窗口只在当前会话中临时保存信息，而记忆文件可以帮你做到以下几点：

- 与团队共享项目规范
- 保存个人开发偏好
- 为特定目录维护专用的规则和配置
- 导入外部文档
- 将记忆文件作为项目的一部分纳入版本控制

记忆系统分为多个层级，从全局个人偏好一直细化到特定子目录。你可以精确控制 Claude 记住哪些内容，以及如何运用这些信息。

## 记忆命令速查表

| 命令 | 用途 | 用法 | 适用场景 |
|---------|---------|-------|-------------|
| `/init` | 初始化项目记忆 | `/init` | 启动新项目、首次设置 CLAUDE.md |
| `/memory` | 在编辑器中修改记忆文件 | `/memory` | 大规模更新、重新组织或审阅内容 |
| `#` 前缀 | ~~快速添加单行记忆~~ **已停用** | — | 使用 `/memory`，或者通过对话方式询问 |
| `@path/to/file` | 导入外部内容 | `@README.md` 或 `@docs/api.md` | 引用 CLAUDE.md 中的现有文档 |

## 快速上手：初始化记忆

### `/init` 命令

`/init` 命令是在 Claude Code 中设置项目记忆的最快方式。它会生成一个包含基础项目文档的 CLAUDE.md 文件。

**用法：**

```bash
/init
```

**功能说明：**

- 在项目中创建新的 CLAUDE.md 文件（通常位于 `./CLAUDE.md` 或 `./.claude/CLAUDE.md` 位置）
- 制定项目规范和准则
- 为跨会话的上下文持久性奠定了基础
- 提供了记录项目标准的模板结构

**增强互动模式：** 将 `CLAUDE_CODE_NEW_INIT=1` 设置为开启多阶段的互动流程，它会逐步引导你完成项目设置：

```bash
CLAUDE_CODE_NEW_INIT=1 claude
/init
```

**何时使用 `/init`：**

- 与 Claude Code 开始新项目
- 制定团队编码标准和规范
- 创建关于代码库结构的文档
- 建立用于协作开发的记忆层次结构

**工作流示例：**

```markdown
# In your project directory — 在项目目录中
/init

# Claude creates CLAUDE.md with structure like: — Claude 会创建结构如下的 CLAUDE.md
# Project Configuration — 项目配置
## Project Overview — 项目概述
- Name: Your Project — 名称：你的项目
- Tech Stack: [Your technologies] — 技术栈：[使用的技术]
- Team Size: [Number of developers] — 团队规模：[开发者人数]

## Development Standards — 开发规范
- Code style preferences — 代码风格偏好
- Testing requirements — 测试要求
- Git workflow conventions — Git 工作流约定
```

### 快速更新记忆

> **注意**：用于内联记忆的 `#` 快捷方式已被取消。可以使用 `/memory` 直接编辑记忆文件，或者与 Claude 进行对话来记住某些信息（例如：“记住我们始终使用 TypeScript 严格模式”）。

将信息添加到记忆中的推荐方法有：

**选项 1：使用 `/memory` 命令**

```bash
/memory
```

在系统编辑器中打开你的记忆文件，以便直接编辑。

**选项 2：以对话的方式询问**

```
Remember that we always use TypeScript strict mode in this project.
Please add to memory: prefer async/await over promise chains.
```

让 Claude 记住某件事后，它就会自动记忆到记忆中。若想更换 CLAUDE.md，就说“把这个加到 CLAUDE.md 上”，或者直接用 `/memory` 自己编辑文件。

**历史参考**（已不再使用）：

之前，`#` 前缀快捷方式允许在内部添加规则：

```markdown
# Always use TypeScript strict mode in this project  ← no longer works — 此项目始终使用 TypeScript 严格模式。注意，这种记忆写法已失效。
```

如果依赖这种模式，那就改用 `/memory` 命令或对话式请求。

### `/memory` 命令

`/memory` 命令允许你在 Claude Code 会话中直接编辑 CLAUDE.md 记忆文件。它会在系统编辑器中打开这些文件，从而进行全面的编辑操作。当文件在图形界面编辑器中打开后，会话就不会再阻塞，因此你可以继续并行工作（版本 v2.1.216）；而像 Vim 这样的终端编辑器则仍然会控制终端，直到你关闭它为止。

**用法：**

```bash
/memory
```

**功能说明：**

- 用系统的默认编辑器打开你的记忆文件
- 允许你进行大量的添加、修改和重组
- 可以直接访问层次结构中的所有记忆文件
- 使你能够管理不同会话中的持久上下文

**何时使用 `/memory`：**

- 审查现有记忆内容
- 对项目标准进行大量更新
- 重组记忆结构
- 添加详细的文档或指南
- 随着项目的进展，持续维护并更新记忆

**比较：`/memory` 与 `/init`**

| 方面 | `/memory` | `/init` |
|--------|-----------|---------|
| **用途** | 编辑现有的记忆文件 | 初始化新的 CLAUDE.md |
| **适用场景** | 更新或修改项目上下文 | 开始新项目 |
| **操作** | 打开编辑器进行修改 | 生成启动模板 |
| **工作流程** | 持续维护 | 一次性设置 |

**工作流示例：**

```markdown
# Open memory for editing — 打开记忆文件进行编辑
/memory

# Claude presents options: — Claude 显示以下选项
# 1. Managed Policy Memory — 托管策略记忆
# 2. Project Memory (./CLAUDE.md) — 项目记忆
# 3. User Memory (~/.claude/CLAUDE.md) — 用户记忆
# 4. Local Project Memory — 项目本地记忆

# Choose option 2 (Project Memory) — 选择第 2 项，即项目记忆
# Your default editor opens with ./CLAUDE.md content — 默认编辑器打开项目记忆文件

# Make changes, save, and close editor — 修改、保存并关闭编辑器
# Claude automatically reloads the updated memory — Claude 自动重新加载更新后的记忆
```

**使用记忆导入技术：**

CLAUDE.md 文件支持 `@path/to/file` 语法来包含外部内容：

```markdown
# Project Documentation — 项目文档
See @README.md for project overview — 项目概述见 README
See @package.json for available npm commands — 可用的 npm 命令见 package.json
See @docs/architecture.md for system design — 系统设计见架构文档

# Import from home directory using absolute path — 使用绝对路径从主目录导入
@~/.claude/my-project-instructions.md
```

**进口功能：**

- 支持相对路径和绝对路径（例如 `@docs/api.md` 或 `@~/.claude/my-project-instructions.md`）
- 支持递归导入，最大深度为 4 层
- 来自外部地区的首次进口会触发安全审批对话框
- 导入指令不会在 Markdown 代码段或代码块内部被评估（因此将其记录在示例中是安全的）
- 通过引用现有文档来避免重复工作
- 自动将参考内容包含到 Claude 的上下文中

## 记忆架构

Claude Code 中的记忆遵循一种分层系统，不同层级具有不同的功能。与 Claude Web/Desktop 的 24 小时合成周期不同（见下文的 [Claude 网页/桌面版中的记忆](#claude-网页桌面版中的记忆)），Claude Code 拥有两种记忆系统：一种在每次会话开始时加载，另一种则持续更新，并非通过计时器来更新：

```mermaid
graph TB
    A["Session Start<br/>会话开始"]
    B["CLAUDE.md Files<br/>(you write)<br/>手动编写的记忆文件"]
    C["Auto Memory<br/>(Claude writes)<br/>自动记忆（由 Claude 写入）"]
    D["Claude Session<br/>Claude 会话"]
    E["Your Correction /<br/>Preference<br/>你提出的纠正意见或偏好"]

    B -->|"loaded in full · 完整加载"| A
    C -->|"MEMORY.md loaded<br/>已加载记忆索引"| A
    A --> D
    D -->|"Remember that... · 请记住……"| E
    E -->|"writes during session<br/>在会话中写入"| C
    D -->|"add this to CLAUDE.md<br/>将此内容添加到 CLAUDE.md"| B
```

## Claude Code 中的记忆层级

Claude Code 有两套互补的记忆系统，每次对话开始时都会加载。它们分别是 **CLAUDE.md 文件**（你编写的指令）和**自动记忆**（Claude 自己记录的笔记）。各个 CLAUDE.md 文件**会合并到上下文中，不会互相覆盖**，因此不存在高层级文件替换低层级文件的严格优先顺序。`.claude/rules/*.md` 文件则通过另一套相关机制，按主题或路径限定指令的作用范围。

**CLAUDE.md 文件的存储位置，按加载顺序排列（从最广泛的范围到最具体的范围）：**

| 作用范围 | 位置 | 用途 |
|-------|----------|---------|
| 托管策略 | macOS: `/Library/Application Support/ClaudeCode/CLAUDE.md`<br>Linux/WSL: `/etc/claude-code/CLAUDE.md`<br>Windows: `C:\Program Files\ClaudeCode\CLAUDE.md` | 由 IT/DevOps 管理、适用于整个组织的指令。托管的 CLAUDE.md 最先加载，无法通过 `claudeMdExcludes` 跳过。如果会话启动时已关闭 CLAUDE.md 加载，它也不会加载。必须严格执行的规则，请通过托管的 `permissions.deny` 来落实。 |
| 用户指令 | `~/.claude/CLAUDE.md` | 所有项目的个人偏好 |
| 项目指令 | `./CLAUDE.md` 或 `./.claude/CLAUDE.md` | 团队共享的指令，具有版本控制功能。从 v2.1.277 开始，当工作目录中不存在 `CLAUDE.md` 或 `CLAUDE.local.md` 时，`./AGENTS.md` 就会使用同一层级来加载——这一设置由 `/config` 中的**项目指令**来控制 |
| 本地指令 | `./CLAUDE.local.md` | 个人项目特定的偏好；添加到 `.gitignore` 中 |

在目录树中，Claude Code 会从你的工作目录开始搜索：如果你从 `foo/bar/` 启动程序，则 `foo/CLAUDE.md` 会先于 `foo/bar/CLAUDE.md` 被加载，因此位于启动位置附近的指令会被*最后*读取——并非在优先级上更高，只是相对于当前上下文来说是最新的。在每个目录中，`CLAUDE.local.md` 会附加在 `CLAUDE.md` 之后。位于你的工作目录下的子目录中的 CLAUDE.md 和 CLAUDE.local.md 文件，是在 Claude 读取这些子目录中的文件时按需加载的，而不是在程序启动时就加载。从 v2.1.309 开始，超过文件大小限制的按需文件只会加载其开头部分，结尾处会有提示，让 Claude 继续读取剩余内容。这涵盖了子目录 `CLAUDE.md`/`CLAUDE.local.md` 及其对 `@` 的引用、子目录中 `.claude/rules/` 的规则，以及 `.claude/rules/` 或 `~/.claude/rules/` 中的路径相关规则。限制为 40,000 个字符，同时拥有 200K 的上下文窗口。在 Opus 4.6 和 Sonnet 4.6 中，1M 的窗口下可处理 200,000 个字符；而在后续模型中则可达 150,000 个字符。请使用 `wc -m path/to/CLAUDE.md` 来检查文件。

组织还可以通过 `claudeMd` 键将受管理的 CLAUDE.md 内容直接放入 `managed-settings.json` 中，而无需单独部署文件。这一功能仅在受管理/策略设置中生效——在用户或项目设置中设置 `claudeMd` 则无效。

**`.claude/rules/*.md`** — 模块化、主题特定的说明，可通过 `paths` 文件头元数据来指定具体文件路径。没有 `paths` 字段负载的规则会无条件地以与 `.claude/CLAUDE.md` 相同的优先级被加载；而路径相关的规则则会在 Claude 读取、写入或编辑相应文件时按需加载——包括使用 `cat`、`head`、`tail`、`sed -n` 或 `grep` 这样的单文件 Bash 读取方式来查看该文件（从 v2.1.288 开始支持写入/编辑功能，从 v2.1.293 开始支持 Bash 读取方式）。用户级规则（`~/.claude/rules/`）的加载优先级高于项目规则。每个 `paths` 模式都与规则的基目录相关：对于项目规则来说，就是包含该规则 `.claude` 文件夹的目录；对于用户级规则来说，则是会话的主要工作目录。如果希望路径相关的规则能够适用于同一 git 工作树中的文件，那么就在该工作树中启动 Claude Code，或者使用 `/cd` 将会话移动到该工作树中。

**自动记忆**（`~/.claude/projects/<project>/memory/`）是一个独立的系统：属于 Claude 自己的笔记，并非 CLAUDE.md 的内容，也不属于上述串联顺序中的一部分。详见下方的 [自动记忆](#自动记忆)。

> **注意**：`CLAUDE.local.md` 得到了充分的支持，并且已在 [官方文档](https://code.claude.com/docs/en/memory) 中得到记录。它包含了与个人项目相关的特定偏好设置，这些偏好设置并不需要纳入版本控制中。将 `CLAUDE.local.md` 添加到 `.gitignore` 中即可。

**记忆发现行为：**

```mermaid
graph TD
    A["Managed Policy<br/>/Library/.../ClaudeCode/CLAUDE.md<br/>托管策略"] -->|"loads first · 最先加载"| B["User Instructions<br/>~/.claude/CLAUDE.md<br/>用户指令"]
    B --> C["Project Instructions<br/>./CLAUDE.md or ./.claude/CLAUDE.md<br/>项目指令"]
    C --> D["Local Instructions<br/>./CLAUDE.local.md<br/>本地指令"]

    C -->|"imports · 导入"| H["@docs/architecture.md"]
    H -->|"imports · 导入"| I["@docs/api-standards.md"]

    style A fill:#fce4ec,stroke:#333,color:#333
    style B fill:#f3e5f5,stroke:#333,color:#333
    style C fill:#e1f5fe,stroke:#333,color:#333
    style D fill:#e8f5e9,stroke:#333,color:#333
    style H fill:#e1f5fe,stroke:#333,color:#333
    style I fill:#e1f5fe,stroke:#333,color:#333
```

所有显示的文件都被合并成一个整体，并非通过覆盖选择——后面的框会在整体中出现在更靠后的位置，而不是替代之前的框。

## AGENTS.md

`AGENTS.md` 是一个项目上下文文件：它属于与 CLAUDE.md 相同的文档类别，其设计目的是让多个编码代理能够共享一套项目规范。从**v2.1.277 开始**，Claude Code 可以直接将其作为项目指令来使用，无需进行导入操作。

**默认行为** (`claude-md-or-agents-md`)：

| 该项目包含的内容是什么 | Claude Code 读取了什么 |
|---------------------------|------------------------|
| `AGENTS.md`，不是 `CLAUDE.md` | `AGENTS.md` |
| `AGENTS.md` 和 `CLAUDE.md` 都 | `CLAUDE.md` 仅 |
| 一个 `CLAUDE.md`，它导入了 `AGENTS.md` 和 `@AGENTS.md` | `CLAUDE.md`，进口扩大后 |

**哪些文件会抑制 AGENTS.md。** Claude Code 会检查工作目录及其上方的所有目录中是否存在 `CLAUDE.md`、`.claude/CLAUDE.md` 或 `CLAUDE.local.md`。如果找到其中的任何一个，`AGENTS.md` 就不会被读取。而 `~/.claude/CLAUDE.md`、被管理的 CLAUDE.md 和 `.claude/rules/` 则不会参与此检查，它们会继续加载，以哪个项目文件优先为准。

> **警告**：默默地添加 `CLAUDE.local.md` 会使得 `AGENTS.md` 无法被读取。如果你在创建本地覆盖后，项目说明信息就消失了，那通常就是因为这个原因。

**可读取的内容**。所有位于工作目录之上的 `AGENTS.md` 和 `.claude/AGENTS.md` 文件，在会话开始时就会被加载；而子目录中的文件则会在 Claude 读取这些文件时按需加载。`@path` 的导入机制与 CLAUDE.md 中的方式相同；`claudeMdExcludes` 也遵循同样的规则。

**永远无法被阅读的内容**：`AGENTS.local.md`、`AGENTS.override.md` 以及小于 `.agents/` 的任何数值。

**选择行为**。**项目指令**设置有四个值：

| 值 | 效果 |
|-------|--------|
| `claude-md-or-agents-md` | 违约——只有当没有找到 CLAUDE.md 文件时，才出现 `AGENTS.md` |
| `claude-md-and-agents-md` | 当两者都存在时，就读取它们 |
| `claude-md` | 只有 CLAUDE.md 文件；`AGENTS.md` 被忽略 |
| `managed-only` | 仅托管策略说明 |

通过 `/config` 设置，或者在设置中设置：

```jsonc
{
  "pluginConfigs": {
    "agents-md@builtin": {
      "options": {
        "instructionFiles": "claude-md-and-agents-md"
      }
    }
  }
}
```

此键仅在用户设置和管理设置中生效——在项目设置或本地设置中设置则无效。

**在无法直接读取的情况下。** 在 v2.1.277 之前的版本中（或者 Bedrock/Vertex/Foundry 中 v2.1.281 之前的版本，位于 LLM 网关之后，或 telemetry 功能被禁用时），在升级后的第一次会话中，或者当内置的 `agents-md` 插件被禁用时，Claude Code 将无法自行获取 `AGENTS.md` 数据。在这种情况下，需要从 CLAUDE.md 中导入数据：

```markdown
@AGENTS.md
```

## 使用 `claudeMdExcludes` 排除指定的 CLAUDE.md 文件

在大型单库中，某些 CLAUDE.md 文件可能与当前工作无关。通过设置 `claudeMdExcludes`，可以跳过特定的 CLAUDE.md 文件，从而避免它们被加载到当前上下文中：

```jsonc
// In ~/.claude/settings.json or .claude/settings.json — 在用户或项目设置文件中配置
{
  "claudeMdExcludes": [
    "**/packages/legacy-app/CLAUDE.md",
    "**/vendors/**/CLAUDE.md"
  ]
}
```

模式与绝对文件路径通过 glob 语法进行匹配，因此以 `**/` 开头表示相对于仓库的模式。这对处理相关情况特别有用：

- 包含众多子项目的单一项目，其中只有部分子项目具有相关性
- 包含预置或第三方 CLAUDE.md 文件的仓库
- 通过排除过时或不相关的指令，减少 Claude 的上下文窗口中的噪声

## 设置文件的优先级

Claude Code 的代码设置（包括 `autoMemoryDirectory`、`claudeMdExcludes` 及其他配置）具有优先级——与上面的 CLAUDE.md 文件不同，这些设置会覆盖而非叠加。当同一设置出现在多个范围内时，层级较高的设置会优先生效：

| 级别 | 位置 | 作用范围 |
|-------|----------|-------|
| 1（最高） | 由管理方处理——`managed-settings.json`、plist/注册表或服务器管理 | 全组织范围内的执行；不可被推翻 |
| 2 | 命令行参数 | 临时覆盖当前会话的设置 |
| 3 | `.claude/settings.local.json` | 本地覆盖（git-ignored） |
| 4 | `.claude/settings.json` | 项目级别（已提交到 git 中） |
| 5（最低） | `~/.claude/settings.json` | 用户偏好设置 |

管理设置还支持一个名为 `managed-settings.d/` 的目录，与 `managed-settings.json` 并列：首先合并基础文件，然后按字母顺序合并 `*.json` 目录中的文件（标量会覆盖其他规则，数组会进行合并去重，对象则进行深度合并）。这样，各个独立团队就可以部署独立的策略片段，而无需编辑共享文件。需要注意的是，这是一种 **settings.json**机制，而非 CLAUDE.md 机制——它不适用于上述提到的 CLAUDE.md 文件位置。

权限规则（`allow`/`ask`/`deny`）与其他设置不同：它们会在不同范围之间合并，而不是由更高层级取代更低层级。

**平台特定配置（v2.1.51+）：**

设置也可以通过某种方式进行配置：
- **macOS**：属性列表（plist）文件
- **Windows**：Windows 注册表

这些基于平台的机制与 JSON 设置文件一起被读取，并遵循相同的优先级规则。

> **注释（v2.1.119）**：`/config` 所引发的变更会持续影响到 `~/.claude/settings.json`。通过 `/config` 写入的值则遵循上述常规策略/本地/项目优先级顺序——它们不再仅属于当前会话使用。对于交互式编辑，可使用 `/config`；而对于脚本式或受管理的配置，则直接编辑 `settings.json` 文件。

### 保留和清理设置

| 设置项 | 类型 | 默认值 | 描述 |
|---------|------|---------|-------------|
| `cleanupPeriodDays` | 整数（天） | 30 | `~/.claude/` 下会话记录和其他应用数据的保留窗口，包括 `file-history/`（检查点快照）、`plans/`、`debug/`、`tasks/`、`shell-snapshots/` 和 `backups/`。没有 `~/.claude/checkpoints/` 文件夹。超过该窗口时间的文件会在启动时被删除。 |

```jsonc
// ~/.claude/settings.json
{
  "cleanupPeriodDays": 14
}
```

### 署名、语音和 PR URL 设置

| 设置项 | 类型 | 描述 |
|---------|------|-------------|
| `attribution.commit` | 字符串 | Claude 所创建的提交中附加的文本（默认情况下为 `Co-Authored-By: Claude` trailer）；`""` 则隐藏了这些文本。该选项取代了已不再使用的 `includeCoAuthoredBy` 标志。 |
| `attribution.pr` | 字符串 | Claude 在提交请求描述时添加文本，而 `""` 则隐藏这些文本。它取代了已废弃的 `includeCoAuthoredBy` 标志用法。 |
| `attribution.sessionUrl` | 布尔值 | 在通过网页和远程控制会话（v2.1.183+）创建的提交和 PR 中，不要包含 claude.ai 会话链接。 |
| `voice.enabled` | 布尔值 | 支持按推送进行语音速记功能（`/voice`）。取代了已废弃的 `voiceEnabled` 标志。 |
| `prUrlTemplate` | 字符串 | **v2.1.119 新功能。** 用于页脚 PR 徽章的自定义 URL 模板；适用于 GitLab、Bitbucket 或内部代码审查平台。支持 `{host}`、`{owner}`、`{repo}`、`{number}` 和 `{url}` 占位符；GitLab 合并请求链接保持不变。 |

```jsonc
// ~/.claude/settings.json
{
  "attribution": {
    "commit": "",
    "pr": ""
  },
  "voice": {
    "enabled": true
  },
  "prUrlTemplate": "https://reviews.example.com/{owner}/{repo}/pull/{number}"
}
```

空字符串（`""`）可以隐藏那种归属关系；`"attribution": false` 则完全隐藏了它（v2.1.281+）。

#### 已弃用的设置名称

以下那些旧有的设置键仍然可以使用，但已不再被推荐使用。建议改用上述替代方案。

| 已弃用的键 | 更换 | 备注 |
|----------------|-------------|-------|
| `includeCoAuthoredBy` | `attribution.commit` / `attribution.pr` | 旧的单一标志已拆分为独立的提交和 PR 切换功能。旧版本中的用户可以继续使用传统密钥；新项目则应使用嵌套形式。 |
| `voiceEnabled` | `voice.enabled` | 在 `voice` 命名空间下与未来的语音相关选项一起进行分组。 |

## 模块化规则体系

利用 `.claude/rules/` 目录结构来制定具有明确路径的规范规则。这些规则可以在项目级别和用户级别上定义：

```
your-project/
├── .claude/
│   ├── CLAUDE.md
│   └── rules/
│       ├── code-style.md
│       ├── testing.md
│       ├── security.md
│       └── api/                  # Subdirectories supported — 支持子目录
│           ├── conventions.md
│           └── validation.md

~/.claude/
├── CLAUDE.md
└── rules/                        # User-level rules (all projects) — 用户级规则，适用于所有项目
    ├── personal-style.md
    └── preferred-patterns.md
```

规则是在 `rules/` 目录及其所有子目录中递归发现的。`~/.claude/rules/` 级别的用户级规则会在项目级规则之前被加载，这样就能设置个人默认设置，而项目可以覆盖这些默认设置。

### 用 YAML 文件头限定规则的适用路径

制定仅适用于特定文件路径的规则：

```markdown
---
paths: src/api/**/*.ts
---

# API Development Rules — API 开发规则

- All API endpoints must include input validation — 所有 API 端点都必须验证输入
- Use Zod for schema validation — 用 Zod 校验数据结构
- Document all parameters and response types — 记录所有参数和响应类型
- Include error handling for all operations — 为所有操作加入错误处理
```

**全球模式示例：**

- `**/*.ts` - 所有 TypeScript 文件
- `src/**/*` - src/下的所有文件
- `src/**/*.{ts,tsx}` - 多种扩展
- `{src,lib}/**/*.ts, tests/**/*.test.ts` - 多种模式

### 子目录和符号链接

`.claude/rules/` 中的规则支持两种组织功能：

- **子目录**：规则是递归发现的，因此可以将它们按主题分类到不同的文件夹中（例如 `rules/api/`、`rules/testing/`、`rules/security/`）
- **符号链接**：支持使用符号链接来共享多个项目中的规则。例如，可以将来自中央位置的共享规则文件链接到每个项目的 `.claude/rules/` 目录中。从 v2.1.284 开始，从项目外部链接的规则，或者从 `.claude` 目录链接的规则，都会显示与 `@path` 导入相同的外部导入审批提示

## 记忆文件位置一览

CLAUDE.md 文件和规则被合并到同一个上下文中，并非通过严格的优先级来选择——“加载顺序”指的是它们在上下文中的出现位置，而非哪个会优先被使用。自动记忆则是一种独立的机制，拥有自己的存储位置。

| 位置 | 类型 | 加载顺序 | 共享 | 访问权限 | 最适合 |
|----------|------|-------------|--------|--------|----------|
| `/Library/Application Support/ClaudeCode/CLAUDE.md` (macOS) | 托管策略 | 第一（先加载） | 组织 | 系统 | 公司整体政策 |
| `/etc/claude-code/CLAUDE.md` (Linux/WSL) | 托管策略 | 第一（先加载） | 组织 | 系统 | 组织标准 |
| `C:\Program Files\ClaudeCode\CLAUDE.md` (Windows) | 托管策略 | 第一（先加载） | 组织 | 系统 | 企业准则 |
| `~/.claude/rules/*.md` | 用户规则 | 第二 | 个人 | 文件系统 | 个人规则（所有项目） |
| `~/.claude/CLAUDE.md` | 用户记忆 | 第三 | 个人 | 文件系统 | 个人偏好（所有项目） |
| `./.claude/rules/*.md` | 项目规则 | 第四 | 团队 | Git | 特定路径的模块化规则 |
| `./CLAUDE.md` 或 `./.claude/CLAUDE.md` | 项目记忆 | 第五 | 团队 | Git | 团队标准，共享架构 |
| `./CLAUDE.local.md` | 项目本地 | 第 6 次（最后加载） | 个人 | Git（被忽略） | 个人项目特定的偏好 |
| `~/.claude/projects/<project>/memory/` | 自动记忆 | N/A — 独立机制 | 个人 | 文件系统 | Claude 的自动笔记与学习内容 |

## 记忆更新生命周期

这就是记忆更新如何在你的 Claude Code 会话中传递的过程：

```mermaid
sequenceDiagram
    participant User as User<br/>用户
    participant Claude as Claude Code
    participant Editor as File System<br/>文件系统
    participant Memory as CLAUDE.md

    User->>Claude: "Add async/await rule to CLAUDE.md"<br/>将 async/await 规则添加到 CLAUDE.md
    Claude->>User: "Which memory file?"<br/>要写入哪个记忆文件？
    User->>Claude: "Project memory"<br/>项目记忆
    Claude->>Editor: Open ./CLAUDE.md<br/>打开 ./CLAUDE.md
    Claude->>Memory: Write to ./CLAUDE.md<br/>写入 ./CLAUDE.md
    Memory-->>Claude: File saved<br/>文件已保存
    Claude->>Claude: Load updated memory<br/>加载更新后的记忆
    Claude-->>User: "Memory saved!"<br/>记忆已保存！
```

## 自动记忆

自动记忆是一种持久性的目录，当 Claude 处理你的项目时，它会自动保存所输入的笔记（`user`、`feedback`、`project`、`reference`）。它会跳过那些可以从代码库中获得的信息，比如架构、文件路径或调试修复方案。与你需要手动编写和维护的 CLAUDE.md 文件不同，自动记忆是由 Claude 在会话过程中自行生成的。

### 自动记忆的工作原理

- **位置**：`~/.claude/projects/<project>/memory/`
- **入口点**：`MEMORY.md` 是自动记忆目录中的主文件
- **主题文件**：可选的附加文件，每个记忆对应一个（例如，`prefers-pnpm.md`、`release-checklist.md`）
- **加载行为**：在会话开始时，`MEMORY.md` 的前 200 行内容（或前 25KB 的数据，以先到者为准）会被加载到上下文中。主题文件则按需加载，而非在启动时加载。
- **Read/write**：在学习你的偏好、反馈和项目上下文的过程中，Claude 会在会话期间读取和写入记忆文件
- **文件头元数据**：以 YAML 文件头元数据开头的文件会有一个 `modified` 字段——这是 ISO 8601 格式的时间戳。Claude Code 在写入文件时会记录该时间戳（版本 v2.1.214）

### 自动记忆架构

```mermaid
graph TD
    A["Claude Session Starts<br/>Claude 会话开始"] --> B["Load MEMORY.md<br/>(first 200 lines / 25KB)<br/>加载记忆索引的前 200 行或 25KB"]
    B --> C["Session Active<br/>会话进行中"]
    C --> D["Claude learns<br/>preferences & feedback<br/>Claude 了解偏好和反馈"]
    D --> E{"Write to<br/>auto memory<br/>写入自动记忆"}
    E -->|"General notes · 通用笔记"| F["MEMORY.md"]
    E -->|"Topic-specific · 按主题保存"| G["prefers-pnpm.md"]
    E -->|"Topic-specific · 按主题保存"| H["release-checklist.md"]
    C --> I["On-demand load<br/>topic files<br/>按需加载主题文件"]
    I --> C

    style A fill:#e1f5fe,stroke:#333,color:#333
    style B fill:#e1f5fe,stroke:#333,color:#333
    style C fill:#e8f5e9,stroke:#333,color:#333
    style D fill:#f3e5f5,stroke:#333,color:#333
    style E fill:#fff3e0,stroke:#333,color:#333
    style F fill:#fce4ec,stroke:#333,color:#333
    style G fill:#fce4ec,stroke:#333,color:#333
    style H fill:#fce4ec,stroke:#333,color:#333
    style I fill:#f3e5f5,stroke:#333,color:#333
```

### 自动记忆目录结构

```
~/.claude/projects/<project>/memory/
├── MEMORY.md              # Entrypoint (first 200 lines / 25KB loaded at startup) — 入口文件，启动时加载前 200 行或 25KB
├── prefers-pnpm.md        # Topic file (loaded on demand) — 按需加载的主题文件
├── release-checklist.md   # Topic file (loaded on demand) — 按需加载的主题文件
└── team-contacts.md       # Topic file (loaded on demand) — 按需加载的主题文件
```

### 版本要求

自动记忆功能需要**Claude Code v2.1.59 或更高版本**。如果你使用的是旧版本，请先升级：

```bash
npm install -g @anthropic-ai/claude-code@latest
```

> **注意**：在 npm 12 版本中，默认会跳过 Claude Code 的安装后步骤，该命令以 `Error: claude native binary not installed.` 结束，可切换到原生安装程序，或按 [修复 npm 12 安装问题](https://code.claude.com/docs/en/troubleshoot-install#fix-an-npm-12-install) 操作。

### 开启或关闭自动记忆功能

自动记忆默认是开启状态。`autoMemoryEnabled` 设置（默认为 `true`）可以控制这一状态；当设置为 `false` 时，Claude 既不会读取也不会写入自动记忆目录。在会话过程中，也可以通过 `/memory` 来切换这一状态。

```json
{
  "autoMemoryEnabled": false
}
```

如需通过环境变量关闭此功能，请设置 `CLAUDE_CODE_DISABLE_AUTO_MEMORY=1`。将其设为 `0` 可强制**开启**自动记忆，即使 `--bare` 模式或 `autoMemoryEnabled: false` 通常会将其关闭。

### 自定义自动记忆目录

默认情况下，自动记忆存储在 `~/.claude/projects/<project>/memory/` 中。可以通过 `autoMemoryDirectory` 设置来更改存储位置（自**v2.1.74**版本起可用）：

```jsonc
// In any settings file: user, project, local, or managed policy — 适用于用户、项目、本地或托管策略的设置文件
{
  "autoMemoryDirectory": "/path/to/custom/memory/directory"
}
```

> **注意**：`autoMemoryDirectory` 可以从任何设置范围中获取：用户、项目、本地、管理策略或 `--settings`。该值必须是绝对路径，或者以 `~/` 开头。

当你想这样做时，这很有用：

- 将自动记忆存储在共享或同步的位置
- 将自动记忆与默认的 Claude 配置目录分离开
- 使用默认层次结构之外的项目特定路径

### 工作树与仓库共享

同一个 Git 仓库中的所有工作树及其子目录都共享同一个自动记忆目录。这意味着，在多个工作树之间切换，或者在同一仓库的不同子目录中工作时，都会读写到同一个存储文件中。

### 子代理记忆

子代理（通过代理工具生成）可以保留自己的持久记忆。在子代理定义中的 `memory` 文件头元数据决定了该记忆目录的位置：

```yaml
memory: user      # ~/.claude/agent-memory/<agent-name>/
memory: project   # .claude/agent-memory/<agent-name>/ (shareable via git) — 可通过 Git 共享
memory: local     # .claude/agent-memory-local/<agent-name>/ (not checked in) — 不纳入版本控制
```

子代理在启动时读取该目录 `MEMORY.md` 的前 200 行/25KB 内容，并具备读取、写入、编辑功能以维护它。当自动记忆功能被禁用时，它便不起作用。

> **注意**：子代理也可以保留自己的自动记忆。详情请参见 [代理记忆的官方文档](https://code.claude.com/docs/en/sub-agents#enable-persistent-memory)。

### 控制自动记忆

自动记忆可以通过 `CLAUDE_CODE_DISABLE_AUTO_MEMORY` 环境变量来控制：

| 值 | 行为 |
|-------|----------|
| `0` | 强制自动记忆 **开启** |
| `1` | 强制自动记忆**关闭** |
| *（取消）* | 默认行为（自动记忆功能开启） |

```bash
# Disable auto memory for a session — 在本次会话中禁用自动记忆
CLAUDE_CODE_DISABLE_AUTO_MEMORY=1 claude

# Force auto memory on explicitly — 显式强制开启自动记忆
CLAUDE_CODE_DISABLE_AUTO_MEMORY=0 claude
```

## 用 `--add-dir` 添加额外目录

`--add-dir` 标志允许 Claude Code 从当前工作目录之外的其他目录中加载 CLAUDE.md 文件。这对于多项目存储或包含多个项目的设置来说非常有用，因为这些项目中会包含来自其他目录的上下文信息。

为了启用此功能，请设置环境变量：

```bash
CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD=1
```

然后使用标志启动 Claude Code：

```bash
claude --add-dir /path/to/other/project
```

Claude 将从指定的附加目录中加载 CLAUDE.md，同时也会从你的当前工作目录中加载记忆文件。

## 实用示例

### 示例 1：项目记忆结构

**文件：** `./CLAUDE.md`

```markdown
# Project Configuration — 项目配置

## Project Overview — 项目概述
- **Name**: E-commerce Platform — 名称：电子商务平台
- **Tech Stack**: Node.js, PostgreSQL, React 18, Docker — 技术栈如上
- **Team Size**: 5 developers — 团队规模：5 名开发者
- **Deadline**: Q4 2025 — 截止时间：2025 年第四季度

## Architecture — 架构
@docs/architecture.md
@docs/api-standards.md
@docs/database-schema.md

## Development Standards — 开发规范

### Code Style — 代码风格
- Use Prettier for formatting — 用 Prettier 格式化
- Use ESLint with airbnb config — 使用 airbnb 配置的 ESLint
- Maximum line length: 100 characters — 每行最多 100 个字符
- Use 2-space indentation — 使用两个空格缩进

### Naming Conventions — 命名规范
- **Files**: kebab-case (user-controller.js) — 文件采用短横线分隔的小写命名
- **Classes**: PascalCase (UserService) — 类采用大驼峰命名
- **Functions/Variables**: camelCase (getUserById) — 函数和变量采用小驼峰命名
- **Constants**: UPPER_SNAKE_CASE (API_BASE_URL) — 常量使用大写字母，下划线分隔
- **Database Tables**: snake_case (user_accounts) — 数据库表名使用小写字母，下划线分隔

### Git Workflow — Git 工作流
- Branch names: `feature/description` or `fix/description` — 分支名采用所示的功能或修复前缀
- Commit messages: Follow conventional commits — 提交信息遵循 Conventional Commits 规范
- PR required before merge — 合并前必须提交 PR
- All CI/CD checks must pass — 所有 CI/CD 检查必须通过
- Minimum 1 approval required — 至少需要一人批准

### Testing Requirements — 测试要求
- Minimum 80% code coverage — 代码覆盖率至少为 80%
- All critical paths must have tests — 所有关键路径必须有测试
- Use Jest for unit tests — 用 Jest 进行单元测试
- Use Cypress for E2E tests — 用 Cypress 进行端到端测试
- Test filenames: `*.test.ts` or `*.spec.ts` — 测试文件名采用上述两种后缀之一

### API Standards — API 规范
- RESTful endpoints only — 仅使用 RESTful 端点
- JSON request/response — 请求和响应使用 JSON
- Use HTTP status codes correctly — 正确使用 HTTP 状态码
- Version API endpoints: `/api/v1/` — 在 API 端点路径中标明版本
- Document all endpoints with examples — 为所有端点编写文档并附示例

### Database — 数据库
- Use migrations for schema changes — 通过迁移修改数据库结构
- Never hardcode credentials — 切勿硬编码凭据
- Use connection pooling — 使用连接池
- Enable query logging in development — 开发时启用查询日志
- Regular backups required — 必须定期备份

### Deployment — 部署
- Docker-based deployment — 使用 Docker 部署
- Kubernetes orchestration — 使用 Kubernetes 编排
- Blue-green deployment strategy — 采用蓝绿部署策略
- Automatic rollback on failure — 失败时自动回滚
- Database migrations run before deploy — 部署前运行数据库迁移

## Common Commands — 常用命令

| Command — 命令 | Purpose — 用途 |
|---------|---------|
| `npm run dev` | Start development server — 启动开发服务器 |
| `npm test` | Run test suite — 运行测试套件 |
| `npm run lint` | Check code style — 检查代码风格 |
| `npm run build` | Build for production — 构建生产版本 |
| `npm run migrate` | Run database migrations — 运行数据库迁移 |

## Team Contacts — 团队联系人
- Tech Lead: Sarah Chen (@sarah.chen) — 技术负责人
- Product Manager: Mike Johnson (@mike.j) — 产品经理
- DevOps: Alex Kim (@alex.k) — 运维负责人

## Known Issues & Workarounds — 已知问题与临时解决办法
- PostgreSQL connection pooling limited to 20 during peak hours — 高峰时段 PostgreSQL 连接池上限为 20
- Workaround: Implement query queuing — 临时方案：为查询排队
- Safari 14 compatibility issues with async generators — Safari 14 与异步生成器存在兼容性问题
- Workaround: Use Babel transpiler — 临时方案：使用 Babel 转译

## Related Projects — 相关项目
- Analytics Dashboard: `/projects/analytics` — 分析仪表板
- Mobile App: `/projects/mobile` — 移动应用
- Admin Panel: `/projects/admin` — 管理面板
```

### 示例 2：目录级记忆

**文件：** `./src/api/CLAUDE.md`

````markdown
# API Module Standards — API 模块规范

This file supplements root CLAUDE.md for everything in /src/api/. Memory files are — 本文件针对 /src/api/ 补充根目录 CLAUDE.md 中的规则。
concatenated, not overridden — the root CLAUDE.md still applies, and Claude Code — 记忆文件会依次拼接，根目录的规则仍然有效。
loads this file on demand when it reads, writes, or edits files in this subtree. — Claude Code 读写或编辑此子目录下的文件时，会按需加载本文件。

## API-Specific Standards — API 专用规范

### Request Validation — 请求校验
- Use Zod for schema validation — 用 Zod 校验数据结构
- Always validate input — 始终验证输入
- Return 400 with validation errors — 校验失败时返回 400 和错误信息
- Include field-level error details — 包含每个出错字段的详细信息

### Authentication — 身份验证
- All endpoints require JWT token — 所有端点都需要 JWT
- Token in Authorization header — 将令牌放在 Authorization 请求头中
- Token expires after 24 hours — 令牌在 24 小时后过期
- Implement refresh token mechanism — 实现令牌刷新机制

### Response Format — 响应格式

All responses must follow this structure: — 所有响应都应遵循以下结构

```json
{
  "success": true,
  "data": { /* actual data — 实际数据 */ },
  "timestamp": "2025-11-06T10:30:00Z",
  "version": "1.0"
}
```

Error responses: — 错误响应
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "User message",
    "details": { /* field errors — 字段错误详情 */ }
  },
  "timestamp": "2025-11-06T10:30:00Z"
}
```

### Pagination — 分页
- Use cursor-based pagination (not offset) — 使用基于游标的分页，避免使用偏移量
- Include `hasMore` boolean — 包含布尔字段 hasMore
- Limit max page size to 100 — 每页最多 100 条
- Default page size: 20 — 默认每页 20 条

### Rate Limiting — 请求限流
- 1000 requests per hour for authenticated users — 已验证身份的用户每小时最多 1000 次请求
- 100 requests per hour for public endpoints — 公共端点每小时最多 100 次请求
- Return 429 when exceeded — 超限时返回 429
- Include retry-after header — 包含 Retry-After 响应头

### Caching — 缓存
- Use Redis for session caching — 用 Redis 缓存会话
- Cache duration: 5 minutes default — 默认缓存 5 分钟
- Invalidate on write operations — 写入时使缓存失效
- Tag cache keys with resource type — 在缓存键中标记资源类型
````

### 示例 3：个人记忆

**文件：** `~/.claude/CLAUDE.md`

```markdown
# My Development Preferences — 我的开发偏好

## About Me — 关于我
- **Experience Level**: 8 years full-stack development — 经验：8 年全栈开发
- **Preferred Languages**: TypeScript, Python — 偏好的编程语言
- **Communication Style**: Direct, with examples — 沟通风格：直接，配合示例
- **Learning Style**: Visual diagrams with code — 学习方式：图表结合代码

## Code Preferences — 代码偏好

### Error Handling — 错误处理
I prefer explicit error handling with try-catch blocks and meaningful error messages. — 我倾向于用 try-catch 显式处理错误，并给出有意义的错误信息。
Avoid generic errors. Always log errors for debugging. — 避免笼统的错误提示，始终记录错误以便调试。

### Comments — 注释
Use comments for WHY, not WHAT. Code should be self-documenting. — 让代码本身说明做了什么，让注释解释为什么这样做。
Comments should explain business logic or non-obvious decisions. — 注释应解释业务逻辑或不易理解的决策。

### Testing — 测试
I prefer TDD (test-driven development). — 我偏好测试驱动开发（TDD）。
Write tests first, then implementation. — 先写测试，再实现功能。
Focus on behavior, not implementation details. — 重点测试行为，避免依赖实现细节。

### Architecture — 架构
I prefer modular, loosely-coupled design. — 我偏好模块化、松耦合的设计。
Use dependency injection for testability. — 通过依赖注入提高可测试性。
Separate concerns (Controllers, Services, Repositories). — 分离控制器、服务和仓储层的职责。

## Debugging Preferences — 调试偏好
- Use console.log with prefix: `[DEBUG]` — 使用带指定前缀的 console.log
- Include context: function name, relevant variables — 包含函数名和相关变量等上下文
- Use stack traces when available — 有堆栈跟踪时一并使用
- Always include timestamps in logs — 日志始终包含时间戳

## Communication — 沟通
- Explain complex concepts with diagrams — 用图表解释复杂概念
- Show concrete examples before explaining theory — 先展示具体示例，再讲解原理
- Include before/after code snippets — 提供修改前后的代码片段
- Summarize key points at the end — 结尾总结要点

## Project Organization — 项目组织
I organize my projects as: — 我的项目按下列方式组织

   project/
   ├── src/
   │   ├── api/
   │   ├── services/
   │   ├── models/
   │   └── utils/
   ├── tests/
   ├── docs/
   └── docker/

## Tooling — 工具
- **IDE**: VS Code with vim keybindings — 编辑器：VS Code，使用 Vim 快捷键
- **Terminal**: Zsh with Oh-My-Zsh — 终端：Zsh 配合 Oh-My-Zsh
- **Format**: Prettier (100 char line length) — 格式化工具：Prettier，每行 100 个字符
- **Linter**: ESLint with airbnb config — 代码检查工具：ESLint，使用 airbnb 配置
- **Test Framework**: Jest with React Testing Library — 测试框架：Jest 搭配 React Testing Library
```

_我的测试_
让 Claude 制定一条新规则

![让 Claude 制定一条新规则](memory-ask-claude.png)
Claude 没有保存该规则，因为我根本没有任何 `Claude.md` 文件。然后要求 Claude 确认文件的位置。

![让 Claude 制定一条新规则](memory-saved.png)

### 示例 4：会话期间的记忆更新

在活跃的 Claude Code 会话中，你可以通过直接询问 Claude 来在 CLAUDE.md 中添加新规则（让 Claude 记住某些内容，就可以自动记忆到记忆中）：

```markdown
User: Add this to CLAUDE.md: I prefer using React hooks instead of class components — 用户：请在 CLAUDE.md 中记录我偏好使用 React Hooks 而非类组件，
     for all new components. — 这一偏好适用于所有新组件。

Claude: I'm adding that to your memory. Which memory file should this go in? — Claude：我来把这条偏好写入记忆。应保存在哪个记忆文件里？
        1. Project memory (./CLAUDE.md) — 项目记忆
        2. Personal memory (~/.claude/CLAUDE.md) — 个人记忆

User: Project memory — 用户：项目记忆

Claude: ✅ Memory saved! — Claude：记忆已保存！

Added to ./CLAUDE.md: — 已添加到项目记忆文件
---

### Component Development — 组件开发
- Use functional components with React Hooks — 使用带 React Hooks 的函数组件
- Prefer hooks over class components — 优先使用 Hooks，避免使用类组件
- Custom hooks for reusable logic — 将可复用逻辑封装为自定义 Hook
- Use useCallback for event handlers — 使用 useCallback 处理事件
- Use useMemo for expensive computations — 使用 useMemo 缓存高开销计算
```

或者使用 `/memory` 直接编辑记忆文件，以进行广泛的更新或重组。

#### 添加记忆的技巧

- 你的规则要具体且可操作
- 将相关规则汇总在章节标题下
- 更新现有章节，而非重复内容
- 选择合适的记忆范围（项目与个人）

## 记忆特性对比

| 功能 | Claude 网页/桌面 | Claude Code (CLAUDE.md) |
|---------|-------------------|------------------------|
| 自动合成 | ✅ 每 24 小时 | ✅ 自动记忆 |
| 跨项目 | ✅ 共享 | ❌ 项目特定 |
| 团队访问权限 | ✅ 共享项目 | ✅ Git 跟踪的 |
| 可搜索 | ✅ 内置 | ✅ 通过 `/memory` |
| 可编辑 | ✅ 在聊天中 | ✅ 直接文件编辑 |
| Import/Export | ✅ 是 | ✅ Copy/paste |
| 持续 | ✅ 24h+ | ✅ 不确定 |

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

**示例记忆总结：**

```markdown
## Claude's Memory of User — Claude 记录的用户记忆

### Professional Background — 职业背景
- Senior full-stack developer with 8 years experience — 有 8 年经验的资深全栈开发者
- Focus on TypeScript/Node.js backends and React frontends — 专注于 TypeScript 和 Node.js 后端及 React 前端
- Active open source contributor — 积极参与开源贡献
- Interested in AI and machine learning — 对 AI 和机器学习感兴趣

### Project Context — 项目背景
- Currently building e-commerce platform — 正在开发电子商务平台
- Tech stack: Node.js, PostgreSQL, React 18, Docker — 技术栈如上
- Working with team of 5 developers — 与 5 名开发者组成的团队一起工作
- Using CI/CD and blue-green deployments — 使用 CI/CD 和蓝绿部署

### Communication Preferences — 沟通偏好
- Prefers direct, concise explanations — 偏好简明直接的讲解
- Likes visual diagrams and examples — 喜欢图表和示例
- Appreciates code snippets — 喜欢配有代码片段的说明
- Explains business logic in comments — 用注释解释业务逻辑

### Current Goals — 当前目标
- Improve API performance — 提升 API 性能
- Increase test coverage to 90% — 将测试覆盖率提高到 90%
- Implement caching strategy — 实施缓存策略
- Document architecture — 编写架构文档
```

## 最佳实践

### 建议写入的内容

- **要具体且详细**：使用清晰、详细的说明，而非模糊的指导
  - ✅ 好的：“所有 JavaScript 文件都使用 2 个空格缩进”
  - ❌ 避免：“遵循最佳实践”

- **保持有序**：以清晰的 Markdown 章节和标题来组织记忆文件

- **使用合适的层级结构**：
  - **托管策略**：公司整体政策、安全标准、合规要求
  - **项目记忆**：团队标准、编码规范以及 Claude 无法从代码中读取的决策（已提交到 git 中）
  - **用户记忆**：个人偏好、沟通方式、工具选择
  - **目录记忆**：模块特定规则与覆盖规则

- **利用进口**：使用 `@path/to/file` 语法来引用现有文档
  - 支持最多 4 次跳转的递归导入深度
  - 避免记忆文件中的重复
  - 示例：`See @README.md for project overview`

- **频繁发送指令**：包含你经常使用的命令，以节省时间

- **版本控制项目记忆**：将项目级别的 CLAUDE.md 文件提交到 git 中，以便团队受益

- **定期审查**：随着项目的进展和需求的变化，定期更新记忆数据

- **提供具体的例子**：包含代码片段和具体场景

### 应避免写入的内容

- **不要保存秘密**：永远不要包含 API 密钥、密码、令牌或凭据

- **不要包含敏感数据**：没有个人信息、私人信息或专有秘密

- **不要重复内容**：使用导入项（`@path`）来引用现有文档

- **不要描述 Claude 能自己读到的内容**：跳过架构概述和文件结构说明，因为 Claude 会读取整个代码库。不要在 Claude 可能遗漏的行上添加“重要”或全大写的文字：要么缩短文件长度，要么把那些无法被简化的规则转化为钩子或拒绝规则

- **不要含糊其辞**：避免使用“遵循最佳实践”或“编写优质代码”这类泛泛的陈述

- **不要让它太长**：目标是每 CLAUDE.md 不超过 200 行。虽然首次发布时较长的文件可以完整加载，但性能会下降——详见下面的 [保持 CLAUDE.md 较小](#让-claudemd-保持精简)

- **不要过度组织**：战略性地运用层次结构；不要创建过多的子目录覆盖

- **别忘了更新**：陈旧的记忆会导致混乱和过时的做法

- **不要超过嵌套限制**：记忆导入支持最多 4 个跳的深度

### 让 CLAUDE.md 保持精简

Anthropic 目前的指导方针与“将所有内容放入 CLAUDE.md 中”完全相反。文件会被加载到**每个**会话中，因此你添加的每一行内容都会与那些与它无关的任务争夺注意力。

**经验法则**：将 CLAUDE.md 的长度控制在 200 行以内。当 CLAUDE.md 在启动时加载时，仍然可以完整加载（最大可达 4 MiB；Claude Code 会跳过较大的文件），但随着文件大小增加，指令的遵守程度会下降。用于按需加载的子目录 CLAUDE.md 文件和路径相关规则则受到每文件限制的限制（版本 v2.1.309）：详见 [Claude Code 中的记忆层级](#claude-code-中的记忆层级)。

当它开始生长时，应把内容移出，而不是删减文字：

| 内容 | 它属于哪里 | 原因 |
|---------|------------------|-----|
| 多步骤程序 | A [技能](../03-skills/) | 按需加载，仅当相关时 |
| 特定于目录或文件类型的规则 | `.claude/rules/*.md` 与 `paths:` 前页 | 由 glob 控制范围；只有当你点击匹配的文件时才会加载 |
| 参考材料和长示例 | A 技能的 `references/` 目录 | 仅在技能需要时才能阅读 |
| Claude 应该记住关于你的几点事情 | 自动记忆（默认开启） | 自动写入并加载 |

> **注意**：`@path` 导入了大量的 CLAUDE.md 数据，但并没有保存上下文信息——导入的文件在加载时就会被直接加载进来。实际上，将数据分割成按路径划分的规则，才能减少加载量。

`/doctor` (v2.1.206+)会检查你的配置情况，当 CLAUDE.md 超出有效范围时，就会提出调整建议。

### 不要发送验证提醒

过去的指导方针鼓励使用类似“在声称完成之前务必进行测试”或“仔细核对工作”这样的表述。而在**Claude Opus 5 和 Fable 5 中，这些表述反而导致了过度验证的问题**——Claude 会重新检查已经正确的工作，从而浪费时间和资源。

Anthropic 在生成 Claude 5 时，将 Claude Code 自身的系统提示减少了 80% 以上，且没有出现性能下降的情况。同样的原理也适用于你的 CLAUDE.md：应该先明确目标，让 Claude 自行判断应该执行哪些检查。

从现有的 CLAUDE.md 文件中删除针对 Opus 5 或 Fable 5 的验证提示。保留那些真正不显眼的项目要求——比如“集成测试需要 Docker 运行”，这只是信息而已，并非提示。

### 记忆管理技巧

**选择正确的记忆级别：**

| 使用场景 | 记忆水平 | 理由 |
|----------|-------------|-----------|
| 公司安全政策 | 托管策略 | 适用于全组织的所有项目组织 |
| 团队代码风格指南 | 项目 | 通过 git 与团队共享 |
| 你偏爱的编辑快捷键 | 用户 | 个人偏好，不与他人分享 |
| API 模块标准 | 目录 | 仅针对该模块 |

**快速更新流程：**

1. 对于单一规则：使用 `/memory` 打开编辑器，或通过对话方式询问
2. 进行多次修改时：使用 `/memory` 来打开编辑器
3. 初始设置时：使用 `/init` 来创建模板

**进口最佳实践：**

```markdown
# Good: Reference existing docs — 推荐：引用已有文档
@README.md
@docs/architecture.md
@package.json

# Avoid: Copying content that exists elsewhere — 避免：重复粘贴其他地方已有的内容
# Instead of copying README content into CLAUDE.md, just import it — 直接导入 README 即可，无需将全文复制到 CLAUDE.md
```

## 安装说明

### 设置项目记忆

#### 方法 1：使用 `/init` 命令（推荐）

设置项目记忆的最快方式：

1. **导航到你的项目目录：**
   ```bash
   cd /path/to/your/project
   ```

2. **在 Claude Code 中运行 init 命令：**
   ```bash
   /init
   ```

3. **Claude 将使用模板结构创建并填充 CLAUDE.md**

4. 根据项目需求对生成的文件进行定制

5. **提交到 git 中：**
   ```bash
   git add CLAUDE.md
   git commit -m "Initialize project memory with /init"
   ```

#### 方法 2：手动创建

如果你更喜欢手动设置：

1. **在项目的根目录中创建一个 CLAUDE.md 文件：**
   ```bash
   cd /path/to/your/project
   touch CLAUDE.md
   ```

2. **添加项目标准：**
   ```bash
   cat > CLAUDE.md << 'EOF'
   # Project Configuration — 项目配置

   ## Project Overview — 项目概述
   - **Name**: Your Project Name — 名称：你的项目名称
   - **Tech Stack**: List your technologies — 技术栈：列出使用的技术
   - **Team Size**: Number of developers — 团队规模：开发人员数量

   ## Development Standards — 开发规范
   - Your coding standards — 编码规范
   - Naming conventions — 命名约定
   - Testing requirements — 测试要求
   EOF
   ```

3. **提交到 git 中：**
   ```bash
   git add CLAUDE.md
   git commit -m "Add project memory configuration"
   ```

### 设置个人记忆

1. **创建 ~/.claude 目录：**
   ```bash
   mkdir -p ~/.claude
   ```

2. **创建个人 CLAUDE.md：**
   ```bash
   touch ~/.claude/CLAUDE.md
   ```

3. **添加你的偏好设置：**
   ```bash
   cat > ~/.claude/CLAUDE.md << 'EOF'
   # My Development Preferences — 我的开发偏好

   ## About Me — 个人简介
   - Experience Level: [Your level] — 经验水平：[你的水平]
   - Preferred Languages: [Your languages] — 偏好的语言：[常用语言]
   - Communication Style: [Your style] — 沟通风格：[你的风格]

   ## Code Preferences — 编码偏好
   - [Your preferences] — [你的偏好]
   EOF
   ```

### 设置目录级记忆

1. **为特定目录创建记忆：**
   ```bash
   mkdir -p /path/to/directory/.claude
   touch /path/to/directory/CLAUDE.md
   ```

2. **添加目录特定的规则：**
   ```bash
   cat > /path/to/directory/CLAUDE.md << 'EOF'
   # [Directory Name] Standards — 指定目录的规范

   This file supplements root CLAUDE.md for this directory. Memory files are — 本文件为当前目录补充根目录 CLAUDE.md 的内容。记忆文件
   concatenated, not overridden — Claude Code loads this file on demand when it — 会合并加载。Claude Code 仅在访问本目录中的文件时
   reads, writes, or edits files in this directory. — 按需加载本文件，包括读取、写入或编辑。

   ## [Specific Standards] — [特定规范]
   EOF
   ```

3. **投入版本控制：**
   ```bash
   git add /path/to/directory/CLAUDE.md
   git commit -m "Add [directory] memory configuration"
   ```

### 验证设置

1. **检查记忆位置：**
   ```bash
   # Project root memory — 项目根目录记忆
   ls -la ./CLAUDE.md

   # Personal memory — 个人记忆
   ls -la ~/.claude/CLAUDE.md
   ```

2. 当开始会话时，**Claude Code 会自动加载这些文件**

3. **使用 Claude Code 进行测试**，在项目中启动新会话

## 官方文档

如需获取最新信息，请参考 Claude Code 的官方文档：

- **[记忆文档](https://code.claude.com/docs/en/memory)** - 完整的记忆系统参考
- **[斜杠命令 Reference](https://code.claude.com/docs/en/interactive-mode)** - 所有内置命令，包括 `/init` 和 `/memory`
- **[CLI 参考手册](https://code.claude.com/docs/en/cli-reference)** - 命令行界面文档

### 官方文档中的关键技术细节

**记忆加载：**

- 工作目录之上的 CLAUDE.md 文件、未经过筛选的规则，以及当 Claude Code 启动时自动开始加载 `MEMORY.md`
- Claude 从当前工作目录向上遍历，以查找 CLAUDE.md 文件
- 在访问这些目录时，子树文件会被发现并按上下文加载

**导入语法：**

- 使用 `@path/to/file` 来包含外部内容（例如 `@~/.claude/my-project-instructions.md`）
- 支持相对路径和绝对路径（相对路径是相对于包含导入文件的文件来确定的，而非相对于工作目录）
- 支持递归导入，最大深度为 4 层
- 首次外部进口会触发审批对话框
- 未在 Markdown 代码段或代码块内进行评估
- 自动将参考内容包含到 Claude 的上下文中

**CLAUDE.md 加载顺序**（与上下文合并，并非严格覆盖——参见上述 [Claude Code 中的记忆层级](#claude-code-中的记忆层级)）：

1. 管理策略（优先加载）
2. 用户级规则 (`~/.claude/rules/`)
3. 用户记忆
4. 项目规则（`.claude/rules/`）
5. 项目记忆
6. 本地项目记忆（加载最后）

自动记忆是一个独立的机制（`~/.claude/projects/<project>/memory/`），不属于这种串联顺序的一部分。

## 相关概念链接

### 集成点
- [MCP 协议](../05-mcp/) - 实时数据访问与记忆结合
- [斜杠命令](../01-slash-commands/) - 会话特定快捷方式
- [技能](../03-skills/) - 具有记忆上下文的自动化工作流

### 相关的 Claude 功能
- [Claude 网络记忆](https://claude.ai) - 自动合成
- [官方记忆文档](https://code.claude.com/docs/en/memory) - Anthropic 文档

---

**最后更新**：2026 年 11 月 1 日
**Claude Code 版本**：2.1.316
**参考来源**：
- https://code.claude.com/docs/en/memory
- https://code.claude.com/docs/en/memory#agents-md
- https://code.claude.com/docs/en/memory#when-agents-md-support-is-unavailable
- https://github.com/anthropics/claude-code/releases/tag/v2.1.284
- https://github.com/anthropics/claude-code/releases/tag/v2.1.288
- https://github.com/anthropics/claude-code/releases/tag/v2.1.293
- https://code.claude.com/docs/en/sub-agents#enable-persistent-memory
- https://code.claude.com/docs/en/settings-reference
- https://code.claude.com/docs/en/claude-directory
- https://code.claude.com/docs/en/memory#deploy-organization-wide-claude-md
- https://code.claude.com/docs/en/memory#exclude-specific-claude-md-files
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/memory#claude-ignores-the-end-of-my-subdirectory-claude-md
- https://code.claude.com/docs/en/memory#how-it-works
- https://code.claude.com/docs/en/memory#path-specific-rules
- https://code.claude.com/docs/en/memory#how-claude-md-files-load
- https://code.claude.com/docs/en/troubleshoot-install#fix-an-npm-12-install
- https://code.claude.com/docs/en/best-practices
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
