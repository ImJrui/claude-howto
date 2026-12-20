<picture>
  <source media="(prefers-color-scheme: dark)" srcset="resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="resources/logos/claude-howto-logo.svg">
</picture>

# 为 Claude How To 贡献内容

感谢你对参与该项目的兴趣！这份指南将帮助你了解如何有效贡献。

## 关于这个项目

《Claude How To》是一本以视觉展示和实例为特色的 Claude Code 使用指南。我们提供：
- 解释各功能如何工作的 Mermaid 图
- 你可以直接使用的生产级模板
- 具有上下文的实际案例与最佳实践
- 从初学者到高级者的逐步学习路径

## 贡献类型

### 1. 新的示例或模板
添加现有功能的示例（斜杠命令、技能、钩子等）：
- 可直接复制粘贴的代码
- 关于其运作方式的清晰说明
- 使用场景与优势
- 故障排除提示

### 2. 文件整理改进
- 澄清那些令人困惑的段落
- 修正拼写错误和语法问题
- 补充缺失信息
- 改进代码示例

### 3. 功能指南
为 Claude Code 新功能特性创建指南：
- 逐步教程
- 建筑图样
- 常见模式与反模式
- 现实世界中的工作流程

### 4. 漏洞报告
你遇到的报告问题：
- 描述你期望的内容
- 描述实际发生的情况
- 包含可复现的步骤
- 添加相关的 Claude Code 版本和操作系统

### 5. 反馈与建议
帮助改进指南：
- 建议更好的解释
- 指出覆盖中的空白点
- 建议新增章节或重新安排结构

## 快速入门

### 1. 分叉与克隆
```bash
git clone https://github.com/luongnv89/claude-howto.git
cd claude-howto
```

### 2. 创建分支
使用描述性的分支名称：
```bash
git checkout -b add/feature-name
git checkout -b fix/issue-description
git checkout -b docs/improvement-area
```

### 3. 设置你的环境

预提交钩子会在每次提交前执行与本地 CI 相同的检查。所有钩子都必须通过，PR 才会被接受。

**必需的依赖项：**

```bash
# Python tooling (uv is the package manager for this project) — Python 工具，本项目使用 uv 管理依赖包
pip install uv
uv venv
source .venv/bin/activate
uv pip install -r scripts/requirements-dev.txt

# Markdown linter (Node.js) — 基于 Node.js 的 Markdown 格式检查工具
npm install -g markdownlint-cli

# Mermaid diagrams render with Pele, which needs Node.js >= 20 (nothing to — 使用 Pele 渲染 Mermaid 图表，需要 Node.js 20 或更高版本，
# install globally). Check your version: — 无需全局安装，先检查版本。
node --version

# Install pre-commit and activate hooks — 安装 pre-commit 并启用钩子
uv pip install pre-commit
pre-commit install
```

第一次运行会下载 Node.js 22 中的 Mermaid 钩子代码（这些代码已经预先被包含在内，因此即使没有系统 Node.js 也能正常工作），同时还将 pinned Pele 包合并到 `scripts/.vendor-cache/pele/` 中；之后的运行则可以在离线状态下进行。Mermaid 钩子的运行采用严格模式，如果 Pele 无法运行，则操作会失败。如果在第一次下载之前就想要离线提交，可以使用 `SKIP=mermaid,vietnamese-mermaid,japanese-mermaid,korean-mermaid,persian-mermaid` 来跳过这些操作。

每个提交中使用的钩子是：

| 钩子 | 它检查什么 |
|------|---------------|
| `markdown-lint` | Markdown 格式与结构 |
| `cross-references` | 相对链接、锚点、代码围栏 |
| `mermaid-syntax` | 所有 ` ```mermaid ` 块都正确解析了 |
| `link-check` | 外部 URL 可以访问到 |
| `markdown-rendering` | 教程 `README.md` 文件能够正确渲染（内联代码、表格管道、多余的 `$ARGUMENTS`、围栏） |
| `no-absolute-self-links` | 指向此仓库自身文件的链接使用相对路径，而非 `github.com/luongnv89/claude-howto/(blob\|tree)/` URL |
| `no-mermaid-init` | 没有 Mermaid `init` 指令（该网站使用自己的调色板；不包括 `STYLE_GUIDE.md` 文件） |

这些钩子用于检查提交信息：

| 钩子 | 它检查什么 |
|------|---------------|
| `conventional-commit` | 第一行是 `type(scope): subject`；合并、撤销后，`fixup!` 和 `squash!` 通过 |
| `no-claude-coauthor` | 没有 `Co-Authored-By: Claude` 拖车 |

`pre-commit install` 同时设置了两种钩子。如果你在添加提交消息钩子之前就安装了钩子，请再次运行 `pre-commit install`。

EPUB 构建并非一个提交钩子。CI 会运行它（即 `.github/workflows/test.yml` 中的 `build-epub` 任务）；若要在本地运行，则使用 `uv run scripts/build_epub.py`。

## 目录结构

```
├── 01-slash-commands/      # User-invoked shortcuts — 由用户调用的快捷命令
├── 02-memory/              # Persistent context examples — 持久上下文示例
├── 03-skills/              # Reusable capabilities — 可复用的能力
├── 04-subagents/           # Specialized AI assistants — 专业 AI 助手
├── 05-mcp/                 # Model Context Protocol examples — Model Context Protocol 示例
├── 06-hooks/               # Event-driven automation — 由事件触发的自动化
├── 07-plugins/             # Bundled features — 打包提供的功能
├── 08-checkpoints/         # Session snapshots — 会话快照
├── 09-advanced-features/   # Planning, thinking, backgrounds — 规划、思考与后台任务
├── 10-cli/                 # CLI reference — CLI 参考
├── scripts/                # Build and utility scripts — 构建和实用脚本
└── README.md               # Main guide — 主指南
```

## 如何贡献示例

### 添加斜杠命令
1. 在 `01-slash-commands/` 中创建 `.md` 文件
2. 包含：
   - 对其功能的清晰描述
   - 使用场景
   - 安装说明
   - 用法示例
   - 定制提示
3. 更新 `01-slash-commands/README.md`

### 添加技能
1. 在 `03-skills/` 中创建一个目录
2. 包含：
   - `SKILL.md` - 主要文件
   - `scripts/` - 如有需要，可使用辅助脚本
   - `templates/` - 提示模板
   - README 中的使用示例
3. 更新 `03-skills/README.md`

### 添加子代理
1. 在 `04-subagents/` 中创建 `.md` 文件
2. 包含：
   - 代理目的与能力
   - 系统提示结构
   - 使用场景示例
   - 集成示例
3. 更新 `04-subagents/README.md`

### 添加 MCP 配置
1. 在 `05-mcp/` 中创建 `.json` 文件
2. 包含：
   - 配置说明
   - 必需的环境变量
   - 设置说明
   - 用法示例
3. 更新 `05-mcp/README.md`

### 添加钩子
1. 在 `06-hooks/` 中创建 `.sh` 文件
2. 包含：
   - 标题和描述
   - 清晰的注释说明逻辑
   - 错误处理
   - 安全注意事项
3. 更新 `06-hooks/README.md`

## 写作指南

### Markdown 格式
- 使用清晰的标题（章节使用 H2，子章节使用 H3）
- 保持段落简短且重点突出
- 使用项目符号来列出项目
- 包含带有语言说明的代码块
- 在各个部分之间添加空行

### 代码示例
- 提供可直接复制粘贴的示例
- 不直观的逻辑注释
- 包含简单版和高级版两种
- 展示实际应用场景
- 突出潜在问题

### 文档
- 解释“为什么”，而不仅仅是“是什么”
- 包含前提条件
- 添加故障排除部分
- 相关主题的链接
- 保持对初学者友好

### JSON/YAML
- 使用正确的缩进（始终为 2 或 4 个空格）
- 添加说明配置的注释
- 包含验证示例

### 图表
- 尽可能使用 Mermaid
- 让图表简洁易读
- 在图下方添加描述
- 相关章节链接

## 提交指南

遵循传统的提交格式：
```
type(scope): description

[optional body]
```

类型：
- `feat`：新功能或示例
- `fix`：漏洞修复或修正
- `docs`：文件变更
- `refactor`：代码重构
- `style`：格式更改
- `test`：测试添加或更改内容
- `chore`：构建、依赖关系等

示例：
```
feat(slash-commands): Add API documentation generator
docs(memory): Improve personal preferences example
fix(README): Correct table of contents link
docs(skills): Add comprehensive code review skill
```

## 提交前

### 检查清单
- [ ] 代码遵循项目风格和规范
- [ ] 新的例子包括清晰的文档说明
- [ ] README 文件已更新（包括本地和根目录中的文件）
- [ ] 没有敏感信息（API 密钥、凭据）
- [ ] 示例已经经过测试且可以正常使用
- [ ] 链接已验证且正确
- [ ] 文件具有正确的权限（脚本可执行）
- [ ] 提交信息清晰且描述详细

### 本地测试
```bash
# Run all pre-commit checks (same checks as CI) — 运行所有提交前检查，与 CI 一致
pre-commit run --all-files

# Review your changes — 审查你的修改
git diff
```

## 拉取请求流程

1. **提交带有清晰说明的 Pull Request**：
   - 这能增加/修复什么？
   - 为什么需要它？
   - 相关问题（如有）

2. **包含相关细节**：
   - 新功能？包含用例
   - 文件说明？说明改进之处
   - 例子？展示前后对比

3. **问题链接**：
   - 使用 `Closes #123` 来自动解决相关问题

4. **对评价保持耐心**：
   - 维护者可以提出改进建议
   - 根据反馈进行迭代
   - 最终决定由维护方决定

## 代码审查流程

评审人员将进行检查：
- **准确性**：它像描述的那样能工作吗？
- **质量**：它已经准备好生产了吗？
- **一致性**：它遵循项目模式吗？
- **文档**：清晰且完整吗？
- **安全**：是否存在任何漏洞？

## 报告问题

### 漏洞报告
包含：
- Claude Code 版本
- 操作系统
- 复制的步骤
- 预期行为
- 实际行为
- 如有截图，则提供截图

### 功能需求
包含：
- 使用场景或要解决的问题
- 提议解决方案
- 你考虑过的替代方案
- 额外上下文

### 文件问题
包含：
- 什么令人困惑或缺失了
- 建议的改进措施
- 示例或参考内容

## 项目政策

### 敏感信息
- 永远不要使用 API 密钥、令牌或凭据
- 在示例中使用占位值
- 在配置文件中包含 `.env.example`
- 所需的文档环境变量

### 代码质量
- 保持示例具有针对性且易于阅读
- 避免过度复杂的解决方案
- 包含对不直观逻辑的注释
- 提交前务必彻底测试

### 知识产权
- 原创内容由作者所有
- 该项目使用教育许可证
- 尊重现有的版权
- 在需要时提供出处说明

## 获取帮助

- **问题**：在 GitHub 问题上进行讨论
- **一般帮助**：检查现有文件
- **开发帮助**：回顾类似的例子
- **代码审查**：PR 中的标签维护者

## 认可

贡献者得到了认可：
- README.md 贡献者部分
- GitHub 贡献者页面
- 提交历史

## 安全

在提供示例和文档时，请遵循安全的编码规范：

- **永远不要将机密信息或 API 密钥硬编码** - 使用环境变量
- **提醒注意安全影响** - 突出潜在风险
- **使用安全的默认设置** - 默认启用安全功能
- **验证输入数据** - 实施适当的输入验证和清理机制
- **包含安全提示** - 文件安全相关考虑因素

关于安全问题，请参考 [SECURITY.md](SECURITY.md) 了解我们的漏洞报告流程。

## 行为准则

我们致力于打造一个友好且包容的社区。请阅读 [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) 以了解我们的完整社区准则。

简而言之：
- 要尊重与包容
- 礼貌地接受反馈
- 帮助他人学习和成长
- 避免骚扰或歧视
- 向维护人员报告问题

所有参与者都应遵守这一准则，以友善和尊重的态度对待彼此。

## 许可证

通过参与这个项目，你同意你的贡献将遵循 MIT 许可证的授权条款。详情请参阅 [许可证](LICENSE) 文件。

## 有问题吗？

- 检查 [README](README.md)
- 审查 [LEARNING-ROADMAP.md](LEARNING-ROADMAP.md)
- 看看现有的例子
- 开启一个讨论问题

感谢你的贡献！🙏

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/overview
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
