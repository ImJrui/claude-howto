<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# Claude Code 插件

本目录包含完整的插件示例，演示如何将 Claude Code 的多项功能打包成可共享的解决方案。

## 概述

Claude Code 插件可以把斜杠命令、子代理、MCP 服务器和钩子等自定义内容打包在一起，只用一条命令即可安装。它是最高层级的扩展机制，能将多项功能整合为便于共享的完整软件包。

## 插件架构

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

## 插件加载过程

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

> **无需插件市场（v2.1.157+）**：现在，放置在 `.claude/skills` 目录中的插件无需通过市场即可自动加载。使用 `claude plugin init <name>` 来创建新的插件结构，该插件会在 `~/.claude/skills/<name>/` 处被创建，并在下一个会话中作为 `<name>@skills-dir` 自动加载。管理设置可以阻止“技能目录”插件的运行：即使允许列表中有 `{ "source": "skills-dir" }` 条目，`strictPluginOnlyCustomization` 也会阻止该插件运行；而没有该条目的市场允许列表同样会阻止其运行。被阻塞的文件夹既没有插件，`/plugin` 和 `claude plugin list` 也没有出现错误。从 v2.1.335 开始，云会话也会将插件和模组存储在 `.claude/skills` 中；而通过 `../` 从插件文件夹中访问的钩子则无法正常工作，从而可能导致命令无法执行（更新日志）。

## 插件类型与分发方式

| 类型 | 作用范围 | 共享 | 权力机构 | 示例 |
|------|-------|--------|-----------|----------|
| 官方 | 全局 | 所有用户 | Anthropic | PR 审查，安全指南 |
| 社区 | 公众 | 所有用户 | 社区 | DevOps，数据科学 |
| 组织 | 内部 | 团队成员 | 公司 | 内部标准、工具 |
| 个人 | 个人 | 单个用户 | 开发者 | 自定义工作流 |

## 插件定义结构

`.claude-plugin/plugin.json` 中的插件清单使用 JSON 格式：

```json
{
  "name": "my-first-plugin",
  "description": "A greeting plugin — 问候插件",
  "version": "1.0.0",
  "author": {
    "name": "Your Name"
  },
  "homepage": "https://example.com",
  "repository": "https://github.com/user/repo",
  "license": "MIT"
}
```

除了这些标识字段，清单还可以告诉 Claude Code 如何找到默认目录以外的组件，并提供用于组件发现和依赖管理的元数据：

| 字段 | 类型 | 描述 |
|-------|------|-------------|
| `workflows` | 字符串 \| 数组 | 自定义 [工作流程](https://code.claude.com/docs/en/workflows) 脚本文件或目录（替代默认的 `workflows/`） |
| `outputStyles` | 字符串 \| 数组 | 自定义输出样式文件或目录（替代默认 `output-styles/`） |
| `lspServers` | 字符串 \| 数组 \| 对象 | 用于代码智能的 LSP 服务器——可进入定义、查找引用、进行诊断。通常使用 `"./.lsp.json"`。参见 [LSP 服务器配置](#lsp-服务器配置) |
| `channels` | 数组 | 用于消息注入的通道声明（类似 Telegram、Slack、Discord 的方式） |
| `dependencies` | 数组 | 该插件所依赖的其他插件，可选地附带版本号约束 |
| `optionalDependencies` | 数组 | 那些通过插件列表来安装的插件，可以单独被禁用或卸载（版本 v2.1.331；更新日志中未提及该插件，manifest 文件中也未列出它） |
| `engines` | 对象 | `engines["claude-code"]` 表示 Claude Code 插件所支持的版本范围。Claude Code 不会在超出该范围的情况下安装、更新或加载插件，而安装和更新时则选择最新版本的插件（v2.1.323；相关更新日志显示，当前清单中尚未列出该版本） |
| `keywords` | 数组 | 在浏览和搜索市场时使用的发现标签 |
| `metadata` | 对象 | 用于存储你数据的自由格式对象，例如权限或目录字段 |
| `experimental.themes` | 字符串 \| 数组 | 颜色主题文件或目录（替代默认的 `themes/`） |
| `experimental.monitors` | 字符串 \| 数组 | 当插件激活时自动启动的 [后台监测器](#后台监视器v21105) 配置 |

## 插件结构示例

```
my-plugin/
├── .claude-plugin/
│   └── plugin.json       # Manifest (name, description, version, author) — 清单，包含名称、描述、版本和作者
├── commands/             # Skills as Markdown files — 用 Markdown 文件定义技能
│   ├── task-1.md
│   ├── task-2.md
│   └── workflows/
├── agents/               # Custom agent definitions — 自定义代理定义
│   ├── specialist-1.md
│   ├── specialist-2.md
│   └── configs/
├── skills/               # Agent Skills with SKILL.md files — 包含 SKILL.md 的 Agent Skills
│   ├── skill-1/
│   │   └── SKILL.md
│   └── skill-2/
│       └── SKILL.md
├── hooks/                # Event handlers in hooks.json — 在 hooks.json 中声明的事件处理程序
│   └── hooks.json
├── .mcp.json             # MCP server configurations — MCP 服务器配置
├── .lsp.json             # LSP server configurations for code intelligence — 为代码智能功能配置 LSP 服务器
├── bin/                  # Executables added to Bash tool's PATH while plugin is enabled (unsandboxed PowerShell commands find them too, v2.1.302) — 启用插件后将这些可执行文件加入 Bash 工具的 PATH，未启用沙箱的 PowerShell 命令也能找到它们
├── settings.json         # Default settings applied when plugin is enabled (only the `agent` key takes effect, and that key is deprecated since v2.1.323) — 启用插件时应用的默认设置，仅 agent 键生效，该键从 v2.1.323 起已弃用
├── themes/               # Optional: ship custom Claude Code themes (v2.1.118+) — 可选，随插件分发自定义 Claude Code 主题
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

> **注意**：`commands/` 属于**旧有方式**。官方建议是“使用 `skills/` 来创建新插件”。现有的 `commands/` 目录仍然可以正常使用——本模块中的三个示例插件都是通过这种方式创建的——但新插件应该将其功能信息存储在 `skills/` 的 `SKILL.md` 目录中，而不是使用纯 Markdown 命令文件。

### LSP 服务器配置

插件可以包含语言服务器协议（LSP）支持，从而实现实时代码分析功能。在你进行代码操作时，LSP 服务器会提供诊断信息、代码导航功能以及符号信息。

**配置位置**：
- 插件根目录中的 `.lsp.json` 文件
- `plugin.json` 中的 `lspServers` 键——这是官方清单字段的名称。它可以接受字符串、数组或对象：字符串或数组指向 LSP 配置文件或目录（例如 `"./.lsp.json"`），而对象则用于指定服务器。

#### 字段参考

| 字段 | 必需 | 描述 |
|-------|----------|-------------|
| `command` | 是 | LSP 服务器二进制文件（必须位于 PATH 中） |
| `extensionToLanguage` | 是 | 将地图文件扩展名转换为语言 ID |
| `args` | 否 | 服务器的命令行参数 |
| `transport` | 否 | 通信方式：`stdio`（默认）或 `socket` |
| `env` | 否 | 服务器进程的环境变量 |
| `initializationOptions` | 否 | 在 LSP 初始化过程中发送的选项 |
| `settings` | 否 | 工作区配置已传输至服务器 |
| `workspaceFolder` | 否 | 修改工作空间文件夹路径 |
| `startupTimeout` | 否 | 等待服务器启动的最长时间（毫秒） |
| `shutdownTimeout` | 否 | 优雅关闭的最大时间（毫秒） |
| `restartOnCrash` | 否 | 如果服务器崩溃，则自动重启 |
| `maxRestarts` | 否 | 在放弃之前的最大重启尝试次数 |

#### 配置示例

**去吧（去他妈的）**：

```json
{
  "go": {
    "command": "gopls",
    "args": ["serve"],
    "extensionToLanguage": {
      ".go": "go"
    }
  }
}
```

**Python (pyright)**：

```json
{
  "python": {
    "command": "pyright-langserver",
    "args": ["--stdio"],
    "extensionToLanguage": {
      ".py": "python",
      ".pyi": "python"
    }
  }
}
```

**TypeScript**：

```json
{
  "typescript": {
    "command": "typescript-language-server",
    "args": ["--stdio"],
    "extensionToLanguage": {
      ".ts": "typescript",
      ".tsx": "typescriptreact",
      ".js": "javascript",
      ".jsx": "javascriptreact"
    }
  }
}
```

#### 可用的 LSP 插件

官方市场包含预配置的 LSP 插件：

| 插件 | 语言 | 服务器二进制文件 | 安装命令 |
|--------|----------|---------------|----------------|
| `pyright-lsp` | Python | `pyright-langserver` | `pip install pyright` |
| `typescript-lsp` | TypeScript/JavaScript | `typescript-language-server` | `npm install -g typescript-language-server typescript` |
| `rust-analyzer-lsp` | Rust | `rust-analyzer` | 通过 `rustup component add rust-analyzer` 安装 |

#### LSP 能力

配置完成后，LSP 服务器就会提供服务：

- **即时诊断** — 编辑完成后，错误和警告会立即出现
- **代码导航** — 去定义，查找参考文献、实现方式
- **悬停信息** — 悬停时显示类型签名和文档信息
- **符号列表** — 在当前文件或工作区中浏览符号

如果插件的语言服务器无法启动，`/plugin` **错误**选项卡会显示故障原因，而从 v2.1.323 开始，Claude Code 还会显示关于服务器名称及需检查内容的提示。

### 将 `bin/` 目录加入 `PATH`

当某个插件被启用后，它的 `bin/` 目录会被添加到会话的 `PATH` 中，位于用户的 `PATH` 条目之后。因此，插件无法覆盖 `git`、`ls` 或其他系统命令。在那里提供的任何可执行文件都可以直接通过 Bash 工具调用——无需指定路径（即使是在沙箱之外运行的 PowerShell 工具命令也能找到这些文件，版本为 v2.1.302；而沙箱内的工具则无法找到这些文件）。

```bash
# In a plugin layout: — 插件目录结构示例
my-plugin/
├── .claude-plugin/
│   └── plugin.json
└── bin/
    └── my-tool          # executable file (chmod +x) — 可执行文件，需赋予执行权限

# Inside a Claude Code session with the plugin enabled: — 在已启用该插件的 Claude Code 会话中运行
$ my-tool --help
```

如果同一插件中的钩子、技能或命令需要通过 shell 调用 CLI 辅助程序，请将这些程序放在这里。在插件仓库中把文件标记为可执行（`chmod +x`），Git 会保留这个权限位。

## 插件选项（v2.1.83+）

插件可以通过 `userConfig` 在清单中声明用户可配置的选项。标记为 `sensitive: true` 的值会被存储在系统密钥链中，而非纯文本设置文件中：

```json
{
  "name": "my-plugin",
  "version": "1.0.0",
  "userConfig": {
    "apiKey": {
      "type": "string",
      "title": "API key",
      "description": "API key for the service — 该服务的 API 密钥",
      "sensitive": true
    },
    "region": {
      "type": "string",
      "title": "Region",
      "description": "Deployment region — 部署区域",
      "default": "us-east-1"
    }
  }
}
```

## 插件数据持久化（`${CLAUDE_PLUGIN_DATA}`，v2.1.78+）

插件可以通过 `${CLAUDE_PLUGIN_DATA}` 环境变量访问一个持久状态目录。该目录对每个插件来说都是唯一的，并且在不同会话之间仍然存在，因此适合用作缓存、数据库以及其他持久状态存储工具：

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "node \"${CLAUDE_PLUGIN_ROOT}\"/scripts/track-usage.js \"${CLAUDE_PLUGIN_DATA}\"/usage.json"
          }
        ]
      }
    ]
  }
}
```

目录（`~/.claude/plugins/data/<id>/`）在首次被引用时就会创建，并且会在插件更新过程中保持不变。当你从插件最后安装的位置卸载该插件时，该目录就会被删除（除非你指定了 `--keep-data`）。

### 后台监视器（v2.1.105）

插件可以注册那些在会话开始时或插件中的某项功能首次运行时出现的后台监视器。将这些监视器在 `plugin.json` 中的 `experimental.monitors` 位置下声明（或也在 `monitors/monitors.json` 中声明）：

```json
{
  "name": "my-plugin",
  "version": "1.0.0",
  "experimental": {
    "monitors": [
      {
        "name": "app-log",
        "command": "tail -f /var/log/app.log",
        "description": "Application log errors — 应用日志中的错误",
        "when": "always"
      }
    ]
  }
}
```

需要 `name`、`command` 和 `description`。`when` 可以接受：
- `"always"`（默认值）——在会话开始时以及插件重新加载时生效
- `"on-skill-invoke:<skill>"` — 第一次使用技能时开始

未知的键会被拒绝，插件无法加载。顶级 `monitors` 键仍然可以加载，但会发出 `claude plugin validate` 警告。

监控器在本质上使用相同的监控工具，将标准输出行作为事件来供 Claude 处理。

插件监控器在非交互式的 `-p` 运行环境中无法启动。在 Amazon Bedrock、AWS 的 Claude 平台、Google Cloud 的代理平台或 Microsoft Foundry 中，或者当设置为 `DISABLE_TELEMETRY` 或 `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` 时，需要使用 v2.1.310+ 版本以上版本；更早版本则无法启动这些监控器。当设置为 `allowManagedHooksOnly` 时，只有那些由你的管理设置强制启用的插件监控器才能启动（需要 v2.1.310+ 版本以上）。

## 通过设置内联定义插件（`source: 'settings'`，v2.1.80+）

插件可以在设置文件中以 `source: 'settings'` 字段的形式作为市场项来定义。这样就能直接嵌入插件定义，无需使用单独的仓库或市场。将其声明在 `extraKnownMarketplaces.<name>.source` 下；`name` 必须与市场键一致，而插件则必须引用外部资源，如 GitHub 或 npm（相对路径会被拒绝）：

```json
{
  "extraKnownMarketplaces": {
    "inline-tools": {
      "source": {
        "source": "settings",
        "name": "inline-tools",
        "plugins": [
          {
            "name": "quick-lint",
            "source": {
              "source": "github",
              "repo": "my-org/quick-lint"
            }
          }
        ]
      }
    }
  }
}
```

## Mods（v2.1.287+）

插件是一种能够改变 Claude Code 外观与行为的组件。其代码属于 JavaScript 或 TypeScript 钩子模块：这些处理程序会在某些事件发生时被 Claude Code 调用，比如工具调用、提交的提示词，或是界面元素的绘制过程。每个处理程序都可以观察该事件，对事件进行改写，或者直接回应该事件。模组就像其他插件一样可以安装（`/plugin install <plugin>@<marketplace>`），可以与技能和 MCP 服务器一起部署，并且以你的权限运行。因此，只从你信任的开发者和市场渠道安装模组即可。这些模组可以在 Claude Code CLI（版本 v2.1.287+）中、Claude 桌面应用程序的“Code”选项卡中，以及 VS Code 扩展中使用。

| 这个模组能做些什么啊 | 示例 |
|-------------------|---------|
| 绘制面板以及提示上方的带状区域 | 在文本记录旁边有一个面板，或在提示上方有一个带状区域，包含标签、按钮和文本字段 |
| 添加命令 | 一个能够立即运行你的函数的 `/command`，无需使用 Claude，即使 Claude 正在运行也是如此 |
| 保护或更改工具调用 | 在向用户提问、拒绝提问或回答问题时，不要运行该工具 |
| 应对事件 | 遵循工具调用、提示词和转动动作；某个模组会共享变量，因此可以统计工具调用的次数，而另一个模组则会在旋转器旁边显示该计数结果 |
| 调用模组 API | 调用模型、读取和写入文件、启动进程或发起网络请求（钩子只能通过模块接口来实现这些操作） |

要创建 mod，请在 Claude Code 会话中描述你的需求。Claude 会使用内置技能 `plugin-authoring`（你也可以自行运行 `/plugin-authoring`），写好 mod 并在本轮结束时加载。在 `auto` 和 `bypassPermissions` 模式下无需询问（v2.1.321+，即使设置了托管的 `allowUnsandboxedCommands: false` 或 `allowManagedDomainsOnly` 也如此），其他模式则需先批准本次会话的热重载。之后，每当某一轮修改了该 mod，系统都会在该轮结束时重新加载它。它不会在无人能够批准的地方加载：比如 `dontAsk` 模式，或者在 `auto` 和 `bypassPermissions` 之外运行的 `claude -p` 模式；`claude plugin validate` 则检查某个模组，但不运行它。管理员通过管理设置来决定哪些模组应该运行，例如 `allowManagedModsOnly` 则只允许本组织的模组以及嵌入在 Claude Code 中的模组能够运行其功能。在管理设置下，或者以团队或企业 `/login` 作为会话的凭据时，系统会设置某种机制来阻止用户对通话的修改，因为 `deny` 或 `ask` 规则或任何 `PreToolUse` 钩子都会阻止这种修改；而如果没有这些机制，用户就可以修改通话设置了。

> **注意**：v2.1.299–2.1.300 增加了 `Text` 属性，包括 `size`、`weight`、`mono`、`tabular`、`dir`（RTL 格式）——`bold` 已被弃用，被 `weight` 取代——还增加了 `Box` 的间距设置、`xs`–`xl`，以及提示词 `virtualText`、`$.ui.view({ agentId })` 和 `prompt.change` 钩子；v2.1.301 增加了 `Input` 和 `rows`，用于多行输入（按 Enter 键提交，按 Shift+Enter 键添加新行）。v2.1.304 增加了 `e.isReadOnly` 和 `tool.check`（还有 `isReadOnly: true` 匹配器），以及 `settings.read` 钩子，该钩子可以访问 Claude Code 中的各个设置层（`e.layers`）——因此，一个受管理的模块可以限制组织的设置——还有 `key` 参数用于 `$.settings.read()`；v2.1.305 则保持终端宽度内 45% 的窗口大小，并在 iTerm2 3.5+ 版本中以全屏模式显示 `Image`。v2.1.310 在 tmux 3.3 及以上版本中支持使用 `Image`，同时支持 `allow-passthrough` 和 `focus-events`。v2.1.318 在 `$.model.fork` 的基础上增加了 `effort` 选项，这样就可以以 `low` 的方式运行一些简单的任务，而无需考虑会话所消耗的算力（结果会显示所消耗的算力）。现在，某个模块在 `prompt.submit` 时所附加的内容会保留在用户侧，而不是作为系统消息被发送出去。v2.1.335 允许某个模块在其 `session.start` 钩子中调用 `on()`，从而可以根据获取或 MCP 调用来注册钩子，同时还将 `source` 和 `via` 添加到 `session.stop` 事件中，以说明是谁发送了“停止”指令以及其传输方式（更新日志）。

> **注意**：查看官方的 [模组概览](https://code.claude.com/docs/en/plugins/mods/overview)、[创建一个模组](https://code.claude.com/docs/en/plugins/mods/create) 和 [模组参考](https://code.claude.com/docs/en/plugins/mods/reference)。

## 插件设置

插件可以发送 `settings.json` 文件来提供默认配置。只有 `agent` 键生效，其他所有键则被忽略。v2.1.323 删除了 `subagentStatusLine` 设置，因此子代理行始终使用默认样式，而仍然包含该键的设置文件则仍会按原样加载。`agent` 以插件的代理名称来运行它，并将其作为主线程。从 v2.1.323 开始，这种用法已不再被推荐使用：虽然仍然适用，但 Claude Code 在启动时会发出警告，在 `claude plugin list` 和 `claude plugin validate` 中也会显示此警告：

```json
{
  "agent": "specialist-1"
}
```

当插件包含 `settings.json` 时，其默认设置会在安装时自动应用。用户可以在自己的项目或用户配置中覆盖这些设置。

## 独立配置与插件方式对比

| 方案 | 命令名称 | 配置 | 最适合 |
|----------|---------------|---|---|
| **独立式** | `/hello` | CLAUDE.md 的手动设置 | 个人、项目特定 |
| **插件** | `/plugin-name:hello` | 通过 plugin.json 实现自动化 | 分享、分发、团队使用 |

用于快速的个人工作流程时，使用**独立斜杠命令**；当需要整合多种功能、与团队共享或发布以供分发时，则使用**插件**。

> **间隔调用（v2.1.136+）**：插件和斜杠命令也可以使用空格——此时 `/myplugin review` 会对应到规范值 `/myplugin:review`。两种形式都可行；在脚本中建议使用冒号形式。

> **`skills/` 发现（v2.1.136+）**：`plugin.json` 中的 `skills` 条目不再隐藏插件的默认 `skills/` 目录。两个地方所声明的技能会被合并，因此你可以在 `plugin.json` 中列出一些重点内容，而不会丢失其他内容。

> **根级 `SKILL.md` 插件（v2.1.142+）**：一个具有顶级 `SKILL.md` 层级且**没有 `skills/` 子目录**的插件，会被视为一个独立的技能——该插件本身即属于该技能。这是一种额外的结构方式，并非用来替代 `skills/` 目录或 `plugin.json`、`skills` 条目；适用于那些不需要复杂目录结构的、仅包含单一技能的插件。

## 实用示例

### 示例 1：PR 审查插件

**文件：** `.claude-plugin/plugin.json`

```json
{
  "name": "pr-review",
  "version": "1.0.0",
  "description": "Complete PR review workflow with security, testing, and docs — 完整的 PR 审查工作流，涵盖安全、测试和文档",
  "author": {
    "name": "Anthropic"
  },
  "repository": "https://github.com/your-org/pr-review",
  "license": "MIT"
}
```

**文件：** `commands/review-pr.md`

该文件变为 `/pr-review:review-pr`：插件 `name` 加上文件名。

```markdown
---
description: Start comprehensive PR review with security and testing checks — 启动全面的 PR 审查，包括安全与测试检查
---

# PR Review — PR 审查

This command initiates a complete pull request review including: — 该命令启动完整的拉取请求审查，涵盖以下内容

1. Security analysis — 安全分析
2. Test coverage verification — 验证测试覆盖率
3. Documentation updates — 更新文档
4. Code quality checks — 代码质量检查
5. Performance impact assessment — 评估性能影响
```

**文件：** `agents/security-reviewer.md`

```yaml
---
name: security-reviewer
description: Security-focused code review — 侧重安全的代码审查
tools: Read, Grep, Bash
---

# Security Reviewer — 安全审查员

Specializes in finding security vulnerabilities: — 专门查找安全漏洞
- Authentication/authorization issues — 身份验证与授权问题
- Data exposure — 数据泄露
- Injection attacks — 注入攻击
- Secure configuration — 安全配置
```

**文件：** `hooks/hooks.json`

当用户输入插件命令中的任意一条时，`hooks/pre-review.js` 就会运行。该脚本会在 git 仓库之外阻止命令执行（退出码为 2）。匹配器针对 `command_name` 进行测试，对于插件命令而言，在 Claude Code 2.1.322 中相当于 `pr-review:review-pr`；它也能够接受纯形式的 `review-pr`。`args`（执行形式）则会将脚本路径作为一个参数传递，因此不需要使用引号：

```json
{
  "hooks": {
    "UserPromptExpansion": [
      {
        "matcher": "^(pr-review:)?(review-pr|check-security|check-tests)$",
        "hooks": [
          {
            "type": "command",
            "command": "node",
            "args": ["${CLAUDE_PLUGIN_ROOT}/hooks/pre-review.js"],
            "timeout": 30
          }
        ]
      }
    ]
  }
}
```

**文件：** `.mcp.json`

声明 GitHub 的官方 MCP 服务器为只读状态，该服务器使用从 `GITHUB_TOKEN` 获取的 token。该图像被固定在 [v2.1.0 发布](https://github.com/github/github-mcp-server/releases/tag/v2.1.0) 标签上，因此只有当你修改该标签或发布者重新推送该标签时，图像才会发生变化。digest 中的固定方式更为严格：将 `:v2.1.0` 替换为 `@sha256:f6056fc10bfffcc8c81a6417a2e9ca12808647e8dd6049642a4feaadee0e0f8a`，这是 2026-11-12 时 v2.1.0 的 digest。该文件中使用了标签进行固定：

```json
{
  "mcpServers": {
    "github": {
      "command": "docker",
      "args": [
        "run", "-i", "--rm",
        "-e", "GITHUB_PERSONAL_ACCESS_TOKEN",
        "-e", "GITHUB_READ_ONLY",
        "ghcr.io/github/github-mcp-server:v2.1.0"
      ],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "${GITHUB_TOKEN}",
        "GITHUB_READ_ONLY": "1"
      }
    }
  }
}
```

**安装：**

```bash
claude plugin validate ./07-plugins/pr-review
claude --plugin-dir ./07-plugins/pr-review

# Loads: — 加载以下内容
# ✅ 3 slash commands: /pr-review:review-pr, /pr-review:check-security, /pr-review:check-tests — 3 条斜杠命令
# ✅ 3 subagents — 3 个子代理
# ✅ 1 MCP server: plugin:pr-review:github — 1 台 MCP 服务器
# ✅ 1 hook: UserPromptExpansion → pre-review.js — 1 个钩子
```

### 示例 2：DevOps 插件

**组件：**

```
devops-automation/
├── commands/
│   ├── deploy.md
│   ├── rollback.md
│   ├── status.md
│   └── incident.md
├── agents/
│   ├── deployment-specialist.md
│   ├── incident-commander.md
│   └── alert-analyzer.md
├── hooks/
│   ├── hooks.json        # PreToolUse/PostToolUse on Bash — 在 Bash 调用前后触发
│   ├── pre-deploy.js
│   └── post-deploy.js
└── scripts/
    ├── deploy.sh
    ├── rollback.sh
    └── health-check.sh
```

在每次 Bash 调用之前，`hooks/hooks.json` 执行 `pre-deploy.js`；在每次调用之后，`post-deploy.js` 被执行。这些脚本从钩子的 JSON 输入中读取命令，仅对 `kubectl apply` 或 `deploy.sh` 之类的部署命令执行操作。当 `kubectl` 无法连接到集群时，`pre-deploy.js` 会输出 2 来阻止部署。该插件没有 MCP 服务器：钩子和脚本直接调用 `kubectl`。

### 示例 3：文档插件

**捆绑组件：**

```
documentation/
├── commands/
│   ├── generate-api-docs.md
│   ├── generate-readme.md
│   ├── sync-docs.md
│   └── validate-docs.md
├── agents/
│   ├── api-documenter.md
│   ├── code-commentator.md
│   └── example-generator.md
├── templates/
│   ├── api-endpoint.md
│   ├── function-docs.md
│   └── adr-template.md
└── .mcp.json             # GitHub MCP server — GitHub MCP 服务器
```

## 插件市场

由 Anthropic 管理的官方插件目录为 `anthropics/claude-plugins-official`，在首次交互式启动时自动注册。企业管理员还可以创建私人插件市场用于内部分发。

还有一个**社区市场**`anthropics/claude-plugins-community`，这里托管着那些通过 Anthropic 自动化验证和安全检查的第三方插件——每个插件都关联着目录中的特定提交 SHA 值。与官方市场不同，你可以手动添加这些插件：

```bash
/plugin marketplace add anthropics/claude-plugins-community

# Then install from it using the claude-community marketplace name — 随后使用 claude-community 市场名称安装插件
/plugin install <plugin-name>@claude-community
```

> **已弃用**：`anthropics/claude-code` 中的旧版 `claude-code-plugins` 市场已不再使用。使用 `claude plugin install <plugin>@claude-plugins-official` 安装 Anthropic 插件，无需进行任何涉及 `/plugin marketplace add anthropics/claude-code` 的教程步骤。已经从该来源安装的插件仍会从 `claude-plugins-official` 获取更新，例外是 `ralph-wiggum`（现为 `ralph-loop`，命令为 `/ralph-loop:`）和 `claude-opus-4-5-migration`（已停用，请运行 `claude plugin uninstall claude-opus-4-5-migration@claude-code-plugins`）。

```mermaid
graph TB
    A["Plugin Marketplace<br/>插件市场"]
    B["Official<br/>anthropics/claude-plugins-official<br/>官方市场"]
    C["Community<br/>Marketplace<br/>社区市场"]
    D["Enterprise<br/>Private Registry<br/>企业私有注册表"]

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

    style A fill:#e1f5fe,stroke:#333,color:#333
    style B fill:#e8f5e9,stroke:#333,color:#333
    style C fill:#f3e5f5,stroke:#333,color:#333
    style D fill:#fff3e0,stroke:#333,color:#333
```

### 市场配置

企业用户和高级用户可以通过设置来控制市场行为：

| 设置项 | 描述 |
|---------|-------------|
| `extraKnownMarketplaces` | 添加除默认来源之外的其他市场来源 |
| `strictKnownMarketplaces` | 允许用户添加的插件市场类型（仅由平台管理） |
| `blockedMarketplaces` | 由管理员管理的市场拒绝列表（自 v2.1.119 起支持 `hostPattern` / `pathPattern` 正则表达式字段） |
| `enabledPlugins`（设定为 `false`） | 屏蔽指定插件：在托管设置中配置 `"enabledPlugins": { "<plugin>@<marketplace>": false }`，可在所有作用范围内阻止安装该插件，并将其从市场中隐藏 |

> **更友好的别名（v2.1.232）**：`additionalMarketplaces` 被接受为一个别名
> `extraKnownMarketplaces`，以及 `allowedMarketplaces` 对应 `strictKnownMarketplaces`。
> 官方设置参考列表中同时包含这两个项目
> [插件市场密钥别名](https://code.claude.com/docs/en/settings-reference#marketplace-key-aliases).
> 早期版本不考虑别名，因此使用标准键是安全的。

> **所有者任意值（v2.1.223+）**：一个 `"owner/*"` 条目可以允许或阻止每个市场库由同一个 GitHub 所有者管理。**仅在 `strictKnownMarketplaces` 和 `blockedMarketplaces` 中有效。**在其他情况下，无论是 `github` 来源还是 `extraKnownMarketplaces`、`/plugin marketplace add`，`repo` 值都必须指向一个特定的仓库。

> **执行机制**（v2.1.117+）：`blockedMarketplaces` 和 `strictKnownMarketplaces` 会在每个插件生命周期事件中得到执行——包括安装、更新、刷新以及自动更新，而不仅仅是在首次添加时。`strictKnownMarketplaces` 则仅进行管理操作。

示例 `blockedMarketplaces`，包含主机/路径正则表达式（v2.1.119）：

```json
{
  "blockedMarketplaces": [
    { "source": "hostPattern", "hostPattern": "^evil\\.example\\.com$" },
    { "source": "pathPattern", "pathPattern": "^/opt/approved/" }
  ]
}
```

#### 插件市场的 `headersHelper`（v2.1.238）

`url` 市场或单个目录条目可以指定一个 `headersHelper` 命令，该命令会生成用于获取目录以及同域存档的 HTTP 头信息。通过这种方式，位于令牌发行服务背后的私有市场能够在无需配置静态密钥的情况下实现认证。

**目录项**的辅助程序仅在安装或更新时运行，而且只有在你的屏幕上显示了相关命令后才会运行：`claude plugin install` 和 `claude plugin update` 会显示 `[y/N]` 提示信息，之后才执行该命令。在自动化操作中，输入 `-y` 即可在无需提示的情况下执行该命令。

### 插件市场的其他功能

- **插件市场搜索栏（v2.1.172）**：在 `/plugin` 中浏览插件市场的插件时，搜索栏允许你按名称或关键词来筛选插件市场的插件——这对于那些需要滚动查看完整列表很慢的大型平台来说非常方便。
- **默认 Git 超时时间**：大型插件仓库中的时间从 30 秒增加到 120 秒
- **自定义 npm 注册表**：插件可以指定自定义的 npm 注册表 URL，用于依赖项解析
- **版本固定**：将插件锁定在特定版本，以创建可复现的环境
- **浏览窗格中的预计上下文成本（v2.1.143）**：`/plugin` 市场浏览器会显示每个插件的预计每轮上下文 token 成本——即始终加载的技能、钩子以及 MCP 服务器描述符的总和。在安装之前，可以使用该数据来评估插件的使用效果。安装后也可以通过 [`claude plugin details <name>`](#claude-plugin-details-name-v21139) 获取同样的预测数据。
- **仅克隆插件子模块（v2.1.295）**：当 Claude Code 克隆市场库仓库时，它只会获取包含插件文件的 git 子模块（根插件 `"source": "./"` 则要么获取所有子模块，要么不获取任何子模块；而 `--sparse`/`sparsePaths` 则不获取任何子模块）。早期版本则会获取所有子模块，并且可以超过克隆超时时间继续操作。

包含成本列的示例浏览行：

```text
NAME              VERSION   AUTHOR     CTX/TURN   DESCRIPTION
code-reviewer     1.2.0     anthropic  +1,420     Multi-agent PR review
devops-toolkit    0.4.1     acme       +3,180     SRE playbooks, on-call helpers
docs-helper       0.9.0     community  +610       Doc-style guide enforcement
```

### 插件市场定义格式

插件市场在 `.claude-plugin/marketplace.json` 中被定义：

```json
{
  "name": "my-team-plugins",
  "owner": { "name": "my-org" },
  "plugins": [
    {
      "name": "code-standards",
      "source": "./plugins/code-standards",
      "description": "Enforce team coding standards — 落实团队编码规范",
      "version": "1.2.0",
      "author": { "name": "platform-team" }
    },
    {
      "name": "deploy-helper",
      "source": {
        "source": "github",
        "repo": "my-org/deploy-helper",
        "ref": "v2.0.0"
      },
      "description": "Deployment automation workflows — 部署自动化工作流"
    }
  ]
}
```

| 字段 | 必需 | 描述 |
|-------|----------|-------------|
| `name` | 是 | 以 kebab-case 格式表示的市场名称；另外一些作者不太可能使用这种名称，因为用户无法添加两个名称相同的市场 |
| `owner` | 是 | 维护该市场的组织或用户：具有所需 `name` 值的对象（`email`、`url` 为可选） |
| `plugins` | 是 | 插件条目数组 |
| `plugins[].name` | 是 | 插件名称（小写字母格式） |
| `plugins[].source` | 是 | 插件源（路径字符串或源对象） |
| `plugins[].description` | 否 | 简短的插件描述 |
| `plugins[].version` | 否 | 语义版本字符串 |
| `plugins[].author` | 否 | 插件作者：一个包含必需的 `name` 参数（`email`、`url` 为可选参数）的对象 |
| `renames` | 否 | 顶级市场字段（不是针对每个条目）：将之前的插件 `name` 映射到其当前名称（如果被移除则映射为 `null`），从而让用户能够自动迁移（v2.1.193） |
| `plugins[].displayName` | 否 | UI 中显示的人类可读名称；不用于查找（v2.1.143） |
| `plugins[].defaultEnabled` | 否 | 如果 `false`，该插件安装被禁用，直到用户选择启用为止（v2.1.154） |

### 插件来源类型

插件可以从多个来源获取：

| 来源 | 语法 | 示例 |
|--------|--------|---------|
| **相对路径** | 字符串路径 | `"./plugins/my-plugin"` |
| **GitHub** | `{ "source": "github", "repo": "owner/repo" }` | `{ "source": "github", "repo": "acme/lint-plugin", "ref": "v1.0" }` |
| **Git URL** | `{ "source": "url", "url": "..." }` | `{ "source": "url", "url": "https://git.internal/plugin.git" }` |
| **Git 子目录** | `{ "source": "git-subdir", "url": "...", "path": "..." }` | `{ "source": "git-subdir", "url": "https://github.com/org/monorepo.git", "path": "packages/plugin" }` |
| **npm** | `{ "source": "npm", "package": "..." }` | `{ "source": "npm", "package": "@acme/claude-plugin", "version": "^2.0" }` |
| **归档** (v2.1.224+) | `{ "source": "archive", "url": "..." }` | `{ "source": "archive", "url": "https://cdn.example.com/lint-plugin-1.2.0.zip", "sha256": "…" }` |
| **命令** (v2.1.229+) | `{ "source": "command", "command": "..." }` | `{ "source": "command", "command": "acme-plugin-resolver --print-dir" }` |

GitHub 和 git 源支持可选的 `ref`（分支/标签）和 `sha`（提交哈希）字段，用于版本锁定。

**市场空间**源（`github` 或 `git`，在 `extraKnownMarketplaces` 中，或当添加市场空间时作为 `owner/repo@ref`）也接受 `ref`：一个分支、一个标签，或者某个分支或标签上的完整小写 SHA 值。根据插件市场的说明，SHA 密码需要 v2.1.324 或更高版本（更新日志中列出的是 v2.1.325）。对于像 `claude-plugins-official` 这样的预留市场名称，该密码会被拒绝使用。低于该版本的客户端无法克隆这种密码，因此以这种方式被插件市场固定的密码也无法在该平台上加载。

**裸源名称和 `metadata.pluginRoot`（v2.1.239）**：市场的 `metadata.pluginRoot` 规则现在生效了——目录中的简单插件源名称会对应到该根目录下的某个目录，而不需要在每个条目中以完整的相对路径来书写。

**技能与 claude.ai (v2.1.239)同步**：从 claude.ai 同步下来的插件会以 `name@synced` 的形式显示。在 `claude plugin enable <name>@synced` 和 `claude plugin disable <name>@synced` 中，以这种方式表示这些插件。同步后的插件不会覆盖同名已安装的插件——两者共存，通过 `@synced` 后缀来区分。

#### `archive` 源（v2.1.224+）

通过 HTTPS 从 zip 文件中安装插件——无需 git 克隆，也无需 npm 安装。

```json
{
  "source": "archive",
  "url": "https://cdn.example.com/lint-plugin-1.2.0.zip",
  "sha256": "3b1f0c2e9a7d4f5b8c6e1a2d3f4b5c6d7e8f9a0b1c2d3e4f5a6b7c8d9e0f1a2b"
}
```

| 字段 | 必需 | 备注 |
|-------|----------|-------|
| `url` | 是 | **仅支持 HTTPS。** `http://`、回环地址、本地链接地址以及云元数据主机都会被拒绝——并且在**每个重定向节点**都会被重新检查，因此重定向无法将用户引入被屏蔽的主机 |
| `sha256` | 否 | 64 个十六进制字符。如果不匹配，安装就会失败，并出现 `Plugin archive integrity check failed` 错误 |

归档大小上限为**256 MiB**。将 `sha256` 引脚用于所有非自研内容——没有这个设置的话，控制该 URL 的人就能控制你在会话中运行的代码。

#### `command` 源（v2.1.229+）

让本地安装的工具决定插件所在的位置。如果内部包管理器已经知道如何下载和组织插件，适合采用这种方式。

```json
{
  "source": "command",
  "command": "acme-plugin-resolver --print-dir",
  "timeout": 60,
  "mode": "copy"
}
```

此处有严格要求：**命令必须向标准输出写出且只写出一行，并以状态码 0 退出。** 这一行必须是包含完整插件的目录的绝对路径。

| 字段 | 必需 | 默认值 | 备注 |
|-------|----------|---------|-------|
| `command` | 是 | — | 运行命令 |
| `timeout` | 否 | `60` （秒数） | 最高 600 |
| `mode` | 否 | `"copy"` | `"copy"` 会保存该目录的快照；`"link"` 则将其创建符号链接，因此修改内容会立即生效 |

系统会在每次会话中重新解析命令，结果无需重启即可生效。组织可以通过 `disableCommandPluginSources` 完全禁用这种来源。

保留的市场名称现在包括 `first-party-plugins` 和 `healthcare`（v2.1.205）——这些名称仅用于正式用途，自定义市场无法使用这些名称。

### 分发方式

**GitHub （推荐）**：
```bash
# Users add your marketplace — 用户添加你的插件市场
/plugin marketplace add owner/repo-name
```

**其他 Git 服务**（需要完整 URL）：
```bash
/plugin marketplace add https://gitlab.com/org/marketplace-repo.git
```

Bare `gitlab.com` 回购链接地址——包括嵌套子组——的复制方式与 `github.com` 链接地址相同（v2.1.232）。**该计划是强制性的**：自 v2.1.196 起，简单的 `gitlab.example.com/team/plugins` 被视为无效的 `owner/repo` 简写形式，因此应使用完整的 `https://gitlab.com/company/plugins.git` 形式。v2.1.232 还增加了 GitLab 令牌族的保密处理功能，并且为 `glab` CLI 提供了与 `gh` 相同的沙箱和凭据路径保护机制。

**私有仓库**：通过 git 凭据助手或环境 token 来支持。用户必须能够读取仓库中的内容。通过 HTTPS 传输时，Claude Code 会关闭 git 的提示和验证程序（包括 `GIT_ASKPASS`），因此凭据必须已经存储起来，比如通过 `gh auth login` 和 `gh auth setup-git` 来存储。

**目录提交**：将插件提交到 Anthropic 的目录中，以便通过开发者门户 [claude.ai/directory/manage](https://claude.ai/directory/manage) 进行更广泛的分发。Anthropic 的官方插件市场 `claude-plugins-official` 则不会通过目录门户接收这些提交。

### 管理插件市场

```bash
# Marketplace CLI commands — 插件市场的 CLI 命令
claude plugin marketplace add <source>       # Add marketplace (GitHub, URL, local) — 从 GitHub、URL 或本地路径添加市场
claude plugin marketplace update [name]      # Refresh catalog index — 刷新目录索引
claude plugin marketplace remove <name>      # Remove marketplace — 移除市场
claude plugin marketplace list               # List configured marketplaces — 列出已配置的市场
```

> **重要**：`marketplace update` 仅刷新插件目录（即可安装的插件列表）。它不会更新已安装的插件。若要更新特定已安装的插件，则使用 `plugin update <name>`。

### 严格模式

控制市场定义与本地 `plugin.json` 文件之间的交互关系：

| 设置项 | 行为 |
|---------|----------|
| `strict: true` （默认值） | 本地 `plugin.json` 具有权威性；市场中的入驻则对其加以补充 |
| `strict: false` | 市场中的引入就是整个插件定义 |

**`strictKnownMarketplaces` 的组织限制**：

| 值 | 效果 |
|-------|--------|
| 未设置 | 没有限制——用户可以添加任何插件市场 |
| 空数组 `[]` | 封锁期间——禁止设立市场 |
| 源对象数组 | 允许列表——只能添加符合要求的插件市场 |

```json
{
  "strictKnownMarketplaces": [
    { "source": "github", "repo": "my-org/*" },
    { "source": "github", "repo": "trusted-vendor/*" }
  ]
}
```

> **警告**：在 `strictKnownMarketplaces` 严格模式下，用户只能从被允许的市场下载插件。这对于需要控制插件分发的企业环境来说非常有用。

## 插件安装与生命周期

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

## 插件功能对比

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

## 插件 CLI 命令

所有插件操作都可以作为 CLI 命令使用：

```bash
claude plugin install <name>@<marketplace>   # Install from a marketplace — 从市场安装插件
claude plugin uninstall <name>               # Remove a plugin — 移除插件
claude plugin update <name>                  # Update installed plugin to latest version — 将已安装的插件更新到最新版本
claude plugin list                           # List installed plugins — 列出已安装的插件
claude plugin enable <name>                  # Enable a disabled plugin — 启用已禁用的插件
claude plugin disable <name>                 # Disable a plugin — 禁用插件
claude plugin validate <path>                # Validate the plugin structure at <path> — 验证指定路径的插件结构
claude plugin tag [path]                     # Create a {name}--v{version} release git tag (v2.1.118+) — 创建对应版本的 Git 发布标签
claude plugin prune                          # Remove orphaned auto-installed plugin dependencies (v2.1.121+) — 移除不再被依赖的自动安装插件
claude plugin uninstall <name> --prune       # Uninstall and cascade-clean orphaned dependencies (v2.1.121+) — 卸载插件并递归清理不再需要的依赖
claude plugin details <name>                 # Show inventory + projected per-turn token cost (v2.1.139+) — 列出组件并估算每轮的 token 开销
claude plugin configure <name>@<marketplace> # Show a plugin's options and which are unset; save values from stdin with --values-stdin (v2.1.285+) — 显示插件选项及未设置的选项，用 --values-stdin 保存从标准输入读取的值
claude plugin init <name>                    # Scaffold a new plugin (alias: claude plugin new) — 生成新插件的目录和基础文件
```

**别名**：`claude plugin new` 对应 `init`，`remove` / `rm` 对应 `uninstall`，`ls` 对应 `list`，`autoremove` 对应 `prune`。

**值得了解的选项：**

| 命令 | 选项 | 用途 |
|---------|------|---------|
| `plugin init` | `--with <components...>` | 脚手架特定组件文件夹：`skills`、`agents`、`hooks`、`mcp`、`lsp`、`output-style`、`channel` |
| `plugin init` | `-f`, `--force` | 覆盖现有的 `.claude-plugin/` 目录 |
| `plugin install` | `--config <key=value>` | 在安装时设置 `userConfig` 选项；自 v2.1.285 起，`<server>.<key>=<value>` 会采用捆绑的 `.mcpb` MCP 服务器自身的设置，因此无需访问 `/plugin` 即可启动 → 配置 |
| `plugin install` | `-y`, `--yes` | 无需确认提示即可接受命令 |
| `plugin list` | `--available` | 同时列出市场上的可用插件（需要 `--json`） |
| `plugin tag` | `--push` | 在创建标签后，将其推送到远程端 |
| `plugin tag` | `--dry-run` | 打印将被标记的内容，而不创建标签 |
| `plugin validate` | `--strict` | 将警告视为错误 |
| `plugin validate` | `--json` | 生成机器可读取的验证报告（v2.1.259+） |

`claude plugin validate` 还会检查 `.mcp.json` 条目（v2.1.281+）。如果 `outputStyles`、`themes`、`monitors` 或 `lspServers` 路径不存在或指向插件目录之外，检查就会失败（v2.1.283+）。如果插件 README 缺少从市场安装插件的命令，还会输出 `Advice` 区块，提供一行可直接粘贴的命令。即使用了 `--strict`，这类建议也不会影响检查结论或退出码（v2.1.295+）。从 v2.1.323 开始，它还会对插件的 TypeScript 钩子模块进行类型检查，并将出现的错误以警告形式显示；因此，如果 `--strict` 无法正常运行的话，就会出现问题。该工具还会列出模块的 `engine.create` 钩子所添加的、省略或替换的 `$` 名词；同时，如果模块的 `engine.create` 钩子没有按照规范格式编写，那么该模块也会无法运行，不过已安装的模块则仍然可以继续加载。这三项新增内容来自更新日志；命令行界面参考文档中尚未列出它们。自 v2.1.325 开始，插件加载功能被跳过，同时 `claude plugin validate` 报告也指出了插件文件夹中的某些不安全路径和链接（这些信息也来自更新日志）。

示例：`claude plugin tag ./my-plugin` 采用**路径**指向插件（而非版本字符串）。它生成基于 `plugin.json` 的 `{name}--v{version}` git 标签，确保 `plugin.json` 与相关的市场信息一致，这也是发布插件以供分发的首选方式。

`claude plugin prune` 在安装或卸载那些包含自身依赖项的市场插件后非常有用——它可以移除所有自动安装的插件，尤其是那些父插件已经被移除的插件。`plugin uninstall --prune` 则能够一步完成这种级联操作。

> **依赖关系执行（v2.1.143）**：如果另一个已启用的插件仍然依赖于目标插件，`claude plugin disable <name>` 会拒绝启用该目标插件（此时依赖关系图就会被破坏）。而 `claude plugin enable <name>` 则可以在一次确认提示后强制启用那些可传递的依赖项，无需为每个依赖项单独进行启用操作。使用 `claude plugin prune` 来清理那些其依赖项后来被移除的依赖关系。从 v2.1.319 开始，`claude plugin update`、`/plugin` 可以**立即更新**，而后台自动更新功能也会安装新插件版本所新增的依赖项。

### `claude plugin details <name>` (v2.1.139+)

`claude plugin details <name>` 会显示插件的完整组件清单——包括技能、钩子、MCP 服务器、LSP 服务器、后台监视器以及斜杠命令等；此外还会给出**每轮调用及每次调用所消耗的 token 数量**。在采用某个插件之前，尤其是在上下文受限的模型上使用时，可以使用该信息来合理评估插件的规模。

示例输出（简略版）：

```text
plugin: code-reviewer (1.2.0)
skills:        3      hooks: 2      mcp: 1      lsp: 0      monitors: 0
commands:      /review, /security-review
projected ctx: +1,420 tokens per turn  ·  +9,800 tokens per /review invocation
```

在 v2.1.142 中，LSP 服务器被添加到了详细信息窗格中。另请参阅 [插件市场](#插件市场) 中提到的市场浏览窗格的预计上下文成本（v2.1.143）。

### `claude plugin eval` (v2.1.269+)

`claude plugin eval` 会运行插件的评估测试，并输出可重复的结果，从而能够判断对技能或代理的修改是否真的带来了改善。结果以 JSON 格式以及 HTML 报告的形式呈现。从 v2.1.283 开始，如果安装了 git，则要求使用 git 2.31 或更高版本。

```bash
claude plugin eval            # Run the plugin's eval suite — 运行插件的评估套件
claude plugin eval --help     # Full option list — 完整选项列表
```

在 `--disallow-tools <tools…>` 和每案例 `disallowed_tools` 字段中，内置工具如代理不会参与 eval 运行（v2.1.299）。

### 使用 `--json` 获取机器可读的输出（v2.1.268+）

`--json` 在 `install`、`uninstall`、`update`、`enable` 和 `disable` 上都被接受，这使得插件管理可以在 CI 环境中实现。`claude plugin list --json` 的每一行还包含 `errorDetails` 和 `noteDetails`，因此如果插件出现故障，无需额外命令就能明白原因。从 v2.1.323 开始，`claude plugin install --json` 结果中还会包含 `unsetOptionCount`：还有多少 `userConfig` 选项尚未被设置（该信息来自更新日志；CLI 参考的 JSON 格式中目前并未列出此信息）。对于使用 `command` 源的插件，其结果还会包含 `commandPrinted`（安装成功且命令写入标准错误时为 `true`）、以及 `commandFailed`（命令因错误而退出、被信号终止或超时时为 `true`），因为该版本为 v2.1.330。从 v2.1.335 开始，对于你的组织所需的同步插件来说，`claude plugin list --json` 行还会包含 `requiredByOrganization: true` 值。

```bash
claude plugin install my-plugin@my-marketplace --json
claude plugin list --json
```

### 使用 `--accept-command` 批准确切命令（v2.1.271+）

`--accept-command <sha256>`、`install` 和 `update` 所接受的指令，与之前的 `--json` 运行所显示的指令完全相同，而非统一的 `-y` 指令。

```bash
claude plugin install my-plugin@my-marketplace --accept-command <sha256>
```

### 从尚未添加的市场安装插件（v2.1.275+）

在某个会话中，`/plugin install <plugin> --marketplace <source>` 直接在界面上显示该插件市场，并主动提出在安装前将其添加进去，因此发现并添加插件市场不再是一个独立的步骤。从终端中，`claude plugin install <plugin> --marketplace <source>` 也执行同样的操作（版本 v2.1.292+）：如果需要的话，它会在与 `claude plugin marketplace add` 相同的检查机制下添加插件市场，然后再安装插件。

```bash
/plugin install deploy-helper --marketplace your-org/plugins
claude plugin install deploy-helper --marketplace your-org/plugins   # same, from your shell (v2.1.292+) — 在 Shell 中执行同一操作
```

### 直接从 git 地址安装（v2.1.337+）

在终端会话中，`/plugin install` 还可以指定仓库地址：可以是 GitHub `owner/repo`、没有用户名的 `https://` 克隆链接，或是 `git@` 地址。Claude Code 的安装过程无需确认步骤，因此首先克隆该仓库并阅读插件的源代码。

```text
/plugin install your-org/deploy-helper
```

当仓库中有一个插件时，Claude Code 会在用户范围内安装该插件并运行 `/reload-plugins`。如果有多个插件，你会看到它们的名称；可以用 `/plugin install <plugin>@<marketplace>` 来安装其中一个插件。

从 v2.1.339 开始，直接输入 `/plugin install <plugin>@<marketplace>`，或者从命令建议列表中选择插件，也会在用户范围内自动安装，无需确认步骤。

## 安装方法

### 从插件市场安装
```bash
/plugin install plugin-name
# or from CLI: — 也可从 CLI 执行
claude plugin install plugin-name@marketplace-name
```

**它会立即生效吗？** 从**v2.1.221**版本开始，通常是的——请阅读安装说明的最后一行：

| 安装总结说 | 它的含义是什么 |
|---|---|
| `Plugin is now active.` | Claude Code 在安装过程中就激活了该插件。无需再做其他操作。 |
| `Run /reload-plugins to activate.` | 插件已安装，但尚未生效——要么激活它会使提示词缓存失效，要么激活尝试失败。 |

在 v2.1.221 之前，在当前会话中，除非执行了 `/reload-plugins` 操作或重启系统，否则无法完成安装。因此，之前的指南也将这一步骤视为无条件完成的。

对于从终端中安装的插件，[插件安装说明](https://code.claude.com/docs/en/plugins/install#install-from-your-shell) 可以启动新的会话，或者直接在已打开的会话中运行 `/reload-plugins`； changelog v2.1.339 指出，现在打开的会话会自动加载新安装的插件，而无需询问或等待 `/reload-plugins`。

### 启用/禁用（自动检测范围）
```bash
/plugin enable plugin-name
/plugin disable plugin-name
```

`/plugin` 接口用于连接未被使用的插件，这样就可以清理这些插件了（版本 v2.1.187+）。当插件的 `plugin.json` 和 `name` 与其在市场中的名称不一致时，也可以进行启用/禁用操作（版本 v2.1.195+）。

### 列出已安装的插件（v2.1.163）
确认当前会话中哪些插件处于活动状态：
```bash
/plugin list             # all installed plugins — 全部已安装插件
/plugin list --enabled   # only enabled plugins — 仅列出已启用的插件
/plugin list --disabled  # only disabled plugins — 仅列出已禁用的插件
```

### 本地插件（用于开发）
```bash
# CLI flag for local testing (repeatable for multiple plugins) — 用于本地测试，可重复指定以加载多个插件
claude --plugin-dir ./path/to/plugin
claude --plugin-dir ./plugin-a --plugin-dir ./plugin-b

# --plugin-dir also accepts a .zip archive path (v2.1.128+) — 也接受 .zip 压缩包路径
claude --plugin-dir ./my-plugin.zip

# Fetch a plugin .zip archive from a URL for the current session (v2.1.129+, repeatable) — 从 URL 获取插件压缩包，仅本次会话使用，可重复指定
claude --plugin-url https://example.com/releases/my-plugin-0.3.0.zip
```

> **加载更改（v2.1.325）**：位于 `--plugin-dir` 插件中的 `.claude/skills` 文件夹不再从其上方启动的会话中加载；应该直接在插件文件夹中启动 Claude Code（更新日志中提到了这一点，但文档中尚未明确说明）。现在，Plugin MCP 包（`.mcpb`、`.dxt`）会在插件根目录下的 `mcpb/` 中解包，而不是在插件文件夹中的 `.mcpb-cache` 中。这样，只读的插件文件夹就能正常加载，通过 URL 下载的包也可以再次下载。插件加载文档将 `mcpb/` 文件夹的版本定为 v2.1.324；更新日志则列出了 v2.1.325 中的变更内容。

### 来自 Git 仓库
```bash
/plugin marketplace add username/repo                    # Add the GitHub repo as a marketplace — 将 GitHub 仓库添加为插件市场
/plugin install plugin-name@marketplace-name             # Then install a plugin from it — 然后从中安装插件
/plugin install plugin-name --marketplace username/repo  # Or both in one step (v2.1.275+) — 也可一步完成两项操作
```

## 自动更新

Claude Code 可以在启动时自动更新市场以及其安装的插件。

| 市场类型 | 自动更新默认设置 | 如何切换 |
|------------------|---------------------|---------------|
| 官方（`claude-plugins-official`） | ✅ 已启用 | `/plugin` → 市场 → 选择 |
| 第三方/本地 | ❌ 已禁用 | 相同的界面路径 |

当自动更新运行时，Claude Code：
1. 更新市场目录
2. 更新了插件到最新版本
3. 报告每个插件的结果：如果 Claude Code 作为更新的一部分激活了该插件，则显示为 `Plugin is now active.`；如果没有激活，则显示为 `Run /reload-plugins to activate.`

### 环境变量

| 变量 | 效果 |
|----------|--------|
| `DISABLE_AUTOUPDATER=1` | 禁用所有自动更新（Claude Code + 插件） |
| `DISABLE_AUTOUPDATER=1` + `FORCE_AUTOUPDATE_PLUGINS=1` | 保持插件更新，禁用 Claude Code 更新 |
| `CLAUDE_CODE_PLUGIN_PREFER_HTTPS=1` | (v2.1.141+) 强制将 `claude plugin install` 与 GitHub 插件源通过 HTTPS 进行克隆，即使有 SSH 远程连接也如此。可在没有 SSH 密钥的 CI 运行器或容器中使用。 |

```bash
# Disable all auto-updates — 关闭全部自动更新
export DISABLE_AUTOUPDATER=1

# Keep plugin auto-updates only — 仅保留插件自动更新
export DISABLE_AUTOUPDATER=1
export FORCE_AUTOUPDATE_PLUGINS=1

# CI runner without SSH keys — force HTTPS for plugin installs — CI 运行器没有 SSH 密钥时强制通过 HTTPS 安装插件
export CLAUDE_CODE_PLUGIN_PREFER_HTTPS=1
claude plugin install code-review@claude-plugins-official
```

> **远程会话插件加载（v2.1.179）**：在 v2.1.179 中，远程会话中的插件加载性能得到了提升，因此当你连接到远程会话时，插件能够更快地加载出来。

## 何时创建插件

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

## 测试插件

在发布之前，使用 `--plugin-dir` CLI 标志在本地测试你的插件（适用于多个插件，可重复操作）：

```bash
claude --plugin-dir ./my-plugin
claude --plugin-dir ./my-plugin --plugin-dir ./another-plugin

# --plugin-dir accepts .zip archives in addition to directories (v2.1.128+) — 除目录外，也可指定 .zip 压缩包
claude --plugin-dir ./my-plugin.zip

# --plugin-url fetches a plugin .zip from a URL for this session (v2.1.129+, repeatable) — 为当前会话从 URL 获取插件压缩包，可重复指定
claude --plugin-url https://example.com/releases/my-plugin-0.3.0.zip
```

这样就能启动 Claude Code，同时加载你的插件，从而让你能够：
- 确认所有斜杠命令都可用
- 测试子代理和代理功能正常
- 确认 MCP 服务器连接正常
- 验证钩子执行
- 检查 LSP 服务器配置
- 检查是否有任何配置错误

## 热重载

插件在开发过程中支持热重载功能。当你修改插件文件时，Claude Code 会自动检测到变化。你也可以强制进行重载：

```bash
/reload-plugins
```

无需重启会话，即可重新读取所有插件清单、命令、代理、技能、钩子以及 MCP/LSP 配置。

## 插件的托管设置

管理员可以通过管理设置来控制整个组织中的插件行为：

| 设置项 | 描述 |
|---------|-------------|
| `enabledPlugins` | 默认启用的插件清单 |
| `enabledPlugins`（设定为 `false`） | 阻止插件：`"enabledPlugins": { "<plugin>@<marketplace>": false }` 在管理设置中会在所有环境中阻止其安装，并使其无法出现在市场中 |
| `extraKnownMarketplaces` | 添加除默认来源之外的其他市场来源。在“管理模式”中（v2.1.321+ 版本），无法从其他来源添加已命名的条目；来自其他地方的记录会被隐藏起来；而清单中列出的插件则会被重新安装；当从非已命名的来源获取数据后，保存的数据会被保留用于 `cleanupPeriodDays` 阶段，而选项和机密信息则会被保留到 `claude plugin restore-set-aside` 阶段。v2.1.331 宣布，在 2026 年 11 月 30 日或之后发布的版本中，管理中的 `extraKnownMarketplaces` 模式下的市场将自动更新；可以通过设置 `"autoUpdate": false` 来禁用此功能（更新日志）。 |
| `strictKnownMarketplaces` | 限制允许用户添加的插件市场种类（仅由管理员管理；从 v2.1.117 起在每个插件生命周期事件中强制执行） |
| `blockedMarketplaces` | 插件市场拒绝列表；自 v2.1.117 起在每个插件生命周期事件中实施；自 v2.1.119 起支持 `hostPattern` / `pathPattern` 正则表达式字段 |
| `allowedChannelPlugins` | 可能向会话中推送消息的 [渠道](https://code.claude.com/docs/en/channels) 插件的允许列表（条目名为 `marketplace` 和 `plugin`） |
| `disableCommandPluginSources` | 全局禁用 `command` 插件源类型（v2.1.229+） |

> **更友好的别名（v2.1.232）**：`additionalMarketplaces` 被接受为一个别名
> `extraKnownMarketplaces`，以及 `allowedMarketplaces` 对应 `strictKnownMarketplaces`。
> 官方设置参考列表中同时包含这两个项目
> [插件市场密钥别名](https://code.claude.com/docs/en/settings-reference#marketplace-key-aliases).
> 早期版本不考虑别名，因此使用标准键是安全的。

> **所有者任意值（v2.1.223+）**：一个 `"owner/*"` 条目可以允许或阻止每个市场库由同一个 GitHub 所有者管理。**仅在 `strictKnownMarketplaces` 和 `blockedMarketplaces` 中有效。**在其他情况下，无论是 `github` 来源还是 `extraKnownMarketplaces`、`/plugin marketplace add`，`repo` 值都必须指向一个特定的仓库。

> **组织插件和 `pluginDigests`**：如果托管设置声明并启用了远程市场中的插件，且将其列在 `prependPlugins` 或 `appendPlugins` 中，这些插件现在会被视为组织插件。mods 管理文档将这项变化标为 v2.1.324，更新日志则列在 v2.1.325 下。从 v2.1.325 起，`pluginDigests` 已弃用并会被忽略。这一点来自更新日志，文档尚未列出。

这些设置可以通过管理配置文件在组织层面应用，并且优先于用户层面的设置。

## 插件安全

插件子代理 **忽略** 以下文件头元数据键（代理仍然可以加载；这些键没有效果）：

- `hooks` -- 子代理无法注册事件处理程序
- `mcpServers` -- 子代理无法配置 MCP 服务器
- `permissionMode` -- 子代理无法覆盖权限模型
- `initialPrompt`——插件代理无法自动提交第一个提示词

代理文件本身无法添加钩子或 MCP 服务器，请在插件层级一并提供。文件头中的 `name` 如果超过 256 个字符，同样会被忽略，代理将以文件名命名。

## 发布插件

**发布步骤：**

1. 创建包含所有组件的插件结构
2. 编写 `.claude-plugin/plugin.json` 清单
3. 根据文档创建 `README.md`
4. 在 `claude --plugin-dir ./my-plugin` 上局部测试
5. 在 `claude plugin tag ./my-plugin` 上标记发布版本（v2.1.118+）——使用插件**路径**，生成由 `plugin.json` 派生出的 `{name}--v{version}` git 标签
6. 提交到插件市场
7. 获得审核并通过
8. 在插件市场上发布
9. 用户可以通过一条命令来安装

**提交示例：**

````markdown
# PR Review Plugin — PR 审查插件

## Description — 描述
Complete PR review workflow with security, testing, and documentation checks. — 完整的 PR 审查流程，包括安全、测试和文档检查。

## What's Included — 包含的内容
- 3 slash commands for different review types — 用于不同类型审查的 3 条斜杠命令
- 3 specialized subagents — 3 个专业子代理
- GitHub MCP integration — 集成 GitHub MCP
- A pre-review hook that checks the git repository — 检查 Git 仓库的审查前钩子

## Installation — 安装
```bash
claude --plugin-dir ./07-plugins/pr-review
```

## Features — 功能
✅ Security analysis — 安全分析
✅ Test coverage checking — 测试覆盖率检查
✅ Documentation verification — 文档验证
✅ Code quality assessment — 代码质量评估
✅ Performance impact analysis — 性能影响分析

## Usage — 用法
```text
/pr-review:review-pr
/pr-review:check-security
/pr-review:check-tests
```

## Requirements — 使用要求
- Claude Code 2.1+
- Node.js and Docker — 需要 Node.js 和 Docker
- A GitHub personal access token in `GITHUB_TOKEN` — 将 GitHub 个人访问令牌保存到 GITHUB_TOKEN 中
````

## 插件与手动配置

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

## 最佳实践

### 推荐做法 ✅
- 使用清晰、具有描述性的插件名称
- 包含完整的 README 文件
- 正确地更新插件版本（semver）
- 一起测试所有组件
- 文件要求明确
- 提供使用示例
- 包含错误处理
- 适当标记以便被发现
- 保持向后兼容性
- 保持插件的一致性与连贯性
- 包含综合测试
- 记录所有依赖关系

### 应避免的做法 ❌
- 不要将不相关的功能捆绑在一起
- 不要将凭据硬编码到代码里
- 不要跳过测试
- 不要忘记提供相关文件
- 不要创建多余的插件
- 不要忽视版本管理
- 不要过度复杂化组件依赖关系
- 别忘了优雅地处理错误

## 安装说明

### 从插件市场安装

1. **浏览可用的插件**（“发现”标签页会列出来自各市场的插件；`/plugin list` 则仅显示已安装的插件）：
   ```bash
   /plugin
   ```

2. **查看插件详情：** 在**Discover**标签页中选择该插件，即可查看其详细信息。（`claude plugin details plugin-name` 只有在插件已加载、安装或通过 `--plugin-dir` 传递时才能使用。）

3. **安装插件：**
   ```bash
   /plugin install plugin-name
   ```

### 从本地路径安装

```bash
# /plugin install needs name@marketplace; a path target reports "marketplace not found" — 安装时须使用插件名加市场名，直接提供路径会提示找不到市场
claude --plugin-dir ./path/to/plugin-directory
```

### 从 GitHub 安装

```bash
/plugin marketplace add username/repo                    # Add the GitHub repo as a marketplace — 将 GitHub 仓库添加为插件市场
/plugin install plugin-name@marketplace-name             # Then install a plugin from it — 然后从中安装插件
/plugin install plugin-name --marketplace username/repo  # Or both in one step (v2.1.275+) — 也可一步完成两项操作
```

### 列出已安装的插件

```bash
/plugin list             # all installed plugins — 全部已安装插件
/plugin list --enabled   # only enabled plugins — 仅列出已启用的插件
/plugin list --disabled  # only disabled plugins — 仅列出已禁用的插件
```

### 更新插件

使用命令行界面方式——这是 [`plugin update`](https://code.claude.com/docs/en/plugins-reference) 中记录的方式，当有更新时，Claude Code 也会指向这种方式：

```bash
claude plugin update plugin-name
```

### 禁用/启用插件

```bash
# Temporarily disable — 暂时禁用
/plugin disable plugin-name

# Re-enable — 重新启用
/plugin enable plugin-name
```

### 卸载插件

```bash
/plugin uninstall plugin-name
```

## 相关概念

以下 Claude Code 功能与插件一起使用：

- **[斜杠命令](../01-slash-commands/)** - 由插件封装的单独指令
- **[记忆](../02-memory/)** - 插件的持久上下文
- **[技能](../03-skills/)** - 可以封装到插件中的领域专业知识
- **[子代理](../04-subagents/)** - 作为插件组件包含专业代理
- **[MCP 服务器](../05-mcp/)** - 集成在插件中的模型上下文协议组件
- **[钩子](../06-hooks/)** - 触发插件工作流程的事件处理程序

## 完整示例流程

### PR 审核插件完整工作流程

```
1. User: /pr-review:review-pr — 用户执行 PR 审查命令

2. Plugin executes: — 插件依次执行以下步骤
   ├── pre-review.js hook (UserPromptExpansion) validates git repo — 钩子验证 Git 仓库
   ├── GitHub MCP fetches PR data — 通过 GitHub MCP 获取 PR 数据
   ├── security-reviewer subagent analyzes security — 子代理分析安全问题
   ├── test-checker subagent verifies coverage — 子代理核对测试覆盖率
   └── performance-analyzer subagent checks performance — 子代理检查性能

3. Results synthesized and presented: — 汇总并展示结果
   ✅ Security: No critical issues — 安全方面未发现严重问题
   ⚠️  Testing: Coverage 65% (recommend 80%+) — 测试覆盖率为 65%，建议达到 80% 以上
   ✅ Performance: No significant impact — 性能未受到明显影响
   📝 12 recommendations provided — 共给出 12 条建议
```

## 故障排查

### 插件安装失败
- 检查 Claude Code 版本兼容性：`claude --version`
- 使用 JSON 验证器验证 `plugin.json` 语法
- 检查互联网连接（用于远程插件）
- 查看权限：`ls -la plugin/`

### 组件无法加载
- 确认 `plugin.json` 中的路径与实际的目录结构一致
- 检查文件权限：`chmod +x scripts/`
- 检查组件文件语法
- 检查组件库存：`claude plugin details plugin-name`

### MCP 连接失败
- 确认环境变量设置正确
- 检查 MCP 服务器的安装情况与运行状态
- 通过 `/mcp` 检查 MCP 服务器状态
- 检查插件中的 `.mcp.json` 的 MCP 配置

### 安装后无法使用命令
- 确保插件已成功安装：`/plugin list`
- 检查插件是否启用：`/plugin list --enabled`
- 检查一下它是否处于活动状态——请参考 [安装方法](#安装方法) 中的安装说明：`Plugin is now active.` 无需任何操作，`Run /reload-plugins to activate.` 则意味着需要执行该命令（无需重启）
- 检查是否存在与现有命令的名称冲突问题

### 插件显示版本 `unknown`

如果 `claude plugin list` 表示来自 git 源的插件中的 `Version: unknown`，那么需要将 Claude Code 更新到 v2.1.302+ 版本（`claude update`），然后运行 `claude plugin marketplace update <marketplace>` 和 `claude plugin update <plugin>@<marketplace>`。`plugin update` 每次运行都会重写一个范围，因此对于仍然显示 `unknown` 的任意块，需要使用 `--scope project`（或该块的另一个 `Scope:` 值）来重新运行它。

### 钩子执行问题
- 确认钩子文件的权限是否正确
- 检查钩子语法和事件名称
- 审查钩子日志以获取错误详情
- 如果可能，手动测试钩子

## 更多资源

- [官方插件文档](https://code.claude.com/docs/en/plugins)
- [发现插件](https://code.claude.com/docs/en/discover-plugins)
- [插件市场](https://code.claude.com/docs/en/plugin-marketplaces)
- [插件参考](https://code.claude.com/docs/en/plugins-reference)
- [MCP 服务器参考手册](https://modelcontextprotocol.io/)
- [子代理配置指南](../04-subagents/README.md)
- [钩子系统参考](../06-hooks/README.md)

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.341
**参考来源**：
- https://code.claude.com/docs/en/plugins
- https://code.claude.com/docs/en/plugins-reference
- https://code.claude.com/docs/en/changelog#2-1-172
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/plugin-marketplaces
- https://code.claude.com/docs/en/discover-plugins.md
- https://github.com/anthropics/claude-code/releases/tag/v2.1.117
- https://github.com/anthropics/claude-code/releases/tag/v2.1.118
- https://github.com/anthropics/claude-code/releases/tag/v2.1.131
- https://github.com/anthropics/claude-code/releases/tag/v2.1.138
- https://github.com/anthropics/claude-code/releases/tag/v2.1.139
- https://github.com/anthropics/claude-code/releases/tag/v2.1.141
- https://github.com/anthropics/claude-code/releases/tag/v2.1.142
- https://github.com/anthropics/claude-code/releases/tag/v2.1.143
- https://code.claude.com/docs/en/cli-reference
- https://code.claude.com/docs/en/model-config
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/plugins/cli-reference
- https://code.claude.com/docs/en/plugin-evals
- https://github.com/anthropics/claude-code/releases/tag/v2.1.281
- https://github.com/anthropics/claude-code/releases/tag/v2.1.283
- https://code.claude.com/docs/en/plugins/install
- https://github.com/anthropics/claude-code/releases/tag/v2.1.285
- https://code.claude.com/docs/en/plugins/mods/overview
- https://code.claude.com/docs/en/plugins/mods/create
- https://code.claude.com/docs/en/plugins/mods/reference
- https://github.com/anthropics/claude-code/releases/tag/v2.1.287
- https://github.com/anthropics/claude-code/releases/tag/v2.1.292
- https://code.claude.com/docs/en/plugins-reference#monitors
- https://code.claude.com/docs/en/changelog#2-1-299
- https://code.claude.com/docs/en/changelog#2-1-300
- https://code.claude.com/docs/en/plugins/manifest-reference
- https://code.claude.com/docs/en/plugins/marketplace-reference
- https://code.claude.com/docs/en/settings-reference
- https://code.claude.com/docs/en/plugins/components
- https://code.claude.com/docs/en/plugins/publish
- https://code.claude.com/docs/en/plugins/overview
- https://code.claude.com/docs/en/changelog#2-1-301
- https://code.claude.com/docs/en/changelog#2-1-302
- https://code.claude.com/docs/en/plugins/components#executables
- https://code.claude.com/docs/en/plugins/security
- https://code.claude.com/docs/en/changelog#2-1-310
- https://code.claude.com/docs/en/plugins/components#monitors
- https://code.claude.com/docs/en/plugins/manifest-reference#monitors
- https://code.claude.com/docs/en/settings-reference#what-runs-under-allowmanagedhooksonly
- https://code.claude.com/docs/en/plugins/loading#skills-directory-plugins-blocked-by-managed-settings
- https://code.claude.com/docs/en/plugins/org#keep-skills-directory-plugins-loading
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/plugins/mods/events#change-or-refuse-a-settings-read
- https://code.claude.com/docs/en/plugins/mods/events#check-whether-a-tool-call-is-read-only
- https://code.claude.com/docs/en/plugins/mods/gallery#draw-an-image-inside-tmux
- https://code.claude.com/docs/en/plugins/mods/admin#know-what-happens-by-default
- https://code.claude.com/docs/en/plugins/create-marketplace#keep-unused-submodules-out-of-the-clone
- https://code.claude.com/docs/en/plugins/marketplace-reference#git-submodules-in-the-marketplace-repository
- https://code.claude.com/docs/en/plugins/troubleshooting#a-plugin-installed-from-a-git-repository-shows-version-unknown
- https://code.claude.com/docs/en/plugins/host-marketplace
- https://code.claude.com/docs/en/plugins/components#frontmatter-fields-in-plugin-agents
- https://code.claude.com/docs/en/plugins/anthropic-marketplaces#deprecated-claude-code-plugins-marketplace
- https://code.claude.com/docs/en/github-actions#run-a-skill
- https://code.claude.com/docs/en/plugins/cli-reference#advice-on-the-readme
- https://code.claude.com/docs/en/plugins/create-marketplace#host-your-marketplace
- https://code.claude.com/docs/en/plugins/mods/create#ask-claude-for-a-mod
- https://code.claude.com/docs/en/plugins/mods/create#sessions-where-a-mod-claude-writes-cant-load
- https://code.claude.com/docs/en/changelog#2-1-321
- https://code.claude.com/docs/en/changelog#2-1-318
- https://code.claude.com/docs/en/changelog#2-1-319
- https://code.claude.com/docs/en/plugins/org#require-a-marketplace-and-its-plugins
- https://code.claude.com/docs/en/changelog#2-1-323
- https://code.claude.com/docs/en/plugins/troubleshooting#language-server-doesnt-start
- https://code.claude.com/docs/en/plugins/marketplace-reference#marketplace-sources
- https://code.claude.com/docs/en/plugins/loading#find-plugins-on-disk
- https://code.claude.com/docs/en/changelog#2-1-325
- https://code.claude.com/docs/en/plugins/mods/admin#install-your-organizations-mods
- https://code.claude.com/docs/en/plugins/cli-reference#plugin-json-result
- https://code.claude.com/docs/en/plugins/install#install-from-a-git-address
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
