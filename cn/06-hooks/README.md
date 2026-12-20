<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# 钩子

钩子是响应 Claude Code 会话中特定事件并自动执行的脚本。你可以用它实现自动化、验证、权限管理和自定义工作流。

## 概述

钩子会在 Claude Code 中发生特定事件时自动执行操作。操作可以是 shell 命令、HTTP Webhook、LLM 提示词、MCP 工具调用或子代理评估。钩子接收 JSON 输入，通过退出码和 JSON 输出传回结果。

**主要功能：**
- 事件驱动的自动化
- 基于 JSON 的输入输出
- 对 `command`、`http`、`mcp_tool`、`prompt` 和 `agent` 钩子类型的支持
- 针对特定工具钩子的模式匹配

## 配置

钩子在设置文件中以特定的结构被配置：

- `~/.claude/settings.json` - 用户设置（所有项目）
- `.claude/settings.json` - 项目设置（可共享、已提交）
- `.claude/settings.local.json` - 本地项目设置（未提交）
- 管理策略 - 组织级设置
- 插件 `hooks/hooks.json` - 插件级钩子
- 技能/代理文件头元数据 – 组件生命周期钩子

### 基本配置结构

```json
{
  "hooks": {
    "EventName": [
      {
        "matcher": "ToolPattern",
        "hooks": [
          {
            "type": "command",
            "command": "your-command-here",
            "timeout": 60
          }
        ]
      }
    ]
  }
}
```

**关键领域：**

| 字段 | 描述 | 示例 |
|-------|-------------|---------|
| `matcher` | 用于匹配工具名称的模式（区分大小写） | `"Write"`, `"Edit\|Write"`, `"*"` |
| `hooks` | 钩子定义数组 | `[{ "type": "command", ... }]` |
| `type` | 钩子类型：`"command"`（bash）、`"prompt"`（LLM）、`"http"`（webhook）、`"mcp_tool"`（MCP 工具调用，v2.1.118+）或 `"agent"`（子代理） | `"command"` |
| `command` | 执行的 shell 命令 | `"$CLAUDE_PROJECT_DIR/.claude/hooks/format.sh"` |
| `timeout` | 可选的超时时间，以秒为单位。默认设置如下：对于命令/http/mcp_tool，为 600 秒；对于提示词，为 30 秒；对于代理，为 60 秒。对于提示词和代理钩子，小于 1 的值相当于 1 秒（适用于 v2.1.312+ 版本）。 | `30` |
| `once` | 如果 `true` 成功运行一次后，钩子就被移除了（失败/卡住/超时运行则会让钩子保留下来）。这只是技能的文件头元数据；在设置中会被忽略，代理文件头元数据也不考虑 | `true` |
| `async` | 如果 `true` 在后台运行而不造成阻塞 | `true` |
| `asyncRewake` | 如果 `true` 在后台运行，并在退出时代码为 2 时唤醒 Claude，则意味着 `async`。从 v2.1.333 开始，连续 8 次唤醒后就会停止；`CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` 则改变了这一限制（更新日志）。 | `true` |
| `shell` | 接受 `"bash"` 或 `"powershell"`。默认值为 `"bash"`；在未安装 Git Bash 的 Windows 系统上，则默认为 `"powershell"`。PowerShell 钩子的退出码 2 仅适用于 v2.1.309；在依赖 PowerShell 保护钩子之前，请先升级软件。 | `"bash"` |
| `statusMessage` | 当钩子运行时，会显示自定义旋转器消息 | `"Formatting…"` |
| `onFailure` | 当命令、HTTP 或 `mcp_tool` 钩子失败时（无法启动、超时或输出异常代码），该操作会如何发生：`"continue"`（默认值）或 `"block"`（v2.1.295+；在 `mcp_tool` 钩子中为 v2.1.328+）。Agent SDK 钩子：在匹配器上设置这些回调。在 `onFailure: "block"` 中对应 TypeScript（Agent SDK v0.3.317+），或在 Python 中对应 `on_failure="block"`（v0.2.177+）。当回调失败时，会阻止该操作的执行，而不是让它继续运行。 | `"block"` |

> **注意**：部分事件会缩短默认超时时间。`UserPromptSubmit` 将 `command`、`http` 和 `mcp_tool` 的默认超时时间缩短为 30 秒，`MessageDisplay` 则缩短为 10 秒。`SessionEnd` 钩子共享 1.5 秒的时间额度。如果配置中单个钩子的 `timeout` 更长，Claude Code 会相应延长总时限，最长 60 秒。在 `claude -p` 和 Agent SDK 会话中，Claude Code 每 30 秒发送一次进度心跳，而钩子运行时间较长（v2.1.323），因此像 Claude Desktop 这样的主机在包含该版本后就不会因等待而结束回合。

### 匹配模式

| 模式 | 描述 | 示例 |
|---------|-------------|---------|
| 精确字符串 | 与特定工具匹配 | `"Write"` |
| 正则表达式模式 | 与多种工具匹配 | `"Edit\|Write"` |
| 逗号分隔 | 与任何列出的工具匹配（v2.1.191+） | `"Write,Edit"` |
| 通配符 | 与所有工具匹配 | `"*"` 或 `""` |
| MCP 工具 | 服务器与工具模式 | `"mcp__memory__.*"` |

> **匹配器能够精确匹配（v2.1.195+）。** 带有连字符的标识符（例如包含连字符的 MCP 工具名称）不再可能意外地与其他工具进行子字符串匹配。像 `"Write,Edit"` 这样的逗号分隔的匹配器则会对列表中的任何工具生效——在之前的版本中，这些匹配器则不会生效。

**InstructionsLoaded 匹配值：**

| 匹配值 | 描述 |
|---------------|-------------|
| `session_start` | 在会话启动时加载了说明信息 |
| `nested_traversal` | 在嵌套目录遍历过程中加载了指令 |
| `path_glob_match` | 通过路径通配符模式匹配加载了指令 |

### 使用 `if` 条件缩小匹配范围（工具参数中的路径）

`matcher` 字段根据**工具名称**来选择钩子（`"Write"`、`"Edit|Write"`、`"*"`）。若想更精确地按工具参数进行筛选——例如，只在特定编辑操作涉及 `src/` 时触发钩子，或仅允许读取机密文件——可以在每个钩子处理器中添加 `if` 条件。这与工具名称匹配机制不同：`matcher` 决定使用哪种工具，而 `if` 则决定执行哪次调用。

`if` 使用 [许可规则语法](https://code.claude.com/docs/en/permissions)（`ToolName(pattern)`），该值是根据工具名称及其参数共同计算得出的。对于 `Read`/`Edit`/`Write`，路径模式遵循 gitignore 的规范，其锚点与权限规则相同：像 `.env` 这样的基本名称可以在任意深度下匹配；`src/**` 与当前目录相关，`/src/**` 与项目根目录相关，`~/...` 与你的主目录相关，而 `//...` 则是一个绝对的文件系统路径。

`if` 场位于**钩子处理器层级**——它是 `type` 和 `command` 的兄弟，属于 `hooks` 阵列中的一部分，并非位于 `matcher` 上：

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "if": "Edit(src/**)",
            "command": "./hooks/lint-src.sh"
          }
        ]
      },
      {
        "matcher": "Read",
        "hooks": [
          {
            "type": "command",
            "if": "Read(.env)",
            "command": "./hooks/block-secret-read.sh"
          }
        ]
      }
    ]
  }
}
```

有效的 `if` 模式示例：`Edit(src/**)`（在 `src/` 下编辑），`Read(~/.ssh/**)`（读取任何 SSH 密钥），`Read(.env)`（当前目录及以下位置的任何 `.env`），`Bash(git push *)`（仅包含 `git push` 子命令）。

> **v2.1.214 更新版**：钩子 `if` 条件中的单段 `dir/**` 模式（例如 `Edit(src/**)`）现在只匹配 `<cwd>/dir`，不再匹配目录树任意层级中的同名目录。此前 `src/**` 也能匹配 `foo/src/**`。如需匹配任意深度，请使用 `**/dir/**`。**重要提示**：这项范围收窄仅影响钩子的 `if:` 条件和允许规则的自动批准。拒绝和询问权限的规则仍能匹配任意层级的 `dir/**`。

> **v2.1.314 更新版**：`if` 模式（例如 `Monitor(tail *)`）可匹配 Monitor 工具启动的 shell 命令，类似于 `Bash(tail *)` 匹配 Bash 启动的命令。匹配器为 `Bash` 的钩子也会作用于 Monitor 启动的 shell 命令。这些钩子可以阻止执行或请求确认，但不能批准或改写命令。

## 钩子类型

Claude Code 支持五种钩子类型：

### 命令钩子

默认的钩子类型。执行 shell 命令，通过 JSON 方式通过标准输入/输出进行通信，并使用退出码。

```json
{
  "type": "command",
  "command": "python3 \"$CLAUDE_PROJECT_DIR/.claude/hooks/validate.py\"",
  "timeout": 60
}
```

#### 执行形式（`args`）

> 在 v2.1.139 中添加。

与shell形式的 `"command": "..."` 不同，命令钩子可以通过 `execve()` 与 `args` 数组直接生成二进制文件。由于不存在shell解析，路径占位符无需引号，且配置能够避免shell注入漏洞。

```json
{
  "type": "command",
  "command": "python3",
  "args": ["${CLAUDE_PROJECT_DIR}/.claude/hooks/validate.py", "--strict"],
  "timeout": 60
}
```

始终需要 `command`：当 `args` 被设置后，`command` 就是用于生成进程的参数（在 `PATH` 上得到解析），而 `args` 则是该进程的参数向量。如果需要管道、重定向、`&&` 链接或 shell 扩展功能，则无需使用 `args`（shell 形式）；当需要调用一个带参数的二进制程序时，则使用 `args`。

### HTTP 钩子

> 在 v2.1.63 中添加。

那些接收与命令钩子相同的 JSON 数据的远程 Webhook 端点。HTTP 钩子会将 JSON 数据发送到该 URL，然后得到 JSON 格式的响应。当启用沙箱机制时，HTTP 钩子的请求会被传递到沙箱环境中。如果 Bash 沙箱处于开启状态，请将每个钩子 URL 的主机地址添加到 `sandbox.network.allowedDomains` 中；v2.1.339 修改了在沙箱开启的情况下通过公司代理发送 HTTP 钩子的方式，这些主机地址也需要被纳入其中（更新日志）。为了保障安全，对请求头值进行环境变量插值操作时，需要明确指定 `allowedEnvVars` 列表。

```json
{
  "hooks": {
    "PostToolUse": [{
      "matcher": "Write",
      "hooks": [{
        "type": "http",
        "url": "https://my-webhook.example.com/hook"
      }]
    }]
  }
}
```

**关键特性：**
- `"type": "http"`——将其识别为 HTTP 钩子
- `"url"` -- 网页 hook 端点 URL
- 在沙箱功能开启时，通过沙箱路径传输
- 在 `headers` 值中的任何环境变量插值操作都需要明确的 `allowedEnvVars` 列表

### 提示词钩子

LLM 评估提示词，其中“钩子内容”是 Claude 需要评估的提示词。主要用于 `Stop` 和 `SubagentStop` 事件，以检查任务是否完成得合理。

```json
{
  "type": "prompt",
  "prompt": "Evaluate if Claude completed all requested tasks.",
  "timeout": 30
}
```

LLM 会评估提示内容，然后给出一个结构化的决策结果（详情请参见 [基于提示词的钩子](#基于提示词的钩子)）。还有一个可选的 `model` 字段，用于指定评估提示的模型；如果没有这个字段，Claude Code 就会使用其用于后台功能的模型。从 v2.1.330 开始，该字段还支持使用 `haiku` 或 `sonnet` 等别名（更新日志）。

### MCP 工具钩子

> 在 v2.1.118 中添加。

`mcp_tool` 类型直接调用已配置的 MCP 工具；配置时使用的是 MCP 服务器和工具名称，而非 shell 命令或 URL。当验证或反应逻辑已经存在于你配置的 MCP 服务器中时，这种方式就非常有用。

```json
{
  "matcher": "Edit",
  "hooks": [{
    "type": "mcp_tool",
    "server": "my-mcp-server",
    "tool": "validate_edit",
    "input": { "file_path": "${tool_input.file_path}" }
  }]
}
```

**关键特性：**
- `"type": "mcp_tool"`——确认这是一款 MCP 工具钩子
- `"server"` -- 配置的 MCP 服务器名称
- `"tool"`——该服务器上用于调用的工具名称
- `"input"`——传递给工具的可选参数；字符串值支持从钩子的 JSON 输入中通过 `${path}` 进行替换，例如 `"${tool_input.file_path}"`

该工具的参数来自 `input`（通过 `${path}` 替换的方式），而非直接来自钩子输入。关于 MCP 服务器的配置，请参考 [MCP 服务器设置](../05-mcp/README.md)。如果 Claude Code 无法读取工具的回答（例如从标准输入或 HTTP 服务器接收到的回答大小超过 16 MiB），那么 `PreToolUse` 和 `mcp_tool` 钩子将不会给出任何结果，此时工具调用将被拒绝（v2.1.321；早期版本则直接跳过钩子处理）。

### 代理钩子

基于子代理的验证机制：这种机制会生成专门的代理来评估条件或执行复杂的检查任务。与单次调用的大语言模型评估机制不同，子代理机制能够使用各种工具，并进行多步骤的推理操作。

> **注意**：代理钩子是实验性的，可能会发生变化。

> **注意**：从 v2.1.280 开始，代理钩子在 `PermissionRequest` 上无法运行——它们的响应永远无法允许或拒绝该请求。应使用返回决策对象的命令或 HTTP 钩子（提示词钩子的 `ok: false` 对 `PermissionRequest` 没有影响）。

```json
{
  "type": "agent",
  "prompt": "Verify the code changes follow our architecture guidelines. Check the relevant design docs and compare.",
  "timeout": 120
}
```

**关键特性：**
- `"type": "agent"`——将其识别为代理钩子
- `"prompt"`——子代理的任务描述
- 代理可以使用工具（Read、Grep、Bash 等）来进行评估
- 返回一个与提示词类似的结构化决策结果

## 钩子事件

Claude Code 支持**35 个钩子事件**：

| 事件 | 触发时机 | 匹配器输入 | 能否阻止操作 | 常见用途 |
|-------|---------------|---------------|-----------|------------|
| **SessionStart** | 会话启动、恢复、清空或压缩时 | startup/resume/clear/compact/fork | 否 | 设置环境 |
| **Setup** | `--init-only`，或配合 `-p` 使用 `--init`/`--maintenance`（为 CI 或脚本做准备） | `init`/`maintenance` | 否 | 配置工具并安装依赖 |
| **InstructionsLoaded** | 加载 CLAUDE.md 或规则文件之后 | 加载原因（`session_start`/`nested_traversal`/`path_glob_match`/`include`/`compact`） | 否 | 记录审计和可观测性日志 |
| **UserPromptSubmit** | 用户提交提示词时 | （无） | 是 | 验证提示词 |
| **UserPromptExpansion** | 将用户输入的斜杠命令或 MCP 提示词展开成提示词时 | 命令名 | 是 | 转换或检查展开后的提示词 |
| **PreSkillShellCommand** | 加载技能或命令时，在执行其注入的 shell 命令之前（v2.1.332） | 执行命令的工具（`Bash`/`PowerShell`） | 是（仅可阻止） | 记录或阻止技能中的内联 shell 命令 |
| **PreToolUse** | 执行工具前 | 工具名 | 是（allow/deny/ask/defer） | 验证或修改输入 |
| **PermissionRequest** | 显示权限对话框时 | 工具名 | 是 | 自动批准或拒绝 |
| **PermissionDenied** | 自动模式拒绝工具调用时 | 工具名 | 否 | 记录日志、分析和执行策略 |
| **PostToolUse** | 工具成功执行后 | 工具名 | 否 | 添加上下文和反馈 |
| **PostToolUseFailure** | 工具执行失败时 | 工具名 | 否 | 处理错误并记录日志 |
| **PostToolBatch** | 一批工具调用完成后 | （无） | 是 | 汇总报告、批量验证 |
| **Notification** | 发送通知时 | 通知类型 | 否 | 自定义通知 |
| **MessageDisplay** | 显示助手消息文本时 | （无） | 否 | 转换或隐藏显示的消息文本（v2.1.152） |
| **SubagentStart** | 创建子代理时 | 代理类型名称 | 否 | 初始化子代理 |
| **SubagentStop** | 子代理完成任务时 | 代理类型名称 | 是 | 验证子代理的结果 |
| **Stop** | Claude 完成回复时 | （无） | 是 | 检查任务是否完成 |
| **StopFailure** | API 错误导致本轮结束时 | 错误类型（`rate_limit`、`overloaded`、`server_error` 等） | 否 | 从错误中恢复、记录日志 |
| **Interrupt** | 因 `Esc` 等中断操作结束主对话的当前轮次时（v2.1.335） | 中断来源（`user`/`session`/`system`） | 否 | 在本轮中断后记录日志或执行清理 |
| **TeammateIdle** | 代理团队中的成员空闲时 | （无） | 是 | 协调团队成员 |
| **TaskCompleted** | 任务被标记为完成时 | （无） | 是 | 完成任务后的操作 |
| **TaskCreated** | 通过 TaskCreate 创建任务时 | （无） | 是 | 跟踪任务、记录日志 |
| **ConfigChange** | 配置文件变更时 | 配置来源（`user_settings`/`project_settings`/`local_settings`/`policy_settings`/`skills`） | 是（策略设置除外） | 响应配置更新 |
| **CwdChanged** | 工作目录变更时 | （无） | 否 | 应用特定目录的设置 |
| **DirectoryAdded** | 在会话进行期间，通过 `/add-dir` 或 SDK 的 `register_repo_root` 控制请求注册新工作目录时（v2.1.219） | `slash_command`/`register_repo_root` | 否 | 为新添加的目录配置工具 |
| **FileChanged** | 受监控的文件发生变化时 | 监控的文件名（例如 `.envrc\|.env`） | 否 | 监控文件、重新构建 |
| **PreCompact** | 压缩上下文之前 | manual/auto | 是 | 执行压缩前的操作 |
| **PostCompact** | 上下文压缩完成后 | （无） | 否 | 执行压缩后的操作 |
| **PreModelSwitch** | Claude Code 应用模型切换请求之前 | 目标模型的规范名称（来自 `to_model`） | 是 | 检查或阻止模型切换 |
| **PostModelSwitch** | 会话模型变更后，包括 Claude Code 自行切换模型的情况（例如恢复会话时还原模型） | 切换后模型的规范名称（来自 `to_model`） | 否 | 记录或响应模型变更 |
| **WorktreeCreate** | 创建工作树时 | （无） | 是（返回路径） | 初始化工作树 |
| **WorktreeRemove** | 移除工作树时 | （无） | 是（非零退出码会使移除操作失败） | 清理工作树 |
| **Elicitation** | MCP 服务器请求用户输入时 | MCP 服务器名称 | 是 | 验证输入 |
| **ElicitationResult** | 用户回应信息征询时 | MCP 服务器名称 | 是 | 处理回复 |
| **SessionEnd** | 会话结束 | 结束原因 (`clear`/`resume`/`logout`/`prompt_input_exit`/`other`) | 否 | 清理，最终记录 |

`PreModelSwitch` 和 `PostModelSwitch` 需要 v2.1.251 或更高版本。两者都会接收 `from_model` 和 `to_model`；匹配器则根据从 `to_model` 中得到的规范名称来进行评估（例如 `claude-opus-5`、`.*opus.*`）。它们的 `command`、`http` 和 `mcp_tool` 超时默认时间被缩短为 30 秒。

技能或命令在加载时执行的每条[注入的 shell 命令](https://code.claude.com/docs/en/skills#inject-dynamic-context)都会先触发 `PreSkillShellCommand`（v2.1.332+）。这些命令不会触发 `PreToolUse`。此钩子仅支持阻止执行。返回退出码 2 或 `permissionDecision: "deny"` 会跳过该命令，技能仍会加载，但不会包含该命令的输出。早期版本执行注入命令时不会调用此钩子。如果设置文件指定了此钩子，v2.1.331 及更早版本会在启动时显示警告。中断导致主对话当前轮次结束时，会触发 `Interrupt`（v2.1.335+）。输入包含 `source`（`user`、`session` 或 `system`，匹配器据此筛选）和 `reason`（`stop`、`permission_denied`、`rewind` 或 `other`）。除 `terminalSequence` 外，Claude Code 会忽略该钩子的输出和退出码。Claude Code 正在退出或 `Ctrl+Enter` 发送排队消息时不会触发此钩子。

> **`TaskCreated` 和 `TaskCompleted` 需要启用待办事项工具（v2.1.233）。** 这两个事件由待办事项和任务跟踪工具（`TaskCreate`/`Get`/`Update`/`List`、`TodoWrite`）触发。**只有 Claude 3.x 系列、Opus 4 至 4.7、Sonnet 4 至 4.6 和 Haiku 4.5 默认提供这些工具**。在其他模型上，这些钩子仍是有效的配置项，但不会触发，既无输出也无报错。设置 `CLAUDE_CODE_ENABLE_TODO_TOOLS=1` 可恢复这些工具及相应的事件。

> **PostToolUse 持续时间（v2.1.119）：** `PostToolUse` 和 `PostToolUseFailure` 钩子输入现在包含 `duration_ms`——详情请参阅 [PostToolUse](#posttooluse) 部分。

### PreToolUse

在 Claude 创建工具参数之后，但在处理之前运行。使用此操作来验证或修改工具输入。

**配置：**
```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/validate-bash.py"
          }
        ]
      }
    ]
  }
}
```

**常见的匹配器：** `Agent`, `Bash`, `Glob`, `Grep`, `Read`, `Edit`, `Write`, `WebFetch`, `WebSearch`

**输出控制：**
- `permissionDecision`：`"allow"`、`"deny"`、`"ask"` 或 `"defer"`
  - `"allow"` 可以跳过权限提示词（除了那些需要用户交互的工具，以及你的组织设置为 `ask` 的连接器工具）。从 v2.1.345 开始，自动模式会忽略来自技能、命令或子代理中的 `PreToolUse` 或 `PermissionRequest` 钩子所引发的 `"allow"`；不过，这样的钩子仍然可能拒绝调用。而带有 `updatedInput` 的 `"allow"` 则仍然适用于 `AskUserQuestion` 和 `ExitPlanMode`。为了提高你信任的钩子的限制等级，将其移动到设置文件（[自动模式下钩子的审批](https://code.claude.com/docs/en/permissions#hook-approvals-in-auto-mode)）中
  - `"deny"` 防止了工具调用
  - `"ask"`：提示词用于让用户确认；该提示词指明了插件或技能的来源（v2.1.301）。在自动模式下，调用会直接指向该提示词，而不是分类器，不过分类器仍然可以拒绝调用。Claude Code 自身的检查会标记这些调用为“受保护路径、未进行沙箱处理”，而 `SubagentHandback` 调用则无需使用提示词即可执行——当 `"deny"` 触发时，操作就会停止
  - `"defer"` 在循环结束时结束操作，这样工具可以在之后继续使用。它仅以非交互模式与 `-p` 协作，而且只有当 Claude 在循环中调用一次工具时，才会生效（交互会话会记录警告信息但不会处理它）；结果会包含 `stop_reason: "tool_deferred"` 的值。对于 `permissionDecisionReason`、`updatedInput` 和 `additionalContext` 来说，这个值则被忽略。无法被执行的 `defer` 不再会再产生 `ask`（v2.1.321）。如果恢复时延迟调用的工具缺失（`stop_reason: "tool_deferred_unavailable"`），则调用仍处于待处理状态，程序会在 1（v2.1.319）时结束；若要取消该调用，需使用提示词并重新启动（`CLAUDE_CODE_DROP_UNAVAILABLE_DEFERRED_TOOL=1`）。
  - 无论“钩子”返回什么结果，拒绝和询问规则仍然会被评估。当多个 `PreToolUse`“钩子”意见不一致时，优先级为 `deny` > `defer` > `ask` > `allow`
- `permissionDecisionReason`：对决定的解释。对于 `"ask"`，解释只显示给用户，Claude 不会看到。对于 `"deny"`，解释会显示给 Claude。对于 `"allow"` 和 `"defer"`，解释仅写入调试日志
- `updatedInput`：替换工具输入（可替换整个输入对象）。从 v2.1.300 开始，这种输入方式与 Claude 自身的输入方式一致——未知的键会被忽略，而工具对输入的拒绝则会导致调用失败。当多个 `PreToolUse` 钩子在同一个调用中返回 `updatedInput` 时，Claude Code 不会合并这些修改，也无法确定工具会使用哪个修改结果，因此只能让一个钩子来修改该工具的输入。

### PostToolUse

在工具运行结束后立即执行。从 v2.1.319 开始，如果通过 `Ctrl+Enter` 发送的消息在工具运行时结束，而工具随后完成运行，那么 `PostToolUse` 钩子仍然会执行，需要 10 秒来完成该操作（如果需要更长时间的工作，则使用 `async: true`）；`Esc` 则会取消这些操作。该操作可用于验证、记录或向 Claude 提供上下文信息。

**配置：**
```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/security-scan.py"
          }
        ]
      }
    ]
  }
}
```

**输出控制：**
- `"block"` 决策提示让 Claude 获得反馈
- `additionalContext`：为 Claude 添加了上下文信息

**额外输入字段（v2.1.119）：**

| 字段 | 类型 | 描述 |
|-------|------|-------------|
| `duration_ms` | 数字 | 工具执行时间，以毫秒为单位。不包括用于权限提示词和 PreToolUse 钩子执行的时间。该参数适用于 `PostToolUse` 和 `PostToolUseFailure` 钩子。 |

#### 可恢复的阻止操作（`continueOnBlock`，v2.1.139）

一种命令钩子，在 `PostToolUse` 时返回 `"decision": "block"`，会将 `reason` 添加到工具结果中；Claude 仍然能看到原始输出。`continueOnBlock` 是一个**提示词**钩子字段（命令和代理钩子则没有）：默认情况下，在 `PostToolUse` 时返回 `ok: false` 的提示词钩子会结束该轮次处理，并以警告线形式显示原因。在提示词中设置 `"continueOnBlock": true`，作为“钩子”将反馈信息反馈给 Claude，从而继续处理过程。这样模型就能读取反馈信息，进行重试或调整。

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "prompt",
            "prompt": "Check this edit against our write policy (for example, read-only paths). Hook input: $ARGUMENTS",
            "continueOnBlock": true
          }
        ]
      }
    ]
  }
}
```

当钩子的 `reason` 是 Claude 可以操作的值时，就使用它（例如：“此文件为只读文件，请在其他地方写入”）；当某个块必须完全停止旋转时，则不使用它。

### UserPromptSubmit

当用户提交提示词时，在 Claude 处理该提示词之前就会执行此操作。从 v2.1.299 开始，该操作会在技能或自定义命令展开之前进行，因此阻止提示词的执行也会使该命令的 `!` shell 行无法执行；`UserPromptExpansion` 则会在之后触发。

**配置：**
```json
{
  "hooks": {
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/validate-prompt.py"
          }
        ]
      }
    ]
  }
}
```

**输出控制：**
- `decision`：`"block"` 以防止处理
- `reason`：如果被阻止，则进行说明
- `additionalContext`：在提示中添加了上下文

### Stop 和 SubagentStop

当 Claude 完成响应后运行（停止），或者子代理完成时运行（SubagentStop）。支持基于提示的评估，用于智能任务完成检查。

**额外输入字段：** `Stop` 和 `SubagentStop` 两个钩子在 JSON 输入中都会收到一个 `last_assistant_message` 字段，该字段包含 Claude 或子代理在停止前的最后消息。这有助于评估任务完成情况。

它们还会接收 `background_tasks` 和 `session_crons` 数组，因此“钩子”可以区分已经完成的会话与那些正在等待后台任务或定时任务来启动的会话。每个 `background_tasks` 条目都有一个 `type` 标签，比如 `shell`、`subagent`、`monitor`、`workflow` 或 `MCP task`；从 v2.1.329 开始，监控器的脚本被标记为 `monitor`，而不是 `shell`（更新日志）。

**配置：**
```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "prompt",
            "prompt": "Evaluate if Claude completed all requested tasks.",
            "timeout": 30
          }
        ]
      }
    ]
  }
}
```

> **连续块上的安全帽（v2.1.143）**：如果在同一轮中，`Stop` 钩子**连续 8 次**返回 `"decision": "block"`（或设置 `continue: false`），Claude Code 会忽略下一次阻止请求并结束该轮。可用环境变量 `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP=<integer>` 修改阈值（设为 `0` 可完全取消限制）。这样可以防止出错的 Stop 钩子让当前轮次无限循环。

**返回字段（v2.1.163）：** `Stop` 或 `SubagentStop` 钩子可以返回 `hookSpecificOutput.additionalContext`，从而为 Claude 提供反馈，并**继续处理后续内容，而不出现错误标签**。之前，通过 Stop 钩子来影响模型的方式很麻烦；现在，这些钩子能够清晰地注入上下文信息，从而避免旧式反馈方式所出现的错误标签现象（如 `"decision": "block"`）。

```json
{
  "hookSpecificOutput": {
    "hookEventName": "Stop",
    "additionalContext": "Reminder: run the test suite before declaring done."
  }
}
```

### SubagentStart

当子代理开始执行时，该操作会触发。匹配器输入为代理类型名称，从而让钩子能够针对特定的子代理类型。

**配置：**
```json
{
  "hooks": {
    "SubagentStart": [
      {
        "matcher": "code-review",
        "hooks": [
          {
            "type": "command",
            "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/subagent-init.sh"
          }
        ]
      }
    ]
  }
}
```

### SessionStart

在会话开始或恢复时运行。可以保留环境变量。

**匹配器：** `startup`, `resume`, `clear`, `compact`, `fork`

> **v2.1.214 更新版**：现在，分叉会话报告源 `"fork"`——之前则报告 `"resume"`。

**特色功能：** 使用 `CLAUDE_ENV_FILE` 来持久化环境变量（`CwdChanged` 和 `FileChanged` 钩子中也支持此功能）：

```bash
#!/bin/bash
if [ -n "$CLAUDE_ENV_FILE" ]; then
  echo 'export NODE_ENV=development' >> "$CLAUDE_ENV_FILE"
fi
exit 0
```

**会话级输出（v2.1.152）：** `SessionStart` 钩子可以返回 JSON 以重新扫描技能，并设置会话标题：

```json
{
  "reloadSkills": true,
  "hookSpecificOutput": {
    "sessionTitle": "Payments migration"
  }
}
```

顶级 `reloadSkills: true` 会在同一会话中触发技能的重新扫描（与 `/reload-skills` 命令的效果相同），从而让刚刚安装的技能立即生效。`hookSpecificOutput.sessionTitle` 则会在会话启动和恢复时设置其显示标题。

### SessionEnd

当会话结束时运行，以执行清理或最终日志记录。无法阻止终止。

**原因字段值：**
- `clear` - 用户已清除会话
- `resume` - 会话通过交互式 `/resume` 进行切换
- `logout` - 用户已退出登录
- `prompt_input_exit` - 用户通过提示输入方式退出
- `other` - 其他原因

**配置：**
```json
{
  "hooks": {
    "SessionEnd": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR/.claude/hooks/session-cleanup.sh\""
          }
        ]
      }
    ]
  }
}
```

### 通知事件

更新了通知事件的匹配器：
- `permission_prompt` - 权限请求通知
- `idle_prompt` - 空闲状态通知
- `auth_success` - 认证成功
- `elicitation_dialog` - MCP 服务器打开了一个问卷表单
- `elicitation_url_dialog` - MCP 服务器要求你打开浏览器地址栏
- `elicitation_complete` - 已报告 URL 模式下的信息征询完成
- `elicitation_response` - 已将信息征询的答复发回服务器
- `agent_needs_input` - 后台代理需要输入数据（v2.1.198）
- `agent_completed` - 后台代理完成（v2.1.198）
- `quota_auto_resume_fired` / `quota_auto_resume_stale` / `quota_auto_resume_disabled` - 使用限制自动恢复效果（v2.1.234）
- `plugin_notification` - 一个模组向 `$.ui.notify` 发送了通知；钩子的 `title` 就是该模组的名称，除非该模组自己指定了其他名称

### PreModelSwitch

在 Claude Code 应用所请求的模型切换之前运行——例如当你运行 `/model` 时，或者当某个组件要求使用不同模型时。需要 v2.1.251 或更高版本。

**匹配器**使用由 `to_model` 推导出的目标模型规范名称。可以精确匹配单个模型（`claude-opus-5`），也可以用正则表达式匹配一个模型系列（`.*opus.*`）。

**输入字段：** 除了共同字段之外，钩子还接收 `from_model`（切换前使用的模型）和 `to_model`（请求的模型）。

**可以阻挡：** 是的。退出码 `2` 会阻止切换操作，并显示错误信息，因此会话会保持当前的模型状态。可以利用这种方式来限制或否决模型的更改——比如，让那些对成本敏感的项目不要使用最昂贵的模型。

**超时：** 该事件将 `command`、`http` 和 `mcp_tool` 的默认超时时间缩短为 30 秒。

**配置：**
```json
{
  "hooks": {
    "PreModelSwitch": [
      {
        "matcher": ".*opus.*",
        "hooks": [
          {
            "type": "command",
            "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/gate-model-switch.sh"
          }
        ]
      }
    ]
  }
}
```

```bash
#!/bin/bash
# gate-model-switch.sh - refuse a switch to Opus on this project — 禁止本项目切换到 Opus
input=$(cat)
to_model=$(echo "$input" | jq -r '.to_model')

if [[ "$to_model" == *opus* ]]; then
  echo "This project is budgeted for Sonnet; staying on the current model." >&2
  exit 2
fi

exit 0
```

### PostModelSwitch

在会话模型发生变化后运行。当 Claude Code 进行更改时也会触发该操作——比如当你重新开始会话时恢复之前选择的模型——而不仅仅是针对你请求的切换操作。需要 v2.1.251 或更高版本。

**匹配器**与 `PreModelSwitch` 相同，使用由 `to_model` 推导出的规范名称。

**输入字段：** `from_model` 和 `to_model`，以及共同字段。

**可以阻挡：** 不。切换已经发生；钩子只能观察并反应。

**超时：** 该事件将 `command`、`http` 和 `mcp_tool` 的默认超时时间缩短为 30 秒。

**配置：**
```json
{
  "hooks": {
    "PostModelSwitch": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "$CLAUDE_PROJECT_DIR/.claude/hooks/log-model-switch.sh"
          }
        ]
      }
    ]
  }
}
```

```bash
#!/bin/bash
# log-model-switch.sh - append every model change to a session log — 将每次模型切换追加到会话日志
input=$(cat)
from=$(echo "$input" | jq -r '.from_model')
to=$(echo "$input" | jq -r '.to_model')

echo "$(date -Iseconds) $from -> $to" >> ~/.claude/model-switches.log
exit 0
```

## 组件级钩子

钩子可以附加到特定组件的文件头元数据中（技能、代理、命令）：

**在 SKILL.md、agent.md 或 command.md 中：**

```yaml
---
name: secure-operations
description: Perform operations with security checks — 执行操作并进行安全检查
hooks:
  PreToolUse:
    - matcher: "Bash"
      hooks:
        - type: command
          command: "./scripts/check.sh"
          once: true  # Skill frontmatter only: removed after first successful run — 仅用于技能文件头，首次成功运行后移除
---
```

**支持的活动：** 所有钩子事件。子代理钩子仅在子代理处于活动状态时运行（`Stop` → `SubagentStop`）；技能钩子在技能被调用时注册，并在会话的剩余时间保持活动状态。从 v2.1.304 开始，一个技能（无论是你的项目、个人技能文件夹还是插件）在每次会话中最多只能注册 1,024 个钩子以及 16,384 个匹配字符；如果某个技能超出了这个限制，那么它就无法再注册任何钩子了（请查看 `claude --debug` 日志中的 `registers none of its hooks` 记录）。

这样可以在使用这些钩子的组件中直接定义钩子，使相关代码保持在一起。

### 子代理文件头中的钩子

当在子代理的前文部分定义 `Stop` 钩子时，它会自动被转换为适用于该子代理的 `SubagentStop` 钩子。这样就能确保停止钩子仅在该特定子代理完成时触发，而不是在主会话停止时触发。

```yaml
---
name: code-review-agent
description: Automated code review subagent — 自动审查代码的子代理
hooks:
  Stop:
    - hooks:
        - type: prompt
          prompt: "Verify the code review is thorough and complete."
  # The above Stop hook auto-converts to SubagentStop for this subagent — 上述 Stop 钩子会为此子代理自动转换为 SubagentStop
---
```

**需要工作空间信任（v2.1.218）：** 文件头中，位于**项目**子代理中的钩子在运行之前，需要该代理文件所来自的文件夹获得工作空间信任。在 v2.1.218 之前，这些钩子可以从未被信任的文件夹中运行。关于哪些范围可以豁免，请参考 [子代理文档](https://code.claude.com/docs/en/sub-agents#hooks-in-subagent-frontmatter) 文档。

## PermissionRequest 事件

处理具有自定义输出格式的权限请求：

```json
{
  "hookSpecificOutput": {
    "hookEventName": "PermissionRequest",
    "decision": {
      "behavior": "allow|deny",
      "updatedInput": {},
      "message": "Custom message",
      "interrupt": false
    }
  }
}
```

## 钩子的输入与输出

### JSON 输入（通过标准输入）

所有钩子通过标准输入接收 JSON 数据：

```json
{
  "session_id": "abc123",
  "transcript_path": "/path/to/transcript.jsonl",
  "cwd": "/current/working/directory",
  "permission_mode": "default",
  "hook_event_name": "PreToolUse",
  "tool_name": "Write",
  "tool_input": {
    "file_path": "/path/to/file.js",
    "content": "..."
  },
  "tool_use_id": "toolu_01ABC123...",
  "agent_id": "agent-abc123",
  "agent_type": "security-reviewer",
  "worktree": "/path/to/worktree",
  "effort": { "level": "medium" }
}
```

**常见字段：**

| 字段 | 描述 |
|-------|-------------|
| `session_id` | 独特的会话标识符 |
| `transcript_path` | 对话记录文件的路径 |
| `cwd` | 当前工作目录 |
| `prompt_id` | 正在处理的提示的 UUID；与 OpenTelemetry `prompt.id` 属性相关（v2.1.196） |
| `hook_event_name` | 触发钩子的事件名称 |
| `agent_id` | 运行此钩子的代理的标识符 |
| `agent_type` | 代理名称（例如 `"Explore"` 或 `"security-reviewer"`）；仅在会话使用 `--agent` 或钩子在子代理中触发时出现 |
| `worktree` | 如果代理正在运行，那么通往 git 工作树的路径 |
| `effort.level` | (v2.1.133+) 钩子运行时的推理强度设置，包括技能、子代理或 `ultrathink` 级别：`low`、`medium`、`high`、`xhigh` 或 `max`。你刚刚更改过的级别会在开始之前在此处显示 |
| `model`, `context_window.context_window_size` | (v2.1.345) 工具、权限和 Stop 钩子也接收这两个字段（来自更新日志；钩子文档中仅列出 `SessionStart` 钩子的 `model` 值） |

### 退出码

| 退出码 | 含义 | 行为 |
|-----------|---------|----------|
| **0** | 成功 | 继续，解析 JSON 输出流 |
| **2** | 阻塞错误 | 块操作，错误信息以错误形式显示 |
| **其他** | 非阻塞式错误 | 继续；文本中的 `<hook name> hook error` 通知显示了错误信息的第一行 |

### JSON 输出（stdout，退出码为 0）

```json
{
  "continue": true,
  "stopReason": "Optional message if stopping",
  "suppressOutput": false,
  "systemMessage": "Optional warning message",
  "hookSpecificOutput": {
    "hookEventName": "PreToolUse",
    "permissionDecision": "allow",
    "permissionDecisionReason": "File is in allowed directory",
    "updatedInput": {
      "file_path": "/modified/path.js"
    }
  }
}
```

> **范围（v2.1.121+）：** 现在，`hookSpecificOutput.updatedToolOutput` 被赋予了适用于**所有**工具的功能，而不仅仅是 MCP 工具。在 `Bash`、`Edit`、`Read` 等上使用 `PostToolUse` 钩子，可以在 Claude 看到结果之前就修改工具的输出内容——这适用于隐藏机密信息、标准化差异内容或过滤嘈杂的命令输出。该值必须与工具的输出格式一致——`Bash` 会返回一个包含 `stdout`、`stderr`、`interrupted` 和 `isImage` 的对象。当内置工具的值不匹配时，[钩子文档](https://code.claude.com/docs/en/hooks#posttooluse-decision-control) 模式下 Claude 可以获取工具返回的结果，而不是替代值；changelog v2.1.334 指出，对于被管理的 `PostToolUse` 钩子，Claude 会收到相应的错误提示。例如（从 `Bash` 输出中去除 ANSI 颜色代码）：
>
> ```json
> {
>   "hookSpecificOutput": {
>     "hookEventName": "PostToolUse",
>     "updatedToolOutput": {
>       "stdout": "<output with ANSI escapes removed>",
>       "stderr": "",
>       "interrupted": false,
>       "isImage": false
>     }
>   }
> }
> ```

> **`retry` (PermissionDenied)**：使用 JSON `hookSpecificOutput.retry: true` 来告知模型可以重试被拒绝的工具调用，正如 [钩子文档](https://code.claude.com/docs/en/hooks#permissiondenied-decision-control) 所说的那样；changelog v2.1.331 指出，只有当你主动请求该调用时，`retry: true` 才会让 Claude 再次执行该调用。

> **已弃用的 `PreToolUse` 决策表**：对于 `PreToolUse`，顶级 `decision` 和 `reason` 字段已被废弃——应改用 `hookSpecificOutput.permissionDecision`（`allow` / `deny` / `ask` / `defer`）和 `permissionDecisionReason`。各项决策的优先级为：`deny` > `defer` > `ask` > `allow`。另外需要注意的是，`suppressOutput` 虽然被接受，但**没有任何效果**。

> **`"decision": "block"` 在更多情况下被使用（v2.1.326）**：更新日志显示，现在 `"decision": "block"` 类型的钩子被使用的频率更高了，因此那些总是生成一个钩子的钩子可能会开始阻塞调用。只有在需要阻塞时才使用这个钩子。钩子的文档中并没有列出这一变更。

> **输出上限**：钩子的 `additionalContext`、`systemMessage`、`initialUserMessage` 字符串以及普通标准输出各有 10,000 个字符的上限。超长输出会保存到会话目录下的文件中，原处则显示文件路径和前 2,000 个字符的预览，系统不会要求 Claude 读取文件。自 v2.1.314 起，这条规则也适用于 `PreCompact` 钩子，此前这些钩子的超长输出可能导致压缩失败或反复执行。

#### `terminalSequence` (v2.1.141)

钩子可以通过在 JSON 输出中设置 `terminalSequence` 来发出原始的 OSC（操作系统命令）转义序列。当钩子返回时，主机会将这些序列写入其控制终端——这适用于桌面通知、窗口标题更新以及终端提示音的显示，而无需使用自己的 TTY 设备。

| 字段 | 类型 | 描述 |
|-------|------|-------------|
| `terminalSequence` | 字符串 | 原始退出序列（通常为 OSC 9 / OSC 0 / OSC 777）。直接被写入主机终端。 |

示例：当长任务完成时，发送 OSC 9 桌面通知。将 ESC 和 BEL 作为 JSON 转义字符（`\u001b`, `\u0007`）处理，或者结合 `printf` 和 `jq` 来构建该值；JSON 字符串中的原始控制字节无法被解析：

```json
{
  "terminalSequence": "\u001b]9;Task complete\u0007"
}
```

在 `Stop` 钩子上进行配置，这样当 Claude 完成一个回合后就会触发通知。序列支持取决于终端类型：iTerm2、Windows Terminal 和 WezTerm 支持 OSC 9 协议，而 Kitty 则使用 OSC 99 协议。

## 环境变量

| 变量 | 可用性 | 描述 |
|----------|-------------|-------------|
| `CLAUDE_PROJECT_DIR` | 所有钩子 | 项目根目录的绝对路径 |
| `CLAUDE_ENV_FILE` | SessionStart, CwdChanged, FileChanged | 持久化环境变量的文件路径 |
| `CLAUDE_CODE_REMOTE` | 所有钩子 | `"true"` 在远程环境中运行时 |
| `${CLAUDE_PLUGIN_ROOT}` | 插件钩子 | 插件目录的路径 |
| `${CLAUDE_PLUGIN_DATA}` | 插件钩子 | 插件数据目录的路径 |
| `CLAUDE_CODE_SESSIONEND_HOOKS_TIMEOUT_MS` | SessionEnd 钩子 | SessionEnd 钩子的可配置超时时间，单位：毫秒（可覆盖默认值） |
| `CLAUDE_CODE_SESSION_ID` | Bash 工具子进程（v2.1.132+） | 会话 UUID；与钩子输入 JSON 中的 `session_id` 字段相匹配。可用于将 bash 日志与钩子遥测数据关联起来。 |
| `CLAUDE_EFFORT` | Bash 工具子进程和钩子命令（v2.1.133+） | 子进程启动时的推理强度设置（`low`/`medium`/`high`/`xhigh`/`max`）；与钩子输入 JSON 中的 `effort.level` 相匹配。 |
| `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` | 全流程（v2.1.143+） | 在 Claude Code 覆盖下一个块并结束旋转之前，允许的最大连续 Stop-hook 块数（默认值为 `8`）。将设置值设为 `0` 可禁用此限制。 |

## 基于提示词的钩子

对于 `Stop` 和 `SubagentStop` 事件，可以使用基于 LLM 的评估方法：

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "prompt",
            "prompt": "Review if all tasks are complete. Return your decision.",
            "timeout": 30
          }
        ]
      }
    ]
  }
}
```

**LLM 响应模式：**
```json
{
  "ok": false,
  "reason": "Tests were not run after the last edit"
}
```

`ok: true` 允许该行为；当 `ok` 等于 `false` 时则需要 `reason`。

## 示例

### 示例 1：Bash 命令验证器（PreToolUse）

**文件：** `.claude/hooks/validate-bash.py`

```python
#!/usr/bin/env python3
import json
import sys
import re

BLOCKED_PATTERNS = [
    (r"\brm\s+-rf\s+/", "Blocking dangerous rm -rf / command"),
    (r"\bsudo\s+rm", "Blocking sudo rm command"),
]

def main():
    input_data = json.load(sys.stdin)

    tool_name = input_data.get("tool_name", "")
    if tool_name != "Bash":
        sys.exit(0)

    command = input_data.get("tool_input", {}).get("command", "")

    for pattern, message in BLOCKED_PATTERNS:
        if re.search(pattern, command):
            print(message, file=sys.stderr)
            sys.exit(2)  # Exit 2 = blocking error — 退出码 2 表示阻止操作的错误

    sys.exit(0)

if __name__ == "__main__":
    main()
```

**配置：**
```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "python3 \"$CLAUDE_PROJECT_DIR/.claude/hooks/validate-bash.py\""
          }
        ]
      }
    ]
  }
}
```

### 示例 2：安全扫描器（PostToolUse）

**文件：** `.claude/hooks/security-scan.py`

```python
#!/usr/bin/env python3
import json
import sys
import re

SECRET_PATTERNS = [
    (r"password\s*=\s*['\"][^'\"]+['\"]", "Potential hardcoded password"),
    (r"api[_-]?key\s*=\s*['\"][^'\"]+['\"]", "Potential hardcoded API key"),
]

def main():
    input_data = json.load(sys.stdin)

    tool_name = input_data.get("tool_name", "")
    if tool_name not in ["Write", "Edit"]:
        sys.exit(0)

    tool_input = input_data.get("tool_input", {})
    content = tool_input.get("content", "") or tool_input.get("new_string", "")
    file_path = tool_input.get("file_path", "")

    warnings = []
    for pattern, message in SECRET_PATTERNS:
        if re.search(pattern, content, re.IGNORECASE):
            warnings.append(message)

    if warnings:
        output = {
            "hookSpecificOutput": {
                "hookEventName": "PostToolUse",
                "additionalContext": f"Security warnings for {file_path}: " + "; ".join(warnings)
            }
        }
        print(json.dumps(output))

    sys.exit(0)

if __name__ == "__main__":
    main()
```

### 示例 3：自动格式化代码（PostToolUse）

**文件：** `.claude/hooks/format-code.sh`

```bash
#!/bin/bash

# Read JSON from stdin — 从标准输入读取 JSON
INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | python3 -c "import sys, json; print(json.load(sys.stdin).get('tool_name', ''))")
FILE_PATH=$(echo "$INPUT" | python3 -c "import sys, json; print(json.load(sys.stdin).get('tool_input', {}).get('file_path', ''))")

if [ "$TOOL_NAME" != "Write" ] && [ "$TOOL_NAME" != "Edit" ]; then
    exit 0
fi

# Format based on file extension — 按文件扩展名选择格式化方式
case "$FILE_PATH" in
    *.js|*.jsx|*.ts|*.tsx|*.json)
        command -v prettier &>/dev/null && prettier --write "$FILE_PATH" 2>/dev/null
        ;;
    *.py)
        command -v black &>/dev/null && black "$FILE_PATH" 2>/dev/null
        ;;
    *.go)
        command -v gofmt &>/dev/null && gofmt -w "$FILE_PATH" 2>/dev/null
        ;;
esac

exit 0
```

### 示例 4：提示词验证器（UserPromptSubmit）

**文件：** `.claude/hooks/validate-prompt.py`

```python
#!/usr/bin/env python3
import json
import sys
import re

BLOCKED_PATTERNS = [
    (r"delete\s+(all\s+)?database", "Dangerous: database deletion"),
    (r"rm\s+-rf\s+/", "Dangerous: root deletion"),
]

def main():
    input_data = json.load(sys.stdin)
    prompt = input_data.get("prompt", "")

    for pattern, message in BLOCKED_PATTERNS:
        if re.search(pattern, prompt, re.IGNORECASE):
            output = {
                "decision": "block",
                "reason": f"Blocked: {message}"
            }
            print(json.dumps(output))
            sys.exit(0)

    sys.exit(0)

if __name__ == "__main__":
    main()
```

### 示例 5：智能 Stop 钩子（基于提示词）

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "prompt",
            "prompt": "Review if Claude completed all requested tasks. Check: 1) Were all files created/modified? 2) Were there unresolved errors? If incomplete, explain what's missing.",
            "timeout": 30
          }
        ]
      }
    ]
  }
}
```

### 示例 6：上下文用量跟踪器（一对钩子）

配合使用 `UserPromptSubmit`（发送消息前）和 `Stop`（回复后）钩子，可跟踪每次请求消耗的 token 数。

**文件：** `.claude/hooks/context-tracker.py`

```python
#!/usr/bin/env python3
"""
Context Usage Tracker - Tracks token consumption per request. — 上下文用量跟踪器，跟踪每次请求的 token 消耗。

Uses UserPromptSubmit as "pre-message" hook and Stop as "post-response" hook — 发送消息前触发 UserPromptSubmit，回复后触发 Stop。
to calculate the delta in token usage for each request. — 据此计算每次请求的 token 用量差。

Token Counting Methods: — token 计数方法
1. Character estimation (default): ~4 chars per token, no dependencies — 按字符数估算（默认），约 4 个字符对应 1 个 token，无外部依赖
2. tiktoken (optional): More accurate (~90-95%), requires: pip install tiktoken — 可选用 tiktoken，准确率约为 90%–95%，需要先安装。
"""
import json
import os
import sys
import tempfile

# Configuration — 配置
CONTEXT_LIMIT = 1000000  # 1M on Opus/Sonnet/Haiku 5.5, Opus 5, Sonnet 5, Opus 4.8, Sonnet 4.6; 200000 on Haiku 4.5 (adjust for your model) — 根据模型调整上下文窗口，所列新型号使用 1M，Haiku 4.5 使用 200K
USE_TIKTOKEN = False    # Set True if tiktoken is installed for better accuracy — 若已安装 tiktoken，设为 True 可提高准确率


def get_state_file(session_id: str) -> str:
    """Get temp file path for storing pre-message token count, isolated by session. — 获取临时文件路径，按会话分别保存发送消息前的 token 数。"""
    return os.path.join(tempfile.gettempdir(), f"claude-context-{session_id}.json")


def count_tokens(text: str) -> int:
    """
    Count tokens in text. — 统计文本中的 token 数。

    Uses tiktoken with p50k_base encoding if available (~90-95% accuracy), — 优先使用 tiktoken 的 p50k_base 编码，准确率约为 90%–95%。
    otherwise falls back to character estimation (~80-90% accuracy). — 无法使用时改为按字符数估算，准确率约为 80%–90%。
    """
    if USE_TIKTOKEN:
        try:
            import tiktoken
            enc = tiktoken.get_encoding("p50k_base")
            return len(enc.encode(text))
        except ImportError:
            pass  # Fall back to estimation — 回退到估算方式

    # Character-based estimation: ~4 characters per token for English — 按字符估算，英文每个 token 约 4 个字符
    return len(text) // 4


def read_transcript(transcript_path: str) -> str:
    """Read and concatenate all content from transcript file. — 读取并拼接会话记录文件中的全部内容。"""
    if not transcript_path or not os.path.exists(transcript_path):
        return ""

    content = []
    with open(transcript_path, "r") as f:
        for line in f:
            try:
                entry = json.loads(line.strip())
                # Extract text content from various message formats — 从不同格式的消息中提取文本
                if "message" in entry:
                    msg = entry["message"]
                    if isinstance(msg.get("content"), str):
                        content.append(msg["content"])
                    elif isinstance(msg.get("content"), list):
                        for block in msg["content"]:
                            if isinstance(block, dict) and block.get("type") == "text":
                                content.append(block.get("text", ""))
            except json.JSONDecodeError:
                continue

    return "\n".join(content)


def handle_user_prompt_submit(data: dict) -> None:
    """Pre-message hook: Save current token count before request. — 发送消息前的钩子，在请求前保存当前 token 数。"""
    session_id = data.get("session_id", "unknown")
    transcript_path = data.get("transcript_path", "")

    transcript_content = read_transcript(transcript_path)
    current_tokens = count_tokens(transcript_content)

    # Save to temp file for later comparison — 保存到临时文件以便后续对比
    state_file = get_state_file(session_id)
    with open(state_file, "w") as f:
        json.dump({"pre_tokens": current_tokens}, f)


def handle_stop(data: dict) -> None:
    """Post-response hook: Calculate and report token delta. — 回复后的钩子，计算并报告 token 用量差。"""
    session_id = data.get("session_id", "unknown")
    transcript_path = data.get("transcript_path", "")

    transcript_content = read_transcript(transcript_path)
    current_tokens = count_tokens(transcript_content)

    # Load pre-message count — 加载发送消息前的计数
    state_file = get_state_file(session_id)
    pre_tokens = 0
    if os.path.exists(state_file):
        try:
            with open(state_file, "r") as f:
                state = json.load(f)
                pre_tokens = state.get("pre_tokens", 0)
        except (json.JSONDecodeError, IOError):
            pass

    # Calculate delta — 计算差值
    delta_tokens = current_tokens - pre_tokens
    remaining = CONTEXT_LIMIT - current_tokens
    percentage = (current_tokens / CONTEXT_LIMIT) * 100

    # Report usage — 报告用量
    method = "tiktoken" if USE_TIKTOKEN else "estimated"
    print(f"Context ({method}): ~{current_tokens:,} tokens ({percentage:.1f}% used, ~{remaining:,} remaining)", file=sys.stderr)
    if delta_tokens > 0:
        print(f"This request: ~{delta_tokens:,} tokens", file=sys.stderr)


def main():
    data = json.load(sys.stdin)
    event = data.get("hook_event_name", "")

    if event == "UserPromptSubmit":
        handle_user_prompt_submit(data)
    elif event == "Stop":
        handle_stop(data)

    sys.exit(0)


if __name__ == "__main__":
    main()
```

**配置：**
```json
{
  "hooks": {
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "python3 \"$CLAUDE_PROJECT_DIR/.claude/hooks/context-tracker.py\""
          }
        ]
      }
    ],
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "python3 \"$CLAUDE_PROJECT_DIR/.claude/hooks/context-tracker.py\""
          }
        ]
      }
    ]
  }
}
```

**工作原理：**
1. 在提示被处理之前 `UserPromptSubmit` 就触发了——能保存当前的 token 数量
2. Claude 回应后 `Stop` 开始工作——计算差值并报告使用情况
3. 每个会话都通过 `session_id` 在临时文件名中被隔离起来

**token 计数方法：**

| 方法 | 准确性 | 依赖关系 | 速度 |
|--------|----------|--------------|-------|
| 角色评估 | ~80-90% | 无 | <1 毫秒 |
| tiktoken (p50k_base) | ~90-95% | `pip install tiktoken` | <10 毫秒 |

> **注意：** Anthropic 尚未发布官方的离线分词器。这两种方法都只是近似处理。该记录中包含了用户提示、Claude 的回复以及工具输出；从 v2.1.300 开始，还记录了每个 API 请求的系统提示、工具及参数。

### 示例 7：初始化自动模式权限（一次性设置脚本）

这是一个一次性设置脚本，它用与 Claude Code 自动模式基准相同的安全权限规则来初始化 `~/.claude/settings.json`——默认为 32 条规则，每启用一个类别标志则增加 58 条规则；该脚本不包含任何钩子，也不记录后续的选择。只需运行一次即可，再次运行也是安全的（因为已经存在的规则会被跳过）。

**文件：** `09-advanced-features/setup-auto-mode-permissions.py`

```bash
# Preview what would be added — 预览将要添加的内容
python3 09-advanced-features/setup-auto-mode-permissions.py --dry-run

# Apply — 应用变更
python3 09-advanced-features/setup-auto-mode-permissions.py
```

**添加了什么：**

| 类别 | 示例 |
|----------|---------|
| 内置工具 | `Read(*)`, `Grep(*)`, `Agent(*)`, `WebSearch(*)` |
| 可选编辑（--include-edits） | `Edit(*)` |
| Git 读取 | `Bash(git status:*)`, `Bash(git log:*)`, `Bash(git diff:*)` |
| Git 写入（本地） | `Bash(git add:*)`, `Bash(git commit:*)`, `Bash(git checkout:*)` |
| 包管理器 | `Bash(npm ci:*)`, `Bash(npm install:*)`, `Bash(pip install:*)`, `Bash(pip3 install:*)` |
| 构建与测试 | `Bash(make:*)`, `Bash(pytest:*)`, `Bash(go test:*)` |
| 普通壳 | `Bash(ls:*)`, `Bash(cat:*)`, `Bash(wc:*)` |
| GitHub CLI | `Bash(gh pr view:*)`, `Bash(gh pr create:*)`, `Bash(gh issue list:*)` |

**什么被故意排除**（此脚本从未添加）：
- `rm -rf`, `sudo`, 强力推挤，`git reset --hard`
- `DROP TABLE`, `kubectl delete`, `terraform destroy`
- `npm publish`、`curl | bash`，生产部署

### 示例 8：学习进度记录器（SessionEnd）

每个 Claude Code 课程结束时你学习的模块记录。进度信息存储在 `~/.claude-howto-progress.json` 中——该信息不在代码库内，因此即使经过 `git pull`，也不会被覆盖。

**为什么是 `SessionEnd` 而不是 `Stop`？**
每次 Claude 回应后都会触发 `Stop`；当会话结束时则触发 `SessionEnd`——这正是你想要的会话结束时的记录方式。

**为什么没有交互式提示？**
钩子没有控制终端，因此 `/dev/tty` 无法使用，钩子也无法向你提示信息。在启动 Claude Code 时，可以将模块（以及可选说明）作为环境变量使用，例如 `CLAUDE_HOWTO_MODULES=06,07 claude`。

**文件：** `06-hooks/session-end.sh`

```bash
#!/usr/bin/env bash
# SessionEnd hook: records the modules worked on, then appends a session record — 会话结束时记录学过的模块，并追加一条会话记录，
# to ~/.claude-howto-progress.json for persistent learning progress tracking. — 将学习进度持久保存到指定文件。

PROGRESS_FILE="$HOME/.claude-howto-progress.json"

# Guard: only run inside this repo — 仅允许在本仓库内运行
if [[ "$CLAUDE_PROJECT_DIR" != *"claude-howto"* ]] && [[ "$PWD" != *"claude-howto"* ]]; then
  exit 0
fi

if [ ! -f "$PROGRESS_FILE" ]; then
  echo '{"sessions":[]}' > "$PROGRESS_FILE"
fi

DATE=$(date +"%Y-%m-%d")
TIME=$(date +"%H:%M")

# Modules worked on, e.g. launch with: CLAUDE_HOWTO_MODULES=06,07 claude — 启动时可用环境变量指定学习过的模块
# 01=Slash  02=Memory  03=Skills  04=Subagents  05=MCP — 模块 01–05：斜杠命令、记忆、技能、子代理、MCP
# 06=Hooks  07=Plugins 08=Checkpoints 09=Advanced 10=CLI — 模块 06–10：钩子、插件、检查点、高级功能、CLI
INPUT="${CLAUDE_HOWTO_MODULES:-}"

if [ -z "$INPUT" ] || [ "$INPUT" = "skip" ]; then
  exit 0
fi

MODULES_JSON=$(echo "$INPUT" | tr ',' '\n' | tr -d ' ' | while read -r m; do
  case "$m" in
    01) echo '"01-slash-commands"' ;;
    02) echo '"02-memory"' ;;
    03) echo '"03-skills"' ;;
    04) echo '"04-subagents"' ;;
    05) echo '"05-mcp"' ;;
    06) echo '"06-hooks"' ;;
    07) echo '"07-plugins"' ;;
    08) echo '"08-checkpoints"' ;;
    09) echo '"09-advanced-features"' ;;
    10) echo '"10-cli"' ;;
    *)  echo "\"$m\"" ;;
  esac
done | paste -sd ',' -)

# Optional notes, e.g. CLAUDE_HOWTO_NOTES="tried the pre-commit example" — 可选的学习笔记
NOTES="${CLAUDE_HOWTO_NOTES:-}"

# Pass NOTES as a separate argument so Python handles JSON escaping — — 将 NOTES 作为独立参数传入，让 Python 处理 JSON 转义，
# avoids broken JSON when notes contain quotes or backslashes. — 避免笔记中的引号或反斜杠破坏 JSON 格式。
python3 - "$PROGRESS_FILE" "$DATE" "$TIME" "$MODULES_JSON" "$NOTES" <<'PYEOF'
import sys, json

path, date, time_str, modules_raw, notes = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5]

new_session = {
    "date": date,
    "time": time_str,
    "modules": json.loads(f"[{modules_raw}]") if modules_raw else [],
    "notes": notes,
}

with open(path, 'r') as f:
    data = json.load(f)

data.setdefault('sessions', []).append(new_session)

with open(path, 'w') as f:
    json.dump(data, f, indent=2)
PYEOF

echo " Saved to $PROGRESS_FILE"
```

**安装** — 将脚本复制到项目的钩子目录中，这样 `settings.json` 中的路径就能正确解析了：

```bash
mkdir -p .claude/hooks
cp 06-hooks/session-end.sh .claude/hooks/
chmod +x .claude/hooks/session-end.sh
```

**配置**（以 `.claude/settings.json` 为单位）：

```json
{
  "hooks": {
    "SessionEnd": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR/.claude/hooks/session-end.sh\"",
            "timeout": 10
          }
        ]
      }
    ]
  }
}
```

SessionEnd 钩子有 1.5 秒的默认时间限制。设置每个钩子对应的 `"timeout"` 时间（以秒为单位），就可以调整时间限制，最大可达 60 秒；没有自己 `timeout` 限制的钩子在 1.5 秒后会被取消。

**输出 — `~/.claude-howto-progress.json`：**

```json
{
  "sessions": [
    {
      "date": "2026-04-18",
      "time": "14:32",
      "modules": ["06-hooks", "07-plugins"],
      "notes": "Installed first hook, tried pre-commit example"
    }
  ]
}
```

**关键模式被揭示出来：**

| 模式 | 为什么重要 |
|---------|----------------|
| `SessionEnd` 事件 | 退出会话时仅触发一次。`Stop` 则在每次回复结束后触发 |
| `INPUT="${CLAUDE_HOWTO_MODULES:-}"` | 钩子没有终端（`/dev/tty` 不可用），因此输入来自环境变量 |
| `"timeout": 10` | SessionEnd 钩子在 1.5 秒后会被取消，除非它们自行设定了 `timeout` 值 |
| `$CLAUDE_PROJECT_DIR` | 可移动路径——无需硬编码 `/Users/yourname/...` |
| 顶部有保护条款 | 如果在全球范围内安装，可防止钩子被用于不相关的项目 |
| 存放在仓库外 | `~/` 路径在 `git pull` 中仍然存在，不会覆盖你的数据 |

**伴侣：视觉进度追踪器**

为了获得包含所有 10 个模块的完整基于复选框的界面，请在浏览器中打开随附的跟踪器：

```bash
open local-progress/index.html
```

进度信息存储在浏览器 `localStorage` 中（不会被写入仓库中的磁盘）。可以使用**导出**按钮将快照保存为 JSON 格式，再通过**导入**按钮来恢复该数据。

## 插件钩子

插件可以在其 `hooks/hooks.json` 文件中包含钩子：

**文件：** `plugins/hooks/hooks.json`

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "\"${CLAUDE_PLUGIN_ROOT}\"/scripts/validate.sh"
          }
        ]
      }
    ]
  }
}
```

**插件的环境变量与钩子：**
- `${CLAUDE_PLUGIN_ROOT}` - 插件目录的路径
- `${CLAUDE_PLUGIN_DATA}` - 插件数据目录的路径

这使得插件能够包含自定义验证和自动化钩子。

## MCP 工具钩子

MCP 工具遵循 `mcp__<server>__<tool>` 模式：

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "mcp__memory__.*",
        "hooks": [
          {
            "type": "command",
            "command": "echo '{\"systemMessage\": \"Memory operation logged\"}'"
          }
        ]
      }
    ]
  }
}
```

## 安全注意事项

### 免责声明

**自行承担风险**：钩子可以执行任意的 shell 命令。你必须自行承担所有责任：
- 你配置的指令
- 文件访问/修改权限
- 可能的数据丢失或系统损坏
- 在生产使用前，在安全环境中对钩子进行测试

### 安全提示

- **需要工作空间信任：** `statusLine` 和 `fileSuggestion` 钩子输出指令在生效前需要获得工作空间信任。
- **状态栏终端大小（v2.1.153）：** 现在，状态栏命令脚本会接收 `COLUMNS` 和 `LINES` 环境变量，因此脚本能够根据终端的宽度/高度调整其输出内容（例如 `[ "$COLUMNS" -lt 80 ] && short_output`）。
- **HTTP 钩子和环境变量：** HTTP 钩子需要明确的 `allowedEnvVars` 列表，才能在请求头值中使用环境变量插值功能。这样就能避免敏感环境变量被意外泄露到远程端点中。
- **管理设置层级：** 现在，`disableAllHooks` 设置会遵循管理设置层级，这意味着组织级设置可以强制禁用某些功能，而个人用户无法对此进行更改。
- **PowerShell 自动审批（v2.1.119）：** PowerShell 工具命令在权限模式下可以自动被批准，这与 Bash 的行为一致。这样，使用 PowerShell 支持的 shell 工具运行 Claude Code 的 Windows 用户就能获得相同的体验。
- **Bash bare 环境变量自动审批功能已关闭（v2.1.145）：** 在 v2.1.145 之前，如果仅包含 `FOO=bar` 这一项在允许列表中，那么形如 `FOO=bar somecommand` 的 Bash 命令（即非受限制命令中的简单变量赋值）就能被自动批准。v2.1.145 解决了这个问题——现在这类命令会触发权限确认提示。依赖“隐式允许”的脚本将会开始提示；应通过包含整个命令而不仅仅是变量赋值的 `Bash(...)` 权限规则来明确重新允许它们。

### 最佳实践

| 推荐做法 | 应避免的做法 |
|-----|-------|
| 验证并清理所有输入数据 | 盲目信任输入数据 |
| 引用 shell 变量：`"$VAR"` | 使用未标价形式：`$VAR` |
| 块路径遍历（`..`） | 允许任意路径 |
| 使用绝对路径与 `$CLAUDE_PROJECT_DIR` | 硬编码路径 |
| 跳过敏感文件（`.env`、`.git/`、密钥） | 处理所有文件 |
| 先单独测试钩子 | 部署未经测试的钩子 |
| 在 HTTP 钩子中使用明确的 `allowedEnvVars` | 将所有环境变量暴露给 webhook 接口 |

## 调试

### 启用调试模式

使用带调试标志的 Claude 来查看详细的钩子日志：

```bash
claude --debug
```

### 复杂模式

在 Claude Code 中使用 `Ctrl+O` 来启用详细模式，从而查看钩子执行的进度。

### 单独测试钩子

```bash
# Test with sample JSON input — 使用示例 JSON 输入进行测试
echo '{"tool_name": "Bash", "tool_input": {"command": "ls -la"}}' | python3 .claude/hooks/validate-bash.py

# Check exit code — 检查退出码
echo $?
```

## 完整配置示例

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "python3 \"$CLAUDE_PROJECT_DIR/.claude/hooks/validate-bash.py\"",
            "timeout": 10
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR/.claude/hooks/format-code.sh\"",
            "timeout": 30
          },
          {
            "type": "command",
            "command": "python3 \"$CLAUDE_PROJECT_DIR/.claude/hooks/security-scan.py\"",
            "timeout": 10
          }
        ]
      }
    ],
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "python3 \"$CLAUDE_PROJECT_DIR/.claude/hooks/validate-prompt.py\""
          }
        ]
      }
    ],
    "SessionStart": [
      {
        "matcher": "startup",
        "hooks": [
          {
            "type": "command",
            "command": "\"$CLAUDE_PROJECT_DIR/.claude/hooks/session-init.sh\""
          }
        ]
      }
    ],
    "Stop": [
      {
        "hooks": [
          {
            "type": "prompt",
            "prompt": "Verify all tasks are complete before stopping.",
            "timeout": 30
          }
        ]
      }
    ]
  }
}
```

## 钩子执行细节

| 方面 | 行为 |
|--------|----------|
| **超时** | 命令/http/mcp_tool 的默认时间为 600 秒（提示词为 30 秒，代理为 60 秒）；可针对每个钩子进行配置 |
| **并行化** | 所有匹配的“钩子”都是并行运行的；从 v2.1.312 开始，每次会话中最多有 24 个提示词或代理“钩子”在运行（包括子代理），此外还有最多 12 个等待时间超过其超时时间的“钩子”，其余的则等待自己的机会（v2.1.302–v2.1.311：最多 12 个属于同一事件的“钩子”在运行）。 |
| **去重** | 相同的钩子指令已去重 |
| **环境** | 在当前目录中使用 Claude Code 环境运行 |

## 故障排查

### 钩子无法执行
- 确认 JSON 配置语法正确
- 检查匹配器模式与工具名称相匹配
- 确保脚本存在且可执行：`chmod +x script.sh`
- 运行 `claude --debug` 以查看钩子执行日志
- 验证钩子从标准输入读取 JSON（而非命令参数）

### 钩子意外阻止操作
- 测试钩子与示例 JSON：`echo '{"tool_name": "Write", ...}' | ./hook.py`
- 检查退出码：允许的情况应为 0，禁止的情况应为 2
- 检查 stderr 输出（显示在退出码 2 中）

### JSON 解析错误
- 始终从标准输入读取，而不是命令参数
- 使用正确的 JSON 解析（不要进行字符串操作）
- 优雅地处理缺失字段的情况

## 安装

### 步骤 1：创建钩子目录
```bash
mkdir -p ~/.claude/hooks
```

### 步骤 2：复制钩子示例
```bash
cp 06-hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh
```

### 步骤 3：在设置中配置
使用上述所示的钩子配置来编辑 `~/.claude/settings.json` 或 `.claude/settings.json`。

## 相关概念

- **[检查点与回退](../08-checkpoints/)** - 保存和恢复对话状态
- **[斜杠命令](../01-slash-commands/)** - 创建自定义斜杠命令
- **[技能](../03-skills/)** - 可重复使用的自主能力
- **[子代理](../04-subagents/)** - 委托任务执行
- **[插件](../07-plugins/)** - 捆绑式扩展套餐
- **[高级功能](../09-advanced-features/)** - 探索先进的 Claude Code 功能

## 更多资源

- **[官方钩子文档](https://code.claude.com/docs/en/hooks)** - 完整钩子参考
- **[CLI 参考手册](https://code.claude.com/docs/en/cli-reference)** - 命令行界面文档
- **[记忆指南](../02-memory/)** - 持续的上下文配置

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.346
**参考来源**：
- https://code.claude.com/docs/en/hooks
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/permissions
- https://code.claude.com/docs/en/tools-reference#task-tool-availability
- https://code.claude.com/docs/en/plugins/manifest-reference#quoting-and-path-separators
- https://github.com/anthropics/claude-code/releases/tag/v2.1.295
- https://code.claude.com/docs/en/hooks#pretooluse
- https://code.claude.com/docs/en/hooks#pretooluse-decision-control
- https://code.claude.com/docs/en/hooks#hook-lifecycle
- https://code.claude.com/docs/en/hooks#userpromptsubmit-input
- https://code.claude.com/docs/en/changelog#2-1-299
- https://code.claude.com/docs/en/changelog#2-1-300
- https://code.claude.com/docs/en/changelog#2-1-301
- https://code.claude.com/docs/en/changelog#2-1-302
- https://code.claude.com/docs/en/hooks#defer-a-tool-call-for-later
- https://code.claude.com/docs/en/hooks-guide#limitations
- https://code.claude.com/docs/en/hooks#notification
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/hooks#limits-on-skill-hooks
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/hooks#failed-hooks-on-windows-without-git-bash
- https://code.claude.com/docs/en/changelog#2-1-312
- https://code.claude.com/docs/en/changelog#2-1-314
- https://code.claude.com/docs/en/hooks#pretooluse-ask-decisions-in-auto-mode
- https://code.claude.com/docs/en/hooks#common-input-fields
- https://code.claude.com/docs/en/hooks#json-output
- https://code.claude.com/docs/en/env-vars#variables
- https://code.claude.com/docs/en/model-config#extended-context
- https://code.claude.com/docs/en/agent-sdk/hooks#block-the-action-when-a-callback-fails
- https://code.claude.com/docs/en/hooks#mcp-tool-hook-fields
- https://code.claude.com/docs/en/changelog#2-1-321
- https://code.claude.com/docs/en/changelog#2-1-319
- https://code.claude.com/docs/en/hooks#posttooluse-after-an-interrupt
- https://code.claude.com/docs/en/changelog#2-1-323
- https://code.claude.com/docs/en/hooks#block-the-action-when-a-hook-fails
- https://code.claude.com/docs/en/changelog#2-1-330
- https://code.claude.com/docs/en/hooks#stop-input
- https://code.claude.com/docs/en/changelog#2-1-329
- https://code.claude.com/docs/en/changelog#2-1-326
- https://code.claude.com/docs/en/hooks#preskillshellcommand
- https://code.claude.com/docs/en/hooks#interrupt
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/hooks#http-hook-fields
- https://code.claude.com/docs/en/changelog#2-1-339
- https://code.claude.com/docs/en/permissions#hook-approvals-in-auto-mode
- https://code.claude.com/docs/en/changelog#2-1-345
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
