<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# CLI 参考手册

## 概述

Claude Code CLI（命令行界面）是使用 Claude Code 的主要方式。通过命令行选项，你可以运行查询、管理会话、配置模型，并将 Claude 集成到自己的开发工作流中。

## 架构

```mermaid
graph TD
    A["User Terminal<br/>用户终端"] -->|"claude [options] [query]"| B["Claude Code CLI"]
    B -->|"Interactive · 交互式"| C["REPL Mode<br/>交互模式"]
    B -->|"--print"| D["Print Mode (SDK)<br/>打印模式（SDK）"]
    B -->|"--resume"| E["Session Resume<br/>恢复会话"]
    C -->|"Conversation · 对话"| F["Claude API"]
    D -->|"Single Query · 单次查询"| F
    E -->|"Load Context · 加载上下文"| F
    F -->|"Response · 响应"| G["Output<br/>输出"]
    G -->|text/json/stream-json| H["Terminal/Pipe<br/>终端或管道"]
```

## 运行环境与打包方式

从 **v2.1.113** 起，Claude Code CLI 通过 npm 的可选依赖启动**各平台的原生二进制文件**（macOS、Linux、Windows）。安装时会按操作系统和处理器架构匹配二进制文件。macOS 和 Linux 默认不再使用原先捆绑 JavaScript 的运行环境。

**推荐使用原生安装程序**（`curl -fsSL https://claude.ai/install.sh | bash`，Windows 上使用 `irm https://claude.ai/install.ps1 | iex`）。官方 README 已将通过 npm 安装的方式标记为弃用，建议优先选择原生安装程序、Homebrew（`brew install --cask claude-code`）或 WinGet（`winget install Anthropic.ClaudeCode`）。作为参考，`npm install -g @anthropic-ai/claude-code`（Node.js 22+）会通过对应平台的可选依赖安装相同的原生二进制文件。npm 12 默认跳过 Claude Code 的 postinstall 步骤，安装结束时会出现 `Error: claude native binary not installed.`。请改用原生安装程序，或按 [修复 npm 12 安装问题](https://code.claude.com/docs/en/troubleshoot-install#fix-an-npm-12-install) 中的说明操作。

**下载主机**（v2.1.116+）：原生二进制文件由 `https://downloads.claude.ai/claude-code-releases` 提供。

> **企业用户及使用代理的用户**：如果你的网络要求显式配置允许列表，请在代理的出站规则中添加 `downloads.claude.ai`（以及 `https://downloads.claude.ai/claude-code-releases`）。如果此前只允许 `storage.googleapis.com` 或 npm 注册表，也需要更新配置，否则 `claude update` 和首次安装都会失败。在 Bedrock、Mantle、Vertex 和 Foundry 上，Claude Code 还会从 `downloads.claude.ai` 的签名文件中加载模型设置（v2.1.311）。可设置 `CLAUDE_CODE_MODEL_CATALOG=off` 关闭该功能。

较旧的 JavaScript 包仍然被用于 Windows 系统以及那些依赖该包的环境中；这些安装中仍然会将 Glob 和 Grep 作为核心工具提供（参见 [工具](#工具与权限管理) 下的 Glob/Grep 注释）。

## CLI 命令

| 命令 | 描述 | 示例 |
|---------|-------------|---------|
| `claude` | 启动交互式 REPL | `claude` |
| `claude "query"` | 带初始提示词启动 REPL | `claude "explain this project"` |
| `claude -p "query"` | 打印模式，执行查询后退出 | `claude -p "explain this function"` |
| `cat file \| claude -p "query"` | 处理通过管道传入的内容 | `cat logs.txt \| claude -p "explain"` |
| `claude -c` | 继续最近的对话 | `claude -c` |
| `claude -c -p "query"` | 继续以打印模式进行 | `claude -c -p "check for type errors"` |
| `claude -r "<session>" "query"` | 按 ID 或名称恢复会话 | `claude -r "auth-refactor" "finish this PR"` |
| `claude update` | 更新到最新版本 | `claude update` |
| `/restart`（斜杠命令，别名 `/update`） | 重新启动 Claude Code，然后继续此会话以应用已安装的更新。适用于 Pro、Max 和 Ultra 套餐；在 macOS 或 Linux 上可以进行原生安装，不支持 WSL（版本 v2.1.288+） | `/restart` |
| `/doctor` （斜杠命令） | 诊断安装、配置及插件状态。从 v2.1.116 开始，可以在 Claude 响应期间打开它，界面上会显示状态图标，同时按下 `f` 键可自动修复检测到的问题。v2.1.178 则优化了界面布局，变成了更清晰的树状结构，状态图标也更加清晰，命令也得到突出显示 | 在 REPL 中运行 `/doctor` |
| `claude mcp` | 配置 MCP 服务器（包括用于认证的 `login`/`logout` 功能，版本 v2.1.186 及以上） | 见 [MCP 文档说明](../05-mcp/) |
| `claude mcp serve` | 将 Claude Code 作为 MCP 服务器运行 | `claude mcp serve` |
| `claude agents` | 打开**Agent View**（研究预览版，v2.1.139+）——这是一个多会话管理器，列出了所有 Claude Code 会话及其状态。详见下面的 [Agent View](#agent-viewclaude-agentsv21139) 部分。 | `claude agents` |
| `claude auto-mode defaults` | 以 JSON 格式输出打印自动模式默认规则 | `claude auto-mode defaults` |
| `claude auto-mode reset` | 恢复默认自动模式配置，会显示确认提示（输入 `--yes` 可跳过）（v2.1.212） | `claude auto-mode reset --yes` |
| `claude remote-control` | 启动远程控制服务器（服务器模式，无本地交互会话；可支持多个会话，默认 `--capacity` 为 32） | `claude remote-control --name "My Project"` |
| `claude --remote-control [name]` | 开启带有远程控制功能的互动会话（别名 `--rc`） | `claude --rc` |
| `claude plugin` | 管理插件（安装、启用、禁用） | `claude plugin install my-plugin` |
| `claude plugin init <name>` | 在 `~/.claude/skills/<name>/` 位置安装新插件（用户全局）——会在下一个会话中自动加载为 `<name>@skills-dir`，无需市场环境（版本 v2.1.157+） | `claude plugin init my-plugin` |
| `claude plugin tag [path]` | 在 `[path]` 时为插件创建 `{name}--v{version}` 版本的 git 标签，并验证 `plugin.json` 以及相关的市场记录是否一致（v2.1.118+） | `claude plugin tag ./my-plugin` |
| `claude install [version]` | 安装特定的本地二进制版本。可以输入 `stable`、`latest`，或者明确的版本字符串 | `claude install 2.1.131` |
| `claude purge [path]` | 删除项目在本地的所有 Claude Code 状态，包括对话记录、任务、调试日志、文件编辑历史、提示词历史和 `~/.claude.json` 条目。省略 `[path]` 会打开交互式选择器。可选参数包括 `--dry-run`（预览）、`-y/--yes`（跳过确认）、`-i/--interactive`（逐项确认）、`--all`（所有项目）（v2.1.126+）。该命令在 v2.1.288 中由 `claude project purge` 更名而来，旧名称仍可使用，并会显示提示 | `claude purge ~/work/repo --dry-run` |
| `claude plugin prune` | 移除那些被自动安装的插件产生的依赖项（父插件已消失）。`plugin uninstall --prune` 在卸载目标插件后也会产生类似的连锁反应（v2.1.121+ 版本） | `claude plugin prune` |
| `claude ultrareview [target]` | 以非交互方式运行 `/ultrareview`。结果会输出到标准输出中；成功时返回 0，失败时返回 1，如果通过 Ctrl-C 中断则返回 130。使用 `--json` 来传递原始数据，`--timeout <minutes>` 用于覆盖 45 分钟的默认时间限制（自 v2.1.260 起），而 `--post`/`--no-post` 则用于控制是否将结果重新发布到相关问题报告中。在文件夹中，如果你不信任它，则会在终端中请求退出，否则会返回代码 1；在脚本和 CI 环境中，在目标后面添加 `--trust-workspace`（适用于 v2.1.309+ 版本）。**需要 Claude Code v2.1.227 或更高版本** | `claude ultrareview 1234 --json --no-post` |
| `claude self-hosted-runner [setup\|doctor\|orchestrator]` | 启动一个能够在自己的机器或容器中主持 Claude Code 云会话的跑步器。`setup` 是一种引导式的操作说明；`doctor` 则用于诊断已部署的跑步器；`orchestrator` 则用于按需创建跑步器（其 `--shutdown-drain-sec` 版本 v2.1.299 允许在 SIGTERM 信号下完成在线投票和创建跑步器的操作）。**团队和企业计划；需要 Claude Code v2.1.224 或更高版本。**在 Windows 上，启动时需要明确设置 `--base-dir`（v2.1.229）。从 v2.1.307 起，检出钩子默认在 30 分钟后停止，这会导致会话初始化失败。可增大 `--checkout-hook-timeout-min` 或将其设置为 `0`。从 v2.1.311 起，只要主机报告会话启动的进程仍在运行，`--hold-idle-file <path>` 和 `--max-hold-min <n>`（默认为 `1440`，`0` 可关闭）就会保留空闲会话 | `claude self-hosted-runner setup` |
| `claude auth login` | 登录（支持 `--email`、`--sso`）。自 v2.1.126 起，当浏览器回调无法连接到本地主机时（WSL2、SSH、容器），系统会接受在终端中粘贴的 OAuth 代码作为替代方案。如果所有者在通过企业管理控制台管理的组织中通过 Claude Code 进行登录，则运行该工具，并在浏览器中选择该组织；随后 Claude Code 会应用该组织的设置，并利用其云服务提供商或网关，终端会显示 `Signed in to the organization`（v2.1.330） | `claude auth login --email user@example.com` |
| `claude auth logout` | 退出当前账户 | `claude auth logout` |
| `claude auth status` | 检查认证状态（如果已登录则输出 0，否则输出 1）；自 v2.1.318 起，其输出结果中包含 `loginExpiresAt`，即存储的 claude.ai 登录结束的日期 | `claude auth status` |

## 核心命令行选项

| 选项 | 描述 | 示例 |
|------|-------------|---------|
| `-p, --print` | 在非交互模式下打印响应 | `claude -p "query"` |
| `-c, --continue` | 加载最新对话 | `claude --continue` |
| `-r, --resume` | 按会话 ID 或名称重新列出特定会话 | `claude --resume auth-refactor` |
| `-v, --version` | 输出版本号 | `claude -v` |
| `--system-prompt-snapshot off` | 每次请求时都生成新的系统提示，而不重复使用对话中记录的提示。在迭代提示文本时非常有用（版本 v2.1.257+） | `claude --system-prompt-snapshot off` |
| `-w, --worktree` | 从独立的 git 工作树开始。从 v2.1.233 开始，可以接受 GitLab 合并请求 URL 以及 GitHub PR URL | `claude -w` |
| `-n, --name` | 会话显示名称 | `claude -n "auth-refactor"` |
| `--from-pr <url-or-number>` | 从 v2.1.119 开始，可以处理与拉取/合并请求相关的会话记录。支持 GitHub（云+ 企业版）、GitLab MR 以及 Bitbucket PR URL；之前仅支持 GitHub.com | `claude --from-pr 42` 或 `claude --from-pr https://gitlab.example.com/org/repo/-/merge_requests/17` |
| `--cloud [description\|session_id\|url]` | 在 claude.ai 上创建具有指定描述的云会话，或通过会话 ID 或 claude.ai/代码 URL 将现有会话关联起来 | `claude --cloud "implement API"` |
| `--remote "task"` | **`--cloud` 的已废弃别名**，包括现有会话形式。请使用 `--cloud` 替代 | `claude --remote "implement API"` |
| `--remote-control, --rc` | 远程控制互动环节 | `claude --rc` |
| `--teleport [session]` | 在本地恢复网络会话。界面会打开所有网络会话的列表；只需输入会话 ID 即可直接恢复该会话。需要 claude.ai 订阅服务 | `claude --teleport` |
| `--teammate-mode` | 代理团队显示模式 | `claude --teammate-mode tmux` |
| `--bare` | 最小模式（跳过钩子、技能、插件、MCP、自动记忆、CLAUDE.md） | `claude --bare` |
| `--safe-mode` | 首先禁用所有自定义设置（CLAUDE.md、插件、技能、钩子、MCP），以排除配置问题；同时禁用 `CLAUDE_CODE_SAFE_MODE=1`（v2.1.169） | `claude --safe-mode` |
| `--restricted` | 为不可信或共享使用锁定会话：移除内置的命令与代码运行工具以及 WebFetch 功能，忽略用户/项目/本地设置，将文件工具限制在工作目录内，同时拒绝 `bypassPermissions` 和云端会话。此外，还支持 `CLAUDE_CODE_RESTRICTED=1` 功能（版本 v2.1.248 以上） | `claude --restricted -p "summarize this repo"` |
| `--permission-mode auto` | 以自动权限模式启动（取代了被移除的 `--enable-auto-mode` 标志，该标志在 v2.1.111 后不再存在） | `claude --permission-mode auto` |
| `--channels` | 订阅 MCP 频道插件。帖子必须标记为 `plugin:<name>@<marketplace>`；没有标签的标题将被拒绝 | `claude --channels plugin:discord@my-marketplace` |
| `--chrome` / `--no-chrome` | 启用/禁用 Chrome 浏览器集成 | `claude --chrome` |
| `--effort` | 设定思考推理强度 | `claude --effort high` |
| `--desktop` | 在当前目录下的 Claude 桌面应用中打开会话；添加 `--continue` 或 `--resume <id>` 来选择该会话（版本 v2.1.285） | `claude --desktop --continue` |
| `--init` / `--init-only` | `--init` 在会话开始前执行初始化（设置）钩子，仅以打印模式运行；`--init-only` 执行设置及 `SessionStart` 钩子后退出 | `claude -p --init "query"` |
| `--maintenance` | 在会话之前运行维护（设置）钩子（仅打印模式） | `claude -p --maintenance "query"` |
| `--disable-slash-commands` | 禁用所有技能和斜杠命令 | `claude --disable-slash-commands` |
| `--no-session-persistence` | 禁用会话保存（打印模式） | `claude -p --no-session-persistence "query"` |
| `--exclude-dynamic-system-prompt-sections` | 从系统提示中排除动态部分，以提高提示词缓存命中率 | `claude -p --exclude-dynamic-system-prompt-sections "query"` |

### 受限模式 (`--restricted`, v2.1.248+)

`--restricted`（或 `CLAUDE_CODE_RESTRICTED=1`）用于代表那些你无法控制的用户来运行 `claude`——比如在共享机器上进行的测试环境，由外部贡献者触发的持续集成任务，或者演示环境。它包含以下所有内容：

- **移除执行命令或代码的工具** — Bash、PowerShell 和 REPL——以及 WebFetch，除非 `--tools` 明确指定了它们。
- **忽略用户、项目和本地设置文件。** 管理设置以及明确的 `--settings` 文件仍然有效，因此管理员仍能保持控制；而已锁定的 `.claude/settings.json` 则无法扩大沙箱范围。
- 将文件工具限制在工作目录内，这样读写操作就无法偏离你指定的路径。
- **拒绝 `bypassPermissions`**，无论以何种方式请求。
- **拒绝创建云会话**，因此受限运行无法将工作从机器上推送到外部。

```bash
# Evaluation harness: no shell, no network fetches, no settings inheritance — 评估环境，不提供 Shell、不请求网络、不继承设置
claude --restricted -p "summarize the architecture of this repo"

# Same lockdown, but deliberately re-enable one tool — 保持相同限制，但显式重新启用一个工具
claude --restricted -p "check the linked RFC" --tools WebFetch
```

> **注意**：`--restricted` 是一种比 `--permission-mode` 更严格的锁定机制。它直接移除工具，而不进行提示，因此无法在会话内部扩展受限会话。

### 交互模式与打印模式

```mermaid
graph LR
    A["claude"] -->|"Default · 默认"| B["Interactive REPL<br/>交互式 REPL"]
    A -->|"-p flag · 命令行参数"| C["Print Mode<br/>打印模式"]
    B -->|"Features · 功能"| D["Multi-turn conversation<br>Tab completion<br>History<br>Slash commands<br/>多轮对话、Tab 补全、历史记录和斜杠命令"]
    C -->|"Features · 功能"| E["Single query<br>Scriptable<br>Pipeable<br>JSON output<br/>单次查询、脚本调用、管道与 JSON 输出"]
```

**交互模式**（默认）：
```bash
# Start interactive session — 启动交互式会话
claude

# Start with initial prompt — 带初始提示词启动
claude "explain the authentication flow"
```

**打印模式**（非交互式）：
```bash
# Single query, then exit — 单次查询后退出
claude -p "what does this function do?"

# Process file content — 处理文件内容
cat error.log | claude -p "explain this error"

# Chain with other tools — 与其他工具串联
claude -p "list todos" | grep "URGENT"
```

## 模型与配置

| 选项 | 描述 | 示例 |
|------|-------------|---------|
| `--model` | 指定模型（sonnet、opus、haiku 或完整模型名） | `claude --model opus` |
| `--fallback-model` | 当主设备过载或无法使用时，会自动切换为备用模型；可通过 `fallbackModel` 设置配置最多三个备用模型。自 v2.1.166 起，该功能也适用于交互式会话（之前仅支持打印模式） | `claude -p --fallback-model sonnet "query"` |
| `--agent` | 指定代理用于会话 | `claude --agent my-custom-agent` |
| `--agents` | 通过 JSON 定义自定义子代理 | 见 [代理配置](#代理配置) |
| `--effort` | 设置推理强度（低、中、高、x 高、最大） | `claude --effort xhigh` |

### 模型选择示例

```bash
# Use Opus 5.5 for complex tasks — 复杂任务使用 Opus 5.5
claude --model opus "design a caching strategy"

# Use Haiku for quick tasks (Haiku 5.5 on the Anthropic API since v2.1.293; Haiku 4.5 on Bedrock, Vertex, Foundry, Claude Platform on AWS, and Claude Models on Google Cloud) — 快速任务使用 Haiku。自 v2.1.293 起 Anthropic API 对应 Haiku 5.5，所列云服务仍对应 Haiku 4.5。
claude --model haiku -p "format this JSON"

# Full model name — 完整模型名称
claude --model claude-sonnet-4-6 "review this code"

# With fallback for reliability — 设置备用模型，提高可靠性
claude -p --model opus --fallback-model sonnet "analyze architecture"

# Use opusplan (Opus plans, Sonnet executes) — 使用 opusplan，由 Opus 规划，Sonnet 执行
claude --model opusplan "design and implement the caching layer"
```

> **网关模型发现（v2.1.129+，可选）**：当 `ANTHROPIC_BASE_URL` 指向兼容 Anthropic 的网关时，可设置 `CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY=1`，使用网关 `/v1/models` 端点返回的数据填充 `/model`。如果没有设置该环境变量，`/model` 就会回到内置的静态列表中。该标志是可选的（在 v2.1.129 中进行了更改），因为发现调用可能会涉及用户无权使用的模型；在 v2.1.126 中，该标志被设为默认状态，而这种行为也被恢复了。

> **自定义基础 URL 背后的 1M 上下文（v2.1.285）**：那些 `ANTHROPIC_BASE_URL` 值指向自定义端点的会话，现在会使用那些具有 1M 上下文窗口的模型——包括 Opus 4.7+、Sonnet 5+ 和 Fable。如果你的网关在 200K 时停止，则运行 `/autocompact 200k`。

> **第三方服务默认使用 1M 上下文（v2.1.287）**：在 Amazon Bedrock、Google Vertex AI、Microsoft Foundry 和 Claude apps gateway 上，Opus 4.7+ 与 Fable 默认使用 1M 上下文窗口，无需添加 `[1m]` 后缀。如要继续使用 200K 窗口，请设置 `CLAUDE_CODE_DISABLE_1M_CONTEXT=1`。

> **原生窗口为 1M 的模型在接近 400K 时自动压缩（v2.1.334，逐步推出）**：`auto` 表示使用 Anthropic 为各模型调整的自动压缩窗口。目前，大多数原生窗口为 1M 的模型会在接近 400K 时自动压缩，使用 `-p` 或 SDK 时也一样。根据更新日志，此改动已对使用第三方服务或关闭遥测的用户生效。模型配置文档已去掉这些限定条件，直接说明“对于当前原生上下文窗口为 1M 的模型，`auto` 对应 400K”。启用后，会话在接近 400K token 时就会压缩，无需等到接近 1M 上限。如要使用当前模型完整的 1M 窗口，请运行 `/autocompact 1M`。运行 `/autocompact auto` 可恢复按模型调整的窗口大小。v2.1.334 还在 `/config` 中新增 **Auto-compact window** 一行，可在这里查看和修改 `/autocompact` 设置的窗口大小。

> **一次性 400K 提示**：看到标题为 **Autocompact now defaults to 400k tokens** 的提示时，你可以选择哪些原生窗口为 1M 的模型采用 400K 的 `auto` 设置。选择 **Apply (all models)** 会将这些模型全部切换为 `auto` 并删除之前保存的窗口大小。仅对当前模型选择 **Apply** 时，其他模型保留已保存的大小，原先设为 `auto` 的其他模型则保存为 1M。选择 **Keep** 会保留已保存的大小，并将 `/model` 列表中原先设为 `auto` 的模型保存为 1M。直接关闭提示不会更改设置。之后也可以运行 `/autocompact 1M` 或 `/autocompact auto` 更改选择（见模型配置文档）。如果使用 claude.ai 订阅登录，**Apply** 或 **Keep** 的选择也可能同步至云端会话。根据更新日志，v2.1.336 修复了两个问题。一是 `~/.claude.json` 为只读或在两次运行间被重置时，每次启动都会重复提示。二是同时启动多个终端时，需要在每个终端分别作答。

> **云端会话的自动压缩窗口（v2.1.345）**：使用 claude.ai 订阅登录后，在终端、VS Code、Desktop 应用或 claude.ai/code 会话中用 `/autocompact` 指定窗口大小，也会将当前模型的设置保存到你的账户。此后启动的大多数云端会话（例如从 claude.ai/code 启动的会话）都会采用这一设置，除非仓库中的 `.claude/settings.json` 或云环境中的 `CLAUDE_CODE_AUTO_COMPACT_WINDOW` 等配置覆盖了它。项目线程、云端定时任务和自托管会话不使用这项设置。在终端或 VS Code 中使用此功能需要 v2.1.340 或更高版本，且须启用功能标志获取。请在项目线程之外运行命令，并确保未设置 `CLAUDE_CODE_AUTO_COMPACT_WINDOW`。运行 `/autocompact auto` 可清除当前模型已保存的窗口大小（参阅[为云端会话保存自动压缩窗口](https://code.claude.com/docs/en/model-config#save-an-auto-compact-window-for-cloud-sessions)）。

> **组织默认模型（v2.1.196）**：组织管理员设置默认模型后，`/model` 会将其标为“Org default”或“Role default”。

## 自定义系统提示词

| 选项 | 描述 | 示例 |
|------|-------------|---------|
| `--system-prompt` | 替换整个默认提示 | `claude --system-prompt "You are a Python expert"` |
| `--system-prompt-file` | 从文件中加载提示词，替代默认提示词 | `claude -p --system-prompt-file ./prompt.txt "query"` |
| `--append-system-prompt` | 附加到默认提示中 | `claude --append-system-prompt "Always use TypeScript"` |
| `--append-subagent-system-prompt` | 将文本添加到每个子代理的系统中 提示词（非交互式） | `claude -p --append-subagent-system-prompt "Cite sources" "query"` |
| `--append-subagent-system-prompt-file` | (v2.1.261) 改为从文件中读取附加文本，因为提示信息过长无法在命令行中显示。仅非交互模式，且**无法与 `--append-subagent-system-prompt` 结合使用** | `claude -p --append-subagent-system-prompt-file ./subagent-rules.txt "query"` |

### 系统提示词示例

```bash
# Complete custom persona — 完整自定义角色设定
claude --system-prompt "You are a senior security engineer. Focus on vulnerabilities."

# Append specific instructions — 追加特定指令
claude --append-system-prompt "Always include unit tests with code examples"

# Load complex prompt from file — 从文件加载复杂提示词
claude -p --system-prompt-file ./prompts/code-reviewer.txt "review main.py"
```

### 系统提示词选项对比

| 选项 | 行为 | 互动性 | 打印 |
|------|----------|-------------|-------|
| `--system-prompt` | 替代整个默认系统提示 | ✅ | ✅ |
| `--system-prompt-file` | 从文件中替换出提示词 | ✅ | ✅ |
| `--append-system-prompt` | 附加到默认系统提示中 | ✅ | ✅ |

**所有系统提示标志在交互模式和打印模式下都有效（自 v2.1.69 起适用于文件格式）。`--system-prompt` 和 `--system-prompt-file` 可以替代默认的提示标志；此外还有附加的提示标志。**

## 工具与权限管理

| 选项 | 描述 | 示例 |
|------|-------------|---------|
| `--tools` | 限制可用的内置工具 | `claude -p "query" --tools "Bash,Edit,Read"` |
| `--allowedTools` | 无需提示即可运行的工具 | `"Bash(git log:*)"` |
| `--disallowedTools` | 从上下文中移除的工具 | `"Bash(rm:*)" "Edit"` |
| `--dangerously-skip-permissions` | 跳过所有权限提示 | `claude --dangerously-skip-permissions` |
| `--permission-mode` | 从指定的权限模式开始 | `claude --permission-mode auto` |
| `--permission-prompt-tool` | MCP 工具，可在打印模式下处理权限提示；从服务器获取其完整的 `mcp__<server>__<tool>` 名称，然后运行该工具 | `claude -p --mcp-config ./mcp.json --permission-prompt-tool mcp__permissions__approve "query"` |
| `--permission-prompts` | (v2.1.259) 谁会在打印模式下回应权限提示词？默认情况下，`host` 会将提示词发送给 Agent SDK 主机或 `--permission-prompt-tool` 工具；当没有人能回应时，则使用 `none`，同时 Claude Code 也会拒绝这些提示词 | `claude -p --permission-prompts none "query"` |

> **列表中的每个值一个**：将多个工具名称作为逗号分隔的值传入 `--allowedTools` 或 `--tools`，如 [无头文档](https://code.claude.com/docs/en/headless#auto-approve-tools) 所示与 `--allowedTools "Read,Edit,Bash"` 一样（更新日志 2.1.333：某些以多个值形式给出的列表会导致无法启动；请将列表合并为单个值）。[CLI 参考手册](https://code.claude.com/docs/en/cli-reference#cli-flags) 的 `--allowedTools` 示例仍然能通过多个测试值。应该像无头设备文档那样，把提示信息放在这些标志之前；更新日志 2.1.326 解决了在列表选项被无提示地删除后输入提示信息的问题。

> **v2.1.111 更新版**：`--enable-auto-mode` 已被移除；自动模式现在默认处于 `Shift+Tab` 循环状态——使用 `--permission-mode auto` 可以直接进入该模式。

> **Glob / Grep 脚注（v2.1.113+）**：在原生 macOS/Linux 构建版本中，`Glob` 和 `Grep` 以嵌入式的 `bfs` 和 `ugrep` 二进制文件形式存在，通过 Bash 工具调用，而非作为独立的一级工具。而 Windows 以及通过 npm 打包的 JS 版本则将其作为独立工具来使用。对于子代理 `allowedTools`/`disallowedTools`，后端替换是透明的——你可以在各个平台上继续使用配置中的 `Glob`/`Grep`。

> **PowerShell 自动审批（v2.1.119）**：PowerShell 工具命令在权限模式下可以像 Bash 命令一样被自动批准。你可以使用与 `Bash(...)` 规则相同的匹配语法来定义 PowerShell 的权限——比如 `PowerShell(Get-ChildItem:*)` 的权限。

> **简历中记录的 `--permission-mode` 荣誉（v2.1.132+）**：`claude -p --continue --permission-mode plan`（和 `--resume`）现在会遵循该标志。早期版本在恢复会话时会忽略 `--permission-mode`，因此以规划模式恢复的会话如果没有重新传递该标志，就会自动降级——这个问题已经解决了。

> **权限强化（v2.1.214）**：现在，使用 daemon-redirect 标志的 Docker/Podman 命令（例如 `--url`、`--connection`、`--identity`）需要用户授权提示，而不是自动执行。使用 `-m`/`--magic-file` 或 `-f`/`--files-from` 的 `file` 命令同样需要用户授权。无论是否设置了允许规则，长度超过 10,000 字符的 Bash 命令总是会要求用户授权。

> **权限强化（v2.1.319–v2.1.321）**：现在，在运行带有特殊标志的 `which` 命令之前，Bash 工具会发出提示；那些被包裹在普通的 `timeout DURATION`（如 `timeout 30 rg foo`）命令中的只读命令则不再提示；当更宽泛的拒绝规则适用于该命令时，会话中的 Bash 或 PowerShell 命令规则不会被询问或拒绝（版本 v2.1.319）。由路径表示的 `cp` 和 `mv`，比如 `/bin/cp`，会获得与 `cp` 和 `mv` 相同的路径检查，同时，现在也会应用拒绝规则以及受保护文件的提示，这些提示适用于 `cp` 或 `mv` 写入目录中的文件（v2.1.321）。

> **权限强化（v2.1.323）**：启动时，如果 Bash 允许规则的变量值含有 `*`（如 `Bash(PORT=* npm run dev)`），Claude Code 会发出警告。此版本还修复了紧邻通配符的允许规则（如 `Bash(ls*)`）在某些情况下跳过权限提示的问题。现在，如果规则指定了变量（如 `Bash(NODE_ENV*)`），系统会请求确认。Bash 拒绝执行某些命令，而通过 `sudo`、`env` 等包装器运行的命令则不会受到影响。另外，Write 和 Edit 工具能够写入 `Read` 拒绝规则所覆盖的路径的情况也得到了解决。当 `plansDirectory` 被设定后，无法被显示的计划文件写入操作将被拒绝，该操作不会进入项目。Bash 提示词不再对写入敏感路径（如 `.git` 或 `.claude`）的命令提供“不再询问”选项，因为保存的规则无法阻止下一次提示；对于看似包含机密信息或会被保存到 `settings.local.json` 且被 git 跟踪的允许规则，也不再提供“不再询问”选项，因为这些设置仅适用于当前会话，不会被保存。

> **权限强化（v2.1.325）**：现在，在不是项目所在目录或你信任的目录中的仓库中执行只读 Git 命令时，系统会先询问用户；要直接执行这些命令而不进行提示，那么请将该目录命名为 `--add-dir`，而不是 `additionalDirectories`。像 `Read(./.env)` 这样的相对拒绝和询问规则会在 `cd` 之后继续适用于该项目，现在也适用于其他目录。一些现在可以无需提示即可执行的复合 Bash 命令，现在却要求 Bash 遵守特定的规则——Bash 不再允许使用与所指定的程序不同的程序；此外，一些原本不适用于某些 Bash 命令的拒绝和提示规则，现在却开始适用了。当 `plansDirectory` 被设置后，那些文件夹无法处理的已批准计划修改内容会被保存到默认的计划文件夹中，同时还会显示相应的警告信息，说明修改的位置和原因。这些信息来自更新日志；权限说明中尚未列出与 git 和添加目录相关的变化。

> **权限强化（v2.1.326–v2.1.330）**：现在，一些 `cp` 和 `mv` 命令会先被询问，而 `bypassPermissions` 模式下的某些工具调用则需要得到批准，否则则会被拒绝（无法被询问）（v2.1.326）。工作目录的内容定义也发生了变化，因此某些路径现在会被询问，而路径检查则无法识别某些符号链接（v2.1.327）。更多针对根目录、主目录、顶级文件夹或工作文件夹的 `rm` 命令需要获得许可，如果无人回应则会被拒绝（v2.1.330）；文档中将这些目标称为“关键路径”。这些信息来自更新日志。

### 权限配置示例

```bash
# Read-only mode for code review — 使用只读模式审查代码
claude --permission-mode plan "review this codebase"

# Restrict to safe tools only — 限制为仅可使用安全工具
claude -p "find all TODO comments" --tools "Read,Grep,Glob"

# Allow a specific git command without prompts (to allow several scoped rules, list them in permissions.allow in settings) — 允许指定 Git 命令免确认运行。要允许多条限定范围的规则，请将它们列入设置的 permissions.allow。
claude --allowedTools "Bash(git log:*)"

# Block dangerous operations — 阻止危险操作
claude --disallowedTools "Bash(rm -rf:*)" "Bash(git push --force:*)"
```

> **参数匹配 `Tool(param:value)` (v2.1.178)**：权限规则采用 `Tool`（每次使用）或 `Tool(specifier)` 的格式。在 v2.1.178 中，标识符可以匹配工具的输入**参数**，而不仅仅是命令或路径模式——使用带有通配符支持的 `Tool(param:value)` 格式。这样就能推广你目前用于 `Bash(...)` 命令前缀的匹配方式了。`Bash(npm run test *)`) 和 `Read(...)` 路径片段（例如 `Read(./.env.*)`），这样其他工具就可以通过其参数来定义范围。在编写规则之前，请查看 [权限参考](https://code.claude.com/docs/en/settings) 中当前各工具对应的示例字符串，因为不同工具所需的参数名称各不相同。

## 输出与格式

| 选项 | 描述 | 选项 | 示例 |
|------|-------------|---------|---------|
| `--output-format` | 指定输出格式（打印模式） | `text`, `json`, `stream-json` | `claude -p --output-format json "query"` |
| `--input-format` | 指定输入格式（打印模式） | `text`, `stream-json` | `claude -p --input-format stream-json` |
| `--verbose` | 启用详细日志记录 | | `claude --verbose` |
| `--include-partial-messages` | 包含流媒体事件 | 需要 `stream-json` | `claude -p --output-format stream-json --include-partial-messages "query"` |
| `--forward-subagent-text` | 前向子代理将文本输出到流中。从 v2.1.219 开始，在深度为 2 或更深层次上生成的子代理也会被转发，这些子代理通过其生成时的 `Agent` `tool_use` ID 来标识（这就是通过 `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` 实现的默认嵌套机制） | 需要 `stream-json` | `claude -p --output-format stream-json --forward-subagent-text "query"` |
| `--json-schema` | 获取经过验证的 JSON 匹配模式 | | `claude -p --json-schema '{"type":"object"}' "query"` |
| `--max-budget-usd` | 打印模式的最大支出上限。自 v2.1.217 起，达到该上限后，后台子代理将停止运行，同时也不会产生新的代理实例（此前是后台代理会一直运行到超出上限为止） | | `claude -p --max-budget-usd 5.00 "query"` |

### 输出格式示例

```bash
# Plain text (default) — 纯文本，默认格式
claude -p "explain this code"

# JSON for programmatic use — 供程序使用的 JSON
claude -p --output-format json "list all functions in main.py"

# Streaming JSON for real-time processing — 用于实时处理的流式 JSON
claude -p --output-format stream-json "generate a long report"

# Structured output with schema validation — 带 schema 校验的结构化输出
claude -p --json-schema '{"type":"object","properties":{"bugs":{"type":"array"}}}' \
  "find bugs in this code and return as JSON"
```

## 工作区与目录

| 选项 | 描述 | 示例 |
|------|-------------|---------|
| `--add-dir` | 添加额外的工作目录。从 v2.1.326 开始，在本地终端会话中，它（以及 `/add-dir`）会显示那些尚未被信任的文件夹的信任提示信息，而 `claude --bg` 则拒绝处理这样的文件夹（更新日志） | `claude --add-dir ../apps ../lib` |
| `--setting-sources` | 逗号分隔的设置源 | `claude --setting-sources user,project` |

> **`/config` 持久性（v2.1.119）**：通过 `/config` 命令进行的交互式修改现在会被写入到 `~/.claude/settings.json` 中，并遵循正常的优先级顺序（策略 → 本地 → 项目 → 用户）。在 v2.1.119 之前，某些 `/config` 修改仅适用于当前会话。完整的优先级顺序请参考 [记忆与设置](../02-memory/README.md)。
| `--settings` | 从文件或 JSON 中加载设置。文件大小不得超过 2 MiB（v2.1.214） | `claude --settings ./settings.json` |
| `--plugin-dir` | 从目录中加载插件（可重复）。自 v2.1.265 起，还支持**插件文件夹**——每个包含清单文件的子文件夹都会被加载，而在会话运行期间添加或删除的子文件夹也会被包含进来 | `claude --plugin-dir ./my-plugin` |

### 多目录示例

```bash
# Work across multiple project directories — 跨多个项目目录工作
claude "find all API endpoints" --add-dir ../frontend ../backend ../shared

# Load custom settings — 加载自定义设置
claude --settings '{"model":"opus","verbose":true}' "complex task"
```

## MCP 配置

| 选项 | 描述 | 示例 |
|------|-------------|---------|
| `--mcp-config` | 从 JSON 中加载 MCP 服务器 | `claude --mcp-config ./mcp.json` |
| `--strict-mcp-config` | 仅使用指定的 MCP 配置 | `claude --strict-mcp-config --mcp-config ./mcp.json` |
| `--channels` | 订阅 MCP 频道插件。帖子必须标记为 `plugin:<name>@<marketplace>`；没有标签的标题将被拒绝 | `claude --channels plugin:discord@my-marketplace` |

### MCP 示例

```bash
# Load GitHub MCP server — 加载 GitHub MCP 服务器
claude --mcp-config ./github-mcp.json "list open PRs"

# Strict mode - only specified servers — 严格模式，仅加载指定服务器
claude --strict-mcp-config --mcp-config ./production-mcp.json "deploy to staging"
```

## 会话管理

| 选项 | 描述 | 示例 |
|------|-------------|---------|
| `--session-id` | 使用特定的会话 ID（UUID） | `claude --session-id "550e8400-..."` |
| `--fork-session` | 恢复时创建新会话 | `claude --resume abc123 --fork-session` |
| `--allow-account-switch` | 如果 `claude -p` 与 `--resume` 或 `--continue` 因 `This session was started with` 消息而停止运行，那么可以继续使用当前的 claude.ai 账户进行会话操作（版本 v2.1.341+）。这种停止状态可以被用于其他账户或 API 密钥的会话中；`CLAUDE_CODE_DISABLE_ACCOUNT_DIALOG=1` 也可以让会话继续运行。而自 v2.1.339 开始，交互式的“此会话属于其他账户”提示也已被关闭了 | `claude -p --continue --allow-account-switch "query"` |

### 会话示例

```bash
# Continue last conversation — 继续上次对话
claude -c

# Resume named session — 恢复已命名的会话
claude -r "feature-auth" "continue implementing login"

# Fork session for experimentation — 创建会话分支用于实验
claude --resume feature-auth --fork-session "try alternative approach"

# Use specific session ID — 使用指定的会话 ID
claude --session-id "550e8400-e29b-41d4-a716-446655440000" "continue"
```

> **v2.1.299**：在退出名称处显示的简历命令会按照会话 ID 来标识该会话。从 v2.1.317 开始，它还会在 `--resume` 之前重复你启动时的标志（例如 `--chrome --debug`）。

### 派生会话

从现有的会话中创建分支以进行实验：

```bash
# Fork a session to try a different approach — 创建会话分支尝试另一方案
claude --resume abc123 --fork-session "try alternative implementation"

# Fork with a custom message — 创建分支并附上自定义消息
claude -r "feature-auth" --fork-session "test with different architecture"
```

**使用场景：**
- 尝试替代实现方式，同时不丢失原始会话
- 同时尝试不同的方法
- 从成功的成果中创建分支以应对变化
- 测试对 Breaking 变化的影响，同时不影响主会话

原始会话保持不变，分支则成为一个新的独立会话。

### 项目状态清理（v2.1.126+）

`claude purge` 会删除项目中的所有本地 Claude Code 状态信息——包括记录、任务列表、调试日志、文件编辑历史、提示历史行以及项目的 `~/.claude.json` 信息。在 v2.1.288 之前，它被称为 `claude project purge`；这个名称仍然有效，还会显示相关提示。可以先使用 `--dry-run` 来预览删除操作；`--all` 则会遍历机器上所有的项目。

```bash
# Preview what would be deleted (safe) — 安全预览待删除内容
claude purge ~/work/repo --dry-run

# Delete state for a specific project, no prompts — 删除指定项目的状态，不提示确认
claude purge ~/work/repo --yes

# Walk every project interactively — 交互式逐一查看所有项目
claude purge --all --interactive
```

## 高级功能

| 选项 | 描述 | 示例 |
|------|-------------|---------|
| `--chrome` | 启用 Chrome 浏览器集成 | `claude --chrome` |
| `--no-chrome` | 禁用 Chrome 浏览器集成 | `claude --no-chrome` |
| `--ide` | 如果可用，自动连接到 IDE | `claude --ide` |
| `--max-turns` | 限制代理式转换（非互动） | `claude -p --max-turns 3 "query"` |
| `--debug` | 启用带过滤的调试模式（过滤仅适用于 `=` 形式） | `claude --debug=api,mcp` |
| `--enable-lsp-logging` | 启用详细的 LSP 日志 | `claude --enable-lsp-logging` |
| `--betas` | API 请求的 Beta 头部 | `claude --betas interleaved-thinking` |
| `--plugin-dir` | 从目录中加载插件（可重复）。自 v2.1.265 起，还支持**插件文件夹**——每个包含清单文件的子文件夹都会被加载，而在会话运行期间添加或删除的子文件夹也会被包含进来 | `claude --plugin-dir ./my-plugin` |
| `--effort` | 设定思考推理强度 | `claude --effort high` |
| `--bare` | 最小模式（跳过钩子、技能、插件、MCP、自动记忆、CLAUDE.md） | `claude --bare` |
| `--channels` | 订阅 MCP 频道插件（标记为 `plugin:<name>@<marketplace>`） | `claude --channels plugin:discord@my-marketplace` |
| `--tmux` | 为工作树创建 tmux 会话（需要 `--worktree`） | `claude --worktree feature-x --tmux` |
| `--fork-session` | 恢复时创建新的会话 ID | `claude --resume abc --fork-session` |
| `--max-budget-usd` | 最大支出（打印模式）；当被触发时，也会停止后台子代理操作（v2.1.217） | `claude -p --max-budget-usd 5.00 "query"` |
| `--json-schema` | 验证过的 JSON 输出 | `claude -p --json-schema '{"type":"object"}' "q"` |
| `--ax-screen-reader` | 屏幕阅读器的纯文本显示模式（v2.1.208） | `claude --ax-screen-reader` |

### 平台与主题说明（v2.1.111）

- **Windows 上的 PowerShell 工具**：一个专用的 PowerShell 工具正在 Windows 上运行，可以通过环境变量来控制。
- **自动（匹配终端）主题**：新的“Auto（匹配终端）”主题能够让 Claude Code 的亮色/暗色外观与你的终端保持一致。
- **更安静的权限提示**：使用通配符模式的只读 Bash 命令，例如 `ls *.ts`，以及以 `cd <project-dir> &&` 开头的命令，不再会触发权限提示。

### 进阶示例

```bash
# Limit autonomous actions — 限制自主执行的操作
claude -p --max-turns 5 "refactor this module"

# Debug API calls — 调试 API 调用
claude --debug=api "test query"

# Enable IDE integration — 启用 IDE 集成
claude --ide "help me with this file"
```

## 代理配置

`--agents` 标志接受一个 JSON 对象，用于定义会话的自定义子代理。

从**v2.1.243**开始，`--agents` 不再对无效的 JSON 或无效的代理定义保持沉默，而是会显示明确的错误信息，这与 `--mcp-config` 的行为方式一致。

### 代理 JSON 格式

```json
{
  "agent-name": {
    "description": "Required: when to invoke this agent — 必填，说明何时调用此代理",
    "prompt": "Required: system prompt for the agent",
    "tools": ["Optional", "array", "of", "tools"],
    "model": "optional: sonnet|opus|haiku"
  }
}
```

**必填字段：**
- `description` - 关于何时使用此代理的自然语言描述
- `prompt` - 定义代理角色与行为的系统提示词

**可选字段：**
- `tools` - 可用工具列表（如果省略则继承所有工具）
  - 格式：`["Read", "Grep", "Glob", "Bash"]`
- `model` - 使用的模型：`sonnet`、`opus` 或 `haiku`

### 完整代理示例

```json
{
  "code-reviewer": {
    "description": "Expert code reviewer. Use proactively after code changes. — 代码审查专家。代码变更后应主动调用。",
    "prompt": "You are a senior code reviewer. Focus on code quality, security, and best practices.",
    "tools": ["Read", "Grep", "Glob", "Bash"],
    "model": "sonnet"
  },
  "debugger": {
    "description": "Debugging specialist for errors and test failures. — 专门排查错误和测试失败的调试专家",
    "prompt": "You are an expert debugger. Analyze errors, identify root causes, and provide fixes.",
    "tools": ["Read", "Edit", "Bash", "Grep"],
    "model": "opus"
  },
  "documenter": {
    "description": "Documentation specialist for generating guides. — 专门编写指南的文档专家",
    "prompt": "You are a technical writer. Create clear, comprehensive documentation.",
    "tools": ["Read", "Write"],
    "model": "haiku"
  }
}
```

### agents 命令示例

```bash
# Define custom agents inline — 直接在命令行定义自定义代理
claude --agents '{
  "security-auditor": {
    "description": "Security specialist for vulnerability analysis — 负责漏洞分析的安全专家",
    "prompt": "You are a security expert. Find vulnerabilities and suggest fixes.",
    "tools": ["Read", "Grep", "Glob"],
    "model": "opus"
  }
}' "audit this codebase for security issues"

# Load agents from file — 从文件加载代理
claude --agents "$(cat ~/.claude/agents.json)" "review the auth module"

# Combine with other flags — 与其他参数组合
claude -p --agents "$(cat agents.json)" --model sonnet "analyze performance"
```

### 代理优先级

当存在多个代理定义时，它们会以这种优先级顺序被加载：
1. **CLI 定义** (`--agents` 标志) - 会话特定
2. **项目级** (`.claude/agents/`) - 当前项目
3. **用户级**（`~/.claude/agents/`） - 所有项目

由 CLI 定义的代理会覆盖会话中的项目级和用户级代理。当两者名称相同时，项目级代理会优先于用户级代理。有关完整的优先级表，包括插件级代理的情况，请参阅 [课程 04 — 子代理](../04-subagents/README.md#文件位置)。

### Agent View（`claude agents`，v2.1.139+）

> **研究预览** — 该特性足以满足日常使用，但可能会发生变化。

`claude agents` 开启了**Agent View**——该视图中列出了机器上所有 Claude Code 会话的详细信息以及当前状态（`running`、`blocked on you`、`done`）。它可以替代在运行后台代理、计划任务或 `--bg` 启动的会话时需要同时操作多个终端标签页的做法。

```bash
# Open the Agent View — 打开 Agent View
claude agents
```

当从视图界面（或通过 `claude --bg <prompt>`）发送会话时，你可以传递与向 `claude` 本身传递时相同的配置标志。这些标志是专门为 Agent View 发送路径而引入的：

| 选项 | 起始版本 | 描述 |
|------|-------|-------------|
| `--cwd <path>` | v2.1.141 | 将会话列表（或新会话）指定到特定的工作目录 |
| `--add-dir <path>` | v2.1.142 | 将目录添加到分发会话的工作区中 |
| `--settings <path>` | v2.1.142 | 为发送会话使用特定的 `settings.json` |
| `--mcp-config <path>` | v2.1.142 | 为分发会话使用特定的 MCP 配置 |
| `--plugin-dir <path>` | v2.1.142 | 使用特定的插件目录来处理已分发会话 |
| `--permission-mode <mode>` | v2.1.142 | 设置派发会话的权限模式（`plan`、`acceptEdits`、`auto` 等） |
| `--model <model>` | v2.1.142 | 为发送会话固定一个模型 |
| `--effort <level>` | v2.1.142 | 设置发送会话的起始推理强度（`low`/`medium`/`high`/`xhigh`/`max`）——该级别可在会话中自行选择，或者选择 `CLAUDE_CODE_EFFORT_LEVEL` 作为更高级别的值 |
| `--dangerously-skip-permissions` | v2.1.142 | 在没有权限提示的情况下运行分发会话（仅可在沙箱环境中使用） |
| `--agent <name>` | — | 当派遣提示词没有指定名称时（以 `@name` 开头或作为第一个词），则使用子代理；默认采用 `agent` 设置，否则则使用内置的 `claude` 代理 |
| `--json` | v2.1.145 | 将代理列表以机器可读取的 JSON 格式打印出来，以便用于脚本编写（状态栏、会话选择工具、tmux-resurrect 集成） |

在 v2.1.321 之前，当 `agents` 前输入 `--permission-mode`、`--dangerously-skip-permissions`、`--model`、`--effort` 和 `--agent` 时，会与 `--verbose` 之类的标志一起被忽略。

那些完成工作但仍保留后台进程的会话，会从“进行中”状态变为“已完成”状态（v2.1.141 修复）。在连接的代理会话中，`Shift+Tab` 会依次切换各种权限模式，包括自动模式（v2.1.143）。

**GitLab 合并请求（v2.1.233）** — Agent View 能够识别 GitLab MR URL 和 GitHub PR URL，并将合并请求显示为 `!N` 格式（GitHub 拉取请求则显示为 `#N` 格式）。同样的更新还让 `--worktree` 能够接受 GitLab MR URL。

**固定会话** — 在 `claude agents` 中的某个会话上按 `Ctrl+T` 键来固定该会话（v2.1.147）。被固定的后台会话在空闲时仍然存活，当需要应用 Claude Code 更新时，这些会话会被重新启动；而在记忆压力过大时，这些会话才会被移除，此时只有非固定的会话会保留下来。（这个 `Ctrl+T` 功能仅适用于 Agent View；在主会话中，它则用于切换任务列表视图。）

**新会话的默认设置（v2.1.299）** — 在代理视图中，`/effort` 和 `/fast` 设定了新会话的起始值；而简单的 `/model`、`/effort` 或 `/fast` 则会打开选择器。

---

## 高价值应用场景

### 1. CI/CD 集成

在 CI/CD 流水线中使用 Claude Code，以实现自动化的代码审查、测试和文档生成。

**GitHub 操作示例：**

```yaml
name: AI Code Review

on: [pull_request]

jobs:
  review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Install Claude Code
        run: npm install -g @anthropic-ai/claude-code

      - name: Run Code Review
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          claude -p --output-format json \
            --max-turns 5 \
            "Review the changes in this PR for:
            - Security vulnerabilities
            - Performance issues
            - Code quality
            Output as JSON with 'issues' array" > review.json

      - name: Post Review Comment
        uses: actions/github-script@v7
        with:
          script: |
            const fs = require('fs');
            const review = JSON.parse(fs.readFileSync('review.json', 'utf8'));
            // Process and post review comments — 处理并发布审查意见
```

**Jenkins 流水线：**

```groovy
pipeline {
    agent any
    stages {
        stage('AI Review') {
            steps {
                sh '''
                    claude -p --output-format json \
                      --max-turns 3 \
                      "Analyze test coverage and suggest missing tests" \
                      > coverage-analysis.json
                '''
            }
        }
    }
}
```

**无头 `ultrareview`（需要 v2.1.227+；`--trust-workspace` 需要 v2.1.309+）：**

```yaml
# .github/workflows/ultrareview.yml
# Check out a branch you trust, e.g. actions/checkout with `ref: ${{ github.base_ref }}`; — 检出可信分支，例如用 actions/checkout 检出目标分支。
# ultrareview clones the pull request itself in the cloud. — ultrareview 会在云端自行克隆拉取请求。
- name: Claude ultrareview
  run: claude ultrareview ${{ github.event.pull_request.number }} --trust-workspace --json --no-post > review.json
```

`claude ultrareview` 审查完成后，无论是否发现问题都返回 0。无法启动、发生错误、超时或文件夹未受信任时返回 1。在启动审查、等待结果或发布 `--post` 评论期间按 Ctrl-C 会返回 130。因此，应根据 `review.json` 中的审查结果决定 PR 能否通过，单看退出码无法判断。在 CI 中，运行程序无法判断你是否信任结账过程。因此，从 v2.1.309 开始，除非你在提交编号或基础分支之后传入 `--trust-workspace` 值（该值没有实际意义），或者在作业环境中设置 `CLAUDE_CODE_DISABLE_ULTRAREVIEW_TRUST_CHECK=1`，否则系统会返回 1 并输出 `Error: Workspace not trusted`。只应在你信任的结算环节使用。从 v2.1.260 开始，使用 `--timeout <minutes>` 可以覆盖默认的 45 分钟时间限制。`--post` 会将完成的报告内容提交到拉取请求中；而 `--no-post` 则仅将其输出到标准输出中，当后续的 CI 步骤负责格式化报告时，就可以使用这种方式了。

### 2. 脚本管道

通过 Claude 处理文件、日志和数据以进行分析。

**日志分析：**

```bash
# Analyze error logs — 分析错误日志
tail -1000 /var/log/app/error.log | claude -p "summarize these errors and suggest fixes"

# Find patterns in access logs — 在访问日志中查找规律
cat access.log | claude -p "identify suspicious access patterns"

# Analyze git history — 分析 Git 历史
git log --oneline -50 | claude -p "summarize recent development activity"
```

**代码处理：**

```bash
# Review a specific file — 审查指定文件
cat src/auth.ts | claude -p "review this authentication code for security issues"

# Generate documentation — 生成文档
cat src/api/*.ts | claude -p "generate API documentation in markdown"

# Find TODOs and prioritize — 查找待办事项并排定优先级
grep -r "TODO" src/ | claude -p "prioritize these TODOs by importance"
```

### 3. 多会话工作流

管理具有多个对话线程的复杂项目。

```bash
# Start a feature branch session — 为功能分支启动会话
claude -r "feature-auth" "let's implement user authentication"

# Later, continue the session — 稍后继续会话
claude -r "feature-auth" "add password reset functionality"

# Fork to try an alternative approach — 创建分支尝试其他方案
claude --resume feature-auth --fork-session "try OAuth instead"

# Switch between different feature sessions — 在不同功能的会话间切换
claude -r "feature-payments" "continue with Stripe integration"
```

### 4. 自定义代理配置

为团队的工作流程定义专门的代理。

```bash
# Save agents config to file — 将代理配置保存到文件
cat > ~/.claude/agents.json << 'EOF'
{
  "reviewer": {
    "description": "Code reviewer for PR reviews — 负责审查 PR 的代码审查员",
    "prompt": "Review code for quality, security, and maintainability.",
    "model": "opus"
  },
  "documenter": {
    "description": "Documentation specialist — 文档专家",
    "prompt": "Generate clear, comprehensive documentation.",
    "model": "sonnet"
  },
  "refactorer": {
    "description": "Code refactoring expert — 代码重构专家",
    "prompt": "Suggest and implement clean code refactoring.",
    "tools": ["Read", "Edit", "Glob"]
  }
}
EOF

# Use agents in session — 在会话中使用代理
claude --agents "$(cat ~/.claude/agents.json)" "review the auth module"
```

### 5. 批量处理

使用一致的设置处理多个查询。

```bash
# Process multiple files — 处理多个文件
for file in src/*.ts; do
  echo "Processing $file..."
  claude -p --model haiku "summarize this file: $(cat $file)" >> summaries.md
done

# Batch code review — 批量审查代码
find src -name "*.py" -exec sh -c '
  echo "## $1" >> review.md
  cat "$1" | claude -p "brief code review" >> review.md
' _ {} \;

# Generate tests for all modules — 为所有模块生成测试
for module in $(ls src/modules/); do
  claude -p "generate unit tests for src/modules/$module" > "tests/$module.test.ts"
done
```

### 6. 注重安全的开发流程

使用权限控制以确保安全操作。

```bash
# Read-only security audit — 只读安全审计
claude --permission-mode plan \
  "audit this codebase for security vulnerabilities" \
  --tools "Read,Grep,Glob"

# Block dangerous commands — 阻止危险命令
claude "help me clean up this project" \
  --disallowedTools "Bash(rm:*)" "Bash(curl:*)" "Bash(wget:*)"

# Restricted automation — 限制自动化操作范围
claude -p "find all hardcoded credentials" \
  --max-turns 2 \
  --allowedTools "Read,Glob"
```

### 7. JSON API 集成

将 Claude 作为具有 `jq` 解析功能的工具的可编程 API 使用。

```bash
# Get structured analysis — 获取结构化分析结果
claude -p --output-format json \
  --json-schema '{"type":"object","properties":{"functions":{"type":"array"},"complexity":{"type":"string"}}}' \
  "analyze main.py and return function list with complexity rating"

# Integrate with jq for processing (schema output lands in .structured_output) — 配合 jq 处理，符合 schema 的结果写入 .structured_output
claude -p --output-format json \
  --json-schema '{"type":"object","properties":{"endpoints":{"type":"array"}}}' \
  "list all API endpoints" | jq '.structured_output.endpoints[]'

# Use in scripts — 在脚本中使用
RESULT=$(claude -p --output-format json \
  --json-schema '{"type":"object","properties":{"secure":{"type":"boolean"},"issues":{"type":"array"}},"required":["secure","issues"]}' \
  "is this code secure?" < code.py)
if echo "$RESULT" | jq -e '.structured_output.secure == false' > /dev/null; then
  echo "Security issues found!"
  echo "$RESULT" | jq '.structured_output.issues[]'
fi
```

### jq 解析示例

使用 `jq` 解析和处理 Claude 的 JSON 输出。回复文本位于 `.result`。使用 `--json-schema` 时，验证后的对象位于 `.structured_output`（下文的 `$SCHEMA` 代表定义各个过滤器所读取字段的 schema）：

```bash
# Extract the response text — 提取回复文本
claude -p --output-format json "analyze this code" | jq -r '.result'

# Filter array elements — 筛选数组元素
claude -p --output-format json --json-schema "$SCHEMA" "list issues" | jq -r '.structured_output.issues[] | select(.severity=="high")'

# Extract multiple fields — 提取多个字段
claude -p --output-format json --json-schema "$SCHEMA" "describe the project" | jq -r '.structured_output | {name, version, description}'

# Convert to CSV — 转换为 CSV
claude -p --output-format json --json-schema "$SCHEMA" "list functions" | jq -r '.structured_output.functions[] | [.name, .lineCount] | @csv'

# Conditional processing — 条件处理
claude -p --output-format json --json-schema "$SCHEMA" "check security" | jq 'if (.structured_output.vulnerabilities | length) > 0 then "UNSAFE" else "SAFE" end'

# Extract nested values — 提取嵌套值
claude -p --output-format json --json-schema "$SCHEMA" "analyze performance" | jq '.structured_output.metrics.cpu.usage'

# Process entire array — 处理整个数组
claude -p --output-format json --json-schema "$SCHEMA" "find todos" | jq '.structured_output.todos | length'

# Transform output — 转换输出
claude -p --output-format json --json-schema "$SCHEMA" "list improvements" | jq '.structured_output.improvements | map({title: .title, priority: .priority})'
```

在存储了 claude.ai 登录信息后，JSON 结果中还会包含 `credential_expires_at` 信息；在登录结束前 10 天，文本输出会显示一行错误提示信息（v2.1.318）。

---

## 模型

Claude Code 支持多种具有不同功能的模型：

| 模型 | ID | 上下文窗口 | 备注 |
|-------|-----|----------------|-------|
| Opus 5.5 | `claude-opus-5-5` | 1M token | 自 v2.1.280 起，Pro、Max、Ultra、Team、Enterprise 以及 Anthropic API、Claude Platform on AWS、Amazon Bedrock 和 Google Cloud 的 Agent Platform 均将其用作默认模型和默认 Opus 模型（Pro 和 Team Standard 原先默认使用 Sonnet 5）。自 v2.1.332 起，Microsoft Foundry 上的 `opus` 和 `default` 分别指向 Opus 5.5 和 Sonnet 5.5（此前为 Opus 4.6 和 Sonnet 4.5）。支持自适应推理强度 `low → max`，默认为 `medium`。无法关闭思考功能。需要 v2.1.280+ |
| Sonnet 5.5 | `claude-sonnet-5-5` | 1M token | 自 v2.1.284 起是 Anthropic API 的默认 Sonnet 模型（`sonnet` 别名指向它）。自 v2.1.332 起也是 Google Cloud 的 Agent Platform 和 Microsoft Foundry 的默认 Sonnet 模型，同时还是 Foundry 的默认模型。`sonnet` 在 Amazon Bedrock 上仍指向 Sonnet 4.5，仅在 Mantle 上指向 Sonnet 5。支持自适应推理强度 `low → max`，默认为 `medium`。无法关闭思考功能，不支持快速模式。需要 v2.1.284+ |
| Haiku 5.5 | `claude-haiku-5-5` | 1M token | 自 v2.1.293 起是 Anthropic API 的默认 Haiku 模型（`haiku` 别名指向它）。Bedrock、Vertex、Foundry、Claude Platform on AWS 和 Claude Models on Google Cloud 上的 `haiku` 仍指向 Haiku 4.5，但据更新日志，自 v2.1.339 起，Bedrock、Vertex 和 Foundry 的 `/model` 列表中也有 Haiku 5.5。支持自适应推理强度 `low → max`，默认为 `medium`。无法关闭思考功能。需要 v2.1.293+ |
| Sonnet 5 | `claude-sonnet-5` | 1M token | 从 v2.1.197 起是 Pro 和 Team Standard 席位的默认模型，直到 v2.1.280 改为 Opus 5.5。原生上下文窗口为 1M token |
| Opus 5 | `claude-opus-5` | 1M token | 从 v2.1.219 起是默认 Opus 模型，直到 v2.1.280 改为 Opus 5.5。仍可选择。支持自适应推理强度 `low → max`，默认为 `high` |
| Opus 4.8 | `claude-opus-4-8` | 1M token | 上一代旗舰模型 Opus，仍可选择。支持自适应推理强度 `low → max`，默认级别为 `high`（v2.1.154） |
| Sonnet 4.6 | `claude-sonnet-4-6` | 1M token | 平衡的速度与能力；在 v2.1.117 中，Pro/Max 订阅用户的默认推理强度值从 `medium` 提升到了 `high` |
| Haiku 4.5 | `claude-haiku-4-5` | 200K token | 上一代 Haiku。Bedrock、Vertex、Foundry、Claude Platform on AWS 和 Claude Models on Google Cloud 上的 `haiku` 别名仍指向它。不支持设置推理强度 |
| Fable 5.2 | `claude-fable-5-2` | 1M token | 自 v2.1.321 起是当前的 Fable 模型。`fable` 别名指向该模型，Claude apps gateway 会话除外（仍指向 Fable 5）。默认推理强度为 `medium`，支持快速模式。需要 v2.1.321+ |
| Fable 5.1 | `claude-fable-5-1` | — | 之前的 Fable 模型（从 v2.1.257 到 v2.1.321 时由 `fable` 指代）；需使用 `/model claude-fable-5-1` 来选择。要求版本为 v2.1.257+ |
| Fable 5 | `claude-fable-5` | — | 属于 Mythos 级别的模型，经过安全调整后可供通用场景使用（v2.1.170） |

> **注意**：Sonnet 4.5 定于 2026 年 11 月 30 日在 Claude API、Claude Platform on AWS、Claude Models on Google Cloud（由 Anthropic 托管）和 Microsoft Foundry 下线。Amazon Bedrock 和 Google Cloud 的 Agent Platform 自行确定下线日期。在 v2.1.332 之前，Google Cloud 的 Agent Platform 和 Microsoft Foundry 上的 `sonnet`，以及 Foundry 上的 `default`，均指向 Sonnet 4.5。因此在这些平台上运行旧版本时，请明确指定更新的模型。Amazon Bedrock 上的 `sonnet` 仍指向 Sonnet 4.5。

### 模型选择

```bash
# Use short names — 使用模型简称
claude --model opus "complex architectural review"
claude --model sonnet "implement this feature"
claude --model haiku -p "format this JSON"

# Use opusplan alias (Opus plans, Sonnet executes) — 使用 opusplan 别名，由 Opus 规划，Sonnet 执行
claude --model opusplan "design and implement the API"

# Toggle fast mode during session — 会话中切换快速模式
/fast
```

> **Fable 5.2 和 `fable` 别名（v2.1.321）**：Fable 5.2（`claude-fable-5-2`）随 **v2.1.321** 发布，`fable` 现在指向该模型。Claude apps gateway 会话是例外，其中的 `fable` 仍指向 **Fable 5**（如果网关支持，可以运行 `/model claude-fable-5-2`）。Fable 5.2 的上下文窗口为 1M，输入和输出价格分别为 $8/Mtok 和 $40/Mtok，缓存读取价格为 $0.20/Mtok。`best` 现在与 `opus` 指向同一模型。在 v2.1.321 之前，如果 Fable 可用，前者会指向 `fable` 对应的模型。Fable 5.1（`claude-fable-5-1`，v2.1.257+）和 Fable 5 仍可通过模型 ID 选择。Pro、Max 和 Ultra 用户首次运行 v2.1.321 或更高版本时，用户设置里保存的 `claude-fable-5-1` 会自动变为 `fable`。Team 和 Enterprise 用户需等到加载组织设置后才会切换。Console 账户、第三方服务以及项目、本地或托管设置会保留 `claude-fable-5-1`。运行 `/model claude-fable-5-1` 可以切回原模型。如果你的组织无法使用最新的 Fable 模型，`fable` 会用上一版 Fable 模型重试一次（v2.1.301）。

> **快速模式可在 Fable 5.2、Opus 5.5、Opus 5 和 Opus 4.8（v2.1.321）上运行**：从 v2.1.219 开始，`/fast` 适用于**Opus 5 和 Opus 4.8**——Opus 4.7 在快速模式下已不再使用。Opus 5 的快速模式费用为每 Mtok $10/$50。快速模式最初在 v2.1.154 中引入到 Opus 4.8 中（其费用约为标准速率的 2 倍，输出速度则约为 2.5 倍），而在 v2.1.142 中，该模式又从 Opus 4.6 切换到了 Opus 4.7。`CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE` env 变量在 v2.1.154 中已被废弃，并于 2026-06-01 被移除；Opus 4.6 版本中不再提供快速模式——请选择 Opus 5 或 Opus 4.8 版本。自 v2.1.280 起，快速模式默认使用 Opus 5.5 版本（$8/$40 模式适用于 Mtok）；Opus 5 和 Opus 4.8 版本则仍可在 $10/$50 版本中作为研究预览使用（Opus 5.5 版本的快速模式通常可正常使用）。自 v2.1.321 起，快速模式也可以在 Fable 5.2 上运行，其运行速度为 $16/$80 per Mtok。在 Fable 5.2 中，只有当你在使用 Fable 5.2 时以 `/fast` 设置开启该模式时，它才能在多个会话中持续运行；而仅使用 `"fastMode": true` 设置则无法实现这种效果。截至 2026 年 10 月 30 日，Opus 4.8 中的快速模式已不再支持，将于 2026 年 11 月 30 日被移除（版本 v2.1.316）。此后，在 Opus 4.8 上使用快速模式请求会引发错误，而非自动切换为标准速度。因此，建议升级到 Opus 5.5，以保持速度提升效果。快速模式和标准速度会分别保留提示词缓存：切换到快速模式后，会以快速模式的速度重新读取对话内容，而之后的每次切换，包括达到限制后的自动回退情况，都会重新读取那些未被缓存的内容，因此应在会话开始时开启此功能。

> **Google Cloud 代理平台（Vertex AI，v2.1.322）上的快速模式**：快速模式仅适用于 Fable 5.2，且只能在 `global`、`us` 或 `eu` 区域使用（例如 `export VERTEX_REGION_CLAUDE_FABLE_5_2=global`）。`/fast` 将会话切换至 Fable 5.2 模式，而不将快速模式设为默认设置；`"fastMode": true` 在设置中的设置则没有任何效果。在 `-p` 运行模式下，`--model claude-fable-5-2 --settings '{"fastMode": true}'` 则采用标准速度。如果代理平台拒绝使用快速模式，Claude Code 就会退回到标准速度运行。

### 推理强度级别（Opus 5 / Sonnet 5 / Opus 4.8 / Opus 4.7）

Fable 模型中的 Opus 5、Sonnet 5、Opus 4.8 和 Opus 4.7 支持根据推理强度进行自适应推理，从最轻到最重依次为：`low`（○）、`medium`（◐）、`high`（●）、`xhigh` 和 `max`。Opus 5.5、Sonnet 5.5 和 Haiku 5.5 则支持所有五种推理强度。在 Fable 5.2、Opus 5.5（自 v2.1.280 起为默认模型）、Sonnet 5.5 和 Haiku 5.5 中，默认值为 `medium`；在 Fable 5.1、Fable 5、Opus 5、Sonnet 5、Opus 4.8（自 v2.1.154 起）、Opus 4.6 和 Sonnet 4.6 中，默认值为 `high`；在 Opus 4.7 中，默认值为 `xhigh`。`xhigh` 可以在 Fable 模型、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8 和 Opus 4.7 上使用；`max` 则适用于 Fable 模型、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8/4.7/4.6 以及 Sonnet 4.6（仅限会话使用）。Haiku 4.5 则没有推理强度设置。在 Opus 4.6/Sonnet 4.6 中，Pro/Max 订阅用户在 v2.1.117 中默认的推理强度值从 `medium` 提升到了 `high`。

```bash
# Set effort level via CLI flag — 通过 CLI 参数设置推理强度
claude --effort high "complex review"

# Set effort level via slash command — 通过斜杠命令设置推理强度
/effort high

# Set effort level via environment variable — 通过环境变量设置推理强度
export CLAUDE_CODE_EFFORT_LEVEL=high   # low, medium, high, xhigh (Fable models, Opus 5.5, Sonnet 5.5, Haiku 5.5, Opus 5, Sonnet 5, Opus 4.8/4.7), or max — default is high on Opus 5 — 选择推理强度，xhigh 仅适用于所列型号，Opus 5 默认使用 high
```

提示词中的“ultrathink”关键词可以触发深度推理；从 v2.1.311 开始，在交互式终端中输入该词时，还会触发 Opus 5.5、Sonnet 5.5、Haiku 5.5、Fable 5.2（v2.1.321+ 版本）以及 Fable 5.1 中的 `xhigh` 操作。通过 Anthropic 的 API 也可以实现此功能（当满足特定条件时呈现彩虹色效果；VS Code 从 v2.1.316 开始支持此功能）。而 `CLAUDE_CODE_DISABLE_ULTRATHINK=1`（v2.1.316）则会停止此功能。`/effort` 滑块还带有**Ultracode**切换功能（Tab 或 `/effort ultracode [on|off]`），这并非模型的推理强度设置——它只是让 Claude 根据会话所处的实际推理强度来管理动态工作流。从 v2.1.284 开始，系统不再强制使用 `xhigh` 级别，当改变推理强度时则保持当前级别不变；而 `--effort ultracode` 以及 Agent SDK 的 `effortLevel: "ultracode"` 则仍然会设置为 `xhigh`。

---

## 关键环境变量

| 变量 | 描述 |
|----------|-------------|
| `ANTHROPIC_API_KEY` | 认证用的 API 密钥 |
| `ANTHROPIC_MODEL` | 覆盖默认模型 |
| `ANTHROPIC_DEFAULT_MODEL` | (v2.1.236) 指定模型新会话的启动时间。与 `ANTHROPIC_MODEL` 那样固定模型不同，`/model` 值仍然可以覆盖该值，并且会在重启后继续有效——这种差异正是该变量的特点。 |
| `ANTHROPIC_CUSTOM_MODEL_OPTION` | API 的自定义模型选项 |
| `ANTHROPIC_DEFAULT_OPUS_MODEL` | 覆盖默认的 Opus 模型 ID |
| `ANTHROPIC_DEFAULT_SONNET_MODEL` | 覆盖默认 Sonnet 模型 ID |
| `ANTHROPIC_DEFAULT_HAIKU_MODEL` | 覆盖默认的 Haiku 模型 ID |
| `MAX_THINKING_TOKENS` | 设定扩展思考 token 预算 |
| `CLAUDE_CODE_EFFORT_LEVEL` | 设置推理强度（`low`/`medium`/`high`/`xhigh`/`max`）——在 Fable 5.2、Opus 5.5、Sonnet 5.5 和 Haiku 5.5 中默认为 `medium`；在 Fable 5.1、Fable 5、Opus 5、Sonnet 5 以及 Opus 4.8 中默认为 `high`（在 Opus 4.7 中则为 `xhigh`）；`xhigh` 则需要使用 Fable 模型、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5 或 Opus 4.8/4.7；`max` 则适用于 Fable 模型、Opus 5.5、Sonnet 5.5、Haiku 5.5、Opus 5、Sonnet 5、Opus 4.8/4.7/4.6 以及 Sonnet 4.6；将 `auto` 或 `unset` 设置为“不发送推理强度”即可，此时将采用 API 的默认设置。它比 `--effort` 和 `/effort` 更优越 |
| `CLAUDE_CODE_SIMPLE` | 最小模式，由 `--bare` 标志设定 |
| `CLAUDE_CODE_SAFE_MODE` | 初始设置为 `1`，所有自定义功能均禁用（CLAUDE.md、插件、技能、钩子、MCP）——以环境变量形式呈现的 `--safe-mode`，用于隔离配置问题（v2.1.169） |
| `CLAUDE_CODE_DISABLE_BUNDLED_SKILLS` | 设置为 `1`，即可隐藏模型中的随附技能、工作流和命令（v2.1.169） |
| `CLAUDE_CODE_DISABLE_AUTO_MEMORY` | 设置为 `1` 可禁用自动记忆（不会创建或加载自动记忆文件） |
| `CLAUDE_CODE_DISABLE_BACKGROUND_TASKS` | 禁用后台任务执行 |
| `CLAUDE_CODE_DISABLE_CRON` | 禁用会话级别的计划任务（`/loop`、cron 工具）；云计划任务不受影响 |
| `CLAUDE_CODE_DISABLE_FEATURE_FLAGS` | 将设置为 `1` 后，功能标志的获取功能将关闭，但遥测功能仍然保持开启状态；此时每个标志都会使用其内置的默认值。设置后，“远程控制”以及其他需要获取功能标志的功能将无法使用。旧名称 `DISABLE_GROWTHBOOK` 仍然有效（版本 v2.1.319） |
| `CLAUDE_CODE_DISABLE_GIT_INSTRUCTIONS` | 禁用与 git 相关的说明 |
| `CLAUDE_CODE_DISABLE_TERMINAL_TITLE` | 禁用终端标题更新 |
| `CLAUDE_CODE_DISABLE_1M_CONTEXT` | 禁用 1M token 上下文窗口 |
| `CLAUDE_CODE_DISABLE_MOUSE_CLICKS` | 在全屏模式下禁用鼠标点击/拖拽/悬停操作；滚轮滚动功能仍然可用（v2.1.195+） |
| `CLAUDE_CODE_DISABLE_NESTED_SESSION_ID` | 在自托管运行器中将设置为 `1`，因此在会话中进行的 `claude -p` 运行会使用该会话的 ID 和记录，与 v2.1.317 相同 |
| `CLAUDE_CODE_DISABLE_NONSTREAMING_FALLBACK` | 禁用非流传输备用方案 |
| `CLAUDE_CODE_ENABLE_TASKS` | 任务工具为默认设置；将它设置为 `0` 即可恢复到传统的 `TodoWrite` 工具 |
| `CLAUDE_CODE_TASK_LIST_ID` | 跨会话共享的命名任务目录 |
| `CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION` | 切换提示词建议（`true`/`false`） |
| `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` | 启用实验性代理团队 |
| `CLAUDE_CODE_NEW_INIT` | 使用新的初始化流程 |
| `CLAUDE_CODE_SUBAGENT_MODEL` | 子代理执行的模型 |
| `CLAUDE_CODE_PLUGIN_SEED_DIR` | 插件种子文件目录 |
| `CLAUDE_CODE_SUBPROCESS_ENV_SCRUB` | 需要从子进程中清除的环境变量 |
| `CLAUDE_AUTOCOMPACT_PCT_OVERRIDE` | Override 自动压缩百分比 |
| `CLAUDE_CODE_AUTO_COMPACT_WINDOW` | 自动压缩窗口，范围从 `100000` 到 `1000000` 个 token。从 v2.1.304 开始，支持 `k`/`M` 这样的后缀，比如 `200k`；之前的版本会将 `200k` 视为 200，并限制为 100K。对于超出范围的值，系统会发出警告 |
| `CLAUDE_STREAM_IDLE_TIMEOUT_MS` | 流空闲超时时间（以毫秒为单位） |
| `API_TIMEOUT_MS` | 每个 API 请求尝试收到响应头所需的时间（默认为 600000）。从 v2.1.305 开始，`0` 取消了这一限制；不过非流式请求在本地仍会在 300 秒后停止 |
| `CLAUDE_CODE_WARN_DISK_FREE_GIB` / `CLAUDE_CODE_WARN_MEMORY_FREE_GIB` | 整个 GiB 阈值：低于此数值时，Claude 会提示工作目录文件系统中的空闲磁盘空间/可用记忆（记忆：适用于 Linux 和 WSL）；仅指启动环境（版本 v2.1.304） |
| `SLASH_COMMAND_TOOL_CHAR_BUDGET` | 斜杠命令工具的角色预算 |
| `ENABLE_TOOL_SEARCH` | 启用工具搜索功能 |
| `MAX_MCP_OUTPUT_TOKENS` | MCP 工具输出的最大标记数 |
| `CLAUDE_CODE_PERFORCE_MODE` | 将 `1` 设置为启用 Perforce 感知的写保护功能：当目标文件没有所有者 Write 位时，Edit、写入和 NotebookEdit 操作会提示 `p4 edit <file>`，而 Perforce 会在同步后的文件中清除该位，直到 `p4 edit` 打开这些文件为止（在 v2.1.98 中新增此功能）。从 v2.1.323 开始，当找到 Perforce 设置且模式为关闭时，启动时会显示关于该变量的提示信息 |
| `DISABLE_UPDATES` | 阻止所有更新途径，包括手动运行 `claude update`。比只阻止后台自动更新程序的 `DISABLE_AUTOUPDATER` 更严格（v2.1.118+） |
| `CLAUDE_CODE_HIDE_CWD` | 当设置为 `1` 时，会在启动图标中隐藏当前工作目录（用于隐私保护/屏幕共享使用）（v2.1.119+ 版本） |
| `CLAUDE_CODE_FORK_SUBAGENT` | 将 `0` 设置为 0 可以关闭代理。从 v2.1.302 开始，这些功能默认在终端、`claude -p`Agent SDK、桌面应用和 VS Code 中处于开启状态；在 v2.1.302 之前，则需要将 `1` 设置为开启这些功能，在 `claude -p` 和 Agent SDK 中也是如此。 |
| `CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS` | 在空闲状态下等待后台任务时，以毫秒为单位设定上限。例如，在 `-p` 运行的最后一轮之后，子代理和工作流等的等待时间即为上限。默认值为 `600000`（10 分钟）；`0` 则无限等待（适用于 v2.1.182+ 版本）。从 v2.1.328 开始，使用 `CLAUDE_CODE_FORK_SUBAGENT=0` 时，后台子代理及其等待的任务数量将按 10 分钟的等待时间来计算；对于更长的任务链，可提高此值（更新日志） |
| `CLAUDE_CODE_DISABLE_DEFERRED_TOOL_RESUME` | 设为 `1` 后，用 `-p` 恢复或继续会话时，系统会跳过钩子推迟的工具调用。Claude 仍可重新发起该调用。在设置文件的 `env` 区块中配置此项无效（v2.1.328+） |
| `CLAUDE_CODE_SIMPLE_SYSTEM_PROMPT` | 选择完整的系统提示，或者选择包含简化工具描述的较短版本。未设置：Haiku 4.5、Sonnet 5、Opus 4.7 以及这些系列中更早的模型使用完整提示，而较新的模型则使用较短提示。`1` 在任何模型上都使用较短提示；`0` 在任何模型上都使用完整提示。提示词包含了完整的工具集、钩子、MCP 服务器以及 CLAUDE.md 发现功能。从 v2.1.330 开始，那些包含“sonnet”或“haiku”的模型名称将使用更短的提示词来表示，就像其他无法识别的模型名称一样（更新日志） |
| `CLAUDE_CODE_MAX_OUTPUT_TOKENS` | 大多数请求所允许的最大输出 token 数。超过模型上限的值会自动调低至上限。如果 Claude Code 无法识别模型 ID，则默认值为 32000，上限为 128000。根据更新日志，v2.1.326 新增了在 `max_tokens` 超过模型限制时自动重试的行为，v2.1.329 移除了这一行为（如果网关后的模型支持的输出 token 更少，请将此变量设为该模型的上限），v2.1.330 又恢复了自动重试 |
| `CLAUDE_CODE_FULL_SIGN_IN_LINK` | 当短链接出现错误或脚本需要从该链接获取值时，将设置值设为 `1`，以显示完整的 claude.ai 登录链接。可以在 shell 或用户设置中设置此值（适用于 v2.1.330 及以上版本） |
| `OTEL_RESOURCE_INCLUDE_HOST` | 设为 `1` 后，会将机器名称和 ID 分别以 `host.name` 和 `host.id` 的形式添加到 OpenTelemetry 资源属性中（默认关闭）。请在 shell、用户设置或托管设置中配置。项目设置和本地设置会忽略该项（v2.1.326+） |
| `CLAUDE_CODE_DISABLE_SHELL_HEAD_START` | 将 `1` 设置为该值后，就会在会话的第一个 Bash 命令被确认之前停止 Shell 启动文件的运行。从 v2.1.327 开始，即使该命令被拒绝，这些文件仍可能提前运行，以加快启动过程。在 Windows 系统上，该设置还会关闭 PowerShell 的提前启动行为；v2.1.346 则进一步将这一功能扩展到了 Bedrock、Vertex 和 Foundry 系统，以及 telemetry 功能被关闭的会话中（更新日志）。需要 v2.1.327 或更高版本才能使用此功能（环境变量） |
| `CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN` | 设置为 `1` 可以退出全屏替代屏幕渲染器；会话则仍保持在正常的终端滚动功能中。当将文本记录传输到日志中，或与 `script(1)`（v2.1.132+）配合使用时，此设置非常有用。 |
| `CLAUDE_CODE_SESSION_ID` | 设置在 Claude Code 启动的每个 Bash 工具子进程中；其值与钩子输入 JSON 中的 `session_id` 相等。用于将 Bash 日志与钩子遥测数据进行关联（版本 v2.1.132+）。 |
| `CLAUDE_CODE_ENABLE_FEEDBACK_SURVEY_FOR_OTEL` | 设置为 `1` 后，即可重新启用 Anthropic 的会话质量调查功能，用于处理 OpenTelemetry 类型的数据。在 OTEL 部署中（v2.1.136+ 版本），该功能默认处于关闭状态。 |
| `OTEL_LOG_TOOL_DETAILS` | 设置为 `1` 后，OpenTelemetry 事件中的自定义和 MCP 命令名称将被隐藏（v2.1.117+ 版本）。隐藏功能仍为默认设置。此外，`classifier_category` 到 `tool_decision` 事件也支持此功能（v2.1.301）。从 v2.1.346 开始，模型所使用的工具名称也会出现在 OpenTelemetry 追踪段中（更新日志）。 |
| `OTEL_LOG_SYSTEM_PROMPTS` | (v2.1.346) 在终端和 SDK 会话中的 OpenTelemetry 追踪区间上显示自定义及附加系统提示；默认情况下不显示（来自更新日志；环境变量文档中尚未提及） |
| `CLAUDE_CODE_OTEL_CONTENT_MAX_LENGTH` | 配置应用于 OpenTelemetry 内容属性的截断限制（默认为 60 KB）（v2.1.214） |
| `FORCE_HYPERLINK` | 设置为 `0` 可以取消使用页脚中的可点击新闻标签超链接，即使无法自动检测终端支持时，这些链接仍然会显示（v2.1.217） |
| `ANTHROPIC_BEDROCK_SERVICE_TIER` | 选择 Bedrock 服务级别：`default`、`flex` 或 `priority`（v2.1.122+） |
| `AI_AGENT` | 在子流程中自动设置，这样外部 CLI（例如 `gh`）就可以将流量归因于 Claude Code（v2.1.120+） |
| `CLAUDE_CODE_FORCE_SYNC_OUTPUT` | 设置为 `1`，以强制在自动检测失败的场景下（例如 Emacs `eat`）实现同步输出（v2.1.129+） |
| `CLAUDE_CODE_PACKAGE_MANAGER_AUTO_UPDATE` | 设置为 `1` 后，即可启用 Homebrew/WinGet 安装的后台升级功能（这些安装通常不会自动更新）（版本 v2.1.129+） |
| `CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY` | 已设置 `ANTHROPIC_BASE_URL` 时，可将此项设为 `1`，启用网关的 `/v1/models` 发现功能。否则 `/model` 会显示内置静态列表（v2.1.129+） |
| `CLAUDE_CODE_DISABLE_STRUCTURED_OUTPUTS` | 设置为 `1` 后，将停止发送结构化输出 `output_config.format` 字段及其对应的 `anthropic-beta` 值，适用于那些上游系统拒绝这些数据的 LLM 网关。其他尚未发布的特性中，`CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS` 功能也被关闭了（版本 v2.1.288） |
| `CLAUDE_CODE_ENABLE_AUTO_MODE` | 在 Bedrock、Vertex 和 Foundry 平台上，自动模式已通过选项启用（版本为 v2.1.158–v2.1.206）。从 v2.1.207 开始，对于 Sonnet 5、Opus 4.7/4.8 以及 Fable 5（Opus 5 在 v2.1.219 中引入），这些平台默认支持自动模式——此设置仅为兼容性考虑而存在，实际上并无任何影响 |
| `CLAUDE_CODE_MAX_WEB_SEARCHES_PER_SESSION` | 将 WebSearch 工具调用次数限制在每会话内，以防止搜索循环无限持续。默认值为 200（v2.1.212）。自 v2.1.290 起，在交互式会话中预算会随时间自动补充——参见 `CLAUDE_CODE_WEB_SEARCH_REFILLS_PER_HOUR` |
| `CLAUDE_CODE_WEB_SEARCH_REFILLS_PER_HOUR` | 会话的 WebSearch 额度每小时补充的调用次数。交互式会话默认为 `100`，非交互式会话（`-p`）默认为 `0`（不补充）。只能填写数字（v2.1.290） |
| `CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS` | 子代理同时运行。默认值为 20（v2.1.217） |
| `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` | 控制嵌套子代理可以深入到的深度。从 v2.1.219 开始，默认设置为**3 层**（之前为 1 层）；将设置改为 `1` 则完全禁用嵌套功能 |
| `CLAUDE_CODE_MCP_AUTO_BACKGROUND_MS` | 在长时间运行的 MCP 调用自动恢复后台之前所需的阈值，以毫秒为单位。默认值为 120000（2 分钟）（v2.1.212） |
| `CLAUDE_CODE_DISABLE_MCP_TASK_BACKGROUND` | 设置为 `1`，因此 Claude 会在交互会话中等待 MCP 任务的结果；两分钟后仍会自动进入后台状态（v2.1.304） |
| `CLAUDE_AX_SCREEN_READER` | 将值设置为 `1` 可启用纯文本屏幕阅读器显示模式，将值设置为 `0` 则禁用该功能。其效果与 `--ax-screen-reader` 或 `"axScreenReader": true` 在用户设置或管理设置中相同（版本 v2.1.208）。自版本 v2.1.305 起，该键以及设置中的 `env` 块中的此变量在项目和本地设置中将被忽略 |
| `CLAUDE_CLIENT_PRESENCE_FILE` | 在机器上使用时，指向标记文件以禁用移动推送通知（版本 v2.1.181+）。注意：名称是 `CLAUDE_CLIENT_PRESENCE_FILE`，不是 `CLAUDE_CODE_CLIENT_PRESENCE_FILE`。 |
| `CLAUDE_CODE_MAX_RETRIES` | API 重试的最大次数。在 v2.1.186 中限制为 15 次。 |
| `CLAUDE_CODE_RETRY_WATCHDOG` | 对于无人值守会话，建议采用重试控制，作为提升 `CLAUDE_CODE_MAX_RETRIES` 功能的替代方案（v2.1.186+）。 |
| `CLAUDE_CODE_RETRY_WATCHDOG_MAX_WAIT_MS` | 当 `CLAUDE_CODE_RETRY_WATCHDOG` 被设定时，每个 API 请求在等待 `429` 和 `529` 错误时允许的最长等待时间，以毫秒为单位；一旦达到该时间，下一个此类错误就会导致请求终止。为正整数字，以纯数字形式表示（例如，`1800000` 表示 30 分钟）；未设定则意味着没有限制（v2.1.295） |
| `CLAUDE_CODE_RETRY_WATCHDOG_MAX_USAGE_LIMIT_WAIT_MS` | 无人工干预重试模式（`CLAUDE_CODE_RETRY_WATCHDOG`）等待的最长使用限制重置时间；当达到限制时，请求会立即执行，而不再等待（v2.1.301） |
| `CLAUDE_CODE_RETRY_WATCHDOG_USAGE_LIMIT_RECHECK_MS` | 检查 claude.ai 使用限制是否提前解除与 `CLAUDE_CODE_RETRY_WATCHDOG` 等待重置之间的最小间隔；`60000` 到 `10800000` 则直接显示数字。未解除则表示没有进行任何检查（v2.1.305） |
| `CLAUDE_CODE_RETRY_WATCHDOG_MAX_SUBAGENT_MODEL_LIMIT_WAIT_MS` | 让无监控重试模式（`CLAUDE_CODE_RETRY_WATCHDOG`）在达到某些使用限制时结束子代理的等待，而不是一直休眠直到限制解除（v2.1.336；更新日志来源，环境变量文档中尚未提及此选项） |
| `CLAUDE_CODE_OVERLOADED_RETRY_BASE_DELAY_MS` | 自动重试被 `529` 过载错误拒绝的请求的指数退避延迟，以毫秒为单位，默认值为 500。以纯数字表示时，范围为 500 到 32000 毫秒；当使用 `CLAUDE_CODE_RETRY_WATCHDOG=1` 模式或快速模式（v2.1.292）时则无影响 |
| `CLAUDE_ENABLE_STREAM_WATCHDOG` | 所有提供方默认都启用流式空闲监控机制（在 5 分钟内没有流事件时则中断/重试）；将设置改为 `0` 即可禁用该机制（v2.1.196）。 |
| `CLAUDE_CODE_MCP_TOOL_IDLE_TIMEOUT` | 针对没有响应而陷入停滞的远程 MCP 工具调用，可取消 5 分钟的空闲中断机制（v2.1.187+）。 |
| `CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE` | **已移除（在 v2.1.160 中无需操作）。** 之前，快速模式（`/fast`）被固定为 Opus 4.6。`/fast` 仅适用于**Fable 5.2（v2.1.321+ 版本）、Opus 5.5（从 v2.1.280 起为默认模式）、Opus 5 以及 Opus 4.8**——而 Opus 4.8 的快速模式已不再被使用，该模式将在 2026 年 11 月 30 日 v2.1.316 中被移除；Opus 4.6 和 Opus 4.7 则不再支持快速模式。 |
| `CLAUDE_CODE_MCP_STARTUP_WAIT_MS` | 设定第一个非交互式轮次等待 MCP 服务器连接的时间上限。将 `0` 设置为不等待（v2.1.274），不过从 v2.1.284 开始，第一个轮次仍然会等待最多 2 秒，等待的服务器由 `--allowedTools` 或 `mcp_tool` 钩子标识 |
| `MCP_PROTOCOL_NEGOTIATION` | 仅在 v2 MCP 客户端运行时中，Claude Code 会针对 MCP 协议修订版 2026-07-28 对服务器进行探测：`auto` 探测 HTTP、claude.ai 连接器以及 stdio 服务器；`legacy` 则不进行任何探测。在调试日志中（v2.1.221），任何其他值都会被忽略，并会给出警告。如果未设置该选项，Claude Code 就可以在 7 天内不向标准输入服务器提问；例如，当服务器被请求时关闭时，它就会不再向服务器提问（v2.1.318）。如果将 `auto` 设置为真，则 Claude Code 会更快地向服务器提问。 |
| `CLAUDE_CODE_DISABLE_WEB_FETCH` | 关闭 WebFetch 工具（v2.1.285） |
| `CLAUDE_CODE_NONSTREAMING_TIMEOUT_RETRIES` | Caps 表示超时后的非流媒体备用请求被重新发送的次数（v2.1.285） |
| `CLAUDE_CODE_WEBFETCH_DEADLINE_MS` | 覆盖了 WebFetch 的 300 秒截止时间，该截止时间是在 v2.1.268 中引入的。将 `0` 设置为禁用该截止时间（v2.1.268） |
| `CLAUDE_CODE_WORKFLOW_MAX_CONCURRENT_AGENTS` | 提高了工作流工具每次运行的并发代理上限。支持 1–256（v2.1.269）个值 |
| `CLAUDE_CODE_AUTO_MODE_SERVER` | 设置为 `0` 后，将使用 Claude Code 自带的自动模式分类器进行请求处理，而无需服务器端审核——在 Bedrock、Vertex、Foundry 以及自 v2.1.278 起的网关上如此操作；而在自 v2.1.281 起的直接 Anthropic API 连接中，本地分类器也会计入使用量，此时则选择 `1` 模式 |
| `CLAUDE_CODE_AUTO_MODE_MODEL` | 客户端自动模式分类器的完整模型 ID，例如 `claude-sonnet-4-6`——该模型使用 Sonnet 5——不会改变服务器端自动模式的模型。对于 Opus 5、Sonnet 5.5、Opus 5.5，或者符合你组织政策所不涵盖的模型（v2.1.302），则被忽略。自 v2.1.323 起，它也可以在第三方提供商的 Claude Desktop 会话中作为管理设置使用，一旦 Claude Desktop 包含该版本，就会生效 |
| `CLAUDE_CODE_DISABLE_UNCHECKED_ACTIONS_ERROR` | 从 v2.1.337 开始，在自动模式下运行的 `claude -p` 或 Agent SDK 在执行完成后无法检测操作是否以 `is_error: true` 结束，此时退出码为 1（更新日志）。将设置为 `1` 则会使 `success` 结果的 `is_error` 变为 false；如果以文本或 JSON 格式输出，即使自动模式的安全检查没有在会话中执行，`claude -p` 仍然可以以代码 1 退出。该设置仅从启动环境中读取（v2.1.337+ 版本起） |
| `CLAUDE_CODE_DISABLE_DANGEROUS_RM_TIMEOUT` | 在启动环境中设置为 `1`，以改变关键路径的 `rm`。提示词：在 `--dangerously-skip-permissions`（bypassPermissions）模式下，终端没有时间限制，VS Code 聊天面板会提示你；在自动模式下，则由分类器来决定，在终端或 VS Code 面板中，`-p` 运行，同时 Agent SDK 会话也生效。如果没有它，终端提示会在 2 分钟后拒绝该命令，并给出重写提示，因此无人值守的会话会继续运行（v2.1.281） |
| `CLAUDE_CODE_DISABLE_MOUNTED_DRIVE_RM_PROMPT` | 在启动环境中设置为 `1`（在设置 `env` 块中忽略），以关闭对挂载驱动器路径的递归 `rm` 提示，例如 `/Volumes/USB` 或 WSL 的 `/mnt/c`（v2.1.304） |
| `CLAUDE_CODE_DISABLE_ULTRAREVIEW_TRUST_CHECK` | 在启动环境中将设置为 `1`，这样 `claude ultrareview` 就不会与 `Error: Workspace not trusted` 一起出现在无法处理的文件夹中，比如在持续集成环境中；仅在你信任的文件夹中每次运行时使用（v2.1.309 版） |
| `CLAUDE_CODE_DISABLE_FILE_MENTIONS` | 设置为 `1` 后，`@` 中提及的文件和目录将停止扩展；Claude 会记录这些路径，并提示用户使用其文件工具来读取这些路径。在项目和本地设置中未被考虑（v2.1.299） |
| `CLAUDE_CODE_IDLE_COMPACT_MIN_TOKENS` | 空闲压缩适用的上下文大小，以标记数表示（默认为 `200000`；小于 `100000` 的值将提升至 `100000`）。通过 `"idleCompaction": false` 可以关闭空闲压缩，或在 `/config` 的 `Idle compaction` 行中关闭它（v2.1.302）。该功能在 v2.1.299 中添加；需要 v2.1.290 及以上版本才能使用 |
| `CLAUDE_CODE_GZIP_REQUEST_BODIES` | 设置为 `0` 后，将停止对发送到 `api.anthropic.com` 的大型 API、遥测数据以及工件发布请求体的 Gzip 压缩。通过代理、客户端证书或 `NODE_EXTRA_CA_CERTS` 来自动跳过压缩操作；如果 TLS 检查代理 Claude Code 无法检测到压缩请求中的错误，则使用 `0`。自 v2.1.300 起，即使禁用遥测功能，也仍然会应用压缩功能（v2.1.300） |
| `CLAUDE_CODE_DISABLE_RESPONSE_COMPRESSION` | 设置为 `1`，以便在代理未完成压缩处理时请求未压缩的模型响应。不推荐用于自托管运行器或远程控制；在项目和本地设置中会被忽略（v2.1.331） |
| `CLAUDE_CODE_ARTIFACT_PUBLISH_EDITS` | 将 `0` 设置为该值后，Claude 就不会对文件进行微小的修改以完成发布过程；随后 Claude 会使用其文件编辑工具对文件进行编辑，然后作为独立步骤进行发布（v2.1.300） |
| `CLAUDE_CODE_EVEN_MORE_DANGEROUSLY_SKIP_PERMISSIONS` | 在启动环境中设置为 `1`（在设置 `env` 块中则被忽略），以便关键路径的 `rm`/`rmdir` 命令在 `bypassPermissions` 模式下无需提示词即可运行；在规划模式下、VS Code 面板、桌面上，或者当应用了 `PermissionRequest` 钩子或 Bash/Edit/Read 询问/拒绝规则时（版本 v2.1.311），则没有效果 |
| `CLAUDE_CODE_MODEL_CATALOG` | 将 `off` 设置为停止 Claude Code 在 Bedrock、Mantle、Vertex 和 Foundry 中从 `downloads.claude.ai` 上的签名文件加载模型设置的功能（版本 v2.1.311） |
| `CLAUDE_CODE_DISABLE_ULTRATHINK` | 设置为 `1` 以关闭 `ultrathink` 关键字（v2.1.316） |
| `CLAUDE_CODE_SUBAGENT_EFFORT` | 当没有其他代理被指定时，子代理就会运行，而不是继承会话的“推理强度”设置（v2.1.316）。从 v2.1.317 开始，与主会话使用不同模型的子代理会使用该模型保存的“推理强度”或默认值，而不是会话本身的“推理强度”设置 |
| `CLAUDE_CODE_DISABLE_AGENT_PROGRESS_SUMMARIES` | 设置为 `1` 后，子代理的进度摘要以及生成这些摘要的请求将被关闭。该功能从 v2.1.318 开始可用，并在 v2.1.323 更新日志中进行了说明；不过环境变量相关文档中尚未提及此功能 |
| `CLAUDE_CODE_RESUME_HINT_COMMAND` | 可以启动 Claude Code 的程序可以设置成让退出提示显示该程序的恢复命令（版本 v2.1.323；来自更新日志，不过环境变量文档页面目前还没有列出这一选项） |
| `CLAUDE_CODE_ENABLE_TODO_TOOLS` | 设置为 `1` 以恢复待办事项/任务跟踪工具（`TaskCreate`/`Get`/`Update`/`List`, `TodoWrite`）。这些工具仅在 Claude 3.x 模型、Opus 4 至 4.7 版本、Sonnet 4 至 4.6 版本以及 Haiku 4.5（v2.1.268）中默认可用 |
| `CLAUDE_CODE_WEBFETCH_CACHE_TTL_MS` | WebFetch 缓存已获取的 URL 的时间长度。默认为 15 分钟（v2.1.233） |
| `CLAUDE_CODE_TOOL_MEMORY_LIMIT` | 仅限 Linux：选择对 Bash 命令应用记忆 cgroup 功能（版本 v2.1.233） |
| `ANTHROPIC_BEDROCK_REGION_PREFIX` | 偏好特定的 Bedrock 跨区域推理配置（v2.1.224） |
| `CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT` | 设置为 `1`，以恢复对未识别模型 ID 的 v2.1.223 自动合并功能（v2.1.223） |
| `CLAUDE_CODE_MAX_CONTEXT_TOKENS` | 指定 Claude Code 按多少 token 计算当前模型的上下文窗口，例如为网关或自定义模型 ID 设置 `400000`。自 v2.1.323 起，遇到无法识别的模型 ID 时，Claude Code 假定窗口为 1M（此前为 200K），并在启动警告中说明这一假设。对于无法识别且不带 `[1m]` 的 ID，单独设置此变量即可生效。根据模型配置文档，从 v2.1.324 起，这也适用于以 `claude-` 开头的 ID，例如网关的 `claude-sonnet-latest`（更新日志将此改动列在 v2.1.325）。对于无法识别但带有 `[1m]` 的 ID，如果要设为小于 1M 的值，还需设置 `CLAUDE_CODE_DISABLE_1M_CONTEXT=1`。对于可识别的 ID，只有同时设置 `DISABLE_COMPACT` 才会生效，后者会关闭所有压缩功能 |
| `CLAUDE_CODE_WORKFLOW_PREFIX_STAGGER_MS` | 设置为 `0` 可禁用动态工作流分发的前缀交错功能（v2.1.229） |
| `CLAUDE_CODE_USER_DIALOG_TIMEOUT_MS` | 覆盖 `dialogExpiry` 设置（v2.1.224） |
| `CLAUDE_CODE_PROJECT_DIR_NAME` | 覆盖了 Claude Code 根据项目路径生成的每个项目转录目录名称（v2.1.234） |

> **这八行内容来自更新日志。** 命令行界面参考页面没有专门的环境变量部分，因此这些内容是从 v2.1.221–v2.1.234 的更新日志中记录的，而非在参考页面中提及。

> **`CLAUDE_CODE_DISABLE_1M_CONTEXT` 的适用范围在 v2.1.223 中扩大**：此变量通过自动压缩，将**所有**原生窗口为 1M token 的 Claude 模型限制在 200K 范围内。此前仅适用于一组固定的模型 ID。

> **`ENABLE_TOOL_SEARCH` 在代理平台（Vertex AI）和网关上**：在 v2.1.221 之前，除非设置 `ENABLE_TOOL_SEARCH=true`，否则工具搜索功能在 Google Cloud 的代理平台上无法使用；现在在 Claude Opus 4.5、Sonnet 4.5、Haiku 4.5 及后续模型中，该功能已经可用了。之前的模型会一次性加载所有 MCP 工具，而 `true` 则不会改变这一情况。工具搜索默认开启。从 v2.1.304 起，使用自定义 `ANTHROPIC_BASE_URL` 网关时也默认开启（从 v2.1.305 起，如果网关返回 400 或 422 拒绝请求，会关闭搜索后重试）。设置 `ENABLE_TOOL_SEARCH=false` 可预先加载所有工具。

> **项目设置中的 OpenTelemetry 变量（v2.1.282）**：项目和本地设置会忽略那些用于启用导出、设置端点或捕获内容等的 OpenTelemetry 变量，比如 `CLAUDE_CODE_ENABLE_TELEMETRY` 和 `OTEL_LOG_*`。

---

## Settings.json 配置键

这些键存储在 `settings.json` 文件中（`~/.claude/settings.json` 用于用户范围，`.claude/settings.json` 用于项目范围），而不是以标志或环境变量形式传递。下表中列出了一些最近添加的 UI/UX 键；关于管理的 `enforceAvailableModels` 键，请参考 [高级功能 → 管理设置](../09-advanced-features/README.md#可用的托管设置)。

| 键 | 描述 |
|-----|-------------|
| `respondToBashCommands` | (v2.1.186) 自动响应 `!` bash 命令的输出。默认值为 `true`。将 `false` 设置为仅用于上下文的（适用于 v2.1.186 之前版本）。详见 [高级功能 → Bash 模式](../09-advanced-features/README.md#bash-模式)。 |
| `wheelScrollAccelerationEnabled` | (v2.1.174) 将参数设为 `false` 可禁用全屏渲染器中的鼠标滚轮滚动加速功能。当鼠标快速滚动超出预期范围时，此设置非常有用。 |
| `footerLinksRegexes` | (v2.1.176) 一系列正则表达式，用于将匹配的链接显示为页脚行中的徽章。该设置可由用户或管理员进行配置。 |
| `language` | 设置 Claude 偏好的响应语言和语音录音语言（例如 `"french"`、`"japanese"`）。在**v2.1.176**中，该设置还决定了自动生成的会话标题所使用的语言。 |
| `sandbox.filesystem.disabled` | (v2.1.216) 在保持网络流量控制的前提下，跳过文件系统的沙箱机制。适用于那种文件沙箱机制会影响工具运行，但网络策略仍需实施的场景。 |
| `emojiCompletionEnabled` | (v2.1.217) 使提示输入中的表情符号短代码能够自动补全（例如输入 `:heart:` 会显示❤️）。将 `false` 设置为禁用即可。 |
| `workflowSizeGuideline` | (v2.1.219) 从任何设置文件中设定动态工作流的大小规范。该规范只是 Claude 所追求的目标，而非硬性限制——默认情况下为中等大小（建议小于 10 个代理），在 Pro 计划下则为小尺寸（v2.1.271+ 版本及以上），也可以选择其他大小或完全无限制。设置此键后，`/config` 中会隐藏“Dynamic workflow size”一行。`CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS` 则是强制执行的并发限制，两者作用不同。 |
| `spellcheck` | (v2.1.235) 使用 `PATH` 中的 `aspell`、`hunspell` 或 `ispell` 中的任意一个来纠正输入中的拼写错误，按此顺序尝试。对象值——`{"enabled": true, "language": "en_GB"}`——默认情况下处于错误状态。**仅从用户设置、`--settings` 标志以及管理设置中读取**：项目 `.claude/settings.json` 或 `.claude/settings.local.json` 中的 `spellcheck` 块将被忽略。另请参阅 [高级功能 → 额外的用户设置](../09-advanced-features/README.md#额外的用户设置)。 |
| `modelPicker` | (v2.1.243) 选择 `/model` 选择器所显示的模型，可以按照自己的顺序和标签来排列。这是少数几种能够“替换”而非“合并”不同设置层级的设置方式。 |
| `promptCacheTtl` | (v2.1.243) 选择主对话的提示词缓存生命周期。 |
| `subagentPromptCacheTtl` | (v2.1.243) 对于子代理的选择，以及主对话之外的其他请求也是如此。 |
| `modelPricing` | (v2.1.243) **管理设置。** 提供组织所约定的价格，因此 `/cost` 状态栏以及遥测信息中显示的也是这些价格，而非标价。 |
| `availableModelsMatch` | (v2.1.283) **管理设置。** 使用 `"exact"` 时，`availableModels` 条目仅能指定其所代表的模型版本，因此新版本在未被列入之前无法被使用。 |
| `deniedModels` | (v2.1.283) **管理设置。** 可以阻止某些特定模型的接入，即使 `availableModels` 允许它们接入也是如此。 |
| `keybindingFlavor` | **自 v2.1.261 起被废弃，不再生效。** 提示词的词编辑键始终遵循 readline 的规范，就像 Bash 一样：`Ctrl+W` 会把字符删除到空白字符处；`Alt+F` 和 `Alt+D` 则会在单词末尾停止；标点符号则用于分隔单词。Claude Code 仍然接受这些键，因此设置该键的配置文件仍然有效。（在 v2.1.238 到 v2.1.260 中，它选择使用 `"classic"` 或 `"readline"`。） |
| `bashOutputMaxChars` | (v2.1.261) Claude 能够直接接收的**成功**的 Bash 或 PowerShell 命令输出字符数最多为 128K。超过这个限制后，Claude 会将输出内容保存到文件中，同时 Claude 还能获得一个简短的预览以及文件路径。设置这个选项后，Claude Code 就会忽略 `BASH_MAX_OUTPUT_LENGTH` 参数。 |
| `taskOutputMaxChars` | （v2.1.261）**已在 v2.1.278 中被取代，现已失效。** 此设置原本限制 Claude 通过 `TaskOutput` 工具读取**后台任务**输出时，能以内联方式接收的字符数。v2.1.278 移除了 `TaskOutput` 工具，Claude 现在用 `Read` 读取后台任务的输出文件，因此该键和 `TASK_MAX_OUTPUT_LENGTH` 均不再生效。Claude Code 仍然接受该密钥，因此设置该密钥的设置文件仍然有效。 |
| `maxEffortLevel` | （v2.1.267）限制 Claude Code 可使用的最高推理强度，适用于所有服务提供商，包括 Bedrock、Vertex 和 Foundry。可以在顶层设置，也可以在 `modelSettings` 下为每个模型单独设置。用户仍可选择更低的级别。 |
| `lockedEffortLevel` | (v2.1.340) **管理设置。** 用于锁定组织的推理强度设置（来自更新日志；目前设置参考中并未提及该选项）。 |
| `bashEditDiffEnabled` | (v2.1.269) Bash 工具结果包含该命令修改过的文件的差异内容。 |
| `syncClaudeAiSkills` / `syncClaudeAiPlugins` | (v2.1.275) 将其设置为 `false`，即可选择不将你在 claude.ai 账户上启用的技能或插件同步到终端会话中。 |
| `attribution` | (v2.1.281) 将 `"attribution": false` 设置为隐藏所有提交和 PR 的归属信息。旧版本的 CLI 不会使用包含该信息的设置文件，因此应在不同版本之间共享的文件中保留对象形式。 |
| `maxProseWidth` | (v2.1.282) 在宽终端上限制 Claude 文本的宽度；表格和代码块则保持完整宽度。 |
| `idleCompaction` | （v2.1.290）离开长对话一段时间后，系统会在提示词缓存即将到期前压缩对话。这样，下一条消息只需附带摘要，无需发送整段对话。在缓存有效期为一小时的交互式终端会话中，当上下文达到 200K token（`CLAUDE_CODE_IDLE_COMPACT_MIN_TOKENS`）且已过去约一小时时，默认启用此行为。从 v2.1.314 开始，它还可以在 VS Code 聊天面板以及桌面应用的“代码”选项卡中运行（无论是本地会话还是 SSH 会话），前提是订阅者关闭了遥测功能，并且在 Bedrock、Vertex、Foundry 和 LLM 网关中，当一小时内的提示词缓存被启用后也能运行。将 `false` 设置为关闭它，或者从 `/config` 中的 `Idle compaction` 行来关闭它（v2.1.302）；`DISABLE_AUTO_COMPACT` 同样可以关闭它。 |
| `permissions.denyInsteadOfPrompting` | (v2.1.319) `true` 拒绝了那个本应等待权限提示的工具调用请求，然后继续处理后续操作；即使调用了允许规则，你的权限模式或自动模式仍然生效。用户或管理设置，或者 `--settings`——仓库都无法对此进行设置 |
| `customHeadersHelper` | (v2.1.341) 这是一个命令，用于输出以字符串值表示的 JSON 对象，例如 `{"X-Workspace-Token": "abc123"}`。适用于那些需要在额外头部中携带临时 token 的网关。Claude Code 会在模型中添加这些头部信息，这些头部信息并不用于发送到网关，而是用于 MCP、WebFetch、插件市场或遥测请求；而携带这些头部的请求则不会进行重定向。用户或管理设置；在从 Claude Desktop 配置或企业管理控制台获取提供商的会话中则被忽略。当头部信息超过五分钟（或 `CLAUDE_CODE_CUSTOM_HEADERS_HELPER_TTL_MS`），其中的 JWT 即将过期，或达到 `401`/`403` 时，该命令会重新执行 |

```json
{
  "wheelScrollAccelerationEnabled": false,
  "language": "french",
  "footerLinksRegexes": ["https://jira\\.example\\.com/.*"]
}
```

---

## 速查表

### 最常见的命令

```bash
# Interactive session — 交互式会话
claude

# Quick question — 快速提问
claude -p "how do I..."

# Continue conversation — 继续对话
claude -c

# Process a file — 处理文件
cat file.py | claude -p "review this"

# JSON output for scripts — 为脚本输出 JSON
claude -p --output-format json "query"
```

### 命令行选项组合

| 使用场景 | 命令 |
|----------|---------|
| 快速代码审查 | `cat file \| claude -p "review"` |
| 结构化输出 | `claude -p --output-format json "query"` |
| 安全探索 | `claude --permission-mode plan` |
| 具备安全功能的自主系统 | `claude --permission-mode auto` |
| CI/CD 集成 | `claude -p --max-turns 3 --output-format json` |
| resume 工作 | `claude -r "session-name"` |
| 定制模型 | `claude --model opus "complex task"` |
| 最小模式 | `claude --bare "quick query"` |
| 预算限制下的运行 | `claude -p --max-budget-usd 2.00 "analyze code"` |

---

## 故障排查

### 找不到命令

**问题：** `claude: command not found`

**解决方案：**
- 安装 Claude Code：`curl -fsSL https://claude.ai/install.sh | bash`（原生版本，推荐）或 `npm install -g @anthropic-ai/claude-code`
- 检查 PATH 时包含 `~/.local/bin`（本地安装）或 npm 的全局 bin 目录
- 运行 `claude doctor`

### API 密钥问题

**问题：** 认证失败

**解决方案：**
- 设置 API 密钥：`export ANTHROPIC_API_KEY=your-key`
- 检查键有效且拥有足够的积分
- 确认所请求的模型的关键权限

### 会话不存在

**问题：** 无法恢复会话

**解决方案：**
- 列出可用的会话，以查找正确的名称/ID
- 会话在一段时间不活动后可能会结束
- 使用 `-c` 继续最近的会话

### 输出格式问题

**问题：** JSON 输出格式错误

**解决方案：**
- 使用 `--json-schema` 来强化结构
- 在提示中添加明确的 JSON 指令
- 使用 `--output-format json`（不要只在提示中要求 JSON 格式）

### 权限被拒绝

**问题：** 工具执行被阻止

**解决方案：**
- 检查 `--permission-mode` 设置
- 从 v2.1.302 开始，没有设置权限模式的 `claude -p` 或 Agent SDK 会以手动模式运行（配置值为 `default`），并拒绝需要审批的工具调用；需输入 `--permission-mode`（例如 `auto` 或 `acceptEdits`）或 `--allowedTools`。
- 检查 `--allowedTools` 和 `--disallowedTools` 标志
- 使用 `--dangerously-skip-permissions` 进行自动化操作（需谨慎）

---

## 更多资源

- **[官方 CLI 参考手册](https://code.claude.com/docs/en/cli-reference)** - 完整的命令参考
- **[无头模式文档](https://code.claude.com/docs/en/headless)** - 自动化执行
- **[斜杠命令](../01-slash-commands/)** - Claude 中的自定义快捷方式
- **[记忆指南](../02-memory/)** - 通过 CLAUDE.md 实现的持久上下文
- **[MCP 协议](../05-mcp/)** - 外部工具集成
- **[高级功能](../09-advanced-features/)** - 规划模式，发散思维
- **[子代理指南](../04-subagents/)** - 委托任务执行

---

*[Claude How To](../) 指南系列的一部分*

---

**最后更新**：2026 年 12 月 12 日
**Claude Code 版本**：2.1.346
**参考来源**：
- https://code.claude.com/docs/en/agent-sdk/agent-loop#turns-and-messages
- https://code.claude.com/docs/en/permission-modes#time-limits-and-denials-in-auto-and-bypasspermissions-modes
- https://code.claude.com/docs/en/changelog#2-1-316
- https://code.claude.com/docs/en/model-config#use-ultrathink-for-one-off-deep-reasoning
- https://code.claude.com/docs/en/model-config#adjust-effort-level
- https://code.claude.com/docs/en/feature-availability#ultra-plan
- https://code.claude.com/docs/en/troubleshoot-install#fix-an-npm-12-install
- https://code.claude.com/docs/en/model-config#send-no-effort-level
- https://code.claude.com/docs/en/changelog#2-1-311
- https://code.claude.com/docs/en/changelog#2-1-314
- https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md
- https://code.claude.com/docs/en/workflows#set-a-size-guideline
- https://code.claude.com/docs/en/tools-reference#task-tool-availability
- https://code.claude.com/docs/en/cli-reference
- https://code.claude.com/docs/en/env-vars
- https://code.claude.com/docs/en/changelog#2-1-174
- https://code.claude.com/docs/en/changelog#2-1-176
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/settings
- https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md
- https://code.claude.com/docs/en/troubleshooting
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/model-config
- https://platform.claude.com/docs/en/about-claude/models/overview
- https://www.anthropic.com/news/claude-opus-4-8
- https://github.com/anthropics/claude-code/releases/tag/v2.1.117
- https://github.com/anthropics/claude-code/releases/tag/v2.1.139
- https://github.com/anthropics/claude-code/releases/tag/v2.1.142
- https://github.com/anthropics/claude-code/releases/tag/v2.1.154
- https://code.claude.com/docs/en/plugins
- https://code.claude.com/docs/en/overview
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/headless
- https://code.claude.com/docs/en/cli-reference.md
- https://code.claude.com/docs/en/settings.md
- https://code.claude.com/docs/en/settings-reference
- https://code.claude.com/docs/en/fast-mode
- https://github.com/anthropics/claude-code/releases/tag/v2.1.281
- https://github.com/anthropics/claude-code/releases/tag/v2.1.282
- https://github.com/anthropics/claude-code/releases/tag/v2.1.283
- https://code.claude.com/docs/en/settings-reference#ultracode
- https://github.com/anthropics/claude-code/releases/tag/v2.1.284
- https://github.com/anthropics/claude-code/releases/tag/v2.1.285
- https://code.claude.com/docs/en/permission-modes
- https://github.com/anthropics/claude-code/releases/tag/v2.1.287
- https://github.com/anthropics/claude-code/releases/tag/v2.1.288
- https://github.com/anthropics/claude-code/releases/tag/v2.1.290
- https://github.com/anthropics/claude-code/releases/tag/v2.1.293
- https://code.claude.com/docs/en/cli-reference#cli-commands
- https://code.claude.com/docs/en/remote-control
- https://code.claude.com/docs/en/setup
- https://code.claude.com/docs/en/troubleshoot-install#command-not-found-claude-after-installation
- https://code.claude.com/docs/en/self-hosted-environments-reference
- https://code.claude.com/docs/en/settings-reference#idlecompaction
- https://code.claude.com/docs/en/prompt-caching#compacting-the-conversation
- https://code.claude.com/docs/en/agent-view
- https://code.claude.com/docs/en/changelog#2-1-299
- https://code.claude.com/docs/en/changelog#2-1-300
- https://code.claude.com/docs/en/changelog#2-1-301
- https://code.claude.com/docs/en/changelog#2-1-302
- https://github.com/anthropics/claude-code
- https://platform.claude.com/docs/en/about-claude/model-deprecations
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/errors#workspace-not-trusted-when-running-claude-ultrareview
- https://code.claude.com/docs/en/ultrareview#trust-the-folder-before-the-review-runs
- https://code.claude.com/docs/en/env-vars#variables
- https://code.claude.com/docs/en/ultrareview#run-ultrareview-non-interactively
- https://code.claude.com/docs/en/settings-reference#axscreenreader
- https://code.claude.com/docs/en/cli-reference#cli-flags
- https://code.claude.com/docs/en/changelog#2-1-304
- https://code.claude.com/docs/en/mcp#configure-tool-search
- https://code.claude.com/docs/en/mcp#tool-search-through-a-gateway
- https://code.claude.com/docs/en/permission-modes#default-classifier-model
- https://code.claude.com/docs/en/permission-modes#which-mode-a-non-interactive-run-starts-in
- https://code.claude.com/docs/en/prompt-caching#turning-on-fast-mode
- https://code.claude.com/docs/en/changelog#2-1-307
- https://code.claude.com/docs/en/scheduled-tasks
- https://code.claude.com/docs/en/model-config#model-aliases
- https://code.claude.com/docs/en/changelog#2-1-321
- https://code.claude.com/docs/en/model-config#work-with-fable
- https://code.claude.com/docs/en/model-config#version-history
- https://code.claude.com/docs/en/model-config#effort-level-of-subagents-and-teammates
- https://code.claude.com/docs/en/fast-mode#use-fast-mode-on-agent-platform
- https://code.claude.com/docs/en/changelog#2-1-322
- https://code.claude.com/docs/en/changelog#2-1-318
- https://code.claude.com/docs/en/changelog#2-1-319
- https://code.claude.com/docs/en/permissions#read-only-commands
- https://code.claude.com/docs/en/agent-view#dispatch-defaults
- https://code.claude.com/docs/en/mcp#mcp-client-runtimes
- https://code.claude.com/docs/en/env-vars#features-that-need-feature-flag-fetching
- https://code.claude.com/docs/en/settings-reference#permissions-denyinsteadofprompting
- https://code.claude.com/docs/en/changelog#2-1-317
- https://code.claude.com/docs/en/changelog#2-1-323
- https://code.claude.com/docs/en/permissions#wildcard-patterns
- https://code.claude.com/docs/en/changelog#2-1-325
- https://code.claude.com/docs/en/model-config#which-ids-claude_code_max_context_tokens-applies-to
- https://code.claude.com/docs/en/changelog#2-1-326
- https://code.claude.com/docs/en/changelog#2-1-327
- https://code.claude.com/docs/en/changelog#2-1-330
- https://code.claude.com/docs/en/model-config#correct-the-window-for-a-gateway-or-custom-model-id
- https://code.claude.com/docs/en/permission-modes#critical-paths
- https://code.claude.com/docs/en/authentication
- https://code.claude.com/docs/en/model-config#compaction-near-400k-on-a-1m-model
- https://code.claude.com/docs/en/model-config#answer-the-one-time-400k-prompt
- https://code.claude.com/docs/en/model-config#model-aliases
- https://code.claude.com/docs/en/cli-reference#cli-flags
- https://code.claude.com/docs/en/env-vars
- https://code.claude.com/docs/en/settings-reference#customheadershelper
- https://code.claude.com/docs/en/changelog#2-1-336
- https://code.claude.com/docs/en/changelog#2-1-337
- https://code.claude.com/docs/en/changelog#2-1-339
- https://code.claude.com/docs/en/changelog#2-1-340
- https://code.claude.com/docs/en/changelog#2-1-341
- https://code.claude.com/docs/en/model-config#save-an-auto-compact-window-for-cloud-sessions
- https://code.claude.com/docs/en/changelog#2-1-345
- https://code.claude.com/docs/en/changelog#2-1-346
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
