# 更新日志

## [v2.1.245] — 2026-08-25

### 文档同步至 Claude Code v2.1.245

Claude Code 从 v2.1.235（2026-08-19）更新至 **v2.1.245**（2026-08-25），期间共发布了十个版本。本条记录了相应的文档更新。

> **说明**：v2.1.233 和 v2.1.235 的同步改动已合入仓库（提交 `deb7e5c` 和 `da6e09e`），当时没有写入更新日志。这里注明这两次遗漏，具体日期不再推算补录。

### 修复

- **版本信息过时且前后不一致** — 根目录的 `README.md` 一处写着 `v2.1.235`，另一处写着 `v2.1.220 (July 2026)`。更新日志的首条记录也仍把 v2.1.220 列为 Claude Code 的当前版本。现已统一更新为 v2.1.245。
- **钩子的默认超时时间** — `command`、`http` 和 `mcp_tool` 的默认超时时间从 60 秒更正为 **600 秒**（`prompt` 为 30 秒，`agent` 为 60 秒），并补充了各事件单独指定超时时间的规则。
- **技能优先级** — 更正为**企业 > 个人 > 项目**。课程中原先把项目和个人的顺序写反了，与配套测验的答案矛盾。
- **记忆文件的内容会依次拼接** — 已改正 `02-memory/README.md` 中最后两处声称“覆盖根目录 CLAUDE.md”的表述。
- **`SECURITY.md`** 已删除支持“1.x 版本”的说法。
- **`STYLE_GUIDE.md`** 已更新过时的页脚示例。
- **测验内容** — `lesson-quiz` 和 `self-assessment` 两项技能的评分依据已与课程内容统一，涉及 31 个钩子事件、5 种钩子类型、6 个回退选项、6 种权限模式和 4 层导入深度。

### 新增

- **WebSocket（`ws`）MCP 传输** — 第四种传输方式，可通过 `.mcp.json` 或 `claude mcp add-json` 配置。
- **`Concise` 输出样式** — 第五种内置样式（v2.1.237）。
- **设置项** — 新增 `modelPicker`、`promptCacheTtl`、`subagentPromptCacheTtl`、`modelPricing` 和 `keybindingFlavor`。
- **`ANTHROPIC_DEFAULT_MODEL`** 环境变量（v2.1.236）。
- **`/design`** — 设计画布的研究预览功能。
- 跨会话调用 `SendMessage` 时可使用 **`notify_when_idle`**（v2.1.236）。
- **插件清单字段** — 新增 `workflows`、`channels`、`dependencies` 及相应的 CLI 功能。

### 变更

- **Remote Control** 结束研究预览。运行 `claude remote-control` 的计算机现在会在 Claude 应用中显示为设备卡片。
- **`Ctrl+L`** 现在会重绘屏幕，保留屏幕内容（v2.1.238）。
- **插件的 `commands/` 目录** 已标记为旧版用法，现推荐使用 `skills/`。

## [v2.1.220-r2] — 2026-08-04

### 对照 Claude Code v2.1.220 核对准确性（上游版本未变）

Claude Code 的当前版本仍为 v2.1.220（2026-07-25），本条记录的是**内部修正**，未同步新版本。对照官方文档检查后，确认 v2.1.218–v2.1.220 的全部功能已有说明。审查发现的问题包括示例代码无法运行、不同文件中的数量及名称不一致，以及元数据未同步。

### 修复

- **`06-hooks/pre-commit.sh` 实际上从未阻止过提交操作** — 脚本中有四处先打印“Commit blocked.”再执行 `exit 1`。按本仓库自己的退出码表（`06-hooks/README.md`），退出码 1 表示*非阻塞*错误，提交仍会继续。只有退出码 2 才会阻止操作。现在这四处都改用 `exit 2`，并把原因写入标准错误输出，Claude Code 会从中读取阻止原因。
- **`06-hooks/dependency-check.sh` 从未运行过** — 它从 `$1` 读取目标数据，但钩子通过标准输入接收 JSON 数据，因此路径始终为空，脚本立即退出。现在则通过标准输入解析 `file_path`，使其与 `format-code.sh` 匹配。
- **`claude_concepts_guide.md` 将子代理嵌套深度写成了 5 层** — 原文称“从 v2.1.172 起最多可嵌套 5 层”，但其他四份文件已注明 v2.1.219 默认允许嵌套 3 层。现已先说明当前行为，再沿用 `04-subagents/README.md` 中按三个阶段整理的版本沿革。
- **五个文件将钩子事件数误写为 29** — 对照官方清单逐一核实后，确认共有 **31** 个事件。上次同步只修正了两个文件，遗漏了 `README.md`、`CATALOG.md`、`QUICK_REFERENCE.md`（4 处）、`INDEX.md` 和 `resources.md`。`README.md` 原先只列了 25 个事件，`INDEX.md` 只列了 29 个，现已补齐全部 31 个。
- **`/less-permission-prompts` 命令不存在** — 正确的内置命令为 `/fewer-permission-prompts`。`CATALOG.md` 此前混用了这两个名称。
- **`/fork` 和 `/subtask` 的说明写反了** — 两者在 v2.1.212 中互换了功能。`/fork` 现在将对话复制到独立的新后台会话，派生子代理的功能则移到了 `/subtask`。仓库此前完全没有提及后者，本次已在四个文件中更正并补充说明。
- **`08-checkpoints/README.md` 误称 `cleanupPeriodDays` 是唯一的检查点设置** — 还可以使用 `fileCheckpointingEnabled`（默认为 `true`）和 `CLAUDE_CODE_DISABLE_FILE_CHECKPOINTING`，且最多保留 100 个检查点。仓库中的 `config-examples.json` 已经使用了这项遗漏的设置。
- **技能名称与目录不一致** — `03-skills/refactor/SKILL.md` 在 `refactor/` 目录中，却声明了 `name: code-refactor`。上次同步已为 `doc-generator` 修复相同问题。英文版已更名，并将修改同步到 `ja/`、`zh/`、`uk/`、`vi/`。
- **`03-skills/README.md` 对技能优先级的描述前后矛盾** — 一处写着“企业 > 个人 > 项目”，另一处却写着“项目默认优先”。本次更新统一为**企业 > 项目 > 个人**。
- **`claude-md` 技能误将 AGENTS.md 描述为代理定义格式** — AGENTS.md 是多种工具通用的项目上下文文件。Claude Code **不会直接读取它**，需要通过 `@AGENTS.md` 导入或创建符号链接。
- **`02-memory/directory-api-CLAUDE.md` 误称会“覆盖”根目录的 CLAUDE.md** — 各记忆文件的内容会依次拼接，彼此不会覆盖。
- **`INDEX.md` 把 `auto` 和 `dontAsk` 的含义写反了** — 原文把 `dontAsk` 描述成宽松的模式（“除高风险操作外全部允许”）。实际上它限制最严，会自动拒绝未经预先批准的所有请求。现已按官方定义更正。
- **`permissions.mode` 是无效的设置项** — `09-advanced-features/README.md` 和 `claude_concepts_guide.md` 中有四个配置示例使用了这个键和已经过时的值 `default`，现已全部改为 `permissions.defaultMode: "manual"`。
- **`09-advanced-features/config-examples.json` 缺少 Opus 5 配置** — Opus 5 自 v2.1.219 起已是默认的 Opus 模型，三份强调模型能力的配置却仍使用 `claude-opus-4-8`。
- **`05-mcp/database-mcp.json` 将凭据硬编码了** — `postgresql://user:pass@localhost/mydb` 与模块自身的“不要硬编码凭据”规则相矛盾。现在是 `${DATABASE_URL}`。
- **`05-mcp/README.md` 介绍了 MCP 的作用域，却遗漏了 `--scope` 参数** — 读者无从得知如何选择作用域。现已补充参数说明和示例。
- **`/output-style` 被列为已废弃** — 在 v2.1.91 中已被*移除*。输出样式仍可通过 `/config` 或 `outputStyle` 设置来使用。
- **钩子 `permissionDecision` 缺少 `defer`** — 被接受的值为 `allow`、`deny`、`ask`、`defer`，优先级为 `deny` > `defer` > `ask` > `allow`。
- **上下文跟踪钩子假定窗口大小为 128k** — 当时的 Claude 模型均未使用这一窗口大小。默认值已调高至 1M，并注明 Haiku 4.5 的窗口为 200k。
- **`claude_concepts_guide.md` 中的本地记忆路径有误** — `.claude/local/CLAUDE.md` 修正为 `./CLAUDE.local.md`。
- **修复 `03-skills/doc-generator/SKILL.md` 中的代码块标记** — 外层 ```` ```markdown ```` 代码块提前结束，留下未闭合的标记，导致一半示例被当作普通 Markdown 渲染。现在外层使用四个反引号。两个验证器都未能发现问题，因为 `check_markdown_rendering.py` 只扫描 README 文件。
- **三个命令模板的技能名称无效** — `Documentation Refactor`、`Setup CI/CD Pipeline` 和 `Expand Unit Tests` 不是有效的 `name:` 值（仅包含小写字母或连字符），因此按照 README 中的说明将其复制到 `.claude/skills/` 中会导致错误。此外，还删除了非标准的 `tags:` 字段。
- **九个插件代理使用了小写工具名**（`read, grep, bash`），现已与 `04-subagents/` 模板统一，使用规范的 `Read, Grep, Bash`。
- **五个文件的最低版本要求** — 已从 Claude Code 1.0+ 提高到 2.1+。
- **示例数量统计有误** — `CATALOG.md` 汇总表的合计有误，三类示例的数量也有误（子代理 11→9、MCP 8→4、钩子 8→11）。`INDEX.md` 少计了插件（27→39）、技能（21→23）、钩子（9→12）、子代理（9→10）和高级功能（3→4），遗漏了三个钩子脚本和 `setup-auto-mode-permissions.py`，还标错了三个钩子事件。现已根据文件树重新统计。
- **`CONTRIBUTING.md` 写着“全部四项检查”** — 实际上有五项。
- **两个子代理模板没有文档记录** — `clean-code-reviewer.md` 和 `performance-optimizer.md` 存在于磁盘上，但既不在示例列表中也不在 `04-subagents/README.md` 的文件树中。
- **`resources.md` 中的 Mermaid 图表配色不符合规范** — 已改用 `STYLE_GUIDE.md` 规定的五种颜色，并按要求设置 `stroke` 和 `color`。
- **元数据页脚** — 61 个文件的页脚只包含旧版的 `Last Updated` 一行，或完全没有页脚，现已补齐。四个模块的 README 缺少 `Compatible Models` 一行，`02-memory/README.md` 仍标注为 v2.1.217，日期也沿用了 ISO 格式。此次涉及的 87 个 Markdown 文件现均标注版本 **2.1.220**。
- **其他小修正** — 在 `session-end.sh` 中显式写出 `exit 0`，改写四个脚本里容易被误当成实际语法的简写 `# Hook: Event:Matcher`，为四份 MCP 示例配置补上 `"type": "stdio"`，并修正一个示例中 PR 数量前后不一致的问题（一处写 42，另一处写 47）。

## [v2.1.220] — 2026-07-29

### 与 Claude Code v2.1.220 同步

从 v2.1.217（2026-07-22 同步）到 v2.1.220 的教程内容覆盖情况——共三个连续的版本发布（v2.1.218、v2.1.219、v2.1.220），没有间断。v2.1.219 在此次同步中起到了关键作用：它添加了 Claude Opus 5 功能，同时也修复了之前同步中存在的嵌套子代理默认设置问题。

### 修复

- **嵌套子代理的默认行为再次变化（v2.1.219）** — `04-subagents/README.md`、`CATALOG.md`、`10-cli/README.md` 和 `QUICK_REFERENCE.md` 有五处称默认关闭嵌套创建子代理的功能。这仅适用于 v2.1.217–v2.1.218。v2.1.219 将默认深度改为 **3 层**，设置 `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH=1` 现在会*禁用*嵌套。五处说明均已先介绍当前行为，再列出相同的三个历史阶段，方便以后更新。v2.1.172–v2.1.216 默认允许嵌套 5 层且不可更改，v2.1.217 默认深度改为 1 层，需主动开启嵌套，v2.1.219 又将默认深度改为 3 层。
- **Opus 4.8 被设定为默认的 Opus 模型** — `10-cli/README.md` 曾声称“在 Max、Team Premium、按用量付费的 Enterprise 和 Claude API 上，Opus 4.8 仍为默认模型”。从 v2.1.219 起默认模型已改为 **Claude Opus 5**（`claude-opus-5`，1M 上下文，默认推理强度为 `high`），而仓库此前所有的模型表都遗漏了它。被添加到 `10-cli` 和 `claude_concepts_guide.md` 模型表中，以及所有 18 个 `Compatible Models` 脚注中，此外还有约 20 个“推理强度”相关的枚举项。Microsoft Foundry 仍然将 `opus` 别名解析为 Opus 4.6。
- **快速模式模型列表** — `/fast` 现在适用于**Opus 5 和 Opus 4.8**；Opus 4.7 已被移除（v2.1.219）。此外，在 `10-cli/README.md` 中还修正了关于在 Opus 4.6 上启用快速模式的现在时态说明。
- **自动模式资格的自相矛盾** — `09-advanced-features/README.md` 一方面声称“适用于所有套餐”，另一方面又写着“Team、Enterprise 或 API”和“仅支持 Anthropic API”。现已按照文档列出的四个条件（套餐、组织、模型和服务提供商）重写。**所有套餐**均支持自动模式，Team 和 Enterprise 默认开启，管理员可以通过 `permissions.disableAutoMode` 选择*关闭*。此前文件误写为需由所有者主动*开启*。
- **持续自动模式自愿同意提示** — `CATALOG.md` 仍然要求用户将 `CLAUDE_CODE_ENABLE_AUTO_MODE=1` 设置到第三方服务中。这一要求在 v2.1.207 中已被移除；该变量仅用于保持兼容性，但实际上没有任何影响。
- **钩事件计数不一致** — `LEARNING-ROADMAP.md` 和 `claude_concepts_guide.md` 分别说了 29，而 `06-hooks/README.md` 说了 30（现在是 31）。两者都调整为 31。`claude_concepts_guide.md` 的事件表也缺少 `MessageDisplay`（这是从 v2.1.152 开始存在的差异），同时还有新的 `DirectoryAdded`；其事件列表现在与 `06-hooks` 完全相同。
- **`doc-generator` 技能名称不匹配** — `03-skills/doc-generator/SKILL.md` 位于 `doc-generator/` 目录中，却声明了 `name: api-documentation-generator`，与目录和索引中的记录不符。英文版已更名，并同步至 `ja/`、`zh/`、`uk/`。
- **“新功能（2026 年 5 月）”标题已过时** — `CATALOG.md` 和 `resources.md` 已改为不含日期的标题，并相应更新了 `CATALOG.md` 的导航锚点。
- **旧版 `docs.anthropic.com` 链接** — `01-slash-commands/README.md`、`05-mcp/README.md` 和 `10-cli/README.md` 页脚剩余的三个链接已迁移到 `code.claude.com`。
- **自定义技能示例与内置技能重名** — `03-skills/README.md` 使用 `name: deep-research` 作为示例，与新增的内置技能 `/deep-research` 冲突。示例已更名为 `topic-research`，并同步至 `vi/`、`ja/`、`uk/`。

### 新增

- **`DirectoryAdded` 钩子（v2.1.219）** — 通过 `/add-dir` 或 SDK 的 `register_repo_root` 控制请求为会话注册新工作目录后触发。此事件已加入 `06-hooks/README.md` 的事件表，事件数从 30 增至 31。
- **`/deep-research` 仅支持显式调用（v2.1.218）** — Claude 不再单独启动它了。已添加到技能组合表中。
- **`/code-review` 作为后台子代理运行（v2.1.218）** — 审查工作不再成为讨论焦点，而堆叠的斜杠命令仍然是审查对象。相关内容已记录在 `03-skills/README.md` 和 `CATALOG.md` 中。
- **Fork 技能默认在后台运行（v2.1.218）** — 技能中，`context: fork` 的默认值变为 `background: true`；将 `false` 设置为可选。增加了 `background` 前置行、对应的 YAML 示例行，以及明确的默认说明，以避免与 `04-subagents` 产生矛盾——其中 `background: true` 强制后台显示。
- **代理 frontmatter 钩子需要工作区信任（v2.1.218）** — 在项目中的钩子代理，只有在代理文件所来自的文件夹接受了工作空间信任之后才会运行。
- **动态工作流大小指南（v2.1.219）** — 现在，工作流程默认采用中等规模设置（代理数量少于 15 个），可通过 `/config` 中的**动态工作流规模**选项或新的 `workflowSizeGuideline` 设置键来选择。
- **`sandbox.network.strictAllowlist` (v2.1.219)** — 拒绝未列入列表的主机执行沙箱命令，而不进行提示。
- **MCP 错误显示（v2.1.219）** — `claude mcp list` 和 `/mcp` 现在会在连接失败时报告 HTTP 状态及错误文本；配置值中的隐藏前导/尾随空格也会被提示；无浏览器环境运行时，`mcp_server_errors` 会在 stream-json 初始化事件中被显示。这些信息也被作为 `05-mcp/README.md` 中的故障排除建议被添加。
- **嵌套子代理在流-json 格式中转发（v2.1.219）** — 当 `--forward-subagent-text` 被设定时，深度为 2 以上的子代理就会出现，它们以自身的生成 ID `Agent` `tool_use` 为标识。
- **封面页布尔值可以接受更多值（v2.1.218）** — `yes`/`no`, `on`/`off`, `1`/`0`, 不区分大小写，同时还有 `true`/`false`。
- **代理名称拒绝 `:`（v2.1.218）** — 用于插件命名空间。
- **自动和规划模式更依赖于分类器（v2.1.218）** — `rm -rf /` 和 `rm -rf ~`（包括内部命令/进程替换）现在由分类器来处理，而不需要打开权限对话框；此外，规划模式下的自动功能也不再提示执行 Bash 命令，而静态分析器无法证明这些命令是只读的（默认情况下为 `useAutoModeDuringPlan`）。
- **Opus 5 安全分类器的回退行为（v2.1.219）** — 带有网络安全问题的请求会在 Opus 4.8 上重新处理；而带有生物学问题的请求则会被拒绝，因为 Opus 5 使用自己的生物学分类器，没有其他替代方案。对于使用该代码库的安全审查子代理和插件模板的读者来说尤其重要，因为渗透测试/CTF 工作负载经常触发这种处理方式。

## [v2.1.217] — 2026-07-22

### 与 Claude Code v2.1.217 同步

从 v2.1.212 基线版本（2026-07-18 同步）到 v2.1.217 的教程内容覆盖情况（上游版本 v2.1.213 被跳过——更新日志和 GitHub 版本均从 2.1.212 跳到了 2.1.214），此外还有代码库内部准确性审计。

### 修复

- **嵌套子代理生成声明被推翻（v2.1.217）** — `04-subagents/README.md` 和 `CATALOG.md` 所表示的当前行为为：“子代理可以创建自己的子代理，最多可嵌套 5 层”（适用于 v2.1.172 至 v2.1.216）。在 v2.1.217 中，这一功能默认被关闭；需要通过 `CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH` 来启用该功能。这两个文件现在都包含当前行为描述，同时保留历史说明。
- **Stale `--enable-auto-mode` 标志** — 在 v2.1.111 中进行了修改（自动模式改为默认的 `Shift+Tab` 周期；`--permission-mode auto` 现在是启动方式），但 `10-cli/README.md` 在四个地方仍然作为实时标志使用，`QUICK_REFERENCE.md` 则使用了三次。所有七个选项都更新为 `--permission-mode auto`。
- **进口深度矛盾（“5 个层级”与“4 次跳转”）** — 在 2026-07-18 的同步操作修复了另外两个问题之后，`02-memory/README.md` 的“最佳实践”区域中还有两个“5 级”实例存活下来；这两个实例现在都显示为“4 跳”，与文件中的其他内容一致。
- **Sonnet-5-less 模型表** — `claude_concepts_guide.md` 的“模型与推理工作量”表格中遗漏了 Claude Sonnet 5，尽管该文件的底部说明中已经明确其兼容性。该条目被作为 Pro/Team Standard/Enterprise 版本的默认行添加。
- **`config-examples.json` 构建的架构** — 所有 11 个示例配置都使用了在真实设置模式中不存在的虚拟字段（`mode: "unrestricted"/"confirm"`、`planning.*`、`extendedThinking.*`、`headless.*`、`checkpoints.autoCheckpoint`），还有一个过期的 `claude-opus-4-7` 模型 ID。现在已重新编写，使用真实的 `settings.json` 键（`permissions.defaultMode`、`permissions.allow`/`deny`、`env`、`hooks`、`fileCheckpointingEnabled`、`sandbox.*`）以及当前的模型 ID。
- **`brand-voice` 技能与其 README 示例** — 实际的 `03-skills/brand-voice/SKILL.md`（`name: brand-voice-consistency`，可由用户调用）与 `03-skills/README.md` 的“示例 4”说明内容（`name: brand-voice`、`user-invocable: false`）不一致。将技能文件与 README 中的背景知识框架进行了对齐。
- **CLAUDE.md 长度指导冲突** — `03-skills/claude-md/SKILL.md`（“理想情况下小于 300 行，最好小于 100 行”）与 `02-memory/README.md`（“小于 500 行”）。两份文件都遵循“长度控制在几百行以内，越短越好”的原则（实际上并没有明确的官方限制——之前的两个数字都是编辑时的估算值）。

### 新增

- **New 子代理 caps (v2.1.217)** — 同时运行的子代理数量上限（默认为 20，`CLAUDE_CODE_MAX_CONCURRENT_SUBAGENTS`），同时受嵌套深度控制的约束。相关参数以 `04-subagents/README.md`、`10-cli/README.md` 和 `QUICK_REFERENCE.md` 表示。
- **`--max-budget-usd` 现在停止后台子代理（v2.1.217）** — 之前，支出上限只会阻止新的生成行为；现在则还会停止正在运行的子代理进程。相关信息已记录在 `10-cli/README.md` 中。
- **钩子 `if:` 全局作用域缩小（v2.1.214）** — 单段 `dir/**` 钩子
  `if:` 条件现在仅与 `<cwd>/dir` 匹配（任何深度都使用 `**/dir/**`）；
  拒绝/请求许可的规则不受影响。已记录在 `06-hooks/README.md` 中。
- **SessionStart `"fork"` 源文件（v2.1.214）** — 现在，分叉会话以 `"fork"` 而不是 `"resume"` 作为来源进行报告。数据则以 `06-hooks/README.md` 形式记录。
- **`sandbox.filesystem.disabled` (v2.1.216)** — 在保持网络出口控制的同时跳过文件系统隔离。已在 `09-advanced-features/README.md` 和 `10-cli/README.md` 中记录。
- **`/rewind` 符号链接/硬链接保护（v2.1.216）** — 不再通过符号链接或硬链接在被跟踪路径上恢复或删除文件；报告了被跳过的路径数量。已记录在 `08-checkpoints/README.md` 中。
- **自动记忆 `modified` 时间戳 + 非阻塞 `/memory` 编辑器** — 记忆文件前导信息中包含 ISO `modified` 时间戳（版本 v2.1.214），且 `/memory` 在其 GUI 编辑器打开时不再阻塞会话（版本 v2.1.216）。相关信息也记录在 `02-memory/README.md` 中。
- **CLI/设置批量操作（v2.1.214–v2.1.217）** — `emojiCompletionEnabled`、`FORCE_HYPERLINK=0`、`CLAUDE_CODE_OTEL_CONTENT_MAX_LENGTH`、`--settings` 文件的容量限制为 2 MiB，权限强化措施（Docker/Podman 的 daemon-redirect 标志、`file -m`/`--magic-file`/`-f`/`--files-from`，长度超过 10,000 个字符的命令）已在 `10-cli/README.md` 中详细说明。`/context` 的过度上下文窗口警告以及 `/compact` 的故障现在显示为错误（v2.1.216），该问题已在 `01-slash-commands/README.md` 中记录。
- **`/verify` 和 `/code-review` 仅支持显式调用（v2.1.215）** — `03-skills/README.md` 和 `QUICK_REFERENCE.md` 中的附加说明；该仓库从未声称支持自动调用。

### 备注

- `QUICK_REFERENCE.md` 中的 `--enable-auto-mode` 和 `--permission-mode auto` 两种写法不一致。经核对在线 CLI 参考手册，确认前者已于 v2.1.111 移除，现已统一为后者。
- 已检查各译本（`vi`/`ja`/`zh`/`uk`）中与上述 P0/P1 问题有关的内容。大部分 `04-subagents/README.md` 和 `CATALOG.md` 译本完成于引入子代理嵌套功能之前，或未包含受影响的段落，因此无需同步修改。`10-cli/README.md` 中关于 `--max-budget-usd` 的说明已同步至全部四种语言。

## [v2.1.212] — 2026-07-18

### 与 Claude Code v2.1.212 同步

从 v2.1.206 基线版本（2026-07-11 同步）到 v2.1.212 的 Bumps 教程内容，此外还有代码库内部准确性审计，该审计发现了与版本差异无关的缺陷。

### 修复

- **已删除 `#` 记忆快捷方式** — `02-memory/README.md` 在两个地方将 `#` 前缀的快速记忆加法模式作为有效功能进行了说明（“方法 3”和“示例 4”的说明部分），这直接与文件开头三行中的命令表相矛盾，该命令表明确标注了 `#` 已被“停止使用”。这两个部分都被删除或重新编写，以指向 `/memory` 以及对话式记忆请求。
- **自动模式从主动选择变为在 Bedrock/Vertex/Foundry 中被动选择（v2.1.207）** — 现在，对于 Sonnet 5、Opus 4.7/4.8 和 Fable 5，这些服务提供商默认支持自动模式（此外还包括已登录的 Claude 应用网关会话）；从 v2.1.207 开始，`CLAUDE_CODE_ENABLE_AUTO_MODE` 的自愿选择标志便不再起作用了。该修改已应用于 `09-advanced-features/README.md` 和 `10-cli/README.md` 版本中。
- **`auto` 权限模式标签错误，应为“研究预览”** — 当前官方文档将 `auto` 列为正式可用的功能（所有套餐均可使用，仅受模型和服务提供商资格限制），已结束预览。现已修正 `09-advanced-features/README.md`、`CATALOG.md` 和 `README.md` 中的相关说明，并在最后一个文件的权限模式汇总表中补上缺少的 `auto` 一行。
- **`/fork` / `/branch` 历史修正后数值** — 该工具声称“`/fork` 在 v2.1.77 中被重命名为 `/branch`（别名保持不变）”。当前文档显示，这些实际上是不同的命令：`/fork` 会创建一个后台子代理，该子代理会继承整个对话内容；而 `/branch` 则会将用户切换到另一个副本中。从 v2.1.77 到 v2.1.161 期间，这些命令都只是同一个别名而已。这些问题已在 `01-slash-commands/README.md` 和 `09-advanced-features/README.md` 版本中得到修复。
- **`effort` 前页目录枚举完成** — `04-subagents/README.md` 只列了 4 个级别（`low`/`medium`/`high`/`max`），漏掉了 `xhigh`。其他介绍这一枚举的文件均包含该级别。
- **随附技能计数已得到协调** — `CATALOG.md` 的汇总表显示“9 个捆绑”，而其 10 行的详细表却显示为 10 个；已修正为 10（共 16 个）。
- **`INDEX.md` 特性覆盖矩阵已完全重新计算** — 标题中声称有“16 个文件”，技能行中声称有“28 个”属于同一类别的文件；但这些数字与实际上存在的 21 个文件以及所记录的 6 个技能项都不符。插件行同样总计为 36，但实际显示为 40。每个行数都经过手动重新计算；
  技能行现在显示为 `5 | 9 | 7` (**21**)，插件行现在显示为
  `11 | 9 | 3 | 3 | 3 | 3 | 7` (**39**) — 每行的 Total 现在等于总和
  来自自身的细胞。
- **Stale `2.1.160` 底部簇出现波动** — 五个文件（`08-checkpoints/checkpoint-examples.md`、`09-advanced-features/planning-mode-examples.md` 以及三个 `07-plugins/*/README.md` 示例包文件）仍包含 2026 年 6 月的标记，没有发现与版本相关的内容变化；已升级到 2.1.212 版本。
- **`QUICK_REFERENCE.md` 完全同步了** — 在 `2.1.160`/June 2 版本时落后了 52 个版本。权限模式模块更新为 `manual`（原 `default`），兼容模型增加了 Sonnet 5 功能，而“新功能（2026 年 5 月）”部分则被重新命名并进行了更新。
- **`02-memory/README.md` 记忆层次结构部分已重新编写** — 用经过验证的结构替换了那种人为构造的 8 层严格优先级模型：
  CLAUDE.md 文件和规则被合并为统一上下文（未被覆盖选择），而 `managed-settings.d/` 是一种 `settings.json` 机制，而非 CLAUDE.md 机制。内存架构图也得到了修正——之前它把 claude.ai 的 24 小时合成周期与 Claude Code 的连续自动记忆混为一谈了。

### 新增

- **子代理输出扫描（v2.1.210）** — Claude Code 会扫描子代理报告中的即时注入现象（如虚假系统标签、伪造的对话轮次、权限绕过提及），并消除这些现象。相关内容被记录在 `04-subagents/README.md` 的新小节中。
- **会话全周期生成上限（v2.1.212）** — WebSearch 调用（`CLAUDE_CODE_MAX_WEB_SEARCHES_PER_SESSION`）和创建子代理（`CLAUDE_CODE_MAX_SUBAGENTS_PER_SESSION`，可通过 `/clear` 重置）默认各限制为每个会话 200 次。说明见 `09-advanced-features/README.md`、`04-subagents/README.md` 和 `10-cli/README.md`。
- **MCP 长期运行工具自动后台化功能（v2.1.212）** — MCP 工具现在会自动后台化，而非中断会话；可通过 `CLAUDE_CODE_MCP_AUTO_BACKGROUND_MS` 进行配置。相关内容已记录在 `05-mcp/README.md` 中。
- **`claude auto-mode reset` 和 `/resume` 选取器（v2.1.212）** — 新的 CLI 子命令可以恢复默认的自动模式配置；此时，bare `/resume` 会打开过去的所有会话列表（包括已被删除的会话），并将这些会话作为后台会话继续运行。相关信息已记录在 `09-advanced-features/README.md`、`01-slash-commands/README.md` 和 `10-cli/README.md` 中。
- **屏幕阅读器模式（v2.1.208）** — 通过选择式纯文本方式呈现
  `--ax-screen-reader`、`CLAUDE_AX_SCREEN_READER=1` 或 `"axScreenReader":
  true`。说明见 `09-advanced-features/README.md` 和
  `10-cli/README.md`.
- **任务工具 `mode` 参数弃用（v2.1.212）** — 在 `04-subagents/README.md` 中注明：子代理默认会继承父会话的权限模式；任务工具中的每次调用对应的 `mode` 参数则被忽略。

### 已知的差距（延迟，无法固定此同步）

- `03-skills/.claude/skills/blog-draft/` 只是本地测试中的临时数据（`03-skills/.gitignore` 中的 `# Local skill testing`），并非 `03-skills/blog-draft/` 的重复版本——确认无需采取任何措施。

## [v2.1.160] — 2026-06-02

### 与 Claude Code v2.1.160 同步

关于 Claude Code v2.1.160 中的相关教程内容。在 v2.1.156 中进行的同步工作（Claude Opus 4.8，#129）已经应用于文档中，但并未单独记录在更新日志中；此条目继续从那里开始，涵盖了 v2.1.157 到 v2.1.160 之间的变化内容。在这个版本中没有任何功能上的变化——新增的内容仅包括一些新的命令行界面/功能特性，以及简单的界面布局调整。第三方提供商的自动模式是可选的，并非默认设置。

### 新增

- **`claude plugin init <name>` (v2.1.157)** — 直接在 `.claude/skills` 中安装新的插件；放置在那里的插件会自动加载，无需插件市场。相关信息已记录在 `10-cli/README.md`、`07-plugins/README.md` 和 `CATALOG.md` 中。
- **Bedrock / Vertex / Foundry 模式自动模式（v2.1.158）** — 在 Opus 4.7/4.8 版本中，三种第三方供应商现在都支持自动模式，可通过 `CLAUDE_CODE_ENABLE_AUTO_MODE=1` 环境变量来启用该功能。相关说明已记录在 `09-advanced-features/README.md`、`10-cli/README.md` 和 `CATALOG.md` 中。
- **`EnterWorktree` 会话中切换功能（v2.1.157）** — `EnterWorktree` 工具现在可以在会话内切换由 Claude 管理的工作树，而已完成的工作树则保持未锁定状态，以便 `git worktree remove`/`prune` 能够处理它们。相关信息已记录在 `09-advanced-features/README.md` 中。

### 行为变化

- **`acceptEdits` 写入安全提示（v2.1.160）** — 即使在 `acceptEdits` 模式下，Claude Code 在写入 shell 启动文件（`.zshenv`、`.zlogin`、`.bash_login`、`~/.config/git/`）以及代码执行构建配置（`.npmrc`、`.yarnrc*`、`bunfig.toml`、`.bazelrc`、`.pre-commit-config.yaml`、`.devcontainer/`）之前也会发出提示，否则就可能导致意外的命令执行。该情况已在 `09-advanced-features/README.md` 中得到记录。
- **动态工作流触发关键词 `workflow` → `ultracode`（v2.1.160）** — 单纯的“工作流”一词不再触发动态工作流的执行；现在触发关键词为 `ultracode`。详见 `09-advanced-features/README.md`。

### 移除

- **`CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE` 现在是一个无操作函数（v2.1.160）** — 该环境变量已被移除，现在不再产生任何效果。`10-cli/README.md` 中的 env-var 表说明已从“已移除，2026-06-01”更新为“已移除（在 v2.1.160 中无作用）”。

### 文档

- 修正了 `README.md` 中三个内部不一致的版本字符串（徽章和常见问题解答文本停留在 `2.1.145`/`v2.1.150` 处），并规范了过时的 Sources 链接。
- 将每份英文文档的元数据页脚更新为**v2.1.160 / 2026 年 6 月 2 日**，以实现统一同步。

## [v2.1.150] — 2026-05-25

### 与 Claude Code v2.1.150 同步

从 Claude Code v2.1.145 到 v2.1.150（2026 年 5 月 23 日发布）中，关于 Bumps 教程的覆盖内容有所更新。自上次同步以来，Anthropic 共发布了五个补丁（v2.1.146 至 v2.1.150）。标题上的变化是：**将捆绑在一起的 `/simplify` 技能重新命名为 `/code-review`**（版本 v2.1.146）——这只是一个单纯的命名更改，没有使用别名，因此旧名称不再有效。由于该仓库还包含自己的本地代码审查技能，因此将目录名称改为 `code-review-specialist`，以避免覆盖新的内置技能。其他亮点包括：`/usage` 现在能够按类别划分成本；后台页面可以通过 `Ctrl+T` 进行固定；Markdown 渲染器支持 GFM 任务列表的复选框功能；此外还新增了 `allowAllClaudeAiMcps` 管理设置。通过此同步功能，那些仍固定在 v2.1.143 中的四个模块说明文档（`04-subagents`、`05-mcp`、`07-plugins`、`09-advanced-features`）也得以更新。

### 行为变化

- **`/simplify` 更名为 `/code-review` (v2.1.146)**：“捆绑式审查”技能现在被作为 `/code-review` 来使用，同时可以选择不同的推理强度（例如 `/code-review high`）；通过 `--comment` 后，相关发现会作为 GitHub 评论形式呈现（版本 v2.1.147）。原来的 `/simplify` 名称已不再使用——没有别名了。该功能已在 `01-slash-commands/README.md`、`03-skills/README.md`、`CATALOG.md`、`QUICK_REFERENCE.md` 和 `claude_concepts_guide.md` 中得到更新。

### 变更

- 将仓库中的本地 `code-review` 技能更名为 `code-review-specialist`，以避免与新内置的 `/code-review` 产生冲突。目录 `03-skills/code-review/` → `03-skills/code-review-specialist/`，所有安装命令、目录结构以及交叉引用都已在 `README.md`、`QUICK_REFERENCE.md`、`INDEX.md`、`CATALOG.md`、`LEARNING-ROADMAP.md`、`claude_concepts_guide.md` 和 `03-skills/README.md` 中更新。还添加了一条说明，解释了冲突问题以及如何避免覆盖内置内容的情况。

### 新增

- **`/usage` 各类别成本明细（v2.1.149）** — 现在，成本分析按类别对各项支出进行了细分（包括技能、子代理、插件以及每 MCP 服务器的成本）。这些数据分别记录在 `CATALOG.md` 和 `claude_concepts_guide.md` 中。
- **被固定好的后台会话 — `Ctrl+T` (v2.1.147)** — 将会话固定在 `claude agents` 中，可以在空闲时保持会话运行；当需要应用 Claude Code 更新时，会重新启动该会话；而在内存压力大的情况下，非固定会话才会被释放。相关说明见 `10-cli/README.md`。
- **GFM 任务列表复选框渲染（v2.1.149）** — 现在，Markdown 渲染器将 `- [ ]` / `- [x]` 显示为复选框。相关信息见 `09-advanced-features/README.md` 部分。
- **`allowAllClaudeAiMcps` 管理设置（v2.1.149）** — 允许在整个组织范围内使用 claude.ai 云 MCP 连接器。相关文档记载在 `05-mcp/README.md` 中。

### 移除

- **停止/SubagentStop 钩子输入字段 `background_tasks` 和 `session_crons`** — 从 `06-hooks/README.md` 和 `resources.md` 中移除了这些内容。这些内容来自 v2.1.145 说明文档，但并未在官方钩子参考页面中列出；将其移除是为了让文档与已发布的参考资料保持一致。

### 文档

- 从 v2.1.143 到 v2.1.150 中收集了 4 个模块说明文档：
  `04-subagents/README.md`, `05-mcp/README.md`, `07-plugins/README.md`,
  `09-advanced-features/README.md`.
- 将每份英文文档的元数据页脚更新为**v2.1.150 / 2026 年 5 月 25 日**，以实现统一同步。

## [v2.1.145] — 2026-05-20

### 与 Claude Code v2.1.145 同步

从 Claude Code v2.1.143 到 v2.1.145（2026 年 5 月 19 日发布）中，关于 Bumps 教程的覆盖情况。自上次同步以来，Anthropic 发布了两个补丁（v2.1.144 和 v2.1.145）。亮点包括：`/extra-usage` 被重命名为 `/usage-credits`，`/model` 默认仅用于会话使用；新增三种技能（`/run`、`/verify`、`/run-skill-generator`）；Stop/SubagentStop 钩子输入字段 `background_tasks` 和 `session_crons`；用于脚本编写的 `claude agents --json` 功能；以及一项修复了 bare-env-var Bash 自动批准漏洞的安全修复。这次同步还修复了 6 个根级参考文档（`LEARNING-ROADMAP.md`、`QUICK_REFERENCE.md`、`INDEX.md`、`resources.md`、`claude_concepts_guide.md`、`STYLE_GUIDE.md`），这些文档在 v2.1.143 的同步中未被处理，仍然被锁定在 v2.1.138 中。

### 新增

- `/usage-credits` 斜杠命令（v2.1.144）——将 `/extra-usage` 作为主要名称替代；`/extra-usage` 仍可作为别名使用。相关说明见于 `01-slash-commands/README.md` 和 `CATALOG.md` 中。
- 三个新的随附技能（v2.1.145）——`/run`（启动项目应用以观察是否有变化）；`/verify`（构建、运行并观察应用，以确认修复有效）；`/run-skill-generator`（通过生成针对每个项目的技能，教授 `/run`/`/verify` 如何处理特定项目）。这些技能在 `03-skills/README.md`、`CATALOG.md` 和 `QUICK_REFERENCE.md` 中都有记录。这样，典型的随附技能数量就达到了**9 个**。
- Stop/SubagentStop 钩子输入字段 `background_tasks` 和 `session_crons`（v2.1.145）——钩子作者可以阅读这些字段，以决定是在后台工作或定时任务尚未完成时停止操作。相关信息记录在 `06-hooks/README.md` 中。
- `claude agents --json` (v2.1.145) — 将代理列表以机器可读取的 JSON 格式输出，便于脚本使用（用于状态栏、会话选择工具以及 tmux-resurrect 功能）。该功能已在 `10-cli/README.md` 中得到文档说明。
- 汇总表中缺失的五行数据——`Setup`、`UserPromptExpansion`、`PermissionDenied`、`PostToolBatch`（说明中声称有“29 个事件”；而 `CATALOG.md`、`claude_concepts_guide.md` 和 `INDEX.md` 的汇总表则只列出了 25 个事件）。

### 行为变化

- **`/model` 默认仅用于会话（v2.1.144）**：现在选择的模型仅适用于当前会话；选择后按 `d` 键，即可将该选项设为后续会话的默认选项。相关操作在 `01-slash-commands/README.md` 中有所说明。
- **Bash bare 环境变量自动审批功能已关闭（v2.1.145 安全修复）**：当允许列表中只有 `FOO=bar` 时，形式为 `FOO=bar somecommand` 的命令将不再被自动批准。需要通过包含整个命令的 `Bash(...)` 权限规则来重新批准此类命令。相关信息记录在 `06-hooks/README.md` 中。
- **`context: fork` 无限循环修复（v2.1.145）**：以前，使用 `context: fork` 的某种技能在极少数情况下会导致无限重复调用循环。这一情况被记录在 `03-skills/README.md` 中的注释中。

### 文档

- 收集了从 v2.1.138 到 v2.1.145 的六份根级参考文档：
  `LEARNING-ROADMAP.md`, `QUICK_REFERENCE.md`, `INDEX.md`, `resources.md`,
  `claude_concepts_guide.md`, `STYLE_GUIDE.md`.
- 解决了技能组合不匹配的问题——`CATALOG.md`、`QUICK_REFERENCE.md` 和 `03-skills/README.md` 之前分别列出了三个不同的 5 项列表；现在则统一为标准的 9 项列表（`/batch`、`/claude-api`、`/debug`、`/fewer-permission-prompts`、`/loop`、`/run`、`/run-skill-generator`、`/simplify`、`/verify`）。`QUICK_REFERENCE.md` 单元也错误地将 `/voice` 和 `/browse` 列为随附技能——实际上它们并非随附技能。
- 在 `QUICK_REFERENCE.md` 和 `resources.md` 中将“New Features (March 2026)”更名为“New Features (May 2026)”，以与代码库中的其他内容保持一致。
- 将 `README.md` 版本徽章从 `2.1.138` 更改为 `2.1.145`，并更新了产品说明中的两个“最新版本：v2.1.138”标识。
- 将 STYLE_GUIDE 样本元数据页脚从 `2.1.97` 更新为 `2.1.145`，以便贡献者复制当前版本。

## [v2.1.143] — 2026-05-19

### 与 Claude Code v2.1.143 同步

从 Claude Code v2.1.138 到 v2.1.143（2026 年 5 月 15 日发布）中，关于 Bumps 教程的覆盖内容有所更新。自上次同步以来，Anthropic 共发布了五个补丁（v2.1.139–v2.1.143）。亮点包括：`/goal` 和 `/scroll-speed` 的斜杠命令；`claude agents`Agent View（研究预览）带有完整的设置标志；Stop 钩子安全限制；钩子执行形式（`args`）；`continueOnBlock` 用于 PostToolUse；钩子 `terminalSequence` 的输出结果；快速模式默认设置为 Opus 4.7；PowerShell 在 Windows 系统上默认适用于 Bedrock/Vertex/Foundry 框架；以及 `worktree.bgIsolation` 设置。

### 新增

- `/goal <statement>` 斜杠命令（v2.1.139）——用于记录会话级别的完成状态，同时有一个实时叠加面板显示已用时间、对话轮数以及 token 使用量。该功能已在 `01-slash-commands/README.md` 中得到记录，并与 `10-cli/README.md` 建立了关联。
- `/scroll-speed <±N>` 斜杠命令（v2.1.139）——用于调整 TUI 实时预览的滚动速度；该设置会保存在每台机器上。相关信息已记录在 `01-slash-commands/README.md` 中。
- `claude agents`Agent View（研究预览版，v2.1.139），包含 `--cwd`（v2.1.141）、`--add-dir`、`--settings`、`--mcp-config`、`--plugin-dir`、`--permission-mode`、`--model`、`--effort`、`--dangerously-skip-permissions`（v2.1.142）这些发送标志。相关内容记录在 `10-cli/README.md` 中。
- `claude plugin details <name>` (v2.1.139)——包含完整的插件清单，以及每轮调用/每次调用所消耗的 token 成本估算值。在 v2.1.142 中，LSP 服务器信息被添加到细节面板中。相关信息已记录在 `07-plugins/README.md` 中。
- 市场环境成本预测在 `/plugin` 浏览面板中（v2.1.143）。该内容已记录在 `07-plugins/README.md` 中。
- 钩子**执行形式**（`args: string[]`, v2.1.139）——直接生成 `execve()`，无需shell解析；与shell形式的 `command` 字段互斥。该形式在 `06-hooks/README.md` 中有所记载。
- PostToolUse 上的钩子 `continueOnBlock: true` 字段（v2.1.139）——被阻挡的工具结果会回到 Claude 状态，以 `tool_result` 形式呈现，而不会终止旋转过程。该情况在 `06-hooks/README.md` 中也有记录。
- 钩子 `terminalSequence` JSON 输出字段（v2.1.141）——用于输出用于桌面通知、窗口标题和提示音的原始 OSC 转义序列。相关信息可在 `06-hooks/README.md` 中查阅。
- `worktree.bgIsolation: "none"` 设置（v2.1.143）——后台会话可以直接编辑当前工作副本，而非使用独立的工作树。相关内容已记录在 `09-advanced-features/README.md` 中。
- `CLAUDE_PROJECT_DIR` 现在被传递给每个 MCP 标准输出服务器的环境（v2.1.139），同时支持在插件和项目中的 `.mcp.json`、`command`/`args`/`env` 字段进行 `${CLAUDE_PROJECT_DIR}` 替换。相关说明见 `05-mcp/README.md`。
- 子代理 OTEL 标题 `x-claude-code-agent-id` 和 `x-claude-code-parent-agent-id`（v2.1.139），以 `agent_id` / `parent_agent_id` 属性形式体现在 `claude_code.llm_request` OTEL 范围内。相关信息记录在 `04-subagents/README.md` 中。
- `CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE=1` (v2.1.142) — 在 v2.1.142 默认设置变为 Opus 4.7 之后，快速模式引脚又回到了 Opus 4.6。该情况已在 `10-cli/README.md` 中记录。
- `CLAUDE_CODE_USE_POWERSHELL_TOOL=0` 和 `CLAUDE_CODE_POWERSHELL_RESPECT_EXECUTION_POLICY=1`（v2.1.143）——可以选择不采用针对 PowerShell 工具的默认设置，或者让该工具遵循系统执行策略，而非 `-ExecutionPolicy Bypass`。相关说明见 `09-advanced-features/README.md`。
- `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` (v2.1.143) — 覆盖“8 个连续块”的安全限制，用于停止钩子（将 `0` 设置为禁用）。相关信息可在 `06-hooks/README.md` 和 `09-advanced-features/README.md` 中查看。
- `CLAUDE_CODE_PLUGIN_PREFER_HTTPS=1` (v2.1.141) — 强制插件以 HTTPS 方式安装，以便 CI 运行器在没有 SSH 密钥的情况下克隆 GitHub 插件源。相关内容已记录在 `07-plugins/README.md` 中。
- `ANTHROPIC_WORKSPACE_ID` (v2.1.141) — 将联邦式工作负载身份 token 绑定到特定工作区。相关信息见 `09-advanced-features/README.md`。
- 根级 `SKILL.md` 插件模式（v2.1.142）——这种仅包含顶层 `SKILL.md` 的插件（没有 `skills/` 子目录），被当作一个单独的技能来呈现。相关信息可在 `07-plugins/README.md` 中查阅。
- 插件营销名称**Routines**用于 `/schedule`（Anthropic 博客，2026-05-14）——以一行注释的形式出现在 `09-advanced-features/README.md` 中；命令行界面上的信息则仍为 `/schedule`。

### 行为变化

- **快速模式默认切换为 Opus 4.7 (v2.1.142)**：现在，`/fast` 默认运行 Opus 4.7 版本（之前是 Opus 4.6 版本）。将 `CLAUDE_CODE_OPUS_4_6_FAST_MODE_OVERRIDE=1` 设置为“恢复默认设置”即可。
- **在 Windows 上为 Bedrock/Vertex/Foundry 默认启用 PowerShell 工具
  （v2.1.143）**：Claude Code 使用 `-ExecutionPolicy Bypass` 调用 PowerShell。
  选择不参与 `CLAUDE_CODE_POWERSHELL_RESPECT_EXECUTION_POLICY=1`（尊重）
  系统策略）或 `CLAUDE_CODE_USE_POWERSHELL_TOOL=0`（禁用该工具）。
- **使用 API 密钥进行身份验证时，自动禁用 Remote Control、`/schedule`、claude.ai MCP 连接器和通知
  偏好设置（v2.1.139）**：设置
  `ANTHROPIC_API_KEY`、`ANTHROPIC_AUTH_TOKEN` 或 `apiKeyHelper` 会使所有功能失效
  四个 claude.ai-桥接表面，即使 claude.ai 登录也处于激活状态。
- **停止钩子，循环次数最多为 8 个连续块（v2.1.143）**：当连续出现 8 次“8”时，会话会以警告结束，从而防止有问题的“Stop”钩子使会话无限循环。可以用 `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` 来覆盖此设置。
- **`subagent_type` 匹配现在不区分大小写和分隔符（v2.1.140）**：
  `code-reviewer`、`Code Reviewer` 和 `code_reviewer` 都指向同一个代理。相关信息记录在 `04-subagents/README.md` 中。

### 变更

- 根目录中的参考文档（`README.md`、`CATALOG.md`）已从 `28 hook
  events` 更新为 `29 hook events`，与 `06-hooks/README.md` 和
  `LEARNING-ROADMAP.md` 保持一致。后两者已在 v2.1.138 新增 `Setup` 钩子后更新。

### 翻译者的注意事项

- 教程翻译内容（`vi/`、`ja/`、`uk/`、`zh/`）遵循英文格式；请将上述这一轮的增量信息同步到模块的 README 文档和 CHANGELOG 中。页脚部分则需体现 `Last Updated: May 19, 2026` 和 `Claude Code Version: 2.1.143` 的内容。

## [v2.1.138] — 2026-05-09

### 与 Claude Code v2.1.138 同步

从 Claude Code v2.1.131 到 v2.1.138（2026 年 5 月 9 日发布）中，关于 Bumps 教程的覆盖情况。自上次同步后，Anthropic 在 v2.1.132 和 v2.1.138 之间发布了七次补丁。

### 添加（英文文档）

- `worktree.baseRef` 设置（v2.1.133）——用于控制 `claude --worktree` 是从 `origin/<default>` 分支出来的（默认值为 `"fresh"`），还是从本地 `HEAD` 分支出来的（默认值为 `"head"`）。**行为变化**：默认情况下，`"fresh"` 会恢复到 v2.1.128 时的行为模式，因此那些在 v2.1.128 之后依赖本地-`HEAD` 分支的用户必须重新选择该模式。相关说明见 `09-advanced-features/README.md`。
- `autoMode.hard_deny` 管理密钥（v2.1.136）——一组分类规则，用于阻止某一类行为，而不考虑用户意图。适用于那些绝对不能以自动模式运行的动作（例如 `rm -rf /`，强制推送至受保护分支）。与 `soft_deny` 不同，这些严格禁止的规则无法被分类器协商更改。相关信息可在 `09-advanced-features/README.md` 中查阅。
- `parentSettingsBehavior` 管理密钥（v2.1.133+ 版本，管理模式）——用于控制 SDK 的 `managedSettings` 如何与父进程设置进行合并。`"first-wins"` 保持原有的优先级；`"merge"` 则进行深度合并。相关说明见 `09-advanced-features/README.md` 部分。
- `Setup` 钩子事件——初始环境配置（每次会话仅一次）；用于配置工具或安装依赖项。这使得已记录的钩子事件总数从 28 增加到 29。相关信息已在 `06-hooks/README.md` 中记录。
- 钩子输入 JSON 中的 `effort.level` 字段（v2.1.133）——用于表示当前的推理强度（`low`/`medium`/`high`/`xhigh`/`max`），该字段在 `06-hooks/README.md` 中有所说明。
- Bash 子进程中的 `CLAUDE_CODE_SESSION_ID` 环境变量（v2.1.132）——该会话 UUID 与钩子输入 JSON 中的 `session_id` 字段相匹配，可用于将 Bash 日志与钩子遥测数据关联起来。相关信息可在 `06-hooks/README.md` 中查看。
- Bash 子进程中的 `CLAUDE_EFFORT` 环境变量（v2.1.133）——活动推理强度，与钩子输入 JSON 中的 `effort.level` 相对应。相关内容记录在 `06-hooks/README.md` 中。
- `sandbox.bwrapPath` 和 `sandbox.socatPath` 设置（v2.1.133+ 版本，Linux/WSL）——让 Claude Code 指向非标准的 `bubblewrap` 和 `socat` 安装位置。默认使用 `$PATH` 查找方式。相关说明见 `09-advanced-features/README.md` 部分。
- `CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN` 环境变量（v2.1.132）。在 `09-advanced-features/README.md` 中已有记录。
- `CLAUDE_CODE_ENABLE_FEEDBACK_SURVEY_FOR_OTEL` 环境变量（v2.1.136）——为收集 OpenTelemetry 数据的组织重新启用会话质量调查功能；在 OTEL 部署中默认处于关闭状态。相关信息可参见 `09-advanced-features/README.md` 文档。

### 变更

- **行为改变**：现在，规划模式会无条件地阻止所有文件写入操作（v2.1.136），即使 `permissions.allow` 中存在符合要求的 `Edit(...)` 规则也是如此。之前，允许的 `Edit(...)` 规则可以在规划模式下让写入操作顺利进行；现在这种通道已经被关闭了。那些依赖旧行为的流程必须在编辑之前退出规划模式（`Shift+Tab`）。相关说明则记录在 `09-advanced-features/README.md` 中。
- 插件与斜杠命令（例如 `/myplugin review`）现在会被解析为 `/myplugin:review`。插件 `skills` 的配置项也不再隐藏默认的 `skills/` 目录——两者会被合并在一起。相关内容已在 `07-plugins/README.md` 中记录。
- MCP 服务器现在可以在 `/clear` 中保持状态（v2.1.132+）。相关信息已记录在 `05-mcp/README.md` 中。
- 子代理通过技能工具（v2.1.133）来发现项目、用户和插件技能。相关内容已记录在 `04-subagents/README.md` 中。
- 在恢复规划模式会话时，`--permission-mode` 现在可以正常使用（v2.1.132）。相关信息已记录在 `09-advanced-features/README.md` 中。
- `CronList` 输出现在包含了修饰符以及预定的提示信息内容（v2.1.136），因此无需打开文件，即可查看每个 cron 任务将执行的内容。这些信息已记录在 `09-advanced-features/README.md` 中。

### 修复

- OAuth 刷新令牌并发刷新竞争条件。
- INDEX.md 计数偏差：技能项从 28 降至 16，插件项从 40 降至 27，钩子脚本从 8 升至 9（根据 Markdown 内容树统计得出）。新的总数值反映了仅基于 `.md` 的方法，即统计内容仅限于教程内容，而非构建产物和配置文件。
- `CATALOG.md` 版本（v2.1.118 → v2.1.138）和 `claude_concepts_guide.md` 版本（v2.1.117 → v2.1.138）中的旧源 URL。在概念指南中删除了重复的旧式页脚内容。

### 翻译维护者须知

`vi/`、`zh/`、`uk/` 和 `ja/` 这些被定位的树是保持社区一致的，可能会落后于英文源文件。参与翻译的人应该将他们的翻译与本次发布中更新的英文文件进行差异对比。

## [v2.1.131] — 2026-05-06

### 与 Claude Code v2.1.131 同步

从 Claude Code v2.1.126 到 v2.1.131 中，关于 Bumps 教程的覆盖情况有所更新（该版本于 2026 年 5 月 6 日发布）。Anthropic 公司已经发布了 v2.1.128、v2.1.129 和 v2.1.131；而 v2.1.127 和 v2.1.130 则被跳过，从未公开发布过。

### 添加（英文文档）

- `--plugin-url <url>` 标志（v2.1.129）——从当前会话的 URL 中下载插件 `.zip` 压缩包。可重复操作。相关说明见 `07-plugins/README.md` 文档。
- `CLAUDE_CODE_FORCE_SYNC_OUTPUT` 环境变量（v2.1.129）——用于强制终端实现同步输出，当自动检测失败时（例如 Emacs `eat`）。该特性已在 `10-cli/README.md` 和 `09-advanced-features/README.md` 中得到记载。
- `CLAUDE_CODE_PACKAGE_MANAGER_AUTO_UPDATE` 环境变量（v2.1.129）——支持 Homebrew/WinGet 安装系统的后台升级功能（这些安装系统通常不会自动更新）。相关信息可在 `10-cli/README.md` 和 `09-advanced-features/README.md` 中查阅。
- `CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY` 环境变量（v2.1.129）——用于启用 `/v1/models` 网关发现功能（参见“已更改”部分）。相关信息可在 `10-cli/README.md` 中查阅。
- `disableRemoteControl` 设置（v2.1.128）——管理员可以通过管理/策略范围来阻止 `claude remote-control` 和 `/remote-control`。相关内容记录在 `09-advanced-features/README.md` 中。
- `--plugin-dir` 接收 `.zip` 档案（v2.1.128）——同时包含目录数据。相关信息记录在 `07-plugins/README.md` 中。
- `skillOverrides` 接受 `"name-only"` 和 `"user-invocable-only"`（v2.1.129）——此外还包含之前的 `"on"`/`"off"`。该文档以 `03-skills/README.md` 形式记录。

### 变更

- **行为改变**：现在，网关 `/v1/models` 的发现功能变为**可选**功能了（版本 v2.1.129）。在之前的版本 v2.1.126 中，设置 `ANTHROPIC_BASE_URL` 后会自动从网关的 `/v1/models` 端点获取 `/model`。从版本 v2.1.129 开始，用户还必须额外设置 `CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY=1`；如果没有设置该环境变量，则 `/model` 会使用内置的静态列表。相关信息可以在 `10-cli/README.md` 中查看。
- `/mcp` 显示每台服务器的工具数量，并用颜色标识出工具数为 0 的服务器（v2.1.128）。该信息在 `05-mcp/README.md` 中也有记录。
- Bare `/color`（无参数）会随机选择会话颜色（版本 v2.1.128）；而明确的 `/color <name|hex>` 则继续指定特定颜色。相关信息可在 `01-slash-commands/README.md` 中查看。
- `--channels` 标志现在可以通过 API 密钥（控制台）认证方式使用（v2.1.128）。之前的版本则需要使用 Pro/Max OAuth 认证。相关信息可在 `09-advanced-features/README.md` 版本中查看。
- Ctrl+R 历史选择器默认选择**所有项目中的所有提示**（版本 v2.1.129）。在选择器内按 Ctrl+S 可将范围缩小到当前项目。相关说明见 `09-advanced-features/README.md` 文档。
- `/context` 不再将 ASCII 可视化信息直接显示在对话中（版本 v2.1.129）。现在，可视化信息仅通过界面显示；每次调用时的成本也不再为约 1.6 千个标记。相关信息已记录在 `09-advanced-features/README.md` 中。
- 拖放中的过大图像会自动缩小尺寸（v2.1.128）——早期版本则直接拒绝处理这些图像。

### 修复

- Windows 上的 VS Code 扩展激活功能（v2.1.131）。
- Mantle 端点身份验证（v2.1.131）。
- 1 小时的提示词缓存 TTL 不再被限制为 5 分钟（v2.1.129）。
- 标准输入上的数据量超过 10 MB 时发生崩溃（v2.1.128）。

### 翻译维护者须知

`vi/`、`zh/`、`uk/` 和 `ja/` 这些被定位的树是保持社区一致的，可能会落后于英文源文件。参与翻译的人应该将他们的翻译与本次发布中更新的英文文件进行差异对比。

## [v2.1.126] — 2026-05-02

### 与 Claude Code v2.1.126 同步

Claude Code v2.1.119 → v2.1.126 中的 Bumps 教程内容覆盖情况（2026 年 5 月 1 日发布）。v2.1.120 在首次发布日（2026-04-24）被回滚，但于 2026-04-28 成功重新发布，原有问题也得到解决。Anthropic 则跳过了 v2.1.124 和 v2.1.125，这些版本从未正式发布。

### 添加（英文文档）

- `claude project purge [path]` 命令（v2.1.126）——删除项目中的所有 Claude Code 状态信息（转录内容、任务、调试日志、文件编辑历史、提示历史、`~/.claude.json` 记录）。支持 `--dry-run`、`-y/--yes`、`-i/--interactive`、`--all` 操作。相关说明见 `10-cli/README.md` 文档。
- `claude plugin prune` 子命令（v2.1.121）——移除孤立的自动安装插件依赖项；`plugin uninstall --prune` 为级联操作。相关说明见 `07-plugins/README.md`。
- `claude ultrareview [target]` 命令（v2.1.120）——通过 CI/脚本非交互式运行 `/ultrareview`，将结果输出到标准输出中，成功或失败时分别返回 0/1；支持 `--json` 和 `--timeout <minutes>`。相关说明见 `10-cli/README.md` 文档。
- `${CLAUDE_EFFORT}` 占位符存在于技能内容中（v2.1.120）——其值为当前推理强度。该机制在 `03-skills/README.md` 中有所记载。
- `alwaysLoad` MCP 服务器配置选项（v2.1.121）——当 `true` 被设置为该值时，该服务器中的所有工具都将跳过工具搜索的延迟处理。相关信息可在 `05-mcp/README.md` 中查阅。
- `PostToolUse.hookSpecificOutput.updatedToolOutput` 现在适用于所有工具（v2.1.121），之前仅适用于 MCP。相关信息已记录在 `06-hooks/README.md` 中。
- `ANTHROPIC_BEDROCK_SERVICE_TIER` 环境变量（v2.1.122）——用于选择 Bedrock 服务层级（`default`、`flex`、`priority`）。相关信息可查阅 `10-cli/README.md` 环境变量表。
- `--dangerously-skip-permissions` 扩展路径覆盖功能（v2.1.121、v2.1.126）——现在可以绕过对 `.claude/skills/`、`.claude/agents/`、`.claude/commands/`、`.claude/`、`.git/`、`.vscode/` 以及 shell 配置文件的写入提示。而灾难性删除命令（`rm -rf /` 等）则仍然会触发提示。相关信息可在 `09-advanced-features/README.md` 权限模式部分查看。
- OAuth 代码粘贴备用方案（v2.1.126）——当浏览器回调无法连接到本地主机（WSL2、SSH、容器）时，`claude auth login` 会接受在终端中粘贴的 OAuth 代码。该方案已在 `10-cli/README.md` 中有所说明。
- 类型到过滤 `/skills` 菜单（v2.1.121）。相关说明见 `03-skills/README.md`。
- `AI_AGENT` 环境变量（v2.1.120）——在子进程上设置，以便 `gh` 能够将流量归因于 Claude Code。相关信息记录在 `10-cli/README.md` 环境变量表中。

### 变更

- `--from-pr` (v2.1.119)和 `/resume` PR-URL 搜索功能 (v2.1.122)现在都支持 GitHub、GitHub 企业版、GitLab 以及 Bitbucket URL。
- Windows：不再需要使用 Git for Windows / Git Bash 了（版本 v2.1.120）——当没有使用 Git Bash 时，Claude Code 会使用 PowerShell 作为shell工具。从版本 v2.1.126 开始，当启用 PowerShell 工具时，PowerShell 将成为主要shell。检测功能也适用于通过 Microsoft Store 安装的 PowerShell、没有 PATH 的 MSI 文件，以及 `.NET global tool`。相关信息可在 `09-advanced-features/README.md` 平台说明中查看。
- 现在，当 `ANTHROPIC_BASE_URL` 指向与 Anthropic 兼容的网关时（版本 v2.1.126），`/model` picker 会列出来自该网关 `/v1/models` 端点的模型。相关信息可在 `10-cli/README.md` 中查看。
- `--dangerously-skip-permissions` 不再向更广泛的允许列表中请求写入操作（见“已添加”部分）。而灾难性的删除操作则仍然会触发请求。
- 图片粘贴自动缩放功能（v2.1.126）——大于 2000 像素的图片在粘贴时会被自动缩小；历史记录中过大的图片会被自动删除，然后重新提交请求。（此功能仅作为安全/用户体验方面的说明而提供。）

### 安全

- 当优先级更高的管理设置源没有 `sandbox` 块时，`allowManagedDomainsOnly` / `allowManagedReadPathsOnly` 被忽略（v2.1.126）。

### 翻译维护者须知

`vi/`、`zh/`、`uk/` 和 `ja/` 所代表的局部树群能够维持群落稳定
可能会落后于英文原文。参与翻译的人应该对差异进行修正
针对本次发布中更新的英文文件。

## [v2.4.0] — 2026-04-27

### 与 Claude Code v2.1.119 同步

Claude Code v2.1.112 → v2.1.119（2026 年 4 月 23 日发布）中关于 Bumps 教程的覆盖情况。
v2.1.120 于 4 月 24 日发布，但当天因出现问题而短暂回退
经过修复后，于 4 月 28 日重新发布——现在它已成为常规发布版本的一部分。
后续的 v2.1.126（2026 年 5 月 1 日）是下一个稳定目标，该版本已得到覆盖
v2.1.126 上述条目。

### 添加（英文文档）

- 本地二进制打包说明（v2.1.113）——CLI 现在提供各平台的本地二进制文件
- `bfs`/`ugrep` 全局/查找替换功能在原生 macOS/Linux 版本中的说明脚注（v2.1.117）
- `mcp_tool` 钩子类型及示例（v2.1.118）
- PostToolUse / PostToolUseFailure 输入上的 `duration_ms` 字段（v2.1.119）
- `prUrlTemplate` 设置（v2.1.119）及扩展的 `--from-pr` 提供者列表（GitLab，Bitbucket）
- `cleanupPeriodDays` 扩展了功能范围（检查点 + 任务 + shell 快照 + 备份，v2.1.117）
- 每个生命周期事件中的插件市场执行机制（v2.1.117）以及 `hostPattern`/`pathPattern` 正则表达式（v2.1.119）
- 新的环境变量：`DISABLE_UPDATES`、`CLAUDE_CODE_HIDE_CWD`、`CLAUDE_CODE_FORK_SUBAGENT`、`OTEL_LOG_TOOL_DETAILS`、`ENABLE_TOOL_SEARCH` Vertex 自愿输入
- 新的斜杠命令：`/btw`、`/theme`，支持自定义主题
- `/usage` 规范命令（合并 `/cost` + `/stats`，v2.1.118）
- Forked 子代理 (`CLAUDE_CODE_FORK_SUBAGENT=1`, v2.1.117)
- 自动模式 `"$defaults"` token（v2.1.118）
- `wslInheritsWindowsSettings` 管理策略（v2.1.118）
- Vim 可视化/视觉线模式（v2.1.118）
- `claude install [version]` 和 `claude plugin tag` 子命令

### 变更

- 文档主机已迁移：`docs.anthropic.com/en/docs/claude-code/*` → `code.claude.com/docs/en/*`
- Opus 4.7 的推理强度：自 2026-04-16 版本发布后，`xhigh` 已成为 Claude Code 的默认设置；Opus 4.7 的原生上下文窗口大小已确认为 100 万（v2.1.117 修复了 `/context` 将数量误算为 20 万的问题）
- Pro/Max 用户在 Opus 4.6 / Sonnet 4.6 (v2.1.117)版本中，从 `medium` 到 `high` 的违约推理强度值有所提升
- `STYLE_GUIDE.md` 源 URL 已从 Claude Apps 文章更新为 `code.claude.com/docs/en/changelog`

### 已弃用（被追踪，未移除）

- `includeCoAuthoredBy` 设置 → 使用 `attribution.commit` / `attribution.pr`
- `voiceEnabled` 设置 → 使用 `voice.enabled`

### 翻译维护者须知

`vi/`、`zh/` 和 `uk/` 所代表的局部树结构属于社区维持型，可能会落后于英文源文件。参与翻译的人应参照本次发布中更新的英文文件进行差异对比。

## v2.1.112 — 2026-04-16

### 亮点

- 将所有英语教程与 Claude Code v2.1.112 以及新的 Opus 4.7 模型（`claude-opus-4-7`）进行同步，包括新的 `xhigh` 难度级别（在 Opus 4.7 中默认为 `high` 到 `max` 之间）、两个新的内置斜杠命令（`/ultrareview`、`/less-permission-prompts`），在 Opus 4.7 中，对于 Max 订阅用户来说，自动模式不再需要 `--enable-auto-mode`；还有 Windows 上的 PowerShell 工具、“自动（匹配终端）”主题，以及以提示词为名的计划文件。所有 18 份 EN 文档页脚都升级到了 Claude Code v2.1.112。@Luong NGUYEN

### 功能

- 在所有模块、基础文档、示例和参考资料中添加完整的乌克兰语本地化内容（039dde2）@Evgenij I

### 错误修复

- 修正 pre-tool-check.sh 钩子协议错误（bce7cf8） @yarlinghe
- 将糟糕的美人鱼示例改为文本块，以通过 CI 测试（b8a7b1f） @Evgenij I
- 修复乌克兰语 claude_concepts_guide.md ToC 中的 CP1251 编码问题(d970cc6) @Evgenij I
- 将缺失的乌克兰语 README 文件替换为完整翻译内容，修复损坏的锚点（f6d73e2）@Evgenij I
- 将所有页脚（63a1416）中的 Claude Code 版本更新为 2.1.97 @Luong NGUYEN
- 应用 2026-04-09 文档准确性更新内容(e015f39) @Luong NGUYEN

### 文档

- 与 Claude Code v2.1.112 同步（Opus 4.7，`xhigh` 难度，`/ultrareview`、`/less-permission-prompts`、PowerShell 工具，自动匹配终端主题）@Luong NGUYEN
- 与 Claude Code v2.1.110 同步（交互式界面、推送通知、会话总结）（15f0085）@Luong NGUYEN
- 与 `/team-onboarding`、`/ultraplan` 以及监控工具（2deba3a）@Luong NGUYEN 一起同步到 Claude Code v2.1.101
- 将越南文档与英文源文件同步（561c6cb）@Thiên Toán
- 更新所有文件中的最后更新日期和 Claude Code 版本（7f2e773）@Luong NGUYEN
- 在语言切换器中添加乌克兰语链接 (9c224ff) @Luong NGUYEN
- 移除贡献者部分 (f07313d) @Luong NGUYEN
- 将 GitHub 指标更新为 21,800+ 颗恒星和 2,585+ 个分支（4f55374）@Luong NGUYEN

**完整更新日志**：https://github.com/luongnv89/claude-howto/compare/v2.3.0...v2.1.112

---

## v2.3.0 — 2026-04-07

### 功能

- 构建并发布每种语言的 EPUB 文件（90e9c30）@Thiên Toán
- 在 06-hooks（b511ed1）上添加缺失的 pre-tool-check.sh 钩子@JiayuWang
- 将中文翻译添加到 zh/目录中（89e89d4）@Luong NGUYEN
- 添加性能优化器子代理和依赖检查钩子（f53d080）@qk

### 错误修复

- Windows Git Bash 兼容性 + stdin JSON 协议 (2cbb10c) @Luong NGUYEN
- 在 08-checkpoints 中修正了 autoCheckpoint 配置文档（749c79f）@JiayuWang
- 使用 SVG 图像进行嵌入，而非用占位符替代 (1b16709) @Thiên Toán
- 内存中的嵌套代码围栏渲染 README (ce24423) @周善丹
- 应用由 squash merge 提供的审查修复内容（34259ca）@Luong NGUYEN
- 让钩子脚本与 Windows Git Bash 兼容，并使用 stdin JSON 协议（107153d）@binyu li

### 文档

- 将所有教程与最新的 Claude Code 文档（2026 年 4 月）同步（72d3b01）@Luong NGUYEN
- 在语言切换器中添加中文语言链接 (6cbaa4d) @Luong NGUYEN
- 添加英语和越南语之间的语言切换功能（100c45e）@Luong NGUYEN
- 添加 GitHub #1 热门徽章（0ca8c37） @Luong NGUYEN
- 引入 cc-context-stats 用于上下文区域监控（d41b335）@Luong NGUYEN
- 介绍 luongnv89/技能收集以及 luongnv89/asm 技能管理器 (7e3c0b6) @Luong NGUYEN
- 更新 README 统计信息，以反映当前的 GitHub 指标：5,900 多个赞，690 多个分支（5001525）@Luong NGUYEN
- 更新 README 统计信息，以反映当前的 GitHub 指标：3,900 多个赞，460 多个分支（9cb92d6）@Luong NGUYEN

### 重构

- 用本地 mmdc 渲染替代 HTTP 依赖项（e76bbe4） @Luong NGUYEN
- 将质量检查提前到预提交阶段，CI 作为第二遍处理（6d1e0ae）@Luong NGUYEN
- 狭窄的自动模式权限基础值（2790fb2） @Luong NGUYEN
- 将自动适应钩子替换为一次性权限设置脚本（995a5d6） @Luong NGUYEN

### 其他

- 左移质量检查点——将 mypy 添加到 pre-commit 中，解决 CI 运行失败问题（699fb39） @Luong NGUYEN
- 添加越南语本地化（a70777e）@Thiên Toán

**完整更新日志**：https://github.com/luongnv89/claude-howto/compare/v2.2.0...v2.3.0

---

## v2.2.0 — 2026-03-26

### 文档

- 将所有教程和参考资料与 Claude Code v2.1.84 (f78c094) @luongnv89 同步
  - 更新后，斜杠命令包含 55 项内置技能以及 5 项随附技能，标记为 3 的功能已不再使用
  - 将钩子事件的数量从 18 个扩展到 25 个，增加 `agent` 钩子类型（现在有 4 种类型）
  - 添加自动模式、频道、语音听写等高级功能
  - 添加 `effort`、`shell` 技能 frontmatter 字段；`initialPrompt`、`disallowedTools` 代理字段
  - 添加 WebSocket MCP 传输、激发机制，2KB 工具头
  - 添加 LSP 支持插件，`userConfig`，`${CLAUDE_PLUGIN_DATA}`
  - 更新所有参考文档（目录、QUICK_REFERENCE、学习路线图、索引）
- 将 README 文件改写为以着陆页形式呈现的指南（32a0776） @luongnv89

### 错误修复

- 添加缺失的 cSpell 词汇以及符合 CI 标准的 README 部分（93f9d51） @luongnv89
- 将 `Sandboxing` 添加到 cSpell 字典中（b80ce6f）@luongnv89

**完整更新日志**：https://github.com/luongnv89/claude-howto/compare/v2.1.1...v2.2.0

---

## v2.1.1 — 2026-03-13

### 错误修复

- 移除在集成测试检查中失败的死市场链接（3fdf0d6） @luongnv89
- 将 `sandboxed` 和 `pycache` 添加到 cSpell 字典（dc64618）中 @luongnv89

**完整更新日志**：https://github.com/luongnv89/claude-howto/compare/v2.1.0...v2.1.1

---

## v2.1.0 — 2026-03-13

### 功能

- 添加带有自我评估和课程测验的自适应学习路径技能 (1ef46cd) @luongnv89
  - `/self-assessment` — 涵盖 10 个领域的互动能力测试，具有个性化学习路径
  - `/lesson-quiz [lesson]` — 每课知识测试包含 8-10 道针对性问题

### 错误修复

- 更新失效的网址、被废弃的功能以及过时的引用（8fe4520） @luongnv89
- 修复资源中的断链及自我评估技能 (7a05863) @luongnv89
- 在概念指南中，对嵌套代码块使用波浪号引号（5f82719）@VikalpP
- 将缺失的单词添加到 cSpell 词典中（8df7572）@luongnv89

### 文档

- 第 5 阶段质量保障——修复文档中的一致性、URL 和术语问题（00bbe4c） @luongnv89
- 完成第 3-4 阶段——新功能覆盖及参考文档更新（132de29）@luongnv89
- 将 MCPorter 运行时添加到 MCP 上下文冗余部分（ef52705）@luongnv89
- 在 6 个指南（4bc8f15）中补充缺失的命令、功能和设置 @luongnv89
- 根据现有代码库规范添加风格指南（84141d0）@luongnv89
- 在指导对比表中添加自我评估行（8fe0c96）@luongnv89
- 将 VikalpP 加入第 7 个补丁的贡献者列表中（编号：d5b4350），用户名：luongnv89
- 将自我评估和课程测验技能参考内容添加到 README 和路线图中（d5a6106）@luongnv89

### 新贡献者

- @VikalpP 在第 7 篇中做出了他们的首次贡献

**完整更新日志**：https://github.com/luongnv89/claude-howto/compare/v2.0.0...v2.1.0

---

## v2.0.0 — 2026-02-01

### 功能

- 将所有文档与 Claude Code 2026 年 2 月版本功能进行同步（487c96d）
  - 更新了 10 个教程目录和 7 份参考文档中的 26 个文件
  - 为**自动记忆**添加相关说明——每个项目中的持久学习内容
  - 为**远程控制**、**网络会话**和**桌面应用**添加文档说明
  - 为**Agent Teams**添加文档（实验性多代理协作）
  - 添加关于**MCP OAuth 2.0**、**工具搜索**和 **Claude.ai 连接器**的文档
  - 为子代理添加**持久记忆**和**工作树隔离**的相关文档
  - 为**后台子代理**、**任务列表**、**提示词建议**添加文档说明
  - 添加关于**沙箱环境**和**管理设置**（企业版）的文档
  - 为**HTTP 钩子**以及 7 个新的钩子事件添加文档
  - 为**插件设置**、**LSP 服务器**和市场更新添加文档
  - 为**从检查点总结**回放选项添加说明文档
  - 文件 17：新的斜杠命令（`/fork`, `/desktop`, `/teleport`, `/tasks`, `/fast` 等）
  - 定义新的 CLI 标志（`--worktree`、`--from-pr`、`--remote`、`--teleport`、`--teammate-mode` 等）
  - 为自动记忆、推理强度、代理团队等设置新的环境变量

### 设计

- 重新设计标志为带有箭头与括号符号的样式，使用极简色彩方案（20779db）

### 漏洞修复/修正

- 更新模型名称：Sonnet 4.5 → **Sonnet 4.6**，Opus 4.5 → **Opus 4.6**
- 修正权限模式名称：将虚构的“无限制/确认/只读”替换为实际的 `default`/`acceptEdits`/`plan`/`dontAsk`/`bypassPermissions`
- 修正钩子事件：删除虚构的 `PreCommit`/`PostCommit`/`PrePush`，添加真实事件（`SubagentStart`、`WorktreeCreate`、`ConfigChange` 等）
- 修正 CLI 语法：将 `claude-code --headless` 替换为 `claude -p`（打印模式）
- 修复检查点命令：将虚构的 `/checkpoint save/list/rewind/diff` 替换为实际的 `Esc+Esc` / `/rewind` 接口
- 修复会话管理：用真实的 `/resume`/`/rename`/`/fork` 替代虚构的 `/session list/new/switch/save`
- 修正插件清单格式：将 `plugin.yaml` 转换为 `.claude-plugin/plugin.json`
- 修正 MCP 配置路径：`~/.claude/mcp.json` → `.mcp.json`（项目）/ `~/.claude.json`（用户）
- 修正文档链接：`docs.claude.com` → `docs.anthropic.com`；删除虚构的 `plugins.claude.com`
- 删除多个文件中的虚构配置字段
- 将所有“最后更新日期”更新为 2026 年 2 月

**完整更新日志**：https://github.com/luongnv89/claude-howto/compare/20779db...v2.0.0

---

**最后更新**：2026 年 8 月 25 日
**Claude Code 版本**：2.1.245
**参考来源**：
- https://code.claude.com/docs/en/changelog
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
