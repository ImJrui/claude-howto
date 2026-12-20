<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

# 风格指南

> 为在 Claude How To 上投稿所遵循的规范和格式规则。遵循本指南，以确保内容一致、专业且易于维护。

---

## 目录

- [文件和文件夹命名](#文件和文件夹命名)
- [文档结构](#文档结构)
- [标题](#标题)
- [文本格式](#文本格式)
- [列表](#列表)
- [表格](#表格)
- [代码块](#代码块)
- [链接与交叉引用](#链接与交叉引用)
- [图表](#图表)
- [表情符号使用](#表情符号使用)
- [YAML 文件头元数据](#yaml-文件头元数据)
- [图片与媒体](#图片与媒体)
- [语气与声音](#语气与声音)
- [提交消息](#提交消息)
- [作者检查清单](#作者检查清单)

---

## 文件和文件夹命名

### 课程文件夹

课程文件夹使用**两位数的编号前缀**，随后是**kebab-case**格式的描述词：

```
01-slash-commands/
02-memory/
03-skills/
04-subagents/
05-mcp/
```

这个数字反映了从初学者到高级学习者的学习顺序。

### 文件名称

| 类型 | 公约 | 示例 |
|------|-----------|----------|
| **课程 README** | `README.md` | `01-slash-commands/README.md` |
| **特性文件** | Kebab-case `.md` | `code-reviewer.md`, `generate-api-docs.md` |
| **Shell 脚本** | Kebab-case `.sh` | `format-code.sh`, `validate-input.sh` |
| **配置文件** | 标准名称 | `.mcp.json`, `settings.json` |
| **记忆文件** | 以范围前缀开头的 | `project-CLAUDE.md`, `personal-CLAUDE.md` |
| **顶级文档** | UPPER_CASE `.md` | `CATALOG.md`, `QUICK_REFERENCE.md`, `CONTRIBUTING.md` |
| **图像资源** | 凯巴布式包装 | `pr-slash-command.png`, `claude-howto-logo.svg` |

### 规则

- 所有文件和文件夹名称都使用**小写**（`README.md`、`CATALOG.md` 等顶层文档除外）
- 使用**连字符**（`-`）作为单词分隔符，不要使用下划线或空格
- 使用具有描述性但简洁的名称

---

## 文档结构

### 根目录 README

根 `README.md` 遵循以下顺序：

1. 标志（`<picture>` 元素，有深色/浅色两种版本）
2. H1 标题
3. 引言块引文（一行式的价值主张）
4. “为何使用本指南？”部分包含对比表
5. 水平规则（`---`）
6. 目录
7. 功能目录
8. 快速导航
9. 学习路线
10. 特色板块
11. 快速入门
12. 最佳实践 / 故障排除
13. 贡献/许可

### 课程 README

每节课 `README.md` 都遵循这个顺序：

1. H1 标题（例如：`# Slash Commands`）
2. 简要概述段落
3. 快速参考表（可选）
4. 架构图（Mermaid）
5. 详细章节（H2）
6. 实际案例（编号，4-6 个案例）
7. 最佳实践（注意事项表）
8. 故障排查
9. 相关指南/官方文档
10. 文档元数据页脚

### 特性/示例文件

单个功能文件（例如，`optimize.md`、`pr.md`）：

1. YAML 文件头元数据（如适用）
2. H1 标题
3. 目的/描述
4. 使用说明
5. 代码示例
6. 定制提示

### 小节分隔符

使用水平规则（`---`）来分隔主要文档区域：

```markdown
---

## New Major Section — 新增主要章节
```

将它们放在引文块之后，以及文档中逻辑上不同的部分之间。

---

## 标题

### 层级

| 级别 | 用途 | 示例 |
|-------|-----|---------|
| `#` H1 | 页面标题（每份文档一个） | `# Slash Commands` |
| `##` H2 | 主要部分 | `## Best Practices` |
| `###` H3 | 子节 | `### Adding a Skill` |
| `####` H4 | 子子节（罕见） | `#### Configuration Options` |

### 规则

- **每份文件 1 个 H1** — 页面标题而已
- **永远不要跳过关卡** — 不要从 H2 跳到 H4
- **保持标题简洁** — 目标为 2-5 个词
- **使用句子格式** — 仅将首词和专有名词大写（例外：功能名称保持不变）
- 仅在根目录的 README 部分标题前添加表情符号（参见 [表情符号使用](#表情符号使用)）

---

## 文本格式

### 重点

| 风格 | 适用场景 | 示例 |
|-------|------------|---------|
| **粗体** (`**text**`) | 关键术语、表格中的标签、重要概念 | `**Installation**:` |
| *斜体* (`*text*`) | 技术术语的首次使用，书籍/文档标题 | `*frontmatter*` |
| `Code` (`` `text` ``) | 文件名称、命令、配置值、代码引用 | `` `CLAUDE.md` `` |

### 用于强调的块引用

使用带粗前缀的引用框来标注重要内容：

```markdown
> **Note**: Custom slash commands have been merged into skills since v2.0. — 注意，自 v2.0 起自定义斜杠命令已并入技能。

> **Important**: Never commit API keys or credentials. — 重要：切勿提交 API 密钥或凭据。

> **Tip**: Combine memory with skills for maximum effectiveness. — 提示：记忆与技能配合使用效果更好。
```

支持的提示类型：**注意**、**重要**、**提示**、**警告**。

### 段落

- 保持段落简短（2-4 句）
- 在段落之间添加空行
- 先提出关键点，然后提供上下文
- 解释“为什么”，而不仅仅是“是什么”

---

## 列表

### 无序列表

使用破折号（`-`）并配合 2 个空格缩进来实现嵌套：

```markdown
- First item — 第一项
- Second item — 第二项
  - Nested item — 嵌套项
  - Another nested item — 另一嵌套项
    - Deep nested (avoid going deeper than 3 levels) — 深层嵌套，建议不超过 3 层
- Third item — 第三项
```

### 订单列表

使用编号列表来呈现顺序步骤、说明以及排序后的项目：

```markdown
1. First step — 第一步
2. Second step — 第二步
   - Sub-point detail — 子项详情
   - Another sub-point — 另一个子项
3. Third step — 第三步
```

### 描述性列表

对键值形式的列表使用粗体标签：

```markdown
- **Performance bottlenecks** - identify O(n^2) operations, inefficient loops — 性能瓶颈：找出复杂度为 O(n²) 的操作和低效循环
- **Memory leaks** - find unreleased resources, circular references — 内存泄漏：查找未释放的资源和循环引用
- **Algorithm improvements** - suggest better algorithms or data structures — 算法改进：建议更合适的算法或数据结构
```

### 规则

- 保持一致的缩进（每级 2 个空格）
- 在列表前后添加空行
- 保持列表项结构一致（所有项都以动词开头，或者都是名词等）
- 避免嵌套超过 3 层

---

## 表格

### 标准格式

```markdown
| Column 1 — 第 1 列 | Column 2 — 第 2 列 | Column 3 — 第 3 列 |
|----------|----------|----------|
| Data — 数据     | Data — 数据     | Data — 数据     |
```

### 常见的表格格式

**特性对比（3-4 列）：**

```markdown
| Feature — 功能 | Invocation — 调用方式 | Persistence — 持久性 | Best For — 适用场景 |
|---------|-----------|------------|----------|
| **Slash Commands** — 斜杠命令 | Manual (`/cmd`) — 手动调用 | Session only — 仅在当前会话中有效 | Quick shortcuts — 快捷操作 |
| **Memory** — 记忆 | Auto-loaded — 自动加载 | Cross-session — 跨会话 | Long-term learning — 长期学习 |
```

**注意事项与禁忌：**

```markdown
| Do — 推荐做法 | Don't — 应避免的做法 |
|----|-------|
| Use descriptive names — 使用含义明确的名称 | Use vague names — 使用含糊的名称 |
| Keep files focused — 每个文件聚焦一个主题 | Overload a single file — 将过多内容塞进同一个文件 |
```

**速查表：**

```markdown
| Aspect — 方面 | Details — 详情 |
|--------|---------|
| **Purpose** — 用途 | Generate API documentation — 生成 API 文档 |
| **Scope** — 作用范围 | Project-level — 项目级 |
| **Complexity** — 复杂度 | Intermediate — 中级 |
```

### 规则

- **粗体表格标题**作为行标签时（第一列）
- 对齐管道以在源代码中便于阅读（可选但推荐）
- 保持单元格内容简洁；使用链接获取详细信息
- 在单元格中的命令和文件路径使用 `code formatting` 表示

---

## 代码块

### 语言标签

始终指定语言标签以进行语法高亮：

| 语言 | 标签 | 适用于 |
|----------|-----|---------|
| 壳牌 | `bash` | CLI 命令、脚本 |
| Python | `python` | Python 代码 |
| JavaScript | `javascript` | JS 代码 |
| TypeScript | `typescript` | TS 代码 |
| JSON | `json` | 配置文件 |
| YAML | `yaml` | 文件头元数据，配置 |
| Markdown | `markdown` | Markdown 示例 |
| SQL | `sql` | 数据库查询 |
| 纯文本 | （没有标签） | 预期输出，目录树 |

### 惯例

```bash
# Comment explaining what the command does — 说明命令用途的注释
claude mcp add notion --transport http https://mcp.notion.com/mcp
```

- 在那些不太明显的命令之前添加**注释行**
- 将所有示例设置为**可复制粘贴**格式
- 在适当的情况下，展示**简单版和高级版**两种版本
- 在有助于理解时包含**预期输出**（使用无标签代码块）

### 安装块

使用这种格式作为安装说明：

```bash
# Copy files to your project — 将文件复制到项目中
cp 01-slash-commands/*.md .claude/commands/
```

### 多步骤工作流

```bash
# Step 1: Create the directory — 第 1 步：创建目录
mkdir -p .claude/commands

# Step 2: Copy the templates — 第 2 步：复制模板
cp 01-slash-commands/*.md .claude/commands/

# Step 3: Verify installation — 第 3 步：验证安装
ls .claude/commands/
```

---

## 链接与交叉引用

### 内部链接（相对）

所有内部链接都使用相对路径：

```markdown
[Slash Commands](01-slash-commands/) — 斜杠命令
[Skills Guide](03-skills/) — 技能指南
[Memory Architecture](02-memory/#memory-architecture) — 记忆架构
```

从课程文件夹回到根节点或子节点：

```markdown
[Back to main guide](../README.md) — 返回主指南
[Related: Skills](../03-skills/) — 相关内容：技能
```

### 外部链接（绝对）

使用包含描述性锚文本的完整 URL：

```markdown
[Anthropic's official documentation](https://code.claude.com/docs/en/overview) — Anthropic 官方文档
```

- 使用在上下文中无法理解但仍有意义的描述性文本

### 小节锚点

使用 GitHub 格式锚点链接到同一文档中的各个部分：

```markdown
[Feature Catalog](#-feature-catalog) — 功能目录
[Best Practices](#best-practices) — 最佳实践
```

### 相关指南模式

以相关指南板块结束课程：

```markdown
## Related Guides — 相关指南

- [Slash Commands](../01-slash-commands/) - Quick shortcuts — 斜杠命令，提供快捷操作
- [Memory](../02-memory/) - Persistent context — 记忆，提供持久上下文
- [Skills](../03-skills/) - Reusable capabilities — 技能，提供可复用的能力
```

---

## 图表

### Mermaid

所有图表都使用 Mermaid 格式。支持的类型有：

- `graph TB` / `graph LR` — 建筑学、层级、流程
- `sequenceDiagram` — 交互流程
- `timeline` — 时间顺序序列

GitHub 能够原生支持 Mermaid 的渲染。该网站和 EPUB 文件使用 [Pele](https://github.com/obsidianmd/pele) 来渲染相同的源代码，而 `scripts/vendor_assets.py` 则用于固定这些代码。此外，`mermaid-syntax` 预提交钩子会验证每个代码块是否符合该格式要求，因此只要代码块通过钩子的验证，它就能在所有地方被正确渲染。

### 样式规范

使用样式块来应用统一的颜色：

```mermaid
graph TB
    A["Component A<br/>组件 A"] --> B["Component B<br/>组件 B"]
    B --> C["Component C<br/>组件 C"]

    style A fill:#e1f5fe,stroke:#333,color:#333
    style B fill:#fce4ec,stroke:#333,color:#333
    style C fill:#e8f5e9,stroke:#333,color:#333
```

**色彩方案：**

| 颜色 | 十六进制 | 适用于 |
|-------|-----|---------|
| 浅蓝色 | `#e1f5fe` | 主要组成部分，输入 |
| 浅粉色 | `#fce4ec` | 处理，中间件 |
| 浅绿色 | `#e8f5e9` | 成果，结果 |
| 浅黄色 | `#fff9c4` | 配置，可选 |
| 浅紫色 | `#f3e5f5` | 面向用户的，UI |

### 规则

- 使用 `["Label text"]` 作为节点标签（允许使用特殊字符）
- 在标签中使用 `<br/>` 来表示换行符
- 将标签保持为纯文本形式，并直接以数字编号的方式书写（如 `["1. Load file"]`，句点前不要加反斜杠）
- 不要依赖 Mermaid 主题：该网站使用自己的明暗配色方案
- 保持图表简洁（最多 10-12 个节点）
- 在图表下方添加简短的文字描述，以便他人能够理解
- 对于层级结构使用从上到下的方式（`TB`），对于工作流程则使用从左到右的方式（`LR`）

---

## 表情符号使用

### 当使用表情符号时

表情符号的使用**非常有限且很有目的性**——只出现在特定的情境下：

| 上下文 | 表情符号 | 示例 |
|---------|--------|---------|
| 根目录 README 部分标题 | 分类图标 | `## 📚 Learning Path` |
| 技能水平指标 | 彩色圆圈 | 🟢 初学者，🔵 中级，🔴 高级 |
| 注意事项与禁忌 | 检查/交叉标记 | ✅ 做这个，❌ 不做这个 |
| 复杂度评级 | 星星 | ⭐⭐⭐ |

### 标准表情符号集

| 表情符号 | 含义 |
|-------|---------|
| 📚 | 学习资料、指南、文档 |
| ⚡ | 入门，快速参考 |
| 🎯 | 特点，快速参考 |
| 🎓 | 学习路径 |
| 📊 | 统计，比较 |
| 🚀 | 安装，快速指令 |
| 🟢 | 初学者水平 |
| 🔵 | 中级水平 |
| 🔴 | 高级水平 |
| ✅ | 推荐规范 |
| ❌ | 避免/反模式 |
| ⭐ | 复杂度等级单位 |

### 规则

- **不要在正文或段落中使用表情符号**
- **仅在根目录的 README 文件中使用标题表情符号**（不在课程 README 文件中使用）
- **不要添加装饰性表情符号** — 每个表情符号都应该传达出某种含义
- 确保表情符号的使用与上表一致

---

## YAML 文件头元数据

### 特性文件（技能、命令、代理）

```yaml
---
name: unique-identifier
description: What this feature does and when to use it — 说明功能的作用和使用时机
allowed-tools: Bash, Read, Grep
---
```

### 可选字段

```yaml
---
name: my-feature
description: Brief description — 简短描述
argument-hint: "[file-path] [options]"
allowed-tools: Bash, Read, Grep, Write, Edit
model: opus                        # opus, sonnet, or haiku — 可选择这三种模型别名
disable-model-invocation: true     # User-only invocation — 仅允许用户调用
user-invocable: false              # Hidden from user menu — 从用户菜单中隐藏
context: fork                      # Run in isolated subagent — 在隔离的子代理中运行
agent: Explore                     # Agent type for context: fork — 在 fork 上下文中使用的代理类型
---
```

### 规则

- 将文件头元数据放在文件的最顶部
- 将 `name` 字段使用**kebab-case**格式
- 将 `description` 控制在一句话内
- 只包含必要的字段

---

## 图片与媒体

### 标志图案

所有以徽标开头的文档都使用 `<picture>` 元素来支持深色/浅色模式：

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>
```

### 截图

- 保存在相关的课程文件夹中（例如 `01-slash-commands/pr-slash-command.png`）
- 使用 kebab-case 格式的文件名
- 包含描述性 alt 文本
- 喜欢用 SVG 来绘制图表，用 PNG 来保存截图

### 规则

- 始终为图片提供替代文本
- 保持图像文件大小合理（PNG 格式不超过 500KB）
- 使用相对路径来引用图片
- 将图像存储在引用它们的文档相同的目录中，或者存储在 `assets/` 中，用于共享图像

---

## 语气与声音

### 写作风格

- **专业且易接近** — 技术准确性，避免术语过多
- **主动语态** — “创建一个文件”而不是“应该创建一个文件”
- **直接指示** — “执行这个命令”而不是“你或许应该执行这个命令”
- **适合初学者** — 假设读者是初接触 Claude Code，而非编程新手

### 内容原则

| 原则 | 示例 |
|-----------|---------|
| **展示，而非讲述** | 提供实际案例，而非抽象描述 |
| **逐步复杂的体系** | 从简单开始，后续部分再增加深度 |
| **解释“为什么”** | “利用记忆来……因为……”而不只是“利用记忆来……” |
| **可直接复制粘贴** | 每个代码块直接粘贴后都应该能够正常运行 |
| **现实世界上下文** | 使用实际场景，而非人为设计的例子 |

### 词汇

- 使用“Claude Code”（不是“Claude CLI”或“该工具”）
- 使用“技能”（而非“自定义命令”——旧术语）
- 对于编号部分，使用“课程”或“指南”
- 使用“example”来表示各个功能文件

---

## 提交消息

跟随 [Conventional Commits](https://www.conventionalcommits.org/)：

```
type(scope): description
```

### 类型

| 类型 | 适用于 |
|------|---------|
| `feat` | 新功能、示例或指南 |
| `fix` | 漏洞修复、修正、断链 |
| `docs` | 文档优化 |
| `refactor` | 不改变行为的情况下进行重组 |
| `style` | 格式只有所变化 |
| `test` | 测试添加或更改内容 |
| `chore` | 构建、依赖项、CI |

### 望远镜

以课程名称或文件区域作为范围：

```
feat(slash-commands): Add API documentation generator
docs(memory): Improve personal preferences example
fix(README): Correct table of contents link
docs(skills): Add comprehensive code review skill
```

---

## 文档元数据页脚

课程说明文件以元数据块作为结尾：

```markdown
---
**Last Updated**: August 25, 2026
**Claude Code Version**: 2.1.245
**Compatible Models**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
```

- 使用当前同步运行所保存的版本，而不是这里显示的值
- 采用月+ 日+ 年格式（例如“2026 年 5 月 20 日”）
- 功能发生变化时更新版本
- 列出所有兼容的模型

---

## 作者检查清单

在提交内容之前，先确认：

- [ ] 文件/文件夹名称采用 kebab-case 格式
- [ ] 文档以 H1 标题开始（每个文件一个标题）
- [ ] 标题层级正确（没有跳过层级）
- [ ] 所有代码块都有语言标签
- [ ] 代码示例可直接复制粘贴使用
- [ ] 表格格式正确
- [ ] 表情符号遵循标准设定（如果使用了的话）
- [ ] Mermaid 图表使用标准的颜色方案
- [ ] 没有敏感信息（API 密钥、凭据）
- [ ] YAML 文件头元数据是有效的（如适用）
- [ ] 图片有替代文本
- [ ] 段落简短且重点突出
- [ ] 相关指南部分链接到相关的课程

---

**最后更新**：2026 年 8 月 25 日
**Claude Code 版本**：2.1.245
**参考来源**：
- https://code.claude.com/docs/en/overview
- https://code.claude.com/docs/en/changelog
- https://code.claude.com/docs/en/model-config
- https://github.com/anthropics/claude-code/releases/tag/v2.1.154
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
