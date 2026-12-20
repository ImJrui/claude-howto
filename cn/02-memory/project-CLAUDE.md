# 项目配置

## 项目概述
- **名称**：电子商务平台
- **技术栈**：Node.js, PostgreSQL, React 18, Docker
- **团队规模**：5 位开发者
- **截止日期**：Q4 2025

## 架构
@docs/architecture.md
@docs/api-standards.md
@docs/database-schema.md

## 开发标准

### 代码风格
- 使用 Prettier 进行格式化
- 使用 ESLint 与 airbnb 配置
- 最大行长度：100 个字符
- 使用 2 个空格缩进

### 命名规范
- **文件**：kebab-case（user-controller.js）
- **班级**：PascalCase (UserService)
- **Functions/Variables**：camelCase (getUserById)
- **常数**：UPPER_SNAKE_CASE (API_BASE_URL)
- **数据库表**：snake_case (user_accounts)

### Git 工作流
- 分支名称：`feature/description` 或 `fix/description`
- 提交消息：遵循常规的提交方式
- 合并前所需的 PR 工作
- 所有 CI/CD 检查都必须通过
- 至少需要 1 项批准

### 测试要求
- 最低 80% 的代码覆盖率
- 所有关键路径都必须有测试
- 使用 Jest 进行单元测试
- 使用 Cypress 进行 E2E 测试
- 测试文件名称：`*.test.ts` 或 `*.spec.ts`

### API 标准
- 只有友好的端点
- JSON 请求/响应
- 正确使用 HTTP 状态码
- 版本 API 端点：`/api/v1/`
- 用示例记录所有端点

### 数据库
- 使用迁移来处理模式变更
- 永远不要将凭据硬编码
- 使用连接池
- 在开发阶段启用查询日志功能
- 需要定期备份

### 部署
- 基于 Docker 的部署
- Kubernetes 调度
- 蓝绿部署策略
- 故障时自动回退
- 数据库迁移在部署之前进行

## 常用命令

| 命令 | 用途 |
|---------|---------|
| `npm run dev` | 开始开发服务器 |
| `npm test` | 运行测试套件 |
| `npm run lint` | 检查代码风格 |
| `npm run build` | 用于生产制造 |
| `npm run migrate` | 运行数据库迁移 |

## 团队联系人
- 技术主管：Sarah Chen (@sarah.chen)
- 产品经理：迈克·约翰逊 (@mike.j)
- DevOps: 亚历克斯·金 (@alex.k)

## 已知问题及解决方案
- 高峰时段 PostgreSQL 连接池限制为 20 个
- 解决方案：实施查询排队机制
- Safari 14 与异步生成器的兼容问题
- 解决方案：使用 Babel 转译器

## 相关项目
- 分析仪表板：`/projects/analytics`
- 移动应用：`/projects/mobile`
- 管理面板：`/projects/admin`

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/memory
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
