<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# MCP（Model Context Protocol，模型上下文协议）

本目录详细介绍如何在 Claude Code 中配置和使用 MCP 服务器，并提供配套示例。

## 概述

MCP（Model Context Protocol，模型上下文协议）为 Claude 访问外部工具、API 和实时数据源提供了标准方式。记忆用来保留上下文，MCP 则可以实时读取不断变化的数据。

主要特点：
- 实时访问外部服务
- 实时同步数据
- 可扩展的架构
- 安全的身份验证
- 通过工具交互

## MCP 架构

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

    style A fill:#e1f5fe,stroke:#333,color:#333
    style B fill:#f3e5f5,stroke:#333,color:#333
    style C fill:#e8f5e9,stroke:#333,color:#333
```

## MCP 生态系统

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

    style A fill:#e1f5fe,stroke:#333,color:#333
    style B fill:#f3e5f5,stroke:#333,color:#333
    style C fill:#f3e5f5,stroke:#333,color:#333
    style D fill:#f3e5f5,stroke:#333,color:#333
    style E fill:#f3e5f5,stroke:#333,color:#333
    style F fill:#f3e5f5,stroke:#333,color:#333
    style G fill:#e8f5e9,stroke:#333,color:#333
    style H fill:#e8f5e9,stroke:#333,color:#333
    style I fill:#e8f5e9,stroke:#333,color:#333
    style J fill:#e8f5e9,stroke:#333,color:#333
    style K fill:#e8f5e9,stroke:#333,color:#333
```

## MCP 安装方式

Claude Code 支持通过多种传输协议连接 MCP 服务器：

### HTTP 传输（推荐）

```bash
# Basic HTTP connection — 基本 HTTP 连接
claude mcp add --transport http notion https://mcp.notion.com/mcp

# HTTP with authentication header — 带身份验证请求头的 HTTP 连接
claude mcp add --transport http secure-api https://api.example.com/mcp \
  --header "Authorization: Bearer your-token"
```

### stdio 传输（本地）

对于本地运行的 MCP 服务器：

```bash
# Local Node.js server — 本地 Node.js 服务器
claude mcp add --transport stdio myserver -- npx @myorg/mcp-server

# With environment variables — 使用环境变量
claude mcp add --transport stdio myserver --env KEY=value -- npx server
```

#### `CLAUDE_PROJECT_DIR` 用于 stdio 服务器（v2.1.139+）

每个 MCP 标准输出服务器在初始化时都会设置好 `CLAUDE_PROJECT_DIR=<absolute path to repo root>` 值——这与钩子的设置方式相同。插件和项目 `.mcp.json` 文件可以在 `command`、`args` 和 `env` 值中引用 `${CLAUDE_PROJECT_DIR}`，替换操作则发生在 `execve()` 之前：

```json
{
  "mcpServers": {
    "repo-tools": {
      "type": "stdio",
      "command": "node",
      "args": ["${CLAUDE_PROJECT_DIR:-.}/.claude/mcp/repo-tools.js"],
      "env": {
        "REPO_ROOT": "${CLAUDE_PROJECT_DIR:-.}"
      }
    }
  }
}
```

> **注意**：在项目、本地和用户配置中，默认将 `${CLAUDE_PROJECT_DIR:-.}` 写入：该变量是在服务器环境中设置的，而非 Claude Code 自身中设置的。只有插件 MCP 配置会直接替换 `${CLAUDE_PROJECT_DIR}`。

当你的标准输入服务器需要读取相对于项目根目录的文件时，就使用这个方式，而无需考虑 Claude Code 是在哪里启动的。

stdio MCP 服务器还会接收 `CLAUDE_CODE_SESSION_ID` 值（与传递给钩子和 Bash 的值一致），包括在 `--resume` 情况下恢复会话时（v2.1.163+）。

### SSE 传输（已弃用）

服务器发送事件传输方式已被弃用，转而使用 `http`，但仍被支持：

```bash
claude mcp add --transport sse legacy-server https://example.com/sse
```

### WebSocket 传输（`ws`）

WebSocket 服务器能够维持持续的双向连接，这非常适合那些向 Claude 实时推送事件的远程 MCP 服务器。如果你的服务器只响应请求，则应使用 HTTP 协议，因为 HTTP 支持 OAuth 和 `claude mcp add --transport` 标志，而 WebSocket 则不支持这些特性。

因为 `--transport` 不接受 `ws`， nên 将其配置在 `.mcp.json` 或通过 `claude mcp add-json` 来实现：

```json
{
  "type": "ws",
  "url": "wss://mcp.example.com/socket",
  "headers": {
    "Authorization": "Bearer YOUR_TOKEN"
  }
}
```

`type: "ws"` 条目支持与 `http` 相同的字段，包括 `url`、`headers`、`headersHelper`、`timeout` 和 `alwaysLoad`。身份验证**仅通过请求头进行**，WebSocket 服务器不支持 OAuth 流程。

> **注意**：从 v2.1.285 开始，`claude mcp list` 列表了 WebSocket（`ws`）服务器及其 URL 和状态信息（早期版本则未包含这些信息）。你也可以通过 `claude mcp get <name>` 或 `/mcp` 面板来查看这些服务器。

与 HTTP 和 SSE 一样，WebSocket 连接也使用 5 分钟的空闲时间窗口；stdio 和 WebSocket 则没有针对每个请求的计时器。没有 `type` 的 `url` 条目属于错误，因此 `"http"`、`"sse"` 和 `"ws"` 不应被视为有效值。

### 会话工作目录（roots/list）

MCP 服务器能够识别会话的工作目录：启动目录以及所有 `--add-dir`/`additionalDirectories` 条目都会通过 MCP `roots/list` 请求返回；当设置发生变化时，还会发送 `notifications/roots/list_changed` 通知（v2.1.203）。现在，空闲超时时间也适用于 stdio 服务器（30 分钟），且每个服务器都有独立的 `timeout` 参数作为空闲阈值（v2.1.203）。

### Windows 特定说明

在原生 Windows 系统上（而非 WSL 中），使用 `cmd /c` 来执行 npx 命令：

```bash
claude mcp add --transport stdio my-server -- cmd /c npx -y @some/package
```

### OAuth 2.0 认证

Claude Code 支持需要此功能的 MCP 服务器使用 OAuth 2.0 协议。当连接到支持 OAuth 的服务器时，Claude Code 会处理整个认证流程：

```bash
# Connect to an OAuth-enabled MCP server (interactive flow) — 通过交互流程连接启用了 OAuth 的 MCP 服务器
claude mcp add --transport http my-service https://my-service.example.com/mcp

# Pre-configure OAuth credentials for non-interactive setup — 为非交互式配置预先设置 OAuth 凭据
claude mcp add --transport http my-service https://my-service.example.com/mcp \
  --client-id "your-client-id" \
  --client-secret "your-client-secret" \
  --callback-port 8080
```

| 功能 | 描述 |
|---------|-------------|
| **交互式 OAuth** | 使用 `/mcp` 来触发基于浏览器的 OAuth 流程 |
| **预配置的 OAuth 客户端** | 针对 Notion、Stripe 等常见服务的内置 OAuth 客户端（v2.1.30+） |
| **预配置的凭据** | `--client-id`、`--client-secret`、`--callback-port` 用于自动配置的标志。如果没有设置 `--callback-port`，Claude Code 会随机选择一个可用的端口用于 OAuth 回调；当服务器需要预先注册的 `http://localhost:PORT/callback` 重定向 URI 时，则进行设置。v2.1.341 改变了 MCP 登录机制中本地端口的选取方式，因此如果你的提供方只接受一个端口，也需要进行设置（更新日志） |
| **token 存储** | token 被安全地存储在你的系统钥匙链中 |
| **逐步认证** | 支持特权操作的上层认证 |
| **发现缓存** | OAuth 发现元数据被缓存，以便更快地重新连接 |
| **元数据覆盖** | 将 `oauth.authServerMetadataUrl` 代入 `.mcp.json` 以覆盖默认的 OAuth 元数据发现机制 |

#### 覆盖 OAuth 元数据发现

如果你的 MCP 服务器在标准的 OAuth 元数据端点（`/.well-known/oauth-authorization-server`）上出现错误，但存在可使用的 OIDC 端点，那么可以告诉 Claude Code 从特定 URL 获取 OAuth 元数据。在服务器配置中的 `oauth` 对象中设置 `authServerMetadataUrl`：

```json
{
  "mcpServers": {
    "my-server": {
      "type": "http",
      "url": "https://mcp.example.com/mcp",
      "oauth": {
        "authServerMetadataUrl": "https://auth.example.com/.well-known/openid-configuration"
      }
    }
  }
}
```

URL 必须使用 `https://` 格式。此选项需要 Claude Code v2.1.64 或更高版本。

#### 身份验证启动通知和动态请求头刷新（v2.1.193）

- **创业许可通知（v2.1.193+）**：启动时，Claude Code 会显示一条提示，列出所有仍需要认证的 MCP 服务器，这样，需要登录的服务器就不会处于无响应状态。
- **`headersHelper` 自动刷新（v2.1.193+）**：如果你通过 `headersHelper` 提供自定义认证，当服务器返回 HTTP 401 或 403 状态码时，该辅助工具会自动被重新调用。凭据会即时刷新，无需手动重新连接。详见 [使用动态标题以实现自定义认证](https://code.claude.com/docs/en/mcp)。
- **通过认证代理实现的 OAuth（v2.1.299+）**：传递代理自身的头部信息，包含 `--header`、`headers` 或 `headersHelper`；将 `Authorization` 排除在这些头部信息之外，并用 `claude mcp login <name>` 进行签名。配置好的 `Authorization` 头部信息被用作凭据，不会使用 OAuth 作为替代方案。

> **警告**（v2.1.238）：项目 `.mcp.json` 中的 `headersHelper` 元素，以及项目或 `--add-dir` 代理文件中的内联 MCP 服务器，现在需要该文件夹的信任对话框已被接受——包括 `claude -p` 情况也是如此。这些辅助工具也是**无需继承的凭据环境变量**即可运行；而由用户管理或 claude.ai 范围下的辅助工具则是从 Claude 配置目录中运行的。如果项目配置依赖于继承的凭据或运行不可信的辅助工具，那么该配置就会失效，直到你接受信任对话并以其他方式提供凭据为止。

### Claude.ai MCP 连接器

你 Claude.ai 账户中配置的 MCP 服务器会自动在 Claude Code 中可用。这意味着通过 Claude.ai 网页界面建立的任何 MCP 连接都无需额外配置即可使用。

Claude.ai MCP 连接器也支持 `--print` 模式（v2.1.83+），从而可以实现非交互式及脚本化使用。

若要将远程 MCP 服务器添加到 claude.ai 账户中，作为终端的连接设备，需运行 `claude mcp add --web` 程序，并选择一个名称以及服务器的 `https://` 地址。该服务需要付费计划中的 claude.ai 登录功能以及数据获取功能，因此无法由第三方提供商提供。连接器存在于你的 claude.ai 账户中，因此 Claude Code 的配置不会发生变化。通常，Claude Code 会在你的浏览器中打开 claude.ai 来完成操作，通过 SSH 访问它打印出的链接即可。若想将服务器添加到 Claude Code 的配置中，则使用 `claude mcp add --transport http`。

```bash
claude mcp add --web notion https://mcp.notion.com/mcp
```

> **创业笔记（v2.1.117+）：** 当本地和 claude.ai MCP 服务器都处于配置状态（之前为串行模式）时，默认采用并发连接模式，这样在使用多个服务器时就能减少启动延迟。

要在 Claude Code 中禁用 Claude.ai MCP 服务器，请将 `ENABLE_CLAUDEAI_MCP_SERVERS` 环境变量设置为 `false`：

```bash
ENABLE_CLAUDEAI_MCP_SERVERS=false claude
```

> **注意：** 此功能仅适用于使用 Claude.ai 账户登录的用户。

## MCP 设置过程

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

### `/mcp` 命令

在会话中输入 `/mcp`，以列出连接的服务器、触发 OAuth 流程并检查连接状态。

- 自**v2.1.121**版本起，MCP 会在临时错误情况下最多重试 3 次初始连接。
- 自**v2.1.128**版本起，`/mcp` 会显示每个连接服务器的**工具数量**，并用颜色标记那些报告**0 个工具**的服务器，这样就能让配置错误的服务器一目了然。
- `/mcp reconnect`、`/mcp enable` 和 `/mcp disable` 用于指定服务器名称；而 `all` 则可以在不打开面板的情况下改变连接状态。自**v2.1.335**起，没有服务器名称的 `/mcp enable` 或 `/mcp disable` 可以打开终端中的 MCP 界面；在其中输入 `all` 即可更改所有服务器的状态（更新记录中未提及无名称形式的操作方式）。

## MCP 工具搜索

工具搜索默认开启。MCP 工具延迟加载、按需查找，其定义不会占满模型的上下文。从 v2.1.304 起，使用自定义 `ANTHROPIC_BASE_URL` 网关时也会保持开启。网关必须转发工具的 `defer_loading` 字段和 `tool_reference` 块。从 v2.1.305 起，如果网关返回 400 或 422 拒绝请求，Claude Code 会关闭工具搜索后重试该请求。将 `ENABLE_TOOL_SEARCH=false` 设置为一次性加载所有工具，并跳过被拒绝的请求。在 v2.1.304 之前，除非 `ENABLE_TOOL_SEARCH` 等于 `true`、`auto` 或 `auto:N`，否则工具搜索操作会在网关之后进行。

| 设置项 | 值 | 描述 |
|---------|-------|-------------|
| `ENABLE_TOOL_SEARCH` | （未设置——默认） | 所有 MCP 工具都被推迟，按需加载 |
| `ENABLE_TOOL_SEARCH` | `auto` | 阈值模式：工具会预先加载，直到它们的定义达到上下文窗口的 10%，之后所有工具都会被推迟使用 |
| `ENABLE_TOOL_SEARCH` | `auto:<N>` | 自定义百分比（0-100）的阈值模式——例如，5% 时对应 `auto:5` |
| `ENABLE_TOOL_SEARCH` | `true` | 所有 MCP 工具被推迟了 |
| `ENABLE_TOOL_SEARCH` | `false` | 残疾；所有工具描述都完整提交了 |

> **注意：** 工具搜索需要支持 `tool_reference` 块的模型：Claude Opus 4、Claude Sonnet 4、Claude Haiku 4.5，以及后续版本（Opus 4.5、Sonnet 4.5、Haiku 4.5 及更高版本可在 Google Cloud 的代理平台上使用）。

### 为单台服务器跳过工具搜索（v2.1.121+）

如果每一轮都需要使用某台 MCP 服务器的工具，可在这台服务器的配置中设置 `"alwaysLoad": true`，跳过工具搜索的延迟加载机制，让这些工具始终可用：

```json
{
  "mcpServers": {
    "always-on-tool": {
      "command": "node",
      "args": ["./tools/always.js"],
      "alwaysLoad": true
    }
  }
}
```

请谨慎使用。每个始终加载的工具都要占用上下文，原本这些空间可以让工具搜索找到更相关的工具。

如果希望服务器上的所有工具均通过工具搜索按需加载，请在该服务器的条目中设置 `"alwaysLoad": false`（v2.1.287+）。这也包括服务器作者标为预加载的工具。如果省略 `alwaysLoad`，这些被标记的工具仍会预先加载。服务器作者可在单个工具的 `_meta` 对象中设置 `"anthropic/alwaysLoad"` 来标记该工具。你也可以通过服务器级别的 `alwaysLoad` 配置覆盖该标记。

服务器作者：在 `tools/list` 字段中使用 `idempotentHint` 或 `readOnlyHint` 注释来标记那些可以安全被调用两次的工具。从 v2.1.307 开始，Claude Code 会重复执行那些在 HTTP 或 claude.ai 连接器连接断开时处于等待状态的调用；而其他调用则会因 `connection closed before the tool call was answered` 而失败。

## 动态工具更新

Claude Code 支持 MCP `list_changed` 通知。当 MCP 服务器动态添加、移除或修改其可用工具时，Claude Code 会收到更新信息，并自动调整其工具列表——无需重新连接或重启。

## MCP 应用

MCP Apps 是首个官方的 MCP 扩展工具，它使得 MCP 工具能够返回可直接在聊天界面中显示的互动式 UI 组件。与简单的文本回复不同，MCP 服务器可以提供丰富的仪表板、表单、数据可视化功能以及多步骤工作流程——所有这些功能都可以在聊天过程中直接显示，无需离开对话界面。

## MCP 信息征询（Elicitation）

MCP 服务器可以通过交互式对话从用户处获取结构化输入（适用于 v2.1.49+ 版本）。这样，MCP 服务器便能够在工作流程中请求额外信息——例如要求确认、从选项列表中选择，或填写必填字段——从而为 MCP 服务器的交互增加互动性。

如果基于 Java MCP SDK 0.17.0 或更早版本构建的服务器拒绝连接并提示“rejected Claude Code's elicitation capability”，请升级到 Java MCP SDK 0.17.1+，或在服务器条目中添加 `"bareElicitationCapability": true`（适用于 stdio、`sse`、`http` 和 `ws`，v2.1.281+），将信息征询限制为表单模式。

## 工具描述与服务器指令

Claude Code 会截断每个 MCP 工具的描述和每台服务器的说明，避免过长的信息占用太多上下文。服务器说明和预加载工具的描述默认上限均为 **4,096 个字符**（v2.1.296，此前自 v2.1.84 起为 2,048 个字符）。通过工具搜索加载的描述默认上限为 **16,384 个字符**（v2.1.295）。从 v2.1.280 开始，`CLAUDE_CODE_MAX_MCP_DESCRIPTION_LENGTH` 可以覆盖这些限制：你设置的数值会同时替代**两个**限制值（`8192` 会提高较短的限制值，降低较长的限制值）。从 v2.1.299 开始，Anthropic 自研的 MCP 服务器在 `api.anthropic.com` 上提供的说明和指导信息也能完全被 Claude 接收。请将重要的细节放在描述的开头部分。

## MCP 提示词作为斜杠命令

MCP 服务器可以展示那些在 Claude Code 中以斜杠命令形式出现的提示词。这些提示词可以通过特定的命名规则来访问：

```
/mcp__<server>__<prompt>
```

例如，如果名为 `github` 的服务器显示了一个名为 `review` 的提示，你可以将其调用为 `/mcp__github__review`。

## 服务器去重

当同一个 MCP 服务器在多个范围（本地、项目、用户）下被定义时，本地配置会优先生效。这样，就可以通过本地自定义设置来覆盖项目级或用户级的 MCP 设置，而不会产生冲突。

## 近期生命周期修复（v2.1.136）

v2.1.136 中修复了两个长期存在的 MCP 生命周期问题——如果你使用多服务器架构，那么升级到该版本是非常值得的：

- **MCP 服务器在 `/clear` 中能够持续存在**：通过 `.mcp.json`、插件或 claude.ai 连接器配置的服务器，在 VS Code、JetBrains 或 Agent SDK 中不再在 `/clear` 之后消失。早期版本则会默默删除这些服务器，需要重启才能恢复。
- **OAuth 刷新令牌并发刷新修复**：多服务器 OAuth 设置不再会在多个服务器同时尝试刷新时丢失刷新令牌。这就消除了那种“每天早晨都需要重新授权”的情况，而这种情况在拥有多个受 OAuth 保护的 MCP 服务器的设置中很常见。

## 通过 @ 提及 MCP 资源

你可以在提示中直接使用 `@` 引用语法来引用 MCP 资源：

```
@server-name:protocol://resource/path
```

例如，引用特定的数据库资源：

```
@database:postgres://mydb/users
```

这使得 Claude 能够获取并将 MCP 资源内容直接纳入对话上下文中。

## MCP 的作用范围

MCP 配置可以存储在不同的范围内，且共享程度各不相同：

| 作用范围 | 选项 | 位置 | 描述 | 分享给 | 需经审批 |
|-------|------|----------|-------------|-------------|------------------|
| **本地**（默认） | `--scope local` | `~/.claude.json` （在项目路径下） | 仅对当前用户、当前项目有效（在旧版本中称为 `project`） | 就你而已 | 否 |
| **项目** | `--scope project` | `.mcp.json` | 已登录到 git 仓库 | 团队成员 | 是的（首次使用） |
| **用户** | `--scope user` | `~/.claude.json` | 所有项目都可用（在旧版本中称为 `global`） | 就你而已 | 否 |

添加服务器时，用 `--scope`（简写 `-s`）选择作用范围。省略时，Claude Code 默认使用 `local`：

```bash
# Project scope — writes to .mcp.json so the team shares it — 项目作用域，写入 .mcp.json 供团队共享
claude mcp add --scope project --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"

# User scope — available in every project — 用户作用域，所有项目均可用
claude mcp add --scope user --transport stdio memory -- npx @modelcontextprotocol/server-memory
```

### 使用项目范围

将项目特定的 MCP 配置存储在 `.mcp.json` 中：

```json
{
  "mcpServers": {
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
      }
    }
  }
}
```

团队成员在首次使用项目 MCPs 时会看到批准提示。在不可信的工作空间中，那些通过 committed `.claude/settings.json` 进行自批准的服务器不会被 `claude mcp list`/`get` 自动启动——它们会显示 `⏸ Pending approval`，直到你接受信任对话框；而在不可信文件夹中，`enableAllProjectMcpServers` 则会被忽略（v2.1.196）。

## MCP 配置管理

### 添加 MCP 服务器

```bash
# Add HTTP-based server — 添加基于 HTTP 的服务器
claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"

# Add local stdio server — 添加本地 stdio 服务器
claude mcp add --transport stdio database -- npx @company/db-server

# List all MCP servers — 列出所有 MCP 服务器
claude mcp list

# Get details on specific server — 获取指定服务器的详细信息
claude mcp get github

# Remove an MCP server — 移除 MCP 服务器
claude mcp remove github

# Reset project-specific approval choices — 重置此项目的审批选择
claude mcp reset-project-choices

# Authenticate an MCP server from the CLI (v2.1.186+) — 在 CLI 中验证 MCP 服务器身份
claude mcp login github

# Sign out of an MCP server (v2.1.186+) — 退出 MCP 服务器登录
claude mcp logout github

# Import from Claude Desktop — 从 Claude Desktop 导入
claude mcp add-from-claude-desktop

# Add a server from a JSON blob (useful for scripted setup) — 使用 JSON 添加服务器，适合脚本配置
claude mcp add-json events-server '{"type":"stdio","command":"npx","args":["@modelcontextprotocol/server-events"]}'

# Pipe the JSON in instead, so tokens stay off the command line (v2.1.327+; run it outside a Claude Code session) — 在 Claude Code 会话外用管道传入 JSON，避免令牌出现在命令行
cat server.json | claude mcp add-json events-server -
```

> **注意**：在 JSON 配置中，`.mcp.json`、`~/.claude.json` 或 `claude mcp add-json` 中，`type` 字段将 `streamable-http` 作为 `http` 的别名使用。MCP 规范则使用 `streamable-http` 作为这种传输方式的名称，因此从服务器自身文档中复制的配置无需进行任何修改。

从 v2.1.238 开始，`claude mcp list` 和 `claude mcp get` 所代表的服务器会被显示为 `⊘ Disabled` 状态，不会进行健康检查。如果某个服务器不符合组织中的政策要求，则会在两个命令中都被显示为 `✘ Blocked by enterprise managed policy`；而那些被允许列表、禁止列表或其他管理性 MCP 限制所排除的服务器则会被隐藏，而不是被列出。从 v2.1.346 开始，`claude mcp get` 会隐藏秘密标题和环境值，比如 `Authorization` 令牌；读取这些值的脚本会得到 `[REDACTED]`（更新日志）。

`claude mcp login <name>` / `claude mcp logout <name>` 是 `/mcp` 菜单中 OAuth 流程的非交互式等价形式——无需打开该菜单即可进行认证或登出。将 `--no-browser` 与 `login` 结合使用，即可通过 SSH 或无服务器环境完成 OAuth 流程（该方式通过 stdin 来传递数据）。`claude mcp remove` 会删除存储的 OAuth 令牌，但不会撤销它们；如果授权服务器支持撤销操作，则应在 `claude mcp remove <name>` 之前运行 `claude mcp logout <name>`。

## 可用的 MCP 服务器列表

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

## 实用示例

### 示例 1：GitHub MCP 配置

**文件：** `.mcp.json` （项目根目录）

```json
{
  "mcpServers": {
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
      }
    }
  }
}
```

**可用的 GitHub MCP 工具：**

#### 拉取请求管理
- `list_prs` - 列出仓库中的所有 PR
- `get_pr` - 获取 PR 详情，包括差异信息
- `create_pr` - 创建新的 PR
- `update_pr` - 更新 PR 描述/标题
- `merge_pr` - 合并到主分支的 PR
- `review_pr` - 添加评论意见

**请求示例：**
```
/mcp__github__get_pr 456

# Returns: — 返回结果
Title: Add dark mode support
Author: @alice
Description: Implements dark theme using CSS variables
Status: OPEN
Reviewers: @bob, @charlie
```

#### 管理 Issue
- `list_issues` - 列出所有问题
- `get_issue` - 获取问题详情
- `create_issue` - 创建新问题
- `close_issue` - 关闭问题
- `add_comment` - 对问题发表注释

#### 仓库信息
- `get_repo_info` - 仓库详情
- `list_files` - 文件树结构
- `get_file_content` - 读取文件内容
- `search_code` - 在代码库中搜索

#### 提交操作
- `list_commits` - 提交历史
- `get_commit` - 具体的提交详情
- `create_commit` - 创建新的提交

**设置**：
```bash
export GITHUB_PERSONAL_ACCESS_TOKEN="your_github_token"
# Or use the CLI to add directly: — 也可以直接通过 CLI 添加
claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"
```

### 配置中的环境变量展开

MCP 配置支持环境变量展开功能，并具备默认 fallback 设置。`${VAR}` 和 `${VAR:-default}` 语法可在以下字段中使用：`command`、`args`、`env`、`url` 和 `headers`。

```json
{
  "mcpServers": {
    "api-server": {
      "type": "http",
      "url": "${API_BASE_URL:-https://api.example.com}/mcp",
      "headers": {
        "Authorization": "Bearer ${API_KEY}",
        "X-Custom-Header": "${CUSTOM_HEADER:-default-value}"
      }
    },
    "local-server": {
      "command": "${MCP_BIN_PATH:-npx}",
      "args": ["${MCP_PACKAGE:-@company/mcp-server}"],
      "env": {
        "DB_URL": "${DATABASE_URL:-postgresql://localhost/dev}"
      }
    }
  }
}
```

变量在运行时会被展开：
- `${VAR}` - 使用环境变量；如果未设置该变量（且没有默认值），服务器仍然以文字形式的 `${VAR}` 来加载，而 `claude mcp list` 和 `/mcp` 则会提示缺少该变量
- `${VAR:-default}` - 使用环境变量，如果未设置则回退到默认值。被设置为空字符串的变量视为已设置，其值为空（例如 `url` 变为 `/mcp`）；取消设置则使用默认值

### 示例 2：数据库 MCP 设置

**配置：**

```json
{
  "mcpServers": {
    "database": {
      "command": "npx",
      "args": ["-y", "@bytebase/dbhub", "--dsn", "${DATABASE_URL}"]
    }
  }
}
```

**用法示例：**

```markdown
User: Fetch all users with more than 10 orders — 用户：查询订单数超过 10 的所有用户

Claude: I'll query your database to find that information. — Claude：我来查询数据库获取这些信息。

# Using MCP database tool: — 使用 MCP 数据库工具
SELECT u.*, COUNT(o.id) as order_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id
HAVING COUNT(o.id) > 10
ORDER BY order_count DESC;

# Results: — 结果
- Alice: 15 orders — Alice 有 15 笔订单
- Bob: 12 orders — Bob 有 12 笔订单
- Charlie: 11 orders — Charlie 有 11 笔订单
```

**设置**：
```bash
export DATABASE_URL="postgresql://user:pass@localhost/mydb"
claude mcp add --transport stdio database -- npx -y @bytebase/dbhub \
  --dsn "$DATABASE_URL"
```

> **警告**：这种设置让 Claude 能够写入数据。除非开启只读模式，否则 DBHub 的 `execute_sql` 工具会执行它接收到的所有 SQL 语句，包括 `UPDATE`、`DELETE` 和 `DROP`。建议使用本地或临时数据库，切勿使用生产环境数据库。

**只读设置（推荐）：**

创建一个只能运行 `SELECT` 的数据库用户（PostgreSQL 示例）：

```sql
CREATE ROLE claude_readonly LOGIN PASSWORD 'change-me';
GRANT CONNECT ON DATABASE mydb TO claude_readonly;
GRANT USAGE ON SCHEMA public TO claude_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO claude_readonly;
```

在 `dbhub.toml` 中开启只读模式。旧的 `--readonly` 标志不再有效。DBHub 会根据你的环境来填充 `${DATABASE_URL}`，因此不需要在文件中输入任何凭据：

```toml
[[sources]]
id = "default"
dsn = "${DATABASE_URL}"

[[tools]]
name = "execute_sql"
source = "default"
readonly = true
```

那么，让 DBHub 指向该文件，而不是传递 `--dsn`。首先移除之前添加的具有写入权限的 `database` 服务器，因为 Claude Code 不会使用相同名称的第二个服务器：

```bash
# Replace the write-access server added above — 替换上面添加的可写服务器
claude mcp remove database
export DATABASE_URL="postgresql://claude_readonly:change-me@localhost/mydb"
claude mcp add --transport stdio database -- npx -y @bytebase/dbhub \
  --config "$PWD/dbhub.toml"
```

只读模式可以过滤 SQL 文本，过去也有绕过该机制的方法（已在 DBHub 0.22.6 中修复），因此真正能保护数据的是仅支持 `SELECT` 模式的用户。参见 [DBHub 只读模式](https://dbhub.ai/tools/execute-sql#read-only-mode)。

### 示例 3：多 MCP 工作流

**场景：每日报告生成**

```markdown
# Daily Report Workflow using Multiple MCPs — 使用多台 MCP 服务器生成日报的工作流

## Setup — 配置
1. GitHub MCP - fetch PR metrics — GitHub MCP 获取 PR 指标
2. Database MCP - query sales data — 数据库 MCP 查询销售数据
3. Slack MCP - post report — Slack MCP 发布报告
4. Filesystem MCP - save report — 文件系统 MCP 保存报告

## Workflow — 工作流

### Step 1: Fetch GitHub Data — 第 1 步：获取 GitHub 数据
/mcp__github__list_prs completed:true last:7days

Output: — 输出
- Total PRs: 42 — PR 总数为 42
- Average merge time: 2.3 hours — 平均合并耗时 2.3 小时
- Review turnaround: 1.1 hours — 审查周转时间为 1.1 小时

### Step 2: Query Database — 第 2 步：查询数据库
SELECT COUNT(*) as sales, SUM(amount) as revenue
FROM orders
WHERE created_at > NOW() - INTERVAL '1 day'

Output: — 输出
- Sales: 247 — 销售笔数为 247
- Revenue: $12,450 — 收入为 12,450 美元

### Step 3: Generate Report — 第 3 步：生成报告
Combine data into HTML report — 合并数据生成 HTML 报告

### Step 4: Save to Filesystem — 第 4 步：保存到文件系统
Write report.html to /reports/

### Step 5: Post to Slack — 第 5 步：发布到 Slack
Send summary to #daily-reports channel — 将摘要发送到 #daily-reports 频道

Final Output: — 最终输出
✅ Report generated and posted — 报告已生成并发布
📊 47 PRs merged this week — 本周合并了 47 个 PR
💰 $12,450 in daily sales — 当日销售额为 12,450 美元
```

**设置**：
```bash
export GITHUB_PERSONAL_ACCESS_TOKEN="your_github_token"
export DATABASE_URL="postgresql://user:pass@localhost/mydb"
export SLACK_BOT_TOKEN="your_slack_bot_token"
export SLACK_TEAM_ID="your_slack_team_id"
# Add each MCP server via the CLI or configure them in .mcp.json — 逐一通过 CLI 添加 MCP 服务器，或在 .mcp.json 中配置
```

### 示例 4：文件系统 MCP 操作

**配置：**

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["@modelcontextprotocol/server-filesystem", "/home/user/projects"]
    }
  }
}
```

**可用操作：**

| 行动 | 命令 | 用途 |
|-----------|---------|---------|
| 列出文件 | `ls ~/projects` | 显示目录内容 |
| 读取文件 | `cat src/main.ts` | 读取文件内容 |
| 写入文件 | `create docs/api.md` | 创建新文件 |
| 编辑文件 | `edit src/app.ts` | 修改文件 |
| Search | `grep "async function"` | 在文件中搜索 |
| 删除 | `rm old-file.js` | 删除文件 |

**设置**：
```bash
# Use the CLI to add directly: — 通过 CLI 直接添加
claude mcp add --transport stdio filesystem -- npx @modelcontextprotocol/server-filesystem /home/user/projects
```

## MCP 与记忆：决策矩阵

```mermaid
graph TD
    A["Need external data?<br/>需要外部数据吗？"]
    A -->|"No · 否"| B["Use Memory<br/>使用记忆"]
    A -->|"Yes · 是"| C["Does it change frequently?<br/>数据经常变化吗？"]
    C -->|"No/Rarely · 否或很少"| B
    C -->|"Yes/Often · 是或经常"| D["Use MCP<br/>使用 MCP"]

    B -->|"Stores · 保存"| E["Preferences<br/>Context<br/>History<br/>偏好、上下文和历史记录"]
    D -->|"Accesses · 访问"| F["Live APIs<br/>Databases<br/>Services<br/>实时 API、数据库和服务"]

    style A fill:#fff3e0,stroke:#333,color:#333
    style B fill:#e1f5fe,stroke:#333,color:#333
    style C fill:#fff3e0,stroke:#333,color:#333
    style D fill:#f3e5f5,stroke:#333,color:#333
    style E fill:#e8f5e9,stroke:#333,color:#333
    style F fill:#e8f5e9,stroke:#333,color:#333
```

## 请求/响应模式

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

## 环境变量

将敏感凭据存储在环境变量中：

```bash
# ~/.bashrc or ~/.zshrc — Shell 启动配置文件
export GITHUB_PERSONAL_ACCESS_TOKEN="ghp_xxxxxxxxxxxxx"
export DATABASE_URL="postgresql://user:pass@localhost/mydb"
export SLACK_BOT_TOKEN="your-slack-bot-token"
export SLACK_TEAM_ID="T0000000000"
```

然后在 MCP 配置中引用它们：

```json
{
  "env": {
    "GITHUB_PERSONAL_ACCESS_TOKEN": "${GITHUB_PERSONAL_ACCESS_TOKEN}"
  }
}
```

## Claude 作为 MCP 服务器（`claude mcp serve`）

Claude Code 本身可以作为 MCP 服务器，为其他应用程序服务。这样，外部工具、编辑器以及自动化系统便可以通过标准的 MCP 协议来利用 Claude 的功能。

```bash
# Start Claude Code as an MCP server on stdio — 以 stdio 方式将 Claude Code 启动为 MCP 服务器
claude mcp serve
```

其他应用程序可以像连接任何基于 stdio 的 MCP 服务器一样连接此服务器。例如，可以在另一个 Claude Code 实例中将 Claude Code 作为 MCP 服务器添加：

```bash
claude mcp add --transport stdio claude-agent -- claude mcp serve
```

这对于构建多代理工作流非常有用，其中一个 Claude 实例可以协调另一个实例。

## 托管 MCP 配置（企业版）

对于企业部署场景，IT 管理员通过两种独立机制来执行 MCP 服务器策略：一种是用于部署固定服务器集的 `managed-mcp.json` 文件，该文件具有独占控制权；另一种是 `allowedMcpServers` / `deniedMcpServers` 设置键，用于筛选可加载的已配置服务器。

**位置：**
- macOS: `/Library/Application Support/ClaudeCode/managed-mcp.json`
- Linux 和 WSL：`/etc/claude-code/managed-mcp.json`
- Windows: `C:\Program Files\ClaudeCode\managed-mcp.json`

`managed-mcp.json` 采用与项目 `.mcp.json` 相同的格式——即一个顶层 `mcpServers` 映射。它负责部署服务器，但不对它们进行过滤处理：

```json
{
  "mcpServers": {
    "example-remote": {
      "type": "http",
      "url": "https://mcp.example.com/mcp"
    },
    "company-internal": {
      "type": "stdio",
      "command": "/usr/local/bin/company-mcp-server",
      "args": ["--config", "/etc/company/mcp-config.json"]
    }
  }
}
```

机器上的任何用户都能读取这个文件，因此千万不要在 `env` 块中包含凭据。建议使用 `${VAR}` 扩展、OAuth 或 `headersHelper` 方式。

> **注释（v2.1.305）：** `managed-mcp.json` 中的服务器不需要 `allowedMcpServers` 条目。允许列表仅在服务器在 `env` 之外使用 `${VAR}` 扩展时才会对受管理的服务器进行检查；在 v2.1.305 之前，它还会检查那些仅在 `env` 中使用 `${VAR}` 的服务器。如果你过去依赖 `allowedMcpServers` 来阻止此类服务器运行，现在在升级时它就会自动运行，无需任何提示；应该为它添加 `deniedMcpServers` 条目。

**过滤：允许列表和拒绝列表**

`allowedMcpServers`、`deniedMcpServers` 和 `allowAllClaudeAiMcps` 是**设置键，而非 `managed-mcp.json` 的字段**。将它们存储在可管理的设置源中——由服务器管理的设置、`managed-settings.json`、MDM 配置文件或注册表中，这样它们才能被强制执行：

- `allowedMcpServers`——允许的服务器列表。可以在同一管理源中设置 `allowManagedMcpServersOnly: true`，或者从各个范围获取允许列表，这样用户就可以扩展你的列表了。
- `deniedMcpServers`——被封锁服务器的列表。来自所有范围的数据都会被合并。
- `allowAllClaudeAiMcps`——加载 claude.ai 云连接器以及已部署的 `managed-mcp.json`（版本 v2.1.149+）。仅可从管理员控制的策略层级中读取。

每个条目都是一个具有**唯一**键的对象：

| 键 | 比赛 |
|-----|---------|
| `serverUrl` | 远程服务器 URL，可以是精确的，也可以带有 `*` 通配符 |
| `serverCommand` | 启动标准输入服务器的确切命令和参数，以数组形式呈现——每个参数都按顺序排列 |
| `serverName` | 用户指定的标签。**仅允许完全匹配；通配符不会被展开** |

**配置示例：**

```json
{
  "allowedMcpServers": [
    { "serverUrl": "https://mcp.example.com/*" },
    { "serverCommand": ["/usr/local/bin/company-mcp-server", "--config", "/etc/company/mcp-config.json"] }
  ],
  "deniedMcpServers": [
    { "serverName": "untrusted-server" },
    { "serverUrl": "http://*" }
  ],
  "allowManagedMcpServersOnly": true
}
```

第三种管理设置 `managedMcpServers`（v2.1.259+）允许组织为所有用户提供 HTTP/SSE MCP 服务器。这些条目与 `.mcp.json` 的样式相同；但那些表示要执行的命令的条目则被忽略。

> **注意：** 当 `allowedMcpServers` 和 `deniedMcpServers` 都匹配到服务器时，拒绝规则会优先生效。

> **注意：** 在 `deniedMcpServers` 中，`serverName` 条目可以通过其显示名称来阻止 claude.ai 连接器，比如 `{ "serverName": "claude.ai Slack" }`。这个名称只是一个标签，并非安全控制机制，因此当需要确保拒绝操作在重命名或名称冲突时仍然生效时，建议使用 `serverUrl` 条目。自 v2.1.330 开始，名称条目仅隐藏被命名的连接器，不会隐藏同一 URL 下的其他连接器。（更新日志）

## 插件提供的 MCP 服务器

插件可以包含自己的 MCP 服务器，这样在插件被安装后就能自动生效。由插件提供的 MCP 服务器可以通过两种方式来定义：

1. **独立 `.mcp.json`** -- 将 `.mcp.json` 文件放置在插件根目录中
2. **在 `plugin.json` 中内联**——直接在插件清单中定义 MCP 服务器

使用 `${CLAUDE_PLUGIN_ROOT}` 变量来引用相对于插件安装目录的路径：

```json
{
  "mcpServers": {
    "plugin-tools": {
      "command": "node",
      "args": ["${CLAUDE_PLUGIN_ROOT}/dist/mcp-server.js"],
      "env": {
        "CONFIG_PATH": "${CLAUDE_PLUGIN_ROOT}/config.json"
      }
    }
  }
}
```

## 限定在子代理内的 MCP

MCP 服务器可以通过 `mcpServers:` 键在代理文件头元数据中定义，从而将其范围限定在特定的子代理上，而非整个项目。当某个代理需要访问某个特定的 MCP 服务器，而工作流中的其他代理不需要访问该服务器时，这种做法就很有用。

```yaml
---
name: my-tool-agent
description: Uses my-tool for specialized operations — 使用 my-tool 执行专项操作
mcpServers:
  my-tool:
    type: http
    url: https://my-tool.example.com/mcp
---

You are an agent with access to my-tool for specialized operations. — 你是可以使用 my-tool 执行专项操作的代理。
```

子代理管理的 MCP 服务器仅存在于该代理的执行上下文中，不会与父代理或兄弟代理共享。

## MCP 输出限制

Claude Code 对 MCP 工具的输出设置了限制，以防止上下文溢出：

| 限制 | 阈值 | 行为 |
|-------|-----------|----------|
| **警告** | 10,000 个标记 | 显示出一个警告，说明输出量很大 |
| **违约最大值** | 25,000 个标记 | 更大的输出会被保存到文件中，而文件路径则会被记录在对话中 |
| **磁盘持久性** | 50,000 个字符 | 超过 50K 字符的工具结果会被保存到磁盘中；从 v2.1.346 开始，这一规则也适用于后台 MCP 工具的结果（更新日志）。服务器可以将某个工具的阈值提高到 500,000 字符，对应的参数为 `_meta["anthropic/maxResultSizeChars"]`（[文档](https://code.claude.com/docs/en/mcp#raise-the-limit-for-a-specific-tool)） |

最大输出限制可以通过 `MAX_MCP_OUTPUT_TOKENS` 环境变量进行配置：

```bash
# Increase the max output to 50,000 tokens — 将最大输出量提高到 50,000 个 token
export MAX_MCP_OUTPUT_TOKENS=50000
```

## 自动将耗时的工具调用移到后台（v2.1.212）

运行时间超过 2 分钟的 MCP 工具调用会自动移至后台，等待工具返回结果期间仍可继续使用会话。你可以通过 `CLAUDE_CODE_MCP_AUTO_BACKGROUND_MS` 调整时间阈值或关闭此功能。

```bash
# Change the auto-background threshold to 5 minutes (300,000ms) — 将自动转入后台的阈值改为 5 分钟（300,000 毫秒）
export CLAUDE_CODE_MCP_AUTO_BACKGROUND_MS=300000
```

将其设为 `0` 可关闭自动转入后台的功能。设置 `CLAUDE_CODE_DISABLE_BACKGROUND_TASKS=1` 还会同时禁用后台命令和后台子代理。如需限制单次调用的实际耗时，可以为每台服务器单独设置以毫秒为单位的 `timeout` 硬性上限，或通过 `MCP_TOOL_TIMEOUT` 为所有服务器统一设置超时时间（默认约 28 小时）。

### MCP 任务（公开测试版，v2.1.304+）

支持 MCP 任务扩展功能的服务器能够自行运行长任务：当服务器接受任务后，Claude 的工具调用就会立即完成，界面上会显示如 `1 MCP task` 这样的计数信息，当任务结束时，Claude 就能得到结果。在 `/tasks` 中停止任务，然后继续在 `x` 上运行任务。在远程服务器上运行的任务在你退出后仍然继续运行；你可以重新启动同一会话以继续处理该任务。使用任务功能需要 2026-07-28 版协议，以及终端 CLI、Agent SDK 或 GitHub Actions 会话（VS Code 和桌面应用的情况见下文）。如果关闭了功能标志获取（例如在 Bedrock 上或已关闭遥测时），则只有交互式终端会话能使用任务功能。非交互式运行时，只有 Agent SDK 或 `claude -p --input-format stream-json` 支持此功能，且两者都需要 `CLAUDE_AUTO_BACKGROUND_TASKS=1`（只用 `claude -p "<prompt>"` 不行）。从 v2.1.331 开始，VS Code 以及获取功能标志的本地桌面应用程序会话也能获取这些功能标志；同样，来自非分支代理的调用也能获取这些功能标志。这些调用来自在交互式终端会话中开始的主对话，而该会话也是用来获取功能标志的。不过，如果服务器信息并非存储在该代理自身的文件中，那么这些功能标志就无法被获取。在那些 VS Code 和桌面应用程序的会话中，当任务提出问题时，如果用户拒绝或没有打开表单或提示词，Claude Code 就会请求服务器取消该任务，除非有 `Elicitation` 连接器接受该请求。VS Code 在 v2.1.346 或更高版本中可以打开表单，而桌面应用程序则会在 Claude 仍在回复时显示提示词（在桌面应用程序中，claude.ai 连接器的任务会显示卡片形式）（[VS Code 和桌面应用中的 MCP 任务](https://code.claude.com/docs/en/mcp#mcp-tasks-in-vs-code-and-the-desktop-app)）。为了让 Claude 等待任务结果，设置 `CLAUDE_CODE_DISABLE_MCP_TASK_BACKGROUND=1`（或 `CLAUDE_CODE_MCP_AUTO_BACKGROUND_MS=0` 以等待每个 MCP 调用）。

## 来自 MCP 服务器的技能（公开测试版）

MCP 服务器可以与其工具一起提供 [技能](../03-skills/README.md) 功能，无论是通过 claude.ai 连接器、所添加的服务器，还是插件服务器。输入 `/`（或运行 `/skills`）即可找到它们。某项技能的名称为 `<server>:<skill>`，因此来自名为 `docs` 的服务器的 `pdf` 技能会表现为 `/docs:pdf report.pdf`；而连接器和插件服务器则会加上前缀，比如 `claude_ai_Docs:pdf`。在自动模式下，分类器会决定 Claude 是否加载 MCP 技能，而不需要任何提示词；在手动或 `acceptEdits` 模式下，会显示提示词，其中“允许此版本”选项可以跳过该步骤，直到服务器更改了技能设置为止。在 `deny` 或 `ask` 规则中，`Skill(mcp__docs__*)` 涵盖了 `docs` 服务器上的所有技能，而 `Skill(docs:pdf)` 则只涵盖一种技能。

## 通过代码执行解决上下文膨胀问题

随着 MCP 的普及程度提升，要连接数十台服务器以及数百或数千种工具，就会面临一个重大挑战：**上下文冗余问题**。这可以说是 MCP 在大规模应用时最大的问题。Anthropic 的工程团队提出了一种巧妙的解决方案——通过代码执行而非直接调用工具来处理问题。

> **来源**：[使用 MCP 执行代码：构建更高效的代理](https://www.anthropic.com/engineering/code-execution-with-mcp) — Anthropic Engineering Blog

### 问题：两种浪费上下文的情况

**1. 工具定义占满了上下文窗口**

大多数 MCP 客户端会一次性加载所有工具定义。当与数千种工具连接时，模型必须处理数十万个标记，才能读取用户的请求。

**2. 中间结果会消耗额外的 token**

每个中间工具的结果都涉及模型的上下文。以将会话记录从 Google Drive 转移到 Salesforce 为例——整个会话记录在上下文中被处理两次：一次是在阅读时，另一次则是在将其写入目标文件时。一个 2 小时的会话记录可能包含超过 50,000 个额外的标记。

```mermaid
graph LR
    A["Model<br/>模型"] -->|"Tool Call: getDocument<br/>调用工具 getDocument"| B["MCP Server<br/>MCP 服务器"]
    B -->|"Full transcript (50K tokens)<br/>完整会话记录（50K token）"| A
    A -->|"Tool Call: updateRecord<br/>(re-sends full transcript)<br/>调用 updateRecord 并重发完整记录"| B
    B -->|"Confirmation · 确认"| A

    style A fill:#ffcdd2,stroke:#333,color:#333
    style B fill:#f3e5f5,stroke:#333,color:#333
```

### 解决方案：将 MCP 工具作为代码 API 使用

与通过上下文窗口传递工具定义和结果不同，这个代理**编写代码**，将 MCP 工具作为 API 调用。这些代码在沙箱执行环境中运行，只有最终结果才会返回给模型。

```mermaid
graph LR
    A["Model<br/>模型"] -->|"Writes code · 编写代码"| B["Code Execution<br/>Environment<br/>代码执行环境"]
    B -->|"Calls tools directly<br/>直接调用工具"| C["MCP Servers<br/>MCP 服务器"]
    C -->|"Data stays in<br/>execution env<br/>数据留在执行环境中"| B
    B -->|"Only final result<br/>(minimal tokens)<br/>仅返回最终结果，尽量减少 token 用量"| A

    style A fill:#c8e6c9,stroke:#333,color:#333
    style B fill:#e1f5fe,stroke:#333,color:#333
    style C fill:#f3e5f5,stroke:#333,color:#333
```

#### 工作原理

MCP 工具被呈现为一种带有类型标注的函数文件树：

```
servers/
├── google-drive/
│   ├── getDocument.ts
│   └── index.ts
├── salesforce/
│   ├── updateRecord.ts
│   └── index.ts
└── ...
```

每个工具文件都包含一个类型化的包装器：

```typescript
// ./servers/google-drive/getDocument.ts
import { callMCPTool } from "../../../client.js";

interface GetDocumentInput {
  documentId: string;
}

interface GetDocumentResponse {
  content: string;
}

export async function getDocument(
  input: GetDocumentInput
): Promise<GetDocumentResponse> {
  return callMCPTool<GetDocumentResponse>(
    'google_drive__get_document', input
  );
}
```

然后，代理编写代码来协调这些工具：

```typescript
import * as gdrive from './servers/google-drive';
import * as salesforce from './servers/salesforce';

// Data flows directly between tools — never through the model — 数据直接在工具间流转，无需经过模型
const transcript = (
  await gdrive.getDocument({ documentId: 'abc123' })
).content;

await salesforce.updateRecord({
  objectType: 'SalesMeeting',
  recordId: '00Q5f000001abcXYZ',
  data: { Notes: transcript }
});
```

**结果：token 使用量从约 150,000 下降至约 2,000——减少了 98.7%。**

### 主要优势

| 收益 | 描述 |
|---------|-------------|
| **逐步披露** | 代理浏览文件系统，只加载所需的工具定义，而不是一次性加载所有工具 |
| **上下文高效的结果** | 数据在执行环境中被过滤/转换后，再返回到模型中 |
| **强大的控制流** | 循环、条件语句和错误处理在代码中直接执行，无需通过模型进行多次处理 |
| **隐私保护** | 中间数据（PII、敏感记录）保留在执行环境中；绝不会进入模型上下文 |
| **状态持久性** | 代理可以将中间结果保存到文件中，从而构建可重复使用的技能函数 |

#### 示例：过滤大型数据集

```typescript
// Without code execution — all 10,000 rows flow through context — 未使用代码执行时，全部 10,000 行都进入上下文
// TOOL CALL: gdrive.getSheet(sheetId: 'abc123') — 工具调用
//   -> returns 10,000 rows in context — 向上下文返回 10,000 行

// With code execution — filter in the execution environment — 使用代码执行时，在执行环境中过滤
const allRows = await gdrive.getSheet({ sheetId: 'abc123' });
const pendingOrders = allRows.filter(
  row => row["Status"] === 'pending'
);
console.log(`Found ${pendingOrders.length} pending orders`);
console.log(pendingOrders.slice(0, 5)); // Only 5 rows reach the model — 只有 5 行数据传给模型
```

#### 示例：无需与模型反复通信的循环

```typescript
// Poll for a deployment notification — runs entirely in code — 轮询部署通知，全部由代码完成
let found = false;
while (!found) {
  const messages = await slack.getChannelHistory({
    channel: 'C123456'
  });
  found = messages.some(
    m => m.text.includes('deployment complete')
  );
  if (!found) await new Promise(r => setTimeout(r, 5000));
}
console.log('Deployment notification received');
```

### 需要考虑的权衡因素

代码执行本身具有复杂性。运行由代理生成的代码需要：

- 一个具有适当资源限制的**安全沙箱式执行环境**
- 执行代码的监控与记录
- 与直接工具调用相比，额外的**基础设施开销**

这些好处——减少 token 成本、降低延迟、优化工具组合——需要与相应的实施成本进行权衡。对于只有少量 MCP 服务器的代理来说，直接调用工具可能更简单。而对于规模较大的代理（数十台服务器、数百种工具），代码执行则能带来显著的改进。

### MCPorter：组合 MCP 工具的运行环境

[MCPorter](https://github.com/steipete/mcporter) 是一种 TypeScript 运行时与 CLI 工具包，它使得调用 MCP 服务器变得实用且无需冗长代码——同时通过选择性使用工具以及使用类型化包装器，有助于减少上下文的冗余。

**它解决了什么问题：** 与一次性从所有 MCP 服务器加载所有工具定义不同，MCPorter 允许你按需发现、检查并调用特定工具——从而保持上下文简洁。

**主要功能：**

| 功能 | 描述 |
|---------|-------------|
| **零配置发现** | 自动从 Cursor、Claude、Codex 或本地配置中发现 MCP 服务器 |
| **打字工具客户端** | `mcporter emit-ts` 生成 `.d.ts` 接口以及可运行的包装器 |
| **可组合 API** | `createServerProxy()` 将工具表示为 camelCase 方法，并借助 `.text()`、`.json()`、`.markdown()` 辅助工具 |
| **CLI 生成** | `mcporter generate-cli` 可以将任何 MCP 服务器转换为独立的 CLI，同时实现 `--include-tools` / `--exclude-tools` 过滤功能 |
| **参数隐藏** | 可选参数默认被隐藏，从而减少了架构的复杂性 |

**安装：**

```bash
npx mcporter list          # No install required — discover servers instantly — 无需安装即可发现服务器
pnpm add mcporter          # Add to a project — 添加到项目中
brew install steipete/tap/mcporter  # macOS via Homebrew — 在 macOS 上通过 Homebrew 安装
```

**示例——TypeScript 中的创作工具：**

```typescript
import { createRuntime, createServerProxy } from "mcporter";

const runtime = await createRuntime();
const gdrive = createServerProxy(runtime, "google-drive");
const salesforce = createServerProxy(runtime, "salesforce");

// Data flows between tools without passing through the model context — 数据在工具间流转，无需进入模型上下文
const doc = await gdrive.getDocument({ documentId: "abc123" });
await salesforce.updateRecord({
  objectType: "SalesMeeting",
  recordId: "00Q5f000001abcXYZ",
  data: { Notes: doc.text() }
});
```

**示例——CLI 工具调用：**

```bash
# Call a specific tool directly — 直接调用指定工具
npx mcporter call linear.create_comment issueId:ENG-123 body:'Looks good!'

# List available servers and tools — 列出可用的服务器和工具
npx mcporter list
```

MCPorter 补充了上述代码执行方式，它通过提供用于调用 MCP 工具的类型化 API 的运行时基础设施，使得将中间数据排除在模型上下文之外变得十分简单。

## 最佳实践

### 安全注意事项

#### 推荐做法 ✅
- 使用环境变量存储所有凭据
- 定期轮换 token 和 API 密钥（建议每月一次）
- 尽可能使用只读 token
- 将 MCP 服务器访问范围限制在最低必要范围内
- 监控 MCP 服务器使用情况和访问日志
- 在可能的情况下，使用 OAuth 来处理外部服务
- 在 MCP 请求上实施速率限制
- 生产使用前测试 MCP 连接
- 记录所有活跃的 MCP 连接
- 保持 MCP 服务器包更新

#### 应避免的做法 ❌
- 不要在配置文件中硬编码凭据
- 不要将令牌或密钥提交到 git 中
- 不要在团队聊天或邮件中分享 token
- 不要在团队项目中使用个人 token
- 不要授予不必要的权限
- 不要忽视认证错误
- 不要公开 MCP 端点
- 不要使用具有 root/admin 权限的 MCP 服务器
- 不要在日志中缓存敏感数据
- 不要禁用认证机制

### 配置最佳实践

1. **版本控制**：将 `.mcp.json` 保存在 git 中，但使用环境变量存储机密信息
2. **最小权限原则**：为每个 MCP 服务器授予所需的最低权限
3. **隔离**：尽可能将不同的 MCP 服务器运行在独立的进程中
4. **监控**：记录所有 MCP 请求和错误，以便进行审计追踪
5. **测试**：在部署到生产环境之前，对所有 MCP 配置进行测试

### 性能优化技巧

- 在应用层面缓存频繁访问的数据
- 使用特定于减少数据传输的 MCP 查询
- 监控 MCP 操作的响应时间
- 考虑对外部 API 实施限流措施
- 执行多个操作时使用批量处理

## 安装说明

### 准备工作
- 已安装 Node.js 和 npm
- Claude Code CLI 已安装
- 外部服务的 API 令牌/凭据

### 逐步设置

1. 使用命令行工具添加你的第一个 MCP 服务器（示例：GitHub）：
```bash
claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"
```

   或者在项目的根目录中创建一个 `.mcp.json` 文件：
```json
{
  "mcpServers": {
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
      }
    }
  }
}
```

2. **设置环境变量：**
```bash
export GITHUB_PERSONAL_ACCESS_TOKEN="your_github_personal_access_token"
```

3. **测试连接情况：**
```bash
claude /mcp
```

4. **使用 MCP 工具：**
```bash
/mcp__github__list_prs
/mcp__github__create_issue "Title" "Description"
```

### 特定服务的安装

**GitHub MCP：**
```bash
npm install -g @modelcontextprotocol/server-github
```

**数据库 MCP：**
```bash
npm install -g @bytebase/dbhub
```

**文件系统 MCP：**
```bash
npm install -g @modelcontextprotocol/server-filesystem
```

**Slack MCP（已废弃的包）：**
```bash
npm install -g @modelcontextprotocol/server-slack
```

## 故障排查

### 从错误输出开始（v2.1.219+）

如果服务器无法连接，在做任何更改之前先运行 `claude mcp list`（或在会话中运行 `/mcp`）。Claude Code 现在会在故障的服务器旁边显示**HTTP 状态码和服务器错误信息**，这样你就能看到 `401 Unauthorized` 或 `404 Not Found` 的结果，而不是通用的“无法连接”提示：

```bash
# Shows connection status plus HTTP status and error text for failures — 显示连接状态，失败时还会显示 HTTP 状态和错误文本
claude mcp list
```

先查看状态——它会告诉你适用的修复方法：

- `401` / `403` → 无效的或过期的凭据；使用 `claude mcp login <name>` 重新认证
- `404` → 错误的 URL（通常是因为缺少 `/mcp` 或 `/sse` 路径后缀）
- `5xx` / 超时 → 远程服务器无法访问；参见 [连接超时](#连接超时)

### 配置值中的隐藏空白字符（v2.1.219+）

Claude Code 会警告：当 MCP 配置值包含**开头或结尾的空格**时。这是导致认证失败的常见且难以察觉的原因：从浏览器或聊天消息中复制粘贴的令牌通常带有结尾空格或换行符，这些字符会被直接包含在 `Authorization` 头部中，从而成为无效的凭据而引发认证失败。

如果看到此警告，请重新检查 `.mcp.json` 中的值（或它所展开的环境变量），并对其进行裁剪：

```bash
# Reveals hidden leading/trailing whitespace between the delimiters — 用分隔符显示隐藏的首尾空白
printf '[%s]\n' "$GITHUB_PERSONAL_ACCESS_TOKEN"
```

### 无头模式下跳过了服务器（v2.1.219+）

那些未能通过配置验证的 `--mcp-config` 服务器会被**跳过**，而不会终止运行过程。因此，无头脚本看起来还能正常工作，但实际上缺少了一半的工具。Claude Code 现在会显示哪些工具被省略了：

- **无头/`-p` 运行**：Stream-JSON 格式的 `init` 事件中包含一个 `mcp_server_errors` 字段，该字段列出了所有被跳过的条目。在信任该运行的输出结果之前，请先检查该字段。
- **交互式终端运行**：同样的问题会在会话开始时以启动警告的形式显示。

```bash
# Inspect skipped --mcp-config entries in a headless run — 在无界面运行时检查被跳过的 --mcp-config 条目
claude -p "list my tools" --mcp-config ./servers.json \
  --output-format stream-json --verbose \
  | jq -r 'select(.type == "system" and .subtype == "init") | .mcp_server_errors'
```

### 未找到 MCP 服务器
```bash
# Verify MCP server is installed — 确认已安装 MCP 服务器
npm list -g @modelcontextprotocol/server-github

# Install if missing — 缺失时安装
npm install -g @modelcontextprotocol/server-github
```

### 认证失败
```bash
# Verify environment variable is set — 确认已设置环境变量
echo $GITHUB_PERSONAL_ACCESS_TOKEN

# Re-export if needed — 必要时重新导出环境变量
export GITHUB_PERSONAL_ACCESS_TOKEN="your_token"

# Verify token has correct permissions — 检查令牌权限是否正确
# Check GitHub token scopes at: https://github.com/settings/tokens — 在此页面检查 GitHub 令牌的授权范围
```

### 连接超时
- 检查网络连接：`ping api.github.com`
- 确认 API 端点可访问
- 检查 API 的速率限制
- 在配置项中提高服务器的 `timeout`（毫秒）值，或者对所有服务器都设置为 `MCP_TOOL_TIMEOUT`
- 检查防火墙或代理是否存在问题

### MCP 服务器崩溃
- 检查 MCP 服务器日志：`~/.claude/logs/`
- 确认所有环境变量都已设置
- 确保文件权限设置正确
- 尝试重新安装 MCP 服务器程序包
- 检查同一端口上是否存在冲突进程

## 相关概念

### 记忆与 MCP
- **记忆**：存储持久不变的数据（偏好、上下文、历史）
- **MCP**：访问实时变化的数据（API、数据库、实时服务）

### 各自的适用场景
- **使用“记忆”功能**：用于用户偏好设置、对话记录以及已学习的上下文信息
- **使用 MCP**：当前 GitHub 问题处理、实时数据库查询、实时数据

### 与其他 Claude 功能的整合
- 将 MCP 与记忆结合，以获得丰富的上下文
- 在提示中使用 MCP 工具，以便进行更合理的推理
- 利用多个 MCP 来处理复杂的工作流程

## 更多资源

- [官方 MCP 文档](https://code.claude.com/docs/en/mcp)
- [MCP 协议规范](https://modelcontextprotocol.io/specification)
- [MCP GitHub 仓库](https://github.com/modelcontextprotocol/servers)
- [可用的 MCP 服务器](https://github.com/modelcontextprotocol/servers)
- [MCPorter](https://github.com/steipete/mcporter) — TypeScript 运行时间和 CLI，用于调用 MCP 服务器，无需冗余代码
- [使用 MCP 执行代码](https://www.anthropic.com/engineering/code-execution-with-mcp) — Anthropic 工程博客中介绍如何解决上下文膨胀的文章
- [Claude Code CLI 参考手册](https://code.claude.com/docs/en/cli-reference)
- [Claude API 文档](https://docs.anthropic.com)

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.346
**参考来源**：
- https://code.claude.com/docs/en/mcp
- https://code.claude.com/docs/en/managed-mcp
- https://code.claude.com/docs/en/changelog
- https://github.com/anthropics/claude-code/releases/tag/v2.1.117
- https://github.com/anthropics/claude-code/releases/tag/v2.1.139
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/mcp#configure-tool-search
- https://code.claude.com/docs/en/env-vars
- https://github.com/anthropics/claude-code/releases/tag/v2.1.285
- https://github.com/anthropics/claude-code/releases/tag/v2.1.296
- https://code.claude.com/docs/en/mcp#tool-search-for-mcp-server-authors
- https://code.claude.com/docs/en/mcp#environment-variable-expansion-in-mcp-json
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/changelog#2-1-305
- https://code.claude.com/docs/en/mcp#tool-search-through-an-llm-gateway
- https://code.claude.com/docs/en/managed-mcp#how-allowlists-and-denylists-apply-to-the-managed-set
- https://code.claude.com/docs/en/mcp#mcp-tasks-that-run-on-the-server
- https://code.claude.com/docs/en/mcp#what-a-call-needs-to-become-an-mcp-task
- https://code.claude.com/docs/en/mcp#make-claude-wait-for-the-result-of-an-mcp-task
- https://code.claude.com/docs/en/mcp#automatic-backgrounding-of-long-tool-calls
- https://code.claude.com/docs/en/mcp#time-limits-on-mcp-tool-calls
- https://code.claude.com/docs/en/changelog#2-1-307
- https://code.claude.com/docs/en/mcp#mark-tools-that-are-safe-to-call-twice
- https://code.claude.com/docs/en/mcp#variables-set-to-an-empty-string
- https://code.claude.com/docs/en/mcp#managing-your-servers
- https://code.claude.com/docs/en/mcp#server-status
- https://code.claude.com/docs/en/errors#mcp-server-rejected-the-elicitation-capability
- https://code.claude.com/docs/en/mcp#elicitation-modes-claude-code-declares
- https://code.claude.com/docs/en/mcp#use-oauth-with-a-server-behind-an-authenticating-proxy
- https://code.claude.com/docs/en/changelog#2-1-330
- https://code.claude.com/docs/en/mcp#requirements-for-mcp-tasks
- https://code.claude.com/docs/en/mcp#mcp-tasks-in-vs-code-and-desktop
- https://code.claude.com/docs/en/mcp#add-a-connector-from-your-terminal
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/mcp#use-skills-from-mcp-servers
- https://code.claude.com/docs/en/mcp#use-a-fixed-oauth-callback-port
- https://code.claude.com/docs/en/changelog#2-1-341
- https://code.claude.com/docs/en/mcp#mcp-tasks-in-vs-code-and-the-desktop-app
- https://code.claude.com/docs/en/mcp#raise-the-limit-for-a-specific-tool
- https://code.claude.com/docs/en/changelog#2-1-346
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
