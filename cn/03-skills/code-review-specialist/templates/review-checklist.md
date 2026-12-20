# Code Review Checklist · 代码审查检查清单

## Security Checklist · 安全检查清单
- [ ] No hardcoded credentials or secrets / 没有硬编码的凭据或秘密信息
- [ ] Input validation on all user inputs / 验证所有用户输入
- [ ] SQL injection prevention (parameterized queries) / SQL 注入预防（参数化查询）
- [ ] CSRF protection on state-changing operations / 状态变更操作中的 CSRF 保护
- [ ] XSS prevention with proper escaping / 通过正确的转义技术防止 XSS 攻击
- [ ] Authentication checks on protected endpoints / 访问受保护端点时验证身份
- [ ] Authorization checks on resources / 检查资源访问权限
- [ ] Secure password hashing (bcrypt, argon2) / 安全的密码哈希（bcrypt、argon2）
- [ ] No sensitive data in logs / 日志中没有敏感数据
- [ ] HTTPS enforced / 强制使用 HTTPS

## Performance Checklist · 性能检查清单
- [ ] No N+1 queries / 没有 N+1 次查询
- [ ] Appropriate use of indexes / 合理使用索引
- [ ] Caching implemented where beneficial / 在能提高性能时使用缓存
- [ ] No blocking operations on main thread / 主线程上没有阻塞操作
- [ ] Async/await used correctly / 正确使用 async/await
- [ ] Large datasets paginated / 大型数据集分页显示
- [ ] Database connections pooled / 使用数据库连接池
- [ ] Regular expressions optimized / 优化后的正则表达式
- [ ] No unnecessary object creation / 不要创建不必要的对象
- [ ] Memory leaks prevented / 已排除内存泄漏

## Quality Checklist · 质量检查清单
- [ ] Functions < 50 lines / 每个函数少于 50 行
- [ ] Clear variable naming / 清晰的变量命名
- [ ] No duplicate code / 无重复代码
- [ ] Proper error handling / 正确的错误处理
- [ ] Comments explain WHY, not WHAT / 注释解释的是原因，而非事情本身
- [ ] No console.logs in production / 生产环境中没有 console.log
- [ ] Type checking (TypeScript/JSDoc) / 类型检查（TypeScript/JSDoc）
- [ ] SOLID principles followed / 遵循了 SOLID 原则
- [ ] Design patterns applied correctly / 正确应用了设计模式
- [ ] Self-documenting code / 代码本身清晰易懂

## Testing Checklist · 测试检查清单
- [ ] Unit tests written / 编写了单元测试
- [ ] Edge cases covered / 涵盖了边缘情况
- [ ] Error scenarios tested / 测试了错误场景
- [ ] Integration tests present / 已编写集成测试
- [ ] Coverage > 80% / 测试覆盖率 > 80%
- [ ] No flaky tests / 没有时好时坏的测试
- [ ] Mock external dependencies / 模拟外部依赖项
- [ ] Clear test names / 清晰的测试名称

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
