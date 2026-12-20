<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../../resources/logos/claude-howto-logo.svg">
</picture>

# 文档插件

为你的项目生成和维护全面的文档。

## 功能

✅ API 文档生成
✅ README 文档的创建与更新
✅ 文档同步
✅ 代码注释优化
✅ 生成示例

## 安装

```bash
claude --plugin-dir ./07-plugins/documentation
```

在加载插件之前先检查它：

```bash
claude plugin validate ./07-plugins/documentation
```

## 包含的内容

### 斜杠命令

插件命令以插件 `name` 为前缀，从 `plugin.json` 开始编号：

- `/documentation:generate-api-docs` - 生成 API 文档
- `/documentation:generate-readme` - 创建或更新 README 文件
- `/documentation:sync-docs` - 同步文档与代码变更
- `/documentation:validate-docs` - 验证文件证明

### 子代理
- `api-documenter` - API 文档专家。
- `code-commentator` - 代码注释优化
- `example-generator` - 代码示例创建

### 模板
- `api-endpoint.md` - API 端点文档模板
- `function-docs.md` - 函数文档模板
- `adr-template.md` - 建筑决策记录模板

### MCP 服务器

`.mcp.json` 声明有一个服务器，`github`：GitHub 的官方 MCP 服务器（`ghcr.io/github/github-mcp-server`），以只读模式通过 Docker 运行。该镜像被固定在 [v2.1.0 发布](https://github.com/github/github-mcp-server/releases/tag/v2.1.0) 上；在 `.mcp.json` 中修改标签即可进行升级。在 `/mcp` 中则显示为 `plugin:documentation:github`。

## 用法

### 生成 API 文档
```text
/documentation:generate-api-docs
```

### 创建 README 文件
```text
/documentation:generate-readme
```

### 同步文档
```text
/documentation:sync-docs
```

### 验证文件证明
```text
/documentation:validate-docs
```

## 要求

- Claude Code 2.1+
- Docker 和 GitHub 个人访问令牌（可选，用于 GitHub MCP 服务器）

## 工作流示例

```text
User: /documentation:generate-api-docs

Claude:
1. Scans all API endpoints in /src/api/
2. Delegates to api-documenter subagent
3. Extracts function signatures and JSDoc
4. Organizes by module/endpoint
5. Uses api-endpoint.md template
6. Generates comprehensive markdown docs
7. Includes curl, JavaScript, and Python examples

Result:
✅ API documentation generated
📄 Files created:
   - docs/api/users.md
   - docs/api/auth.md
   - docs/api/products.md
📊 Coverage: 23/23 endpoints documented
```

## 模板使用

### API 端点模板
用于以完整的示例记录 REST API 端点。

### 函数文档模板
用于记录各项功能/方法。

### ADR 模板
用于记录建筑决策。

## 配置

设置用于同步文档的 GitHub 访问令牌：
```bash
export GITHUB_TOKEN="your_github_token"
```

`.mcp.json` 会以 `GITHUB_PERSONAL_ACCESS_TOKEN` 的名称将其传给服务器，服务器会读取这个变量。运行 `/mcp` 可检查 `plugin:documentation:github` 是否已连接。没有令牌时，仍可对本地文件使用这些命令。

## 最佳实践

- 将文档保存在代码附近
- 更新文档以包含代码变更内容
- 包含实际案例
- 定期验证
- 使用模板以确保一致性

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
