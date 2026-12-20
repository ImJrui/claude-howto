# Lesson Quiz — Question Bank · 单课测验题库

10 questions per lesson. Each question has: category, question text, options (3-4), correct answer, explanation, and review section.<br>每课 10 道题。每题包含题型、题干、3–4 个选项、正确答案、解析和对应的复习章节。

---

## Lesson 01: Slash Commands · 课程 01：斜杠命令

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What are the four types of slash commands in Claude Code?<br>Claude Code 有哪四类斜杠命令？
- **Options / 选项**：A) Built-in, skills, plugin commands, MCP prompts / 内置命令、技能、插件命令、MCP 提示词 | B) Built-in, custom, hook commands, API prompts / 内置命令、自定义命令、钩子命令、API 提示词 | C) System, user, plugin, terminal commands / 系统命令、用户命令、插件命令、终端命令 | D) Core, extension, macro, script commands / 核心命令、扩展命令、宏命令、脚本命令
- **Correct / 正确答案**：A
- **Explanation / 解析**：Claude Code has built-in commands (like /help, /compact), skills (SKILL.md files), plugin commands (namespaced plugin-name:command), and MCP prompts (/mcp__server__prompt).<br>Claude Code 支持内置命令（如 /help、/compact）、技能（SKILL.md 文件）、插件命令（采用 plugin-name:command 命名空间）和 MCP 提示词（/mcp__server__prompt）。
- **Review / 复习**：Overview section / “概述”一节

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you pass all user-provided arguments to a skill?<br>如何将用户提供的所有参数传给技能？
- **Options / 选项**：A) Use `${args}` / 使用 `${args}` | B) Use `$ARGUMENTS` / 使用 `$ARGUMENTS` | C) Use `$@` / 使用 `$@` | D) Use `$INPUT` / 使用 `$INPUT`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`$ARGUMENTS` captures all text after the command name. For positional args, use `$0`, `$1`, etc.<br>`$ARGUMENTS` 会捕获命令名之后的全部文本。要按位置读取参数，请使用 `$0`、`$1` 等。
- **Review / 复习**：Arguments / 参数

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：When both a skill (.claude/skills/name/SKILL.md) and a legacy command (.claude/commands/name.md) exist with the same name, which takes priority?<br>技能（.claude/skills/name/SKILL.md）和旧版命令（.claude/commands/name.md）同名时，哪一个优先？
- **Options / 选项**：A) The legacy command / 旧版命令 | B) The skill / 技能 | C) Whichever was created first / 先创建的那个 | D) Claude asks the user to choose / Claude 会让用户选择
- **Correct / 正确答案**：B
- **Explanation / 解析**：Skills take precedence over legacy commands with the same name. The skill system supersedes the older command system.<br>技能优先于同名的旧版命令。技能系统已取代旧命令系统。
- **Review / 复习**：Skill vs Command Conflict section / “技能与命令冲突”一节

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you inject live shell output into a skill's prompt?<br>如何将 shell 命令的实时输出注入技能的提示词？
- **Options / 选项**：A) Use `$(command)` syntax / 使用 `$(command)` 语法 | B) Use `` !`command` `` (backtick with !) syntax / 使用感叹号加反引号的语法 | C) Use `@shell:command` syntax / 使用 `@shell:command` 语法 | D) Use `{command}` syntax / 使用 `{command}` 语法
- **Correct / 正确答案**：B
- **Explanation / 解析**：The `` !`command` `` syntax runs a shell command and injects its output into the skill prompt before Claude sees it.<br>这种语法会先运行 shell 命令，再把输出注入技能提示词，之后 Claude 才会看到这段提示词。
- **Review / 复习**：Dynamic Context with Shell Commands / 用 shell 命令注入动态上下文

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What does `disable-model-invocation: true` do in a skill's frontmatter?<br>技能文件头中的 `disable-model-invocation: true` 有什么作用？
- **Options / 选项**：A) Prevents the skill from running entirely / 完全禁止此技能运行 | B) Allows only the user to invoke it (Claude cannot auto-invoke) / 仅允许用户调用，Claude 无法自动调用 | C) Hides it from the /help menu / 从 /help 菜单中隐藏此技能 | D) Disables the skill's AI processing / 禁用该技能的 AI 处理功能
- **Correct / 正确答案**：B
- **Explanation / 解析**：`disable-model-invocation: true` means only the user can trigger the command via `/command-name`. Claude will never auto-invoke it, useful for skills with side effects like deployments.<br>`disable-model-invocation: true` 意味着只有用户可以通过 `/command-name` 来触发该命令。Claude 永远不会自动执行它，这对于那些具有如部署等副作用的技能来说非常有用。
- **Review / 复习**：Frontmatter Reference section / 文件头字段参考部分

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：You want to create a skill that only Claude can invoke automatically (hidden from the user's / menu). Which frontmatter field do you set?<br>你希望某个技能只能由 Claude 自动调用，用户在 / 菜单中看不到它。需要设置哪个文件头字段？
- **Options / 选项**：A) `disable-model-invocation: true` | B) `user-invocable: false` | C) `hidden: true` | D) `auto-only: true`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`user-invocable: false` hides the skill from the user's slash menu but allows Claude to invoke it automatically based on context.<br>`user-invocable: false` 将该技能隐藏在用户的攻击菜单中，但让 Claude 能够根据上下文自动调用该技能。
- **Review / 复习**：Frontmatter Reference section / 文件头字段参考部分

### Q7
- **Category / 类别**：practical / 实践题
- **Question / 问题**：What is the correct directory structure for a new custom skill called "deploy"?<br>名为“deploy”的自定义技能应使用怎样的目录结构？
- **Options / 选项**：A) `.claude/commands/deploy.md` | B) `.claude/skills/deploy/SKILL.md` | C) `.claude/skills/deploy.md` | D) `.claude/deploy/SKILL.md`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Skills live in a directory under `.claude/skills/` with a `SKILL.md` file inside. The directory name matches the command name.<br>该技能存在于 `.claude/skills/` 下的一个目录中，该目录内包含一个 `SKILL.md` 文件。目录名称与命令名称一致。
- **Review / 复习**：Creating a Custom Command as a Skill section / 以技能板块形式创建自定义命令

### Q8
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：How do plugin commands avoid name conflicts with user commands?<br>插件命令如何避免与用户命令重名？
- **Options / 选项**：A) They use a `plugin-name:command-name` namespace / 他们使用 `plugin-name:command-name` 命名空间 | B) They have a special .plugin extension / 它们有一个特殊的插件扩展名 | C) They are prefixed with `p/` / 它们以 `p/` 作为前缀 | D) They override user commands automatically / 它们会自动覆盖用户指令
- **Correct / 正确答案**：A
- **Explanation / 解析**：Plugin commands use a namespace like `pr-review:check-security` to avoid conflicts with standalone user commands.<br>插件命令使用类似 `pr-review:check-security` 的命名空间，以避免与独立用户命令产生冲突。
- **Review / 复习**：Plugin commands section / 插件命令部分

### Q9
- **Category / 类别**：practical / 实践题
- **Question / 问题**：You want a skill to use certain tools without asking for permission each time. Which frontmatter field do you add?<br>你希望某个技能使用特定工具时无需每次请求权限。应在文件头添加哪个字段？
- **Options / 选项**：A) `tools: [Read, Grep]` | B) `allowed-tools: [Read, Grep]` | C) `permissions: [Read, Grep]` | D) `restrict-tools: [Read, Grep]`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`allowed-tools` pre-approves the listed tools during the turn that invokes the skill, so Claude can use them without a permission prompt; the grant clears when you send your next message. It does not restrict which tools are available — to remove tools while a skill is active, use `disallowed-tools`.<br>在调用该技能的轮次中，`allowed-tools` 会预先批准那些已列出的工具，这样 Claude 就可以无需权限提示词来使用这些工具；当你发送下一个消息时，权限就会解除。该机制不会限制可使用的工具种类——如果要在某个技能处于活动状态时移除某些工具，则使用 `disallowed-tools`。
- **Review / 复习**：Frontmatter Reference / 文件头字段参考

### Q10
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the `@file` syntax used for in a skill?<br>技能中的 `@file` 语法有什么用途？
- **Options / 选项**：A) Importing another skill / 引入另一个技能 | B) Referencing a file to include its content in the prompt / 引用文件以将其内容包含在提示中 | C) Creating a symlink / 创建符号链接 | D) Setting file permissions / 设置文件权限
- **Correct / 正确答案**：B
- **Explanation / 解析**：The `@path/to/file` syntax in a skill includes the referenced file's content into the prompt, allowing skills to pull in templates or context files.<br>“技能”中的 `@path/to/file` 语法将参考文件的内容纳入提示词中，使得“技能”能够引用模板或上下文文件。
- **Review / 复习**：File references section / 文件引用部分

---

## Lesson 02: Memory · 课程 02：记忆

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：How do CLAUDE.md memory files relate to each other, and what has the highest authority?<br>不同的 CLAUDE.md 记忆文件之间是什么关系？哪一层的效力最高？
- **Options / 选项**：A) Higher tiers override lower tiers entirely / 更高层级完全覆盖更低层级 | B) They are concatenated into context; Managed Policy loads first and can't be skipped with `claudeMdExcludes` / 它们被连接成整体；管理策略会优先加载，无法通过 `claudeMdExcludes` 跳过 | C) The most recently modified file wins / 最近修改过的文件获胜 | D) Project Memory has the highest priority / 项目记忆具有最高优先级
- **Correct / 正确答案**：B
- **Explanation / 解析**：CLAUDE.md files are concatenated into context rather than overriding each other — load order sets position in context, not precedence. Managed Policy (admin-managed) loads first and can't be skipped with `claudeMdExcludes`, but a session started with CLAUDE.md loading turned off doesn't load it either — enforce hard rules with managed `permissions.deny`. Auto memory is a separate mechanism.<br>CLAUDE.md 文件被合并成整体，而不是相互覆盖——加载顺序决定了其在整体中的位置，而非优先级。由管理策略（由管理员管理）控制的文件会优先加载，无法通过 `claudeMdExcludes` 跳过；而使用 CLAUDE.md 开始的一个会话如果关闭了加载功能，那么该文件也不会被加载——需要通过管理型 `permissions.deny` 来强制执行严格的规则。自动记忆管理则是一种独立的机制。
- **Review / 复习**：Memory hierarchy section / 记忆层次结构部分

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you quickly add a new rule to memory during a conversation?<br>在对话中，如何快速向记忆添加一条新规则？
- **Options / 选项**：A) Use the `/memory` slash command or ask conversationally / 使用 `/memory` 斜杠命令，或通过对话方式询问 | B) Prefix your message with `#` (e.g., `# always use TypeScript`) / 在消息前加上 `#` 作为前缀（例如 `# always use TypeScript`） | C) Type `/rule "rule text"` / `/rule "rule text"` 型 | D) Use `@add-memory "rule text"` / 使用 `@add-memory "rule text"`
- **Correct / 正确答案**：A
- **Explanation / 解析**：Use `/memory` to open your CLAUDE.md and auto memory files in your editor, or ask Claude conversationally. Asking Claude to "remember" something (e.g., "remember that we always use TypeScript strict mode") saves it to auto memory; to put it in CLAUDE.md instead, say "add this to CLAUDE.md". The `#` prefix was discontinued and no longer works.<br>使用 `/memory` 来打开你的 CLAUDE.md 和编辑器中的自动记忆文件，或者与 Claude 进行对话。让 Claude“记住”某些内容（例如：“记住我们始终使用 TypeScript 严格模式”）即可将其保存到自动记忆中；若想将其存入 CLAUDE.md，则说“将此内容添加到 CLAUDE.md 中”。`#` 前缀已被取消，不再使用。
- **Review / 复习**：Quick memory updates section in README / README 中的快速记忆更新部分

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the maximum depth for `@path/to/file` imports in CLAUDE.md?<br>CLAUDE.md 中使用 `@path/to/file` 导入文件时，最多可以嵌套多少层？
- **Options / 选项**：A) 3 levels deep / 3 层深 | B) 4 levels deep / 4 层深 | C) 10 levels deep / 10 层深 | D) Unlimited / 无限
- **Correct / 正确答案**：B
- **Explanation / 解析**：The `@path` import syntax supports recursive imports up to a maximum depth of 4 hops to prevent infinite loops.<br>`@path` 导入语法支持递归导入，最大深度为 4 层，以防止出现无限循环。
- **Review / 复习**：The /memory Command section (Import features) / /memory 命令部分（导入功能）

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you scope a rule file to only apply to files in `src/api/`?<br>如何让某个规则文件只对 `src/api/` 中的文件生效？
- **Options / 选项**：A) Put the rule in `src/api/CLAUDE.md` / 将规则放入 `src/api/CLAUDE.md` 中 | B) Add `paths: src/api/**` YAML frontmatter to a `.claude/rules/*.md` file / 将 `paths: src/api/**` YAML 文件头元数据添加到 `.claude/rules/*.md` 文件中 | C) Name the file `.claude/rules/api.md` / 将文件命名为 `.claude/rules/api.md` | D) Use `@scope: src/api` in the rule file / 在规则文件中使用 `@scope: src/api`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Files in `.claude/rules/` support a `paths:` frontmatter field with glob patterns to scope rules to specific directories.<br>`.claude/rules/` 中的文件支持在文件头添加 `paths:` 字段，使用 glob 模式将规则限定在特定目录内。
- **Review / 复习**：Path-specific rules section / 路径特定规则部分

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：How many lines of Auto Memory's MEMORY.md are loaded at session start?<br>会话启动时，系统会加载自动记忆文件 MEMORY.md 的多少行内容？
- **Options / 选项**：A) All lines / 所有行 | B) First 100 lines / 前 100 行 | C) First 200 lines / 前 200 行 | D) First 500 lines / 前 500 行
- **Correct / 正确答案**：C
- **Explanation / 解析**：The first 200 lines of MEMORY.md — or the first 25 KB, whichever comes first — are auto-loaded into context at session start. Topic files referenced from MEMORY.md are loaded on demand.<br>MEMORY.md 的前 200 行——或者前 25KB，以先到者为准——会在会话开始时自动加载到上下文中。从 MEMORY.md 中引用的主题文件则按需加载。
- **Review / 复习**：Auto Memory section / 自动记忆部分

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：You want personal project preferences that are NOT committed to git. Which file should you use?<br>你希望保存个人项目偏好，并且不把它们提交到 git。应该使用哪个文件？
- **Options / 选项**：A) `~/.claude/CLAUDE.md` | B) `CLAUDE.local.md` | C) `.claude/rules/personal.md` | D) `.claude/memory/personal.md`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`CLAUDE.local.md` in the project root is for personal project-specific preferences. It should be git-ignored.<br>项目根目录中的 `CLAUDE.local.md` 用于记录个人项目特定的偏好设置。应该将其从 git 中忽略。
- **Review / 复习**：Memory Locations Table / 记忆文件位置一览

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What does the `/init` command do?<br>`/init` 命令有什么作用？
- **Options / 选项**：A) Initializes a new Claude Code project from scratch / 从头开始创建一个新的 Claude Code 项目 | B) Generates a template CLAUDE.md based on your project structure / 根据你的项目结构生成模板 CLAUDE.md | C) Resets all memory to defaults / 将所有记忆重置为默认状态 | D) Creates a new session / 创建新的会话
- **Correct / 正确答案**：B
- **Explanation / 解析**：`/init` analyzes your project and generates a template CLAUDE.md with suggested rules and standards. Re-running it on an existing CLAUDE.md suggests improvements.<br>`/init` 会对你的项目进行分析，并生成包含建议规则和标准的模板 CLAUDE.md。在现有的 CLAUDE.md 上重新运行该模板，就能发现改进之处。
- **Review / 复习**：/init command section / /init 命令部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you disable Auto Memory completely?<br>如何彻底关闭自动记忆？
- **Options / 选项**：A) Delete the ~/.claude/projects directory / 删除 ~/.claude/projects 目录 | B) Set `CLAUDE_CODE_DISABLE_AUTO_MEMORY=1` / 设定 `CLAUDE_CODE_DISABLE_AUTO_MEMORY=1` | C) Add `auto-memory: false` to CLAUDE.md / 将 `auto-memory: false` 加到 CLAUDE.md 上 | D) Use `/memory disable auto` / 使用 `/memory disable auto`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Setting `CLAUDE_CODE_DISABLE_AUTO_MEMORY=1` disables auto memory. Value `0` forces it on. Unset = default on.<br>设置 `CLAUDE_CODE_DISABLE_AUTO_MEMORY=1` 会禁用自动记忆功能。设置 `0` 则强制启用该功能。未设置时则使用默认设置。
- **Review / 复习**：Turning Auto Memory On or Off / 开启或关闭自动记忆功能

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：Can a lower-priority memory tier override rules from a higher-priority tier?<br>低优先级的记忆层能否覆盖高优先级记忆层中的规则？
- **Options / 选项**：A) Yes, the most recent rule always wins / 是的，最新的规则总是占优势 | B) No — CLAUDE.md files are concatenated into context, not overridden; load order sets position, not precedence / 不——CLAUDE.md 文件被合并成整体，而不是被覆盖；加载顺序决定位置，而非优先级 | C) Yes, if the lower tier uses the `!important` flag / 是的，如果下层使用 `!important` 标志 | D) It depends on the rule type / 这取决于规则类型
- **Correct / 正确答案**：B
- **Explanation / 解析**：CLAUDE.md files (user, project, local, rules) are concatenated into context rather than overriding each other — later files appear later in context, not "instead of" earlier ones. Only Managed Policy is special: it loads first and can't be skipped with `claudeMdExcludes`, but a session started with CLAUDE.md loading turned off doesn't load it either — enforce hard rules with managed `permissions.deny`. Auto memory is a separate mechanism, not part of the concatenation order.<br>CLAUDE.md 文件（用户、项目、本地、规则）被合并成整体，而不是相互覆盖——后续文件在整体中出现在更晚的位置，而不是替代之前的文件。只有“管理式策略”具有特殊性：它会优先加载，无法通过 `claudeMdExcludes` 跳过；而使用 CLAUDE.md 开始会话后，如果关闭该会话，它也不会被加载——因此需要通过管理式 `permissions.deny` 来强制执行严格的规则。自动记忆则是一种独立的机制，不属于这种加载顺序的一部分。
- **Review / 复习**：Memory hierarchy section / 记忆层次结构部分

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：You work across two repositories and want Claude to load CLAUDE.md from both. What flag do you use?<br>你在两个仓库中工作，希望 Claude 同时加载两边的 CLAUDE.md。应该使用哪个命令行选项？
- **Options / 选项**：A) `claude --multi-repo /path/to/other` | B) `CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD=1 claude --add-dir /path/to/other` | C) `claude --add-dir /path/to/other` on its own / `claude --add-dir /path/to/other` 本身 | D) `claude --include /path/to/other`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`--add-dir` on its own only grants file access to the extra directory — its CLAUDE.md is not loaded by default. Setting `CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD=1` makes Claude Code also load CLAUDE.md from directories added with `--add-dir`.<br>单独的 `--add-dir` 仅能授予对额外目录的文件访问权限——其 CLAUDE.md 默认不会被加载。设置 `CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD=1` 则使得 Claude Code 还能从通过 `--add-dir` 添加的目录中加载 CLAUDE.md。
- **Review / 复习**：Additional directories section / 额外的目录部分

---

## Lesson 03: Skills · 课程 03：技能

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What are the 3 levels of progressive disclosure in the skill system?<br>技能系统中的渐进式披露分为哪三个层级？
- **Options / 选项**：A) Metadata, instructions, resources / 元数据、说明、资源 | B) Name, body, attachments / 姓名、身份、附件 | C) Header, content, scripts / 标题、内容、脚本 | D) Summary, details, data / 摘要、细节、数据
- **Correct / 正确答案**：A
- **Explanation / 解析**：Level 1: Metadata (~100 tokens, always loaded), Level 2: SKILL.md body (<5k tokens, loaded on trigger), Level 3: Bundled resources (scripts/references/assets, loaded on demand).<br>级别 1：元数据（约 100 个词，始终加载中），第 2 级：SKILL.md 主体（<5 千个词，在触发时加载），第 3 级：捆绑资源（脚本/参考文件/资产，按需加载）。
- **Review / 复习**：How Skills Work: Progressive Disclosure / 技能的工作原理与渐进式披露

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：What is the most important factor for a skill to be auto-invoked by Claude?<br>影响 Claude 是否自动调用某个技能的最重要因素是什么？
- **Options / 选项**：A) The skill's file name / 技能的文件名 | B) The `description` field in frontmatter with when-to-use keywords / 前页中的 `description` 字段，包含使用时机相关的关键词 | C) The skill's directory location / 技能的目录位置 | D) The `auto-invoke: true` frontmatter field / `auto-invoke: true` 前页页脚字段
- **Correct / 正确答案**：B
- **Explanation / 解析**：Claude decides whether to auto-invoke a skill based on its `description` (plus optional `when_to_use`). It must include specific trigger phrases and scenarios.<br>Claude 会根据 `description` 值（以及可选的 `when_to_use` 值）来决定是否自动触发某个技能。该技能必须包含特定的触发语句和场景条件。
- **Review / 复习**：Controlling Skill Invocation section / 控制调用技能部分

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the maximum recommended length for a SKILL.md file?<br>建议将 SKILL.md 文件的长度控制在多少行以内？
- **Options / 选项**：A) 100 lines / 100 行 | B) 250 lines / 250 行 | C) 500 lines / 500 行 | D) 1000 lines / 1000 行
- **Correct / 正确答案**：C
- **Explanation / 解析**：SKILL.md should be kept under 500 lines. Larger reference material belongs in `references/` subdirectory files.<br>SKILL.md 的行数应保持在 500 行以下。较大的参考材料应存放在 `references/` 子目录文件中。
- **Review / 复习**：Keep SKILL.md Under 500 Lines section / 将 SKILL.md 控制在 500 行以下部分

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you make a skill run in an isolated subagent with its own context?<br>如何让技能在拥有独立上下文的子代理中运行？
- **Options / 选项**：A) Set `isolation: true` in frontmatter / 在前置页脚中设置 `isolation: true` | B) Set `context: fork` with an `agent` field in frontmatter / 将 `context: fork` 设置为在文件头有一个 `agent` 字段 | C) Set `subagent: true` in frontmatter / 在前置页脚中设置 `subagent: true` | D) Put the skill in `.claude/agents/` / 将技能放入 `.claude/agents/` 中
- **Correct / 正确答案**：B
- **Explanation / 解析**：`context: fork` runs the skill in a separate context, and the `agent` field specifies which agent type (e.g., `Explore`, `Plan`, custom agent) to use.<br>`context: fork` 在独立上下文中运行该技能，而 `agent` 字段则指定要使用的代理类型（例如 `Explore`、`Plan` 或自定义代理）。
- **Review / 复习**：Running skills in subagents section / 子代理部分中的奔跑技能

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the approximate context budget allocated to skill metadata (Level 1)?<br>系统为技能元数据（第 1 层）预留的上下文额度大约是多少？
- **Options / 选项**：A) 0.5% of context window / 0.5% 的上下文窗口 | B) 1% of context window / 上下文窗口的 1% | C) 5% of context window / 5% 的上下文窗口 | D) 10% of context window / 10% 的上下文窗口
- **Correct / 正确答案**：B
- **Explanation / 解析**：Skill metadata occupies about 1% of the context window (fallback: 8,000 characters). This is configurable with `SLASH_COMMAND_TOOL_CHAR_BUDGET` or the `skillListingBudgetFraction` setting.<br>技能元数据占上下文窗口的约 1%（备用值：8,000 个字符）。这一数值可以通过 `SLASH_COMMAND_TOOL_CHAR_BUDGET` 或 `skillListingBudgetFraction` 设置来调整。
- **Review / 复习**：the "Description budget" paragraph under Automatic Discovery / 自动发现下的“描述预算”段落

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：A skill needs to reference a large API specification. Where should you put it?<br>某个技能需要引用一份很长的 API 规范。应该把它放在哪里？
- **Options / 选项**：A) Inline in SKILL.md / 位于 SKILL.md 内 | B) In a `references/api-spec.md` file inside the skill directory / 在“技能”目录下的 `references/api-spec.md` 文件中 | C) In the project's CLAUDE.md / 在项目的 CLAUDE.md 阶段 | D) In a separate `.claude/rules/` file / 在单独的 `.claude/rules/` 文件中
- **Correct / 正确答案**：B
- **Explanation / 解析**：Large reference material belongs in the `references/` subdirectory. Claude loads Level 3 resources on demand, keeping SKILL.md lean.<br>大型参考材料属于 `references/` 子目录。Claude 会根据需求加载三级资源，从而保持 SKILL.md 的简洁性。
- **Review / 复习**：Supporting Files section / 支持文件部分

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the difference between Reference Content and Task Content in a skill?<br>技能中的参考内容与任务内容有何区别？
- **Options / 选项**：A) Reference is read-only, Task is read-write / 参考内容为只读，任务为读写模式 | B) Reference adds knowledge to context, Task provides step-by-step instructions / 参考内容为上下文补充了知识，任务则提供了逐步的说明 | C) Reference is for documentation, Task is for code / 参考用于文档，任务用于代码 | D) There is no difference / 没有差异
- **Correct / 正确答案**：B
- **Explanation / 解析**：Reference Content adds domain knowledge to Claude's context (e.g., brand guidelines). Task Content provides actionable step-by-step instructions for a workflow.<br>参考内容为 Claude 的上下文添加了领域知识（例如品牌规范）。任务内容则提供了可操作的、分步骤的操作指南。
- **Review / 复习**：Skill content types section / 技能内容类型部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：What characters are allowed in the `name` field of a skill's frontmatter for a skill you plan to share via claude.ai or the Skills API (Agent Skills spec)?<br>如果打算通过 claude.ai 或 Skills API 分享技能，按照 Agent Skills 规范，技能文件头的 `name` 字段允许使用哪些字符？
- **Options / 选项**：A) Any characters / 任何字符 | B) Lowercase letters, numbers, and hyphens only (max 64 chars) / 仅限小写字母、数字和连字符（最多 64 个字符） | C) Letters and underscores / 字母和下划线 | D) Alphanumeric only / 仅包含字母数字
- **Correct / 正确答案**：B
- **Explanation / 解析**：The name must be kebab-case (lowercase, hyphens), max 64 characters. `name` is itself optional — if omitted it defaults to the skill's directory name — but when supplied it must follow these rules. In Claude Code, the `anthropic-skills` name and namespace are reserved for skills synced from claude.ai, so a skill with that name doesn't load (`synced` is reserved too, and so is `computer-use` on Macs with computer use on, since v2.1.332); the broader ban on "anthropic" or "claude" applies to claude.ai skill uploads and the Skills API. Claude Code itself (v2.1.299) refuses only names that contain hidden, direction-changing or blank-like characters, `<` or `>`, or that are over 256 characters.<br>名称必须采用 kebab-case（小写字母和连字符），最长 64 个字符。`name` 本身是可选字段，省略时默认使用技能目录名。若填写，就必须遵循这些规则。在 Claude Code 中，`anthropic-skills` 名称和命名空间被保留下来，用于与 claude.ai 同步的技能；因此，具有该名称的技能无法加载（`synced` 也被保留，在支持计算机使用的 Mac 上，`computer-use` 同样被保留，因为版本为 v2.1.332）；对 claude.ai 技能上传以及技能 API 的“人为设定”限制同样适用。Claude Code 本身（v2.1.299）仅拒绝包含隐藏字符、方向变化字符或空白字符 `<` 或 `>`，以及长度超过 256 个字符的名称。
- **Review / 复习**：SKILL.md format section / SKILL.md 格式部分

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：In what order does Claude search for skills?<br>Claude 按什么顺序查找技能？
- **Options / 选项**：A) User > Project > Enterprise / 用户 > 项目 > 企业 | B) Enterprise > Personal > Project (plugin uses namespace) / 企业 > 个人 > 项目（插件使用命名空间） | C) Project > User > Enterprise / 项目 > 用户 > 企业 | D) Alphabetical order / 按字母顺序
- **Correct / 正确答案**：B
- **Explanation / 解析**：Priority order is: Enterprise > Personal > Project. Plugin skills use a namespace (plugin-name:skill) so they don't conflict.<br>优先级顺序为：企业 > 个人 > 项目。插件与技能使用命名空间（插件名称：技能），以避免冲突。
- **Review / 复习**：Skill Types & Locations / 技能类型与位置

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you prevent Claude from automatically invoking a skill while still allowing users to use it manually?<br>如何禁止 Claude 自动调用某个技能，同时保留用户手动调用的能力？
- **Options / 选项**：A) Set `user-invocable: false` / 设定 `user-invocable: false` | B) Set `disable-model-invocation: true` / 设定 `disable-model-invocation: true` | C) Remove the description field / 删除描述字段 | D) Set `auto-invoke: false` / 设定 `auto-invoke: false`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`disable-model-invocation: true` prevents Claude from auto-invoking but keeps the skill available in the user's `/` menu for manual use.<br>`disable-model-invocation: true` 阻止 Claude 自动触发该技能，但仍让该技能在用户的 `/` 菜单中可供手动使用。
- **Review / 复习**：Controlling Skill Invocation / 控制技能的调用方式

---

## Lesson 04: Subagents · 课程 04：子代理

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the main advantage of subagents over inline conversation?<br>与直接在主对话中执行任务相比，使用子代理的主要优势是什么？
- **Options / 选项**：A) They are faster / 他们更快 | B) They operate in a separate, clean context window preventing context pollution / 它们在独立的、干净的上下文窗口中运行，从而避免上下文污染 | C) They can use more tools / 他们可以使用更多的工具 | D) They have better error handling / 他们的错误处理能力更好
- **Correct / 正确答案**：B
- **Explanation / 解析**：Subagents get a fresh context window, receiving only what the main agent passes. This prevents the main conversation from being polluted with task-specific details.<br>子代理获得一个新的上下文窗口，只接收主代理传递的信息。这样就能避免主对话被任务相关的细节所干扰。
- **Review / 复习**：Overview section / “概述”一节

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：What is the priority order for agent definitions?<br>代理定义的优先级顺序是什么？
- **Options / 选项**：A) Project > User > CLI / 项目 > 用户 > 命令行界面 | B) CLI > Project > User / CLI > 项目 > 用户 | C) User > Project > CLI / 用户 > 项目 > 命令行界面 | D) They all have equal priority / 它们都具有相同的优先级
- **Correct / 正确答案**：B
- **Explanation / 解析**：Full order is managed settings > `--agents` flag > project (`.claude/agents/`) > user (`~/.claude/agents/`) > plugin. Of the options listed, CLI > Project > User is the correct relative ordering.<br>完整的排序为：设置管理 > `--agents` 标志 > 项目 (`.claude/agents/`) > 用户 (`~/.claude/agents/`) > 插件。在所列选项中，CLI > 项目 > 用户才是正确的排序顺序。
- **Review / 复习**：File locations section / 文件位置部分

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：Which built-in subagent is optimized for read-only codebase exploration?<br>哪个内置子代理专门针对只读探索代码库进行了优化？
- **Options / 选项**：A) general-purpose | B) Plan | C) Explore | D) Bash
- **Correct / 正确答案**：C
- **Explanation / 解析**：The Explore subagent is the read-only codebase search agent. Since v2.1.198 it inherits the session model, capped at Opus on the Claude API — `model: haiku` is opt-in, not the default. It supports three thoroughness levels: quick, medium, very thorough.<br>Explore 子代理是一个只读的代码库搜索代理。从 v2.1.198 开始，它继承了会话模型，在 Claude API 上最多支持 Opus 级别的处理能力——`model: haiku` 是可选的，并非默认设置。它支持三种处理深度：快速、中等、非常全面。
- **Review / 复习**：Built-in subagents section / 内置子代理部分

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you restrict which subagents a coordinator agent can spawn?<br>如何限制协调代理可以创建哪些子代理？
- **Options / 选项**：A) Use `allowed-agents:` field / 使用 `allowed-agents:` 字段 | B) Use `Agent(agent_name)` syntax in the `tools` field / 在 `tools` 字段中使用 `Agent(agent_name)` 语法 | C) Set `spawn-limit: 2` / 设定 `spawn-limit: 2` | D) Use `restrict-agents: [name1, name2]` / 使用 `restrict-agents: [name1, name2]`
- **Correct / 正确答案**：B
- **Explanation / 解析**：For an agent running as the main thread with `claude --agent`, `tools: Agent(worker, researcher)` creates an allowlist — it can only spawn subagents named "worker" or "researcher". `Task(...)` still works as an alias (the Task tool was renamed Agent in v2.1.63).<br>当代理作为主线程运行且使用 `claude --agent`、`tools: Agent(worker, researcher)` 时，就会生成允许列表——它只能创建名为“worker”或“researcher”的子代理。`Task(...)` 则仍然作为别名使用（在 v2.1.63 中，Task 工具被重新命名为“代理”）。
- **Review / 复习**：Restrict spawnable subagents section / 限制可生成子代理部分

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What does `isolation: worktree` do for a subagent?<br>`isolation: worktree` 对子代理有什么作用？
- **Options / 选项**：A) Runs the agent in a Docker container / Runs 代理运行在 Docker 容器中 | B) Gives the agent its own git worktree so changes don't affect the main tree / 为代理提供自己的 git 工作树，这样修改就不会影响主树 | C) Prevents the agent from reading any files / 防止代理读取任何文件 | D) Runs the agent in a sandbox / 运行代理在沙箱环境中
- **Correct / 正确答案**：B
- **Explanation / 解析**：Worktree isolation creates a separate git worktree. If the agent makes no changes, it auto-cleans up. If changes are made, the worktree path and branch are returned.<br>工作树隔离会创建一个独立的 Git 工作树。如果代理没有进行任何更改，它就会自动清理。如果进行了更改，那么工作树的路径和分支就会被保留下来。
- **Review / 复习**：Worktree isolation section / 工作树隔离部分

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you force a subagent to always run in the background (never inline)?<br>如何强制子代理始终在后台运行，避免内联执行？
- **Options / 选项**：A) Set `background: true` in the agent config / 在代理配置中设置 `background: true` | B) Use `async: true` in the agent config / 在代理配置中使用 `async: true` | C) Press Ctrl+D after starting it / 启动后按 Ctrl+D | D) Use `--background` CLI flag / 使用 `--background` CLI 标志
- **Correct / 正确答案**：A
- **Explanation / 解析**：`background: true` keeps this subagent in the background even when Claude asks to wait for it. With nothing configured, subagents Claude spawns from the main conversation already start in the background. In `claude -p` and the Agent SDK, Claude can still choose to wait for one. In interactive terminal, VS Code and desktop sessions, Claude can't wait while fork mode is on, which is the default (v2.1.302; v2.1.232 in the terminal); set `CLAUDE_CODE_FORK_SUBAGENT=0` to let it wait. Users can also press Ctrl+B to send a running foreground task to the background.<br>`background: true` 会在后台持续维持这个子代理的存在，即使 Claude 请求等待它。在没有进行任何配置的情况下，子代理 Claude 会在主对话开始之后在后台被创建出来。而在 `claude -p` 和 Agent SDK 中，Claude 仍然可以选择等待。在交互式终端、VS Code 以及桌面会话中，Claude 在“fork 模式”开启时会等待很长时间，而该模式是默认状态（终端中版本为 v2.1.302 或 v2.1.232）；将 `CLAUDE_CODE_FORK_SUBAGENT=0` 设置为该模式即可实现等待功能。用户还可以按 Ctrl+B 键，将正在运行的前台任务转移到后台处理。
- **Review / 复习**：Background subagents section / 后台子代理部分

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What does the `memory` field with scope `project` do for a subagent?<br>将子代理的 `memory` 字段设为 `project` 作用范围有什么效果？
- **Options / 选项**：A) Gives read access to the project CLAUDE.md / 赋予对项目 CLAUDE.md 的读取权限 | B) Creates a persistent memory directory scoped to the current project / 创建一个与当前项目相关的持久性记忆目录 | C) Shares the main agent's conversation history / 分享主要代理的对话历史 | D) Loads the project's git history / 加载项目的 git 历史记录
- **Correct / 正确答案**：B
- **Explanation / 解析**：The `memory` field creates a persistent directory for the subagent. Scope `project` means the memory is tied to the current project. The first 200 lines or 25KB of the agent's MEMORY.md, whichever comes first, auto-load.<br>`memory` 字段为子代理创建一个持久性的目录。如果设置为 `project`，则记忆内容与当前项目相关。子代理的 MEMORY.md 文件中的前 200 行或 25KB 内容，以先出现者为准，会自动加载。
- **Review / 复习**：Persistent memory section / 持久性记忆部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you include a phrase in a subagent's description to encourage Claude to automatically delegate tasks to it?<br>在子代理描述中加入什么措辞，可以鼓励 Claude 主动委派任务给它？
- **Options / 选项**：A) Add "priority: high" / 添加“优先级：高” | B) Include "use PROACTIVELY" or "MUST BE USED" in the description / 在描述中包含“积极使用”或“必须使用”字样 | C) Set `auto-delegate: true` / 设定 `auto-delegate: true` | D) Add "trigger: always" / 添加“触发条件：始终”
- **Correct / 正确答案**：B
- **Explanation / 解析**：Including phrases like "use PROACTIVELY" or "MUST BE USED" in the description strongly encourages Claude to automatically delegate matching tasks.<br>在描述中包含“积极使用”或“必须使用”这样的表述，会强烈促使 Claude 自动分配匹配任务。
- **Review / 复习**：Automatic delegation section / 自动委托部分

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What are the valid `permissionMode` values for a subagent?<br>子代理的 `permissionMode` 有哪些可选值？
- **Options / 选项**：A) read, write, admin / 阅读、写作、管理 | B) manual, acceptEdits, bypassPermissions, plan, dontAsk, auto / 手动，acceptEdits，bypassPermissions，计划，dontAsk，自动 | C) safe, normal, dangerous / 安全、正常、危险 | D) restricted, standard, elevated / 受限、标准、升高
- **Correct / 正确答案**：B
- **Explanation / 解析**：Subagents support six permission modes: manual (runs reads without asking and prompts for everything else — shown as Manual; its config value is `default`, and manual is accepted as an alias since v2.1.200), acceptEdits (auto-accepts file edits), bypassPermissions (skips all), plan (read-only), dontAsk (auto-denies unless pre-approved), auto (background classifier decides).<br>子代理支持六种权限模式：手动模式（无需询问即可运行所有操作，其他情况则显示“Manual”字样；其配置值为 `default`，从 v2.1.200 开始，“Manual”也被作为别名使用）；acceptEdits 模式（自动接受文件修改）；bypassPermissions 模式（跳过所有操作）；规划模式（只读模式）；dontAsk 模式（除非事先获得批准，否则会拒绝操作）；自动模式（由后台分类器决定）。
- **Review / 复习**：Configuration fields section / 配置字段部分

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you resume a subagent that returned an agentId from a previous run?<br>如果子代理上一次运行返回了 agentId，如何让它继续工作？
- **Options / 选项**：A) Use `/resume agent-id` / 使用 `/resume agent-id` | B) Ask Claude to resume it — Claude messages the subagent with the SendMessage tool, using its agent ID or name / 请 Claude 重新开始——Claude 使用 SendMessage 工具向子代理发送消息，使用子代理的 ID 或名称 | C) Use `claude -r agent-id` / 使用 `claude -r agent-id` | D) Subagents cannot be resumed / 子代理无法恢复
- **Correct / 正确答案**：B
- **Explanation / 解析**：Each invocation starts a new instance. To continue earlier work, ask Claude to resume the subagent: Claude uses the SendMessage tool with the agent's ID (or its name, if the session started with agent teams enabled and Claude named it), and the subagent resumes with its full conversation history. The built-in Explore and Plan agents are one-shot and can't be resumed.<br>每次调用都会启动一个新的实例。若想继续之前的工作，可以让 Claude 重新启动子代理：Claude 使用 SendMessage 工具，结合代理的 ID（如果会话开始时启用了代理团队，且 Claude 已为其命名，则使用代理的名称），子代理便可以恢复完整的对话历史。而内置的 Explore 和 Plan 代理则属于一次性使用，无法被重新启动。
- **Review / 复习**：Resumable agents section / 可总结代理部分

---

## Lesson 05: MCP · 课程 05：MCP

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What are the four MCP transport protocols, and which is recommended?<br>MCP 有哪四种传输协议？推荐使用哪一种？
- **Options / 选项**：A) HTTP (recommended), Stdio, SSE (deprecated), WebSocket (`ws`) / HTTP（推荐）、Stdio、SSE（已弃用）、WebSocket（`ws`） | B) REST (recommended), GraphQL, gRPC, Thrift / REST（推荐）、GraphQL、gRPC、Thrift | C) TCP, UDP, HTTP | D) Stdio (recommended), HTTP, SSE / 标准输入（推荐），HTTP，SSE
- **Correct / 正确答案**：A
- **Explanation / 解析**：HTTP is recommended for remote servers. Stdio is for local processes (most common currently). SSE is deprecated but still supported. WebSocket (`type: "ws"`) holds a persistent bidirectional connection for servers that push events unprompted; it is added with `claude mcp add-json` or `.mcp.json`, not with `--transport`, and supports header-only auth.<br>对于远程服务器，建议使用 HTTP 协议。Stdio 则适用于本地进程（目前最常用）。SSE 已不再被支持，但仍被允许使用。WebSocket（`type: "ws"`）能够为那些主动推送事件的服务器建立持久的双向连接；该机制是通过 `claude mcp add-json` 或 `.mcp.json` 来实现的，而不是通过 `--transport`，并且支持仅通过头部信息进行认证的方式。
- **Review / 复习**：MCP Installation Methods section / MCP 安装方法部分

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you add a GitHub MCP server via CLI?<br>如何通过 CLI 添加 GitHub MCP 服务器？
- **Options / 选项**：A) `claude mcp install github` | B) `claude mcp add --transport http github https://api.githubcopilot.com/mcp/` | C) `claude plugin add github-mcp` | D) `claude connect github`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Use `claude mcp add` with the `--transport` flag, a name, and the server URL. GitHub's remote server also needs an auth header: `claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"`.<br>使用带有 `--transport` 标志的 `claude mcp add`，该标志代表一个名称以及服务器 URL。GitHub 的远程服务器还需要一个认证头：`claude mcp add --transport http github https://api.githubcopilot.com/mcp/ --header "Authorization: Bearer YOUR_GITHUB_PAT"`。
- **Review / 复习**：MCP configuration management section / MCP 配置管理部分

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：With `ENABLE_TOOL_SEARCH=auto`, what happens when MCP tool definitions reach 10% of the context window?<br>使用 `ENABLE_TOOL_SEARCH=auto` 时，如果 MCP 工具定义占到上下文窗口的 10%，会发生什么？
- **Options / 选项**：A) They are truncated / 它们被截断了 | B) Tool search kicks in: MCP tools are deferred and discovered on demand / 工具搜索开始：MCP 工具被推迟使用，按需再发现 | C) Claude shows an error / Claude 出现了错误 | D) Extra tools are disabled / 额外的工具被禁用
- **Correct / 正确答案**：B
- **Explanation / 解析**：By default (`ENABLE_TOOL_SEARCH` unset) tool search is already on and all MCP tools are deferred. `auto` is threshold mode: tools load upfront until their definitions reach 10% of the context window, then all are deferred (`auto:N` sets a custom percentage). Tool search needs a model that supports `tool_reference` blocks: Opus 4, Sonnet 4, Haiku 4.5 and later. Tool search is on by default, including behind a custom `ANTHROPIC_BASE_URL` gateway since v2.1.304 (since v2.1.305 a gateway that rejects it with a 400 or 422 is retried without it); set `ENABLE_TOOL_SEARCH=false` to load every tool upfront.<br>默认情况下（`ENABLE_TOOL_SEARCH` 未设置），工具搜索功能已开启，所有 MCP 工具均被延迟使用。`auto` 为阈值模式：工具会提前加载，直到其定义占上下文窗口的 10%，之后所有工具都会被延迟使用（`auto:N` 可设定自定义百分比）。工具搜索需要支持 `tool_reference` 块的模型：Opus 4、Sonnet 4、Haiku 4.5 及更高版本。默认情况下工具搜索功能处于开启状态，包括在 v2.1.304 之后使用的自定义 `ANTHROPIC_BASE_URL` 网关情况下也是如此。从 v2.1.305 开始，如果网关拒绝该请求并返回 400 或 422 错误，则不会再次尝试该请求；将 `ENABLE_TOOL_SEARCH=false` 设置为“加载所有工具”即可。
- **Review / 复习**：MCP Tool Search section / MCP 工具搜索板块

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you use environment variable fallbacks in MCP config?<br>如何在 MCP 配置中为环境变量设置备用值？
- **Options / 选项**：A) `${VAR || "default"}` | B) `${VAR:-default}` | C) `${VAR:default}` | D) `${VAR ? "default"}`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`${VAR:-default}` provides a fallback value if the environment variable is not set. A variable set to an empty string counts as set, so the reference expands to the empty string rather than to `default`; unset the variable to get the default. If `VAR` is unset and has no default, the server still loads with the literal `${VAR}` text, and `claude mcp list` and `/mcp` warn about the missing variable.<br>如果环境变量未设置，`${VAR:-default}` 会提供一个默认值。被设置为空字符串的变量则视为已设置，因此引用值会变为空字符串，而不是 `default`；要获取默认值，则需将变量设置为未设置状态。如果 `VAR` 未设置且没有默认值，服务器仍然会加载文字内容 `${VAR}`；而 `claude mcp list` 和 `/mcp` 则会提示缺少该变量。
- **Review / 复习**：Environment variable expansion section / 环境变量展开部分

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the difference between MCP and Memory for data access?<br>在访问数据方面，MCP 与记忆有什么区别？
- **Options / 选项**：A) MCP is faster, Memory is slower / MCP 更快，记忆更慢 | B) MCP is for live/changing external data, Memory is for persistent/static preferences / MCP 用于动态/可更改的外部数据，记忆则用于持久/静态的偏好设置 | C) MCP is for code, Memory is for text / MCP 用于代码，记忆用于文本 | D) They are interchangeable / 它们是可互换的
- **Correct / 正确答案**：B
- **Explanation / 解析**：MCP connects to live, changing external data sources (APIs, databases). Memory stores persistent, static project context and preferences.<br>MCP 与动态变化的外部数据源（API、数据库）相连。记忆则存储持久不变的项目上下文与偏好设置。
- **Review / 复习**：MCP vs Memory section / MCP 与记忆部分

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：What happens when a team member first encounters a project-scoped `.mcp.json`?<br>团队成员首次遇到项目级 `.mcp.json` 时会发生什么？
- **Options / 选项**：A) It loads automatically / 它会自动加载 | B) They get an approval prompt to trust the project's MCP servers / 他们收到一个确认提示，可以信任该项目的 MCP 服务器 | C) It's ignored unless they opt in via settings / 除非通过设置选择同意，否则会被忽略 | D) Claude asks the admin to approve / Claude 请求管理员批准
- **Correct / 正确答案**：B
- **Explanation / 解析**：Project-scoped `.mcp.json` triggers a security approval prompt on each team member's first use. This is intentional — it prevents untrusted MCP servers.<br>项目范围内的 `.mcp.json` 功能在每位团队成员首次使用时都会触发安全审批提示。这是有意为之的——这样可以防止使用不受信任的 MCP 服务器。
- **Review / 复习**：MCP Scopes section / MCP 范围部分

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What does `claude mcp serve` do?<br>`claude mcp serve` 有什么作用？
- **Options / 选项**：A) Starts an MCP server dashboard / 启动 MCP 服务器仪表板 | B) Makes Claude Code itself act as an MCP server for other applications / 让 Claude Code 本身成为其他应用程序的 MCP 服务器 | C) Serves MCP documentation / Serves MCP 文档说明 | D) Tests MCP server connections / 测试 MCP 服务器连接
- **Correct / 正确答案**：B
- **Explanation / 解析**：`claude mcp serve` turns Claude Code into an MCP server, enabling multi-agent orchestration where one Claude instance can be controlled by another.<br>`claude mcp serve` 将 Claude Code 转化为 MCP 服务器，从而实现多代理编排，其中一个 Claude 实例可以被另一个实例控制。
- **Review / 复习**：Claude as MCP Server section / Claude 作为 MCP 服务器部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：What is the default maximum output size for MCP tools?<br>MCP 工具的默认最大输出量是多少？
- **Options / 选项**：A) 5,000 tokens / 5,000 个标记 | B) 10,000 tokens / 10,000 个标记 | C) 25,000 tokens / 25,000 个标记 | D) 50,000 tokens / 50,000 个标记
- **Correct / 正确答案**：C
- **Explanation / 解析**：Default max is 25,000 tokens (`MAX_MCP_OUTPUT_TOKENS`). A warning appears at 10k tokens. Text results over 50,000 characters are saved to a file.<br>默认最大值为 25,000 个词（`MAX_MCP_OUTPUT_TOKENS`）。当达到 10,000 个词时会出现警告。超过 50,000 个字符的文本结果会被保存为文件。
- **Review / 复习**：MCP Output Limits section / MCP 输出限制部分

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：When both `allowedMcpServers` and `deniedMcpServers` match a server in managed config, which wins?<br>在托管配置中，如果 `allowedMcpServers` 和 `deniedMcpServers` 同时匹配一台服务器，哪个优先？
- **Options / 选项**：A) Allowed wins / 允许的胜利 | B) Denied wins / 被剥夺胜利机会 | C) The last one configured wins / 最后配置的那一个获胜 | D) Both are applied independently / 两者可以独立使用
- **Correct / 正确答案**：B
- **Explanation / 解析**：In managed MCP configuration, deny rules always take precedence over allow rules.<br>在管理型 MCP 配置中，拒绝规则始终优先于允许规则。
- **Review / 复习**：Managed MCP Configuration section / 管理性 MCP 配置部分

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you reference an MCP resource in a conversation?<br>如何在对话中引用 MCP 资源？
- **Options / 选项**：A) Use `/mcp resource-name` / 使用 `/mcp resource-name` | B) Use `@server-name:protocol://resource/path` mention syntax / 使用 `@server-name:protocol://resource/path` 提及语法 | C) Use `mcp.get("resource")` / 使用 `mcp.get("resource")` | D) Resources are auto-loaded / 资源会自动加载
- **Correct / 正确答案**：B
- **Explanation / 解析**：MCP resources are accessed via `@server-name:protocol://resource/path` mention syntax in conversation.<br>MCP 资源通过对话中的 `@server-name:protocol://resource/path` 提及语法来访问。
- **Review / 复习**：MCP Resources section / MCP 资源板块

---

## Lesson 06: Hooks · 课程 06：钩子

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What are the five types of hooks in Claude Code?<br>Claude Code 有哪五种类型的钩子？
- **Options / 选项**：A) Pre, Post, Error, Filter, and Transform hooks / Pre、Post、Error、Filter 和 Transform 钩子 | B) Command, HTTP, MCP Tool, Prompt, and Agent hooks / 命令、HTTP、MCP 工具、提示词以及代理钩子 | C) Before, After, Around, Through, and Beside hooks / 之前、之后、周围、穿过以及旁边钩子 | D) Input, Output, Filter, Transform, and Validate hooks / 输入、输出、过滤、转换和验证钩子
- **Correct / 正确答案**：B
- **Explanation / 解析**：Command hooks run shell scripts, HTTP hooks call webhook endpoints, MCP Tool hooks invoke an MCP tool, Prompt hooks use single-turn LLM evaluation, and Agent hooks use subagent-based verification. Agent hooks are experimental and may change.<br>命令钩子用于运行 shell 脚本，HTTP 钩子用于调用 webhook 端点，MCP 工具钩子用于调用 MCP 工具，提示词钩子用于进行单次调用的 LLM 评估，代理钩子则用于基于子代理的验证。代理钩子目前处于实验阶段，可能会发生变化。
- **Review / 复习**：Hook types section / 钩子类型部分

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：A hook script exits with code 2. What happens?<br>如果钩子脚本以退出码 2 结束，会发生什么？
- **Options / 选项**：A) Non-blocking warning shown / 非阻塞式警告已显示 | B) Blocking error — stderr is shown as an error to Claude, tool use is prevented / 阻塞错误——stderr 被当作错误呈现给 Claude，因此无法使用该工具 | C) Hook is retried / 钩子被重新尝试 | D) Session ends / 会话结束
- **Correct / 正确答案**：B
- **Explanation / 解析**：Exit code 0 = success/continue, exit code 2 = blocking error (stderr shown as error), any other non-zero = non-blocking error (a `<hook name> hook error` notice with the first line of stderr appears in the transcript, and the action goes ahead). Since v2.1.295, setting `"onFailure": "block"` on a command or HTTP hook (and, since v2.1.328, on an `mcp_tool` hook) makes such failures block like exit 2.<br>退出码 0 表示成功并继续执行，退出码 2 表示阻止执行的错误（标准错误输出会显示为错误）。其他非零退出码表示非阻塞错误（对话记录中会显示一条 `<hook name> hook error` 通知，包含标准错误输出的第一行，操作继续执行）。从 v2.1.295 起，在命令钩子或 HTTP 钩子上设置 `"onFailure": "block"` 后，此类错误也会像退出码 2 一样阻止执行。自 v2.1.328 起，`mcp_tool` 钩子也支持此设置。
- **Review / 复习**：Exit codes section / 退出码部分

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What JSON fields does a PreToolUse hook receive on stdin?<br>PreToolUse 钩子会从标准输入接收哪些 JSON 字段？
- **Options / 选项**：A) `tool_name` and `tool_output` / `tool_name` 和 `tool_output` | B) `session_id`, `tool_name`, `tool_input`, `hook_event_name`, `cwd`, and more / `session_id`、`tool_name`、`tool_input`、`hook_event_name`、`cwd` 等等 | C) Only `tool_name` / 只有 `tool_name` | D) The full conversation history / 完整的对话历史
- **Correct / 正确答案**：B
- **Explanation / 解析**：Hooks receive a JSON object on stdin with: session_id, transcript_path, hook_event_name, tool_name, tool_input, tool_use_id, cwd, and permission_mode.<br>钩子在标准输入中接收一个 JSON 对象，包含：session_id、transcript_path、hook_event_name、tool_name、tool_input、tool_use_id、cwd 和 permission_mode。
- **Review / 复习**：JSON Input (via stdin) / JSON 输入（通过标准输入）

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How can a PreToolUse hook modify the tool's input parameters before execution?<br>PreToolUse 钩子如何在工具执行前修改其输入参数？
- **Options / 选项**：A) Return modified JSON on stderr / 将修改后的 JSON 通过错误输出返回 | B) Return JSON with `updatedInput` field on stdout (exit code 0) / 在标准输出中返回包含 `updatedInput` 字段的 JSON（退出码为 0） | C) Write to a temp file / 写入临时文件 | D) Hooks cannot modify inputs / 钩子无法修改输入内容
- **Correct / 正确答案**：B
- **Explanation / 解析**：A PreToolUse hook can output JSON with `"updatedInput": {...}` on stdout (with exit 0) to modify the tool's parameters before Claude uses them. `updatedInput` goes under `hookSpecificOutput` and replaces the whole input object; since v2.1.300 it is validated like Claude's own input, so unknown keys are dropped and input the tool rejects denies the call.<br>PreToolUse 钩子可以在标准输出中输出 JSON 数据，其中 `"updatedInput": {...}` 表示工具参数已修改（且退出码为 0），这样 Claude 就可以使用这些修改后的参数了。`updatedInput` 则被纳入 `hookSpecificOutput` 中，从而替换整个输入对象；从 v2.1.300 开始，这种输入方式也像 Claude 的输入一样受到验证，因此未知的键会被忽略，如果工具拒绝这种输入方式，则调用会失败。
- **Review / 复习**：PreToolUse section / PreToolUse 段

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：Which hook event supports `CLAUDE_ENV_FILE` for persisting environment variables into the session?<br>哪个钩子事件支持通过 `CLAUDE_ENV_FILE` 将环境变量持久化到会话中？
- **Options / 选项**：A) PreToolUse | B) UserPromptSubmit | C) SessionStart | D) All events / 所有事件
- **Correct / 正确答案**：C
- **Explanation / 解析**：`CLAUDE_ENV_FILE` is available to SessionStart, Setup, CwdChanged, and FileChanged hooks, which use it to persist environment variables into the session. Of the options listed, SessionStart is the one that supports it — PreToolUse and UserPromptSubmit do not, and it is not available to all events.<br>SessionStart、Setup、CwdChanged 和 FileChanged 钩子可以使用 `CLAUDE_ENV_FILE` 将环境变量持久化到会话中。在所列选项中，只有 SessionStart 支持这一功能，PreToolUse 和 UserPromptSubmit 均不支持。并非所有事件都能使用它。
- **Review / 复习**：SessionStart section / SessionStart 段

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：You want a hook that only runs once when a skill is first loaded, not on every tool call. What field do you add?<br>你希望钩子只在首次加载技能时运行一次，后续调用工具时不再触发。应添加哪个字段？
- **Options / 选项**：A) `run-once: true` | B) `once: true` on a hook in the skill's frontmatter / `once: true` 位于技能前序中的钩子上 | C) `single: true` | D) `max-runs: 1`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Hooks declared in a skill's frontmatter support `once: true` — Claude Code removes the hook after its first successful run (a run that fails, blocks, or times out leaves it in place). `once` is honored only in skill frontmatter.<br>在技能的文件头元数据中声明“钩子”时，`once: true`——Claude Code 会在第一次成功运行后移除该“钩子”（如果运行失败、被阻塞或超时，则“钩子”会保持原状）。`once` 则仅在技能的文件头元数据中生效。
- **Review / 复习**：Component-scoped hooks section / 组件级钩子部分

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：A Stop hook is defined in a subagent's frontmatter. What does it automatically convert to?<br>在子代理文件头中定义的 Stop 钩子会自动转换成什么？
- **Options / 选项**：A) A PostToolUse hook / A PostToolUse 钩子 | B) A SubagentStop hook / A SubagentStop 钩子 | C) A SessionEnd hook / A SessionEnd 钩子 | D) It stays as a Stop hook / 它保持为停止钩子
- **Correct / 正确答案**：B
- **Explanation / 解析**：When a Stop hook is placed in a subagent's frontmatter, it auto-converts to SubagentStop so it runs when that specific subagent finishes.<br>当停止钩子被放置在子代理的前文部分时，它会自动转换为 SubagentStop 格式，从而在该特定子代理完成工作后运行。
- **Review / 复习**：Component-scoped hooks section / 组件级钩子部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you match a hook to all MCP tools from a specific server?<br>如何让一个钩子匹配特定服务器上的所有 MCP 工具？
- **Options / 选项**：A) `matcher: "mcp_github"` | B) `matcher: "mcp__github__.*"` (regex pattern) / `matcher: "mcp__github__.*"` （正则表达式模式） | C) `matcher: "mcp:github:*"` | D) `matcher: "github-mcp"`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Use regex patterns for matchers. MCP tools follow the `mcp__server__tool` naming convention, so `mcp__github__.*` matches all GitHub MCP tools.<br>使用正则表达式模式作为匹配器。MCP 工具遵循 `mcp__server__tool` 命名规范，因此 `mcp__github__.*` 可以匹配所有 GitHub MCP 工具。
- **Review / 复习**：Matcher patterns section / 匹配模式部分

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：How many hook events does Claude Code support in total?<br>Claude Code 总共支持多少个钩子事件？
- **Options / 选项**：A) 16 | B) 25 | C) 35 | D) 40
- **Correct / 正确答案**：C
- **Explanation / 解析**：Claude Code supports 35 hook events. They fall into four groups: session lifecycle (`SessionStart`, `Setup`, `SessionEnd`), prompt and message handling (`UserPromptSubmit`, `UserPromptExpansion`, `MessageDisplay`, `Interrupt`), tool use and permissions (`PreToolUse`, `PreSkillShellCommand`, `PostToolUse`, `PermissionRequest`, …), and agent, task, and environment coordination (`SubagentStart`, `TaskCreated`, `CwdChanged`, `WorktreeCreate`, `PreModelSwitch`, `PostModelSwitch`, …).<br>Claude Code 支持 35 个钩子事件。它们可以分为四类：会话生命周期（`SessionStart`、`Setup`、`SessionEnd`），提示词与消息处理（`UserPromptSubmit`、`UserPromptExpansion`、`MessageDisplay`、`Interrupt`），工具使用与权限（`PreToolUse`、`PreSkillShellCommand`、`PostToolUse`、`PermissionRequest`、…），以及代理、任务与环境协调（`SubagentStart`、`TaskCreated`、`CwdChanged`、`WorktreeCreate`、`PreModelSwitch`、`PostModelSwitch`、…）。
- **Review / 复习**：Hook events table / 钩子事件表

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：You want to debug why a hook isn't firing. What's the best approach?<br>要排查某个钩子没有触发的原因，最好从哪里入手？
- **Options / 选项**：A) Add print statements to the hook script / 在钩子脚本中添加打印语句 | B) Use the `--debug` flag and `Ctrl+O` to open the transcript viewer / 使用 `--debug` 标志和 `Ctrl+O` 来打开转录查看器 | C) Check the system log / 检查系统日志 | D) Hooks don't have debugging tools / 钩子没有调试工具
- **Correct / 正确答案**：B
- **Explanation / 解析**：`claude --debug` (or `--debug-file <path>`, or `/debug` mid-session) logs hook runs to the debug log, including which hooks fire, their inputs, and outputs; `Ctrl+O` opens the transcript view to see hook outcomes.<br>`claude --debug`（或 `--debug-file <path>`、`/debug` 在会话中）将钩子的运行记录到调试日志中，包括哪些钩子被触发、它们的输入和输出情况；`Ctrl+O` 则打开记录视图以查看钩子的结果。
- **Review / 复习**：Debugging section / 调试部分

---

## Lesson 07: Plugins · 课程 07：插件

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the core manifest file for a plugin and where does it live?<br>插件的核心清单文件叫什么？它位于哪里？
- **Options / 选项**：A) `plugin.yaml` in the root directory / 根目录中的 `plugin.yaml` | B) `.claude-plugin/plugin.json` | C) `package.json` with a "claude" key / 带有“claude”键的 `package.json` | D) `.claude/plugin.md`
- **Correct / 正确答案**：B
- **Explanation / 解析**：The plugin manifest lives at `.claude-plugin/plugin.json`. The manifest is optional; when present, `name` (kebab-case identifier) is its only required key; `description`, `version`, `author`, `homepage`, `repository` and `license` are optional metadata.<br>插件清单位于 `.claude-plugin/plugin.json` 处。该清单是可选的；当存在时，`name`（kebab-case 格式标识符）是唯一的必填键；`description`、`version`、`author`、`homepage`、`repository` 和 `license` 则是可选的元数据。
- **Review / 复习**：Plugin definition structure section / 插件定义结构部分

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you load a plugin from a local directory so you can try it in a session before publishing?<br>发布前，如何从本地目录加载插件，在会话中试用？
- **Options / 选项**：A) Use `/plugin test ./my-plugin` / 使用 `/plugin test ./my-plugin` | B) Use `claude --plugin-dir ./my-plugin` / 使用 `claude --plugin-dir ./my-plugin` | C) Use `claude plugin validate ./my-plugin` / 使用 `claude plugin validate ./my-plugin` | D) Copy it to ~/.claude/plugins/ / 把它复制到 ~/.claude/plugins/
- **Correct / 正确答案**：B
- **Explanation / 解析**：The `--plugin-dir` flag loads a plugin from a local directory for testing. It's repeatable for loading multiple plugins. `claude plugin validate ./my-plugin` checks the manifest and components but doesn't load the plugin into a session.<br>`--plugin-dir` 标志会从本地目录中加载插件以进行测试。该操作可以重复执行，以便加载多个插件。`claude plugin validate ./my-plugin` 则仅检查清单和组件信息，但不会将插件加载到会话中。
- **Review / 复习**：Testing section / 测试部门

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What environment variable is available inside plugin hooks and MCP configs to reference the plugin's installation directory?<br>在插件钩子和 MCP 配置中，可以用哪个环境变量引用插件安装目录？
- **Options / 选项**：A) `$PLUGIN_HOME` | B) `${CLAUDE_PLUGIN_ROOT}` | C) `$PLUGIN_DIR` | D) `${CLAUDE_PLUGIN_PATH}`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`${CLAUDE_PLUGIN_ROOT}` resolves to the plugin's installed directory, enabling portable path references in hooks and MCP configs.<br>`${CLAUDE_PLUGIN_ROOT}` 指向插件的安装目录，使得在钩子和 MCP 配置中能够使用可移植的路径引用。
- **Review / 复习**：Plugin-Provided MCP Servers section in Lesson 05 (MCP) / 第 05 课（MCP）中关于插件提供的 MCP 服务器的小节

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：A plugin has a command called "check-security" in the "pr-review" plugin. How does a user invoke it?<br>“pr-review”插件提供一条名为“check-security”的命令。用户应如何调用它？
- **Options / 选项**：A) `/check-security` | B) `/pr-review:check-security` | C) `/plugin pr-review check-security` | D) `/pr-review/check-security`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Plugin commands use a `plugin-name:command-name` namespace to avoid conflicts with user commands and other plugins.<br>插件命令使用 `plugin-name:command-name` 命名空间，以避免与用户命令和其他插件产生冲突。
- **Review / 复习**：Plugin Commands section in Lesson 01 (Slash Commands) / 第 01 课中的插件命令部分（斜杠命令）

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：Which components can a plugin bundle?<br>插件可以打包哪些组件？
- **Options / 选项**：A) Only commands and settings / 只有命令和设置 | B) Skills, agents, commands, hooks, MCP servers, LSP config, settings, templates, scripts / 技能，代理，命令，钩子，MCP 服务器，LSP 配置，设置，模板，脚本 | C) Only commands, hooks, and MCP servers / 只有命令、钩子以及 MCP 服务器 | D) Only skills and agents / 只有技能和代理
- **Correct / 正确答案**：B
- **Explanation / 解析**：Plugins can bundle: skills/, agents/, commands/, hooks/hooks.json, .mcp.json, .lsp.json, settings.json, templates/, scripts/, docs/, tests/. Note that `commands/` is legacy — official guidance is to use `skills/` for new plugins, though existing `commands/` directories keep working.<br>插件可以包含以下内容：技能文件、代理文件、命令文件、hooks/hooks.json、.mcp.json、.lsp.json、settings.json、模板文件、脚本文件、文档文件、测试文件。需要注意的是，`commands/` 属于旧版本；官方建议新插件使用 `skills/`，不过现有的 `commands/` 目录仍然可以继续使用。
- **Review / 复习**：Plugin Structure Example section / 插件结构示例部分

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you install a plugin from GitHub?<br>如何从 GitHub 安装插件？
- **Options / 选项**：A) `claude plugin add github:username/repo` | B) `/plugin marketplace add username/repo`, then `/plugin install plugin-name@marketplace-name` / `/plugin marketplace add username/repo`，那么 `/plugin install plugin-name@marketplace-name` | C) `npm install @claude/username-repo` | D) `git clone` then `claude plugin register` / `git clone` 然后 `claude plugin register`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Add the GitHub repo as a marketplace with `/plugin marketplace add username/repo`, then install with `/plugin install plugin-name@marketplace-name`. You can also do both in one step: `/plugin install plugin-name --marketplace username/repo` inside a session (v2.1.275+), or `claude plugin install plugin-name --marketplace username/repo` from your shell (v2.1.292+). Since v2.1.337, `/plugin install username/repo` in a terminal session also installs straight from the repository, without a confirmation step; when the repository holds several plugins, you pick one with `/plugin install plugin-name@marketplace-name`. There is no `github:` install form.<br>将 GitHub 仓库作为市场与 `/plugin marketplace add username/repo` 结合，然后使用 `/plugin install plugin-name@marketplace-name` 进行安装。你也可以一步完成：在会话中使用 `/plugin install plugin-name --marketplace username/repo`（版本 v2.1.275+），或者从 shell 中直接使用 `claude plugin install plugin-name --marketplace username/repo`（版本 v2.1.292+）。从 v2.1.337 开始，在终端会话中安装 `/plugin install username/repo` 时，可以直接从仓库进行安装，无需任何确认步骤；当仓库中包含多个插件时，使用 `/plugin install plugin-name@marketplace-name` 来选择其中一个插件进行安装即可。没有 `github:` 的安装方式。
- **Review / 复习**：Installation methods section / 安装方法部分

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What does the `settings.json` `agent` key do in a plugin?<br>插件中的 `settings.json` `agent` 键有什么作用？
- **Options / 选项**：A) Specifies authentication credentials / 指定认证凭据 | B) Sets the main thread agent for the plugin / 设置插件的主线程代理 | C) Lists available subagents / 可用的列表 子代理 | D) Configures agent permissions / 配置代理权限
- **Correct / 正确答案**：B
- **Explanation / 解析**：The `agent` key in a plugin's settings.json specifies which agent definition to use as the main thread agent when the plugin is active. Since v2.1.323 the key is deprecated: it still applies, but Claude Code warns about it at startup, in `claude plugin list` and in `claude plugin validate`.<br>在插件中，settings.json 键下的 `agent` 键用于指定当该插件处于活动状态时，应使用哪个代理定义作为主线程代理。自 v2.1.323 起，该键已被弃用：它仍然有效，但 Claude Code 在启动时会发出警告，在 `claude plugin list` 和 `claude plugin validate` 中也会显示此警告。
- **Review / 复习**：Plugin Settings section / 插件设置部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you manage plugin lifecycle (enable/disable/update)?<br>如何管理插件的生命周期（启用、禁用、更新）？
- **Options / 选项**：A) Edit a config file manually / 手动编辑配置文件 | B) Use `/plugin enable`, `/plugin disable`, `claude plugin update <name>` / 使用 `/plugin enable`、`/plugin disable`、`claude plugin update <name>` | C) Use `claude plugin-manager` / 使用 `claude plugin-manager` | D) Reinstall the plugin / 重新安装插件
- **Correct / 正确答案**：B
- **Explanation / 解析**：`/plugin enable` and `/plugin disable` are real slash commands. For updating an installed plugin, `claude plugin update <name>` is the form documented in the plugins reference, and the one Claude Code points you to when an update is available.<br>`/plugin enable` 和 `/plugin disable` 是真正的斜杠命令。为了更新已安装的插件，`claude plugin update <name>` 则是插件参考文档中规定的格式，而 Claude Code 则用于指示何时可以进行更新。
- **Review / 复习**：Plugin CLI Commands section / 插件 CLI 命令部分

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the main advantage of a plugin over standalone skills/hooks/MCP?<br>与单独使用技能、钩子和 MCP 相比，插件的主要优势是什么？
- **Options / 选项**：A) Plugins are faster / 插件运行更快 | B) Single-command install, versioned, marketplace distribution, bundles everything together / 单命令安装，有版本管理，通过市场分发，将所有内容整合在一起 | C) Plugins have more permissions / 插件拥有更多的权限 | D) Plugins work offline / 插件可以在离线状态下使用
- **Correct / 正确答案**：B
- **Explanation / 解析**：Plugins package multiple components into one installable unit with versioning, marketplace distribution, and automatic updates — vs. manual setup of standalone components.<br>插件将多个组件整合为一个可安装单元，具备版本管理、市场分发和自动更新功能——与手动设置独立组件相比，更加便捷。
- **Review / 复习**：Standalone vs Plugin Approach / 独立配置与插件方式对比

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：Where do plugin hooks configuration live within the plugin directory?<br>钩子配置位于插件目录的什么位置？
- **Options / 选项**：A) `.claude-plugin/hooks.json` | B) `hooks/hooks.json` | C) `plugin.json` hooks section / `plugin.json` 钩子部分 | D) `.claude/settings.json`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Plugin hooks are configured in `hooks/hooks.json` within the plugin directory structure.<br>插件与钩子在插件目录结构中的 `hooks/hooks.json` 位置进行配置。
- **Review / 复习**：Plugin Structure Example / 插件结构示例

---

## Lesson 08: Checkpoints · 课程 08：检查点

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What four things do checkpoints capture?<br>检查点会记录哪四类信息？
- **Options / 选项**：A) Git commits, branches, tags, stashes / Git 提交、分支、标签、暂存 | B) Messages, file modifications, tool usage history, session context / 消息、文件修改、工具使用历史、会话上下文 | C) Code, tests, logs, configs / 代码、测试、日志、配置 | D) Inputs, outputs, errors, timing / 输入、输出、误差、时序
- **Correct / 正确答案**：B
- **Explanation / 解析**：Checkpoints capture conversation messages, file modifications made by Claude's tools, tool usage history, and session context.<br>检查点包含对话消息、Claude 工具所做的文件修改、工具使用历史以及会话上下文。
- **Review / 复习**：Overview section / “概述”一节

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you access the checkpoint browser?<br>如何打开检查点浏览器？
- **Options / 选项**：A) Use `/restore` command / 使用 `/restore` 命令 | B) Press `Esc + Esc` (double-escape) or use `/rewind` / 按 `Esc + Esc`（双退格键）或使用 `/rewind` | C) Use `/history` command / 使用 `/history` 命令 | D) Press `Ctrl+Z` / 按 `Ctrl+Z`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Double-escape (Esc+Esc) or the `/rewind` command opens the checkpoint browser to select a restore point.<br>双退出（Esc+Esc）或 `/rewind` 命令会打开检查点浏览器，以便选择恢复点。
- **Review / 复习**：Accessing checkpoints section / 访问检查点部分

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：How many rewind options are available, and what are they?<br>回退时有几种选项？分别是什么？
- **Options / 选项**：A) 3: Undo, Redo, Reset / 3：撤销、重做、重置 | B) 6: Restore code+conversation, Restore conversation, Restore code, Summarize from here, Summarize up to here, Never mind / 6：恢复代码+ 对话，恢复对话，恢复代码，从这里总结，到此为止总结，没关系 | C) 2: Full restore, Partial restore / 2：完全恢复，部分恢复 | D) 4: Code, Messages, Both, Cancel / 4：代码、消息，两者都，取消
- **Correct / 正确答案**：B
- **Explanation / 解析**：The 6 options are: Restore code and conversation (full rollback), Restore conversation only, Restore code only, Summarize from here (compress forward), Summarize up to here (compress backward), Never mind (cancel). The two summary options give bidirectional context compaction. The menu can show fewer: the two code-restore options appear only when the selected checkpoint has tracked file changes to revert, and both Summarize options are hidden when `DISABLE_COMPACT` is set (v2.1.311).<br>这 6 种选项分别是：恢复代码和对话（完全回退），仅恢复对话，仅恢复代码，从这里总结（向前压缩），到此为止总结（向后压缩），无需理会（取消）。这两种总结选项能够实现双向上下文压缩。菜单中的选项数量可以减少：两种代码恢复选项仅在所选检查点存在需要恢复的文件更改时才会显示；当设置 `DISABLE_COMPACT` 时，这两种总结选项则会被隐藏（v2.1.311）。
- **Review / 复习**：Rewind options section / 回放选项部分

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：Claude created `temp/` with Bash commands only (it never edited those files with its Write or Edit tools), then ran `rm -rf temp/`. Will `/rewind` restore them?<br>Claude 只用 Bash 命令创建了 `temp/`（从未用 Write 或 Edit 工具编辑这些文件），随后运行了 `rm -rf temp/`。`/rewind` 能恢复这些文件吗？
- **Options / 选项**：A) Yes, checkpoints capture everything / 是的，检查点会捕获所有内容 | B) No — a file that only Bash commands changed isn't tracked, so rewind leaves it as it is / 不——只由 Bash 命令修改的文件不会被跟踪，所以回退操作也不会改变它 | C) Only if you rewind within 5 minutes / 只有你在 5 分钟内回退才行 | D) Only if autoCheckpoint was enabled / 只有当 autoCheckpoint 被启用时
- **Correct / 正确答案**：B
- **Explanation / 解析**：Checkpoints track edits made by Claude's file editing tools. Once Claude has edited a file with its file editing tools, `/rewind` also undoes changes that Bash commands make to that file afterward. A file that only Bash commands changed, like `temp/` here, isn't tracked and stays as it is, so use Git to recover it. Since v2.1.309, `sed -i` is treated like any other Bash edit. Edits by a subagent (other than a foreground `context: fork` skill) are restored only for files Claude had already edited in the conversation. Symlinked and hard-linked paths are skipped on restore.<br>这些是由 Claude 的文件编辑工具所进行的修改记录。当 Claude 使用其编辑工具对文件进行修改后，`/rewind` 也会撤销那些由 Bash 命令对文件所做的修改。而像 `temp/` 这样仅通过 Bash 命令进行修改的文件则不会被记录，因此需要使用 Git 来恢复这些文件。从 v2.1.309 起，系统对 `sed -i` 的处理方式与其他 Bash 编辑相同。对子代理所做的修改（前台 `context: fork` 技能除外），仅当 Claude 已在本次对话中编辑过相应文件时才会还原。恢复时会跳过符号链接和硬链接路径。
- **Review / 复习**：Limitations section / 限制条款部分

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：How long are checkpoints retained?<br>检查点会保留多久？
- **Options / 选项**：A) Until session ends / 直到会话结束 | B) 7 days / 7 天 | C) 30 days / 30 天 | D) Indefinitely / 不确定地
- **Correct / 正确答案**：C
- **Explanation / 解析**：Checkpoints are saved with the session, so `/rewind` works after you resume it; snapshots are deleted about 30 days after the session last saved one (`cleanupPeriodDays`); only the 100 most recent checkpoints keep file snapshots. The window is governed by `cleanupPeriodDays`.<br>检查点会与会话一起保存，因此当你重新启动后，`/rewind` 仍然可以正常使用；快照在会话最后一次保存后约 30 天被删除（`cleanupPeriodDays`）；只有最近的 100 个检查点会保留文件快照。这个机制由 `cleanupPeriodDays` 来掌控。
- **Review / 复习**：Checkpoint Retention section / 检查点 保留部分

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：What does "Summarize from here" do when rewinding?<br>回退时选择“Summarize from here”有什么作用？
- **Options / 选项**：A) Deletes the conversation from that point / 从那个点开始删除对话 | B) Compresses the conversation into an AI-generated summary while preserving the original in the transcript / 将对话压缩成由 AI 生成的摘要，同时保留原始记录中的内容 | C) Creates a bullet-point list of changes / 生成更改的列表项 | D) Exports the conversation to a file / 将对话导出到文件中
- **Correct / 正确答案**：B
- **Explanation / 解析**：Summarize compresses the conversation into a shorter AI-generated summary. The original full text is preserved in the transcript file.<br>摘要功能会将对话内容压缩成更短的由人工智能生成的摘要。原始完整文本则保留在记录文件中。
- **Review / 复习**：Rewind Options section / 回放选项部分

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：When are checkpoints created automatically?<br>系统何时会自动创建检查点？
- **Options / 选项**：A) Every 5 minutes / 每 5 分钟 | B) On every user prompt / 在每一个用户提示下 | C) Only when you manually save / 只有你手动保存时 | D) After every tool use / 每次使用工具之后
- **Correct / 正确答案**：B
- **Explanation / 解析**：Automatic checkpoints are created with every user prompt, capturing the state before Claude processes the request.<br>每个用户提示词都会创建自动检查点，记录下 Claude 处理请求之前的状态。
- **Review / 复习**：Automatic checkpoints section / 自动检查点部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you disable automatic checkpoint creation?<br>如何关闭检查点自动创建功能？
- **Options / 选项**：A) Use `--no-checkpoints` flag / 使用 `--no-checkpoints` 标志 | B) Set `fileCheckpointingEnabled: false` in settings / 在设置中设置 `fileCheckpointingEnabled: false` | C) Delete the checkpoints directory / 删除检查点目录 | D) Checkpoints cannot be disabled / 检查点无法被禁用
- **Correct / 正确答案**：B
- **Explanation / 解析**：Set `fileCheckpointingEnabled: false` in your configuration to disable automatic checkpoint creation (default is true; requires v2.1.119+). Env equivalent: `CLAUDE_CODE_DISABLE_FILE_CHECKPOINTING`.<br>在配置中将 `fileCheckpointingEnabled: false` 设置为禁用自动检查点创建功能（默认值为开启；需要版本为 v2.1.119+）。对应的环境变量为 `CLAUDE_CODE_DISABLE_FILE_CHECKPOINTING`。
- **Review / 复习**：Configuration section / 配置部分

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：Are checkpoints a replacement for git commits?<br>检查点可以替代 git 提交吗？
- **Options / 选项**：A) Yes, they're more powerful / 是的，它们更强大 | B) No, they are complementary — checkpoints are session-scoped and expire, git is permanent and shareable / 不，它们是互补的——检查点是以会话为范围的且会过期，而 git 则是永久的且可以共享的 | C) Yes, for small projects / 是的，对于小型项目 | D) Only in solo development / 仅由独立开发
- **Correct / 正确答案**：B
- **Explanation / 解析**：Checkpoints are temporary (30-day retention), session-scoped, and cannot be shared. Git commits are permanent, auditable, and shareable. Use both together.<br>检查点是临时的（保存时间为 30 天），以会话为范围，无法被共享。Git 提交则是永久的、可审计且可以被共享的。建议将两者结合使用。
- **Review / 复习**：Integration with git section / 与 git 的集成部分

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：You want to compare two different approaches. What's the recommended checkpoint workflow?<br>你想比较两种不同的方案。建议如何利用检查点完成对比？
- **Options / 选项**：A) Create two separate sessions / 创建两个独立的会话 | B) Checkpoint before approach A, try it, rewind to checkpoint, try approach B, compare results / 在接近 A 点之前的检查点，尝试一下，回到该检查点，再尝试接近 B 点，比较结果 | C) Use git branches instead / 使用 git 分支 instead | D) There's no good way to compare approaches / 没有好的方法来比较这些方法
- **Correct / 正确答案**：B
- **Explanation / 解析**：The branching strategy: checkpoint at clean state, try approach A, note results, rewind to the same checkpoint, try approach B. Compare both outcomes.<br>分支策略：以干净状态下的检查点为起点，尝试方法 A，记录结果，再回到同一检查点，然后尝试方法 B。对比两种结果。
- **Review / 复习**：Workflow patterns section / 工作流程模式部分

---

## Lesson 09: Advanced Features · 课程 09：高级功能

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What are the six permission modes in Claude Code?<br>Claude Code 提供哪六种权限模式？
- **Options / 选项**：A) read, write, execute, admin, root, sudo / 读取、写入、执行、管理、root、sudo | B) manual, acceptEdits, plan, auto, dontAsk, bypassPermissions / 手动，acceptEdits，计划，自动，dontAsk，bypassPermissions | C) safe, normal, elevated, admin, unrestricted, god / 安全、正常、升高、管理、无限制、上帝 | D) view, edit, run, deploy, full, bypass / 查看、编辑、运行、部署、完整版、绕过
- **Correct / 正确答案**：B
- **Explanation / 解析**：The six modes are: manual (runs reads without asking and prompts for everything else — shown as Manual; its config value is `default`, and manual is accepted as an alias since v2.1.200), acceptEdits (auto-accepts file edits), plan (read-only analysis), auto (background classifier decides), dontAsk (auto-denies unless pre-approved), bypassPermissions (skips all checks).<br>这六种模式分别是：手动模式（无需询问，所有操作都通过提示完成——以“Manual”表示；其配置值为 `default`，从 v2.1.200 开始，“Manual”被作为别名使用）；acceptEdits 模式（自动接受文件修改）；规划模式（只读分析模式）；自动模式（由后台分类器决定）；dontAsk 模式（除非事先批准，否则会拒绝修改）；bypassPermissions 模式（跳过所有检查步骤）。
- **Review / 复习**：Permission Modes section / 权限模式部分

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you activate planning mode?<br>如何进入规划模式？
- **Options / 选项**：A) Only via `/plan` command / 仅通过 `/plan` 命令 | B) Via `/plan`, `Shift+Tab`/`Alt+M`, `--permission-mode plan` flag, or default config / 通过 `/plan`、`Shift+Tab`/`Alt+M`、`--permission-mode plan` 标志或默认配置 | C) Via `--planning` flag only / 仅通过 `--planning` 标志 | D) Planning is always on / 规划始终在进行中
- **Correct / 正确答案**：B
- **Explanation / 解析**：Planning mode can be activated multiple ways: /plan command, Shift+Tab/Alt+M keyboard shortcut, --permission-mode plan CLI flag, or as a default in config.<br>规划模式可以通过多种方式激活：/plan 命令、Shift+Tab/Alt+M 键盘快捷键、--permission-mode plan CLI 标志，或者作为配置中的默认设置。
- **Review / 复习**：Planning Mode section / 规划模式部分

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What does the `opusplan` model alias do?<br>模型别名 `opusplan` 有什么作用？
- **Options / 选项**：A) Uses only Opus for everything / 所有内容都只使用 Opus | B) Uses Opus for planning phase and Sonnet for implementation / 使用 Opus 进行规划阶段，使用 Sonnet 进行实施 | C) Uses a special planning-optimized model / 使用一种特殊的规划优化模型 | D) Enables plan mode automatically / 自动启用规划模式
- **Correct / 正确答案**：B
- **Explanation / 解析**：`opusplan` is a model alias that uses Opus for the planning phase (higher quality analysis) and Sonnet for the execution phase (faster implementation).<br>`opusplan` 是一个模型别名，在规划阶段使用 Opus 进行分析（质量更高），在执行阶段使用 Sonnet 进行实现（速度更快）。
- **Review / 复习**：Planning Mode section / 规划模式部分

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：On a model where thinking can be turned off (for example Sonnet 5), how do you toggle extended thinking on or off during a session?<br>使用允许关闭思考的模型（例如 Sonnet 5）时，如何在会话中开启或关闭扩展思考？
- **Options / 选项**：A) Type `/effort max` / `/effort max` 型 | B) Press `Option+T` (macOS) or `Alt+T` / 按 `Option+T`（macOS）或 `Alt+T` | C) Include "ultrathink" in prompt / 在提示词中包含“ultrathink” | D) It's always enabled and cannot be toggled / 它始终处于开启状态，无法切换
- **Correct / 正确答案**：B
- **Explanation / 解析**：Option+T (macOS) or Alt+T toggles extended thinking on/off for the session. (`Ctrl+O` toggles verbose mode to show/hide the reasoning text.) On Opus 5.5 (the default model since v2.1.280), Sonnet 5.5 (what the `sonnet` alias resolves to on the Anthropic API since v2.1.284), Haiku 5.5 (what the `haiku` alias resolves to on the Anthropic API since v2.1.293), and the Fable models, thinking can't be turned off: the toggle, `alwaysThinkingEnabled` and `MAX_THINKING_TOKENS=0` have no effect there. For one-off deep reasoning, include "ultrathink" in your prompt; for session-level control, use the `/effort` command.<br>选项+T（适用于 macOS）或 Alt+T 可以开启/关闭该会话中的扩展思考功能。（`Ctrl+O` 则可以切换详细模式，以显示或隐藏推理内容。）在 Opus 5.5 版本中（自 v2.1.280 起成为默认模型），Sonnet 5.5（自 v2.1.284 起在 Anthropic API 中对应 `sonnet` 别名），Haiku 5.5（自 v2.1.293 起在 Anthropic API 中对应 `haiku` 别名），以及 Fable 模型中，无法关闭思维功能：对于 `alwaysThinkingEnabled` 和 `MAX_THINKING_TOKENS=0` 选项，则没有任何效果。对于一次性深度推理，在提示词中包含“ultrathink”；对于会话级别的控制，则使用 `/effort` 命令。
- **Review / 复习**：Extended Thinking section / 扩展思考部分

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：Does the "ultrathink" keyword trigger deep reasoning?<br>“ultrathink”关键词会触发深度推理吗？
- **Options / 选项**：A) Yes, it triggers deep reasoning for one response without changing session settings / 是的，它能引发深入思考以产生一个回应，而无需更改会话设置 | B) No, it's treated as regular prompt text / 不，它被当作普通的提示文本来处理 | C) Yes, but only on Opus 4.6 / 是的，但仅出现在 Opus 4.6 中 | D) Yes, and it permanently changes the effort level / 是的，而且它会永久改变推理强度
- **Correct / 正确答案**：A
- **Explanation / 解析**：Including "ultrathink" in your prompt adds an in-context instruction for the model to reason more on that turn, without changing your session effort setting. Since v2.1.311, typed in the interactive terminal on Opus 5.5, Sonnet 5.5, Haiku 5.5, Fable 5.2 (v2.1.321+), or Fable 5.1 through Anthropic's API, it also runs that turn at `xhigh` effort, and the word shows in rainbow colors when it can (the VS Code extension does the same since v2.1.316). Typed while Claude is working, it raises the rest of that turn. `CLAUDE_CODE_DISABLE_ULTRATHINK` turns the keyword off (v2.1.316). Use `/effort max` for session-level deep reasoning.<br>在提示中加入“ultrathink”，就能在上下文中向模型提供指令，使其在该回合中更积极地进行推理，而无需改变会话推理强度设置。从 v2.1.311 开始，在 Opus 5.5、Sonnet 5.5、Haiku 5.5、Fable 5.2（v2.1.321+）或 Fable 5.1 中通过 Anthropic 的 API 进行输入时，该工具也能以 `xhigh` 的推理强度完成转换操作；当能够显示时，文字还会以彩虹色呈现（从 v2.1.316 起，VS Code 扩展也具备同样功能）。在 Claude 工作时进行打字操作，可以提升该回合的表现。`CLAUDE_CODE_DISABLE_ULTRATHINK` 可以关闭关键词功能（v2.1.316）。使用 `/effort max` 则适用于会话级别的深度推理。
- **Review / 复习**：Extended Thinking section / 扩展思考部分

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you run Claude in a CI/CD pipeline with structured JSON output and a turn limit?<br>如何在 CI/CD 流水线中运行 Claude，要求它输出结构化 JSON，并限制对话轮数？
- **Options / 选项**：A) `claude --ci --json --limit 3` | B) `claude -p --output-format json --max-turns 3 "review code"` | C) `claude --pipeline --format json` | D) `claude run --json --turns 3`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Print mode (`-p`) with `--output-format json` and `--max-turns` is the standard CI/CD integration pattern. Since v2.1.302, a `claude -p` or Agent SDK run with no permission mode set starts in Manual mode (config value `default`) and denies tool calls that need approval; pass `--permission-mode` (for example `auto` or `acceptEdits`) or `--allowedTools`.<br>打印模式（`-p`）搭配 `--output-format json` 和 `--max-turns` 是集成 CI/CD 的标准做法。从 v2.1.302 起，未设置权限模式的 `claude -p` 或 Agent SDK 运行会以 Manual 模式（配置值 `default`）启动，拒绝需要批准的工具调用。请传入 `--permission-mode`（例如 `auto` 或 `acceptEdits`）或 `--allowedTools`。
- **Review / 复习**：Headless Mode / 无头模式

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What does the Task List feature (Ctrl+T) provide?<br>任务列表功能（Ctrl+T）提供了哪些信息？
- **Options / 选项**：A) A list of running background processes / 正在运行的后台进程列表 | B) A persistent to-do list that survives context compaction, shareable via `CLAUDE_CODE_TASK_LIST_ID` / 一个能够抵抗上下文压缩的待办事项列表，可通过 `CLAUDE_CODE_TASK_LIST_ID` 分享 | C) A history of past sessions / 以往会话的历史 | D) A queue of pending tool calls / 等待中的工具调用队列
- **Correct / 正确答案**：B
- **Explanation / 解析**：The Task List (Ctrl+T) is persistent across context compactions and can be shared across sessions via named task directories using `CLAUDE_CODE_TASK_LIST_ID`. It fills only in sessions that have the task-tracking tools, which, outside background and cloud sessions, Claude Code provides by default only on Opus 4.7, Sonnet 4.6, Haiku 4.5, and earlier models; on Opus 5.5, Sonnet 5.5, Haiku 5.5, and the Fable models it stays empty unless you opt in, for example with `CLAUDE_CODE_ENABLE_TODO_TOOLS=1` (v2.1.233+).<br>任务列表（Ctrl+T）在上下文合并过程中具有持久性，可以通过 `CLAUDE_CODE_TASK_LIST_ID` 下的命名任务目录在不同会话之间共享。它只会在带有任务跟踪功能的会话中显示内容。而在非后台和云会话中，Claude Code 默认只会在 Opus 4.7、Sonnet 4.6、Haiku 4.5 及更早的模型中显示内容；在 Opus 5.5、Sonnet 5.5、Haiku 5.5 以及 Fable 模型中，除非用户主动启用功能，否则这些模型中的内容都是空白的，比如通过 `CLAUDE_CODE_ENABLE_TODO_TOOLS=1`（v2.1.233+）来启用该功能。
- **Review / 复习**：Task List section / 任务列表部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you edit a plan externally (in your preferred editor) during planning mode?<br>在规划模式下，如何用自己偏好的外部编辑器修改计划？
- **Options / 选项**：A) Copy-paste from the terminal / 从终端复制粘贴 | B) Press `Ctrl+G` to open the plan in an external editor / 按 `Ctrl+G` 键以外部编辑器打开计划文件 | C) Use `/export-plan` command / 使用 `/export-plan` 命令 | D) Plans can't be edited externally / 计划无法从外部进行编辑
- **Correct / 正确答案**：B
- **Explanation / 解析**：Ctrl+G opens the current plan in your configured external editor for modification.<br>Ctrl+G 可以打开你配置的外部编辑器中当前的计划，以便进行修改。
- **Review / 复习**：Planning Mode section / 规划模式部分

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the difference between `dontAsk` and `bypassPermissions` modes?<br>`dontAsk` 与 `bypassPermissions` 两种模式有何区别？
- **Options / 选项**：A) They are the same / 它们是一样的 | B) `dontAsk` auto-denies unless pre-approved; `bypassPermissions` skips all checks entirely / `dontAsk` 自动被拒绝，除非事先获得批准；`bypassPermissions` 则完全跳过所有检查 | C) `dontAsk` is for files; `bypassPermissions` is for commands / `dontAsk` 用于文件；`bypassPermissions` 用于命令 | D) `bypassPermissions` is safer / `bypassPermissions` 更安全
- **Correct / 正确答案**：B
- **Explanation / 解析**：dontAsk auto-denies permission requests unless they match pre-approved patterns (a mod you installed can still approve some of those calls). bypassPermissions skips all safety checks entirely — it's dangerous for routine use.<br>dontAsk 会直接拒绝所有权限请求，除非这些请求符合预先批准的模式——你安装的修改程序仍然可以批准某些请求。bypassPermissions 则完全跳过所有安全检查——对于日常使用来说，这种处理方式非常危险。
- **Review / 复习**：Permission Modes section / 权限模式部分

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you hand off a CLI session to the desktop app?<br>如何将 CLI 会话移交给桌面应用？
- **Options / 选项**：A) Use `/export` command / 使用 `/export` 命令 | B) Use `/desktop` command / 使用 `/desktop` 命令 | C) Copy the session ID and paste in the app / 复制会话 ID，然后将其粘贴到应用程序中 | D) Sessions can't transfer between CLI and desktop / 会话无法在命令行和桌面之间转移
- **Correct / 正确答案**：B
- **Explanation / 解析**：The `/desktop` command hands off the current CLI session to the native desktop application for visual diff review and multi-session management.<br>`/desktop` 命令将当前 CLI 会话转交给原生桌面应用程序，以便进行可视化差异审查和多会话管理。
- **Review / 复习**：Desktop App section / 桌面应用部分

---

## Lesson 10: CLI Reference · 课程 10：CLI 参考手册

### Q1
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What are the two primary modes of the Claude CLI?<br>Claude CLI 的两种主要运行模式是什么？
- **Options / 选项**：A) Online and offline mode / 线上与线下模式 | B) Interactive REPL (`claude`) and Print mode (`claude -p`) / 交互式 REPL（`claude`）和打印模式（`claude -p`） | C) GUI and terminal mode / GUI 和终端模式 | D) Single and batch mode / 单项和批量模式
- **Correct / 正确答案**：B
- **Explanation / 解析**：Interactive REPL is the default conversational mode. Print mode (-p) is non-interactive, scriptable, pipeable — it exits after one response.<br>交互式 REPL 是默认的交谈模式。打印模式（-p）则是非交互式的，可以编写脚本使用，还能通过管道传输数据——在收到一个回应后就会结束。
- **Review / 复习**：CLI architecture section / CLI 架构部分

### Q2
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you pipe a file into Claude and get JSON output?<br>如何通过管道将文件传给 Claude，并让它输出 JSON？
- **Options / 选项**：A) `claude --file error.log --json` | B) `cat error.log | claude -p --output-format json "explain this"` | C) `claude < error.log --format json` | D) `claude -p --input error.log --json`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Pipe content via stdin to print mode (-p) and use --output-format json for structured output.<br>通过标准输入将管道内容输出到打印模式（-p），并使用 --output-format json 格式进行结构化输出。
- **Review / 复习**：Interactive vs Print Mode section / 交互模式与打印模式部分

### Q3
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the difference between `-c` and `-r` flags?<br>`-c` 与 `-r` 两个选项有何区别？
- **Options / 选项**：A) Both do the same thing / 两者都做同样的事情 | B) `-c` continues the most recent session; `-r` resumes by name or ID / `-c` 继续进行最近的会话；`-r` 则按名称或 ID 继续运行 | C) `-c` creates a new session; `-r` resumes / `-c` 创建新会话；`-r` 继续运行 | D) `-c` is for code; `-r` is for review / `-c` 用于编码；`-r` 用于审核
- **Correct / 正确答案**：B
- **Explanation / 解析**：`-c/--continue` resumes the most recent conversation. `-r/--resume "name"` resumes a specific session by name or session ID.<br>`-c/--continue` 会继续最近的对话。`-r/--resume "name"` 则通过名称或会话 ID 来继续特定的会话。
- **Review / 复习**：Session management section / 会话管理模块

### Q4
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you guarantee schema-valid JSON output from Claude?<br>如何确保 Claude 输出符合指定 schema 的 JSON？
- **Options / 选项**：A) Just use `--output-format json` / 直接使用 `--output-format json` | B) Use `--output-format json --json-schema '{"type":"object",...}'` / 使用 `--output-format json --json-schema '{"type":"object",...}'` | C) Use `--strict-json` flag / 使用 `--strict-json` 标志 | D) JSON output is always schema-valid / JSON 输出始终符合规范格式
- **Correct / 正确答案**：B
- **Explanation / 解析**：`--output-format json` alone produces best-effort JSON. Adding `--json-schema` with a JSON Schema definition guarantees the output matches the schema.<br>仅使用 `--output-format json` 可以生成符合最佳效果的 JSON 格式。加上具有 JSON Schema 定义的 `--json-schema` 后，输出结果就会符合该 Schema 的要求。
- **Review / 复习**：Output & Format / 输出与格式

### Q5
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：Which flag only works in print mode (-p) and has no effect in interactive mode?<br>哪个选项仅在打印模式（-p）下生效，对交互模式没有影响？
- **Options / 选项**：A) `--model` | B) `--system-prompt-file` | C) `--verbose` | D) `--max-turns`
- **Correct / 正确答案**：D
- **Explanation / 解析**：`--max-turns` limits the number of agentic turns and applies only in print mode (`-p`); it exits with an error when the limit is reached. `--system-prompt-file`, like the other system-prompt flags, works in both interactive and print modes.<br>`--max-turns` 用于限制代理轮的次数，仅在打印模式下生效（`-p`）；当达到限制时，程序会报错退出。`--system-prompt-file` 与其他系统提示标志一样，既可在交互模式下使用，也可在打印模式下使用。
- **Review / 复习**：Advanced Features / 高级功能

### Q6
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you restrict Claude to only use read-only tools for a security audit?<br>如何让 Claude 在安全审计中只能使用只读工具？
- **Options / 选项**：A) `claude --read-only "audit code"` | B) `claude --permission-mode plan "audit code" --tools "Read,Grep,Glob"` | C) `claude --safe-mode "audit code"` | D) `claude --no-write "audit code"`
- **Correct / 正确答案**：B
- **Explanation / 解析**：Combine `--permission-mode plan` (read-only analysis) with `--tools` (allowlist of specific tools) to restrict Claude to only read operations.<br>将 `--permission-mode plan`（只读分析）与 `--tools`（特定工具允许列表）结合使用，以限制 Claude 仅执行读取操作。
- **Review / 复习**：Tool & Permission Management / 工具与权限管理

### Q7
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What is the agent definition priority order?<br>多处定义了代理时，优先级如何排列？
- **Options / 选项**：A) Project > User > CLI / 项目 > 用户 > 命令行界面 | B) CLI > Project > User / CLI > 项目 > 用户 | C) User > CLI > Project / 用户 > 命令行界面 > 项目 | D) All are equal priority / 所有都具有同等优先级
- **Correct / 正确答案**：B
- **Explanation / 解析**：Full order is managed settings > `--agents` flag > project (`.claude/agents/`) > user (`~/.claude/agents/`) > plugin. Of the options listed, CLI > Project > User is the correct relative ordering.<br>完整的排序为：设置管理 > `--agents` 标志 > 项目 (`.claude/agents/`) > 用户 (`~/.claude/agents/`) > 插件。在所列选项中，CLI > 项目 > 用户才是正确的排序顺序。
- **Review / 复习**：Agents configuration section / 代理配置部分

### Q8
- **Category / 类别**：practical / 实践题
- **Question / 问题**：From your shell, how do you start a new session from the saved session `feature-auth` so the original session stays unchanged?<br>如何在 shell 中基于已保存的会话 `feature-auth` 启动新会话，同时保留原会话不变？
- **Options / 选项**：A) `claude --clone feature-auth` | B) `claude --resume feature-auth --fork-session` | C) `claude --branch feature-auth` | D) `claude --resume feature-auth`
- **Correct / 正确答案**：B
- **Explanation / 解析**：`--fork-session` (used with `--resume` or `--continue`) creates a new session ID instead of reusing the original, so the original conversation is preserved. Plain `--resume` reopens the same session and adds to it. Inside a running session, `/branch` does the equivalent and switches you into the copy; `/fork` copies the conversation into a new background session.<br>`--fork-session`（与 `--resume` 或 `--continue` 一起使用）会生成一个新的会话 ID，而不是重复使用原来的会话 ID，因此原来的对话信息得以保留。而普通的 `--resume` 则会重新打开同一个会话并对其进行复制。在正在进行的会话中，`/branch` 也有类似功能，可以将用户切换到该会话的副本中；`/fork` 则会将对话内容复制到新的后台会话中。
- **Review / 复习**：Session Fork section / 会话分叉部分

### Q9
- **Category / 类别**：conceptual / 概念题
- **Question / 问题**：What exit code does `claude auth status` return when the user is logged in?<br>用户已登录时，`claude auth status` 返回什么退出码？
- **Options / 选项**：A) 1 | B) 0 | C) 200 | D) It doesn't return an exit code / 它不返回退出码
- **Correct / 正确答案**：B
- **Explanation / 解析**：`claude auth status` exits with code 0 when logged in, 1 when not. This makes it scriptable for CI/CD authentication checks.<br>当登录时，`claude auth status` 返回代码 0；未登录时返回代码 1。这使得它可以被用于 CI/CD 认证验证中的脚本编写。
- **Review / 复习**：CLI commands table / CLI 命令表

### Q10
- **Category / 类别**：practical / 实践题
- **Question / 问题**：How do you process multiple files in a batch with Claude?<br>如何用 Claude 批量处理多个文件？
- **Options / 选项**：A) `claude --batch *.md` | B) Use a for loop: `for file in *.md; do claude -p "summarize: $(cat $file)" > ${file%.md}.json; done` / 使用 for 循环：`for file in *.md; do claude -p "summarize: $(cat $file)" > ${file%.md}.json; done` | C) `claude -p --files *.md "summarize all"` | D) Batch processing is not supported / 不支持批量处理
- **Correct / 正确答案**：B
- **Explanation / 解析**：Use shell for-loops with print mode to process files one at a time. Each invocation is independent and can produce structured output.<br>使用带有打印模式的 shell for-loop 来逐一处理文件。每次执行都是独立的，能够生成结构化的输出结果。
- **Review / 复习**：Batch processing section / 批量处理部分

---

**Last Updated / 最后更新**：2026 年 12 月 12 日
**Claude Code Version / Claude Code 版本**：2.1.341
**Sources / 参考来源**
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/mcp
- https://code.claude.com/docs/en/memory
- https://code.claude.com/docs/en/sub-agents
- https://code.claude.com/docs/en/permission-modes
- https://code.claude.com/docs/en/checkpointing
- https://code.claude.com/docs/en/plugins-reference
- https://code.claude.com/docs/en/cli-reference
- https://code.claude.com/docs/en/model-config#extended-thinking
- https://code.claude.com/docs/en/plugins/install
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/plugins/cli-reference
- https://code.claude.com/docs/en/plugins
- https://code.claude.com/docs/en/hooks#pretooluse-decision-control
- https://code.claude.com/docs/en/mcp#environment-variable-expansion-in-mcp-json
- https://code.claude.com/docs/en/mcp#configure-tool-search
- https://code.claude.com/docs/en/skills#frontmatter-reference
- https://code.claude.com/docs/en/checkpointing#automatic-tracking
- https://code.claude.com/docs/en/mcp#example-connect-to-github-for-code-reviews
- https://code.claude.com/docs/en/changelog#2-1-302
- https://code.claude.com/docs/en/interactive-mode
- https://code.claude.com/docs/en/checkpointing#bash-command-changes-not-tracked
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/memory#deploy-organization-wide-claude-md
- https://code.claude.com/docs/en/sub-agents#which-subagents-run-in-the-background
- https://code.claude.com/docs/en/mcp#tool-search-through-an-llm-gateway
- https://code.claude.com/docs/en/sub-agents#resume-subagents
- https://code.claude.com/docs/en/model-config#use-ultrathink-for-one-off-deep-reasoning
- https://code.claude.com/docs/en/changelog#2-1-311
- https://code.claude.com/docs/en/changelog#2-1-316
- https://code.claude.com/docs/en/checkpointing#rewind-and-summarize
- https://code.claude.com/docs/en/mcp#variables-set-to-an-empty-string
- https://code.claude.com/docs/en/changelog#2-1-323
- https://code.claude.com/docs/en/hooks#block-the-action-when-a-hook-fails
- https://code.claude.com/docs/en/plugins/install#install-from-a-git-address
