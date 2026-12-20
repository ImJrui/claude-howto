<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../../resources/logos/claude-howto-logo.svg">
</picture>

# PR 审查插件

完成包含安全、测试和文档检查在内的 PR 审查流程。

## 功能

✅ 安全分析
✅ 测试覆盖度检查
✅ 文件验证
✅ 代码质量评估
✅ 分析对性能的影响。

## 安装

```bash
claude --plugin-dir ./07-plugins/pr-review
```

在加载插件之前先检查它：

```bash
claude plugin validate ./07-plugins/pr-review
```

## 包含的内容

```text
pr-review/
├── .claude-plugin/
│   └── plugin.json      # "name": "pr-review" sets the command prefix — 设置命令前缀
├── commands/            # each file becomes /pr-review:<file> — 每个文件对应一条带插件前缀的命令
├── agents/
├── hooks/
│   ├── hooks.json       # registers pre-review.js — 注册 pre-review.js
│   └── pre-review.js
└── .mcp.json            # GitHub MCP server — GitHub MCP 服务器
```

### 斜杠命令

插件命令以插件 `name` 为前缀，从 `plugin.json` 开始编号：

- `/pr-review:review-pr` - 全面 PR 审查
- `/pr-review:check-security` - 以安全为重点的审查
- `/pr-review:check-tests` - 测试覆盖度分析

### 子代理
- `security-reviewer` - 安全漏洞检测
- `test-checker` - 测试覆盖度分析
- `performance-analyzer` - 性能影响评估

### MCP 服务器

`.mcp.json` 声明有一个服务器，`github`：GitHub 的官方 MCP 服务器（`ghcr.io/github/github-mcp-server`），以只读模式通过 Docker 运行。该镜像被固定在 [v2.1.0 发布](https://github.com/github/github-mcp-server/releases/tag/v2.1.0) 上；在 `.mcp.json` 中修改标签即可进行升级。在 `/mcp` 中则显示为 `plugin:pr-review:github`。

### 钩子

在 `UserPromptExpansion` 事件发生时，`hooks/hooks.json` 会记录 `pre-review.js`，同时还有用于处理上述三种命令的匹配器。该匹配器能够接受 `pr-review:review-pr`（即 `command_name` Claude Code 2.1.322 所发送的插件命令）以及纯形式的 `review-pr`。当你输入其中任意一个时，就会触发相应的操作：

- 当当前目录不是 git 仓库时，会阻止该命令执行（退出码为 2）
- 否则会向 Claude 的上下文中添加当前分支信息（或者说明 HEAD 已分离，或者说明仓库目前没有提交记录），以及关于未提交更改的说明
- 在简单的仓库中（或位于 `.git` 内部），只添加一条说明：没有可审查的工作树

## 用法

### 基础 PR 审核
```text
/pr-review:review-pr
```

### 仅进行安全检查
```text
/pr-review:check-security
```

### 测试覆盖检查
```text
/pr-review:check-tests
```

## 要求

- Claude Code 2.1+
- Node.js （运行钩子脚本）
- Docker（运行 GitHub MCP 服务器）
- 一个 GitHub 个人访问令牌
- Git 仓库

## 配置

启动 Claude Code 前，先设置 GitHub 访问令牌：
```bash
export GITHUB_TOKEN="your_github_token"
```

`.mcp.json` 会以 `GITHUB_PERSONAL_ACCESS_TOKEN` 的名称将其传给服务器，服务器会读取这个变量。运行 `/mcp` 可检查 `plugin:pr-review:github` 是否已连接。

## 工作流示例

```text
User: /pr-review:review-pr

Claude:
1. pre-review hook checks the git repository and adds the branch to context
2. Fetches PR data via GitHub MCP
3. Delegates security review to security-reviewer subagent
4. Delegates testing to test-checker subagent
5. Delegates performance to performance-analyzer subagent
6. Synthesizes all findings
7. Provides comprehensive review report

Result:
✅ Security: No critical issues found
⚠️  Testing: Coverage is 65%, recommend 80%+
✅ Performance: No significant impact
📝 Recommendations: Add tests for edge cases
```

---

**最后更新**：2026 年 10 月 18 日
**Claude Code 版本**：2.1.302
**参考来源**：
- https://code.claude.com/docs/en/plugins
- https://github.com/anthropics/claude-code/releases/tag/v2.1.131
- https://github.com/anthropics/claude-code/releases/tag/v2.1.138
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/plugins/cli-reference
- https://code.claude.com/docs/en/plugins/install
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
