# Code Review Finding Template · 代码审查问题记录模板

Use this template when documenting each issue found during code review.<br>用此模板逐项记录代码审查中发现的问题。

---

## Issue: [TITLE] · 问题：[TITLE]

### Severity · 严重程度
- [ ] Critical (blocks deployment) / 严重（阻止部署）
- [ ] High (should fix before merge) / 高（应在合并前修正）
- [ ] Medium (should fix soon) / 中（应尽快修复）
- [ ] Low (nice to have) / 低（可选改进）

### Category · 类别
- [ ] Security / 安全
- [ ] Performance / 性能
- [ ] Code Quality / 代码质量
- [ ] Maintainability / 可维护性
- [ ] Testing / 测试
- [ ] Design Pattern / 设计模式
- [ ] Documentation / 文档

### Location · 位置
**File / 文件**：`src/components/UserCard.tsx`

**Lines / 行号**：45-52

**Function/Method / 函数或方法**：`renderUserDetails()`

### Issue Description · 问题描述

**What / 内容**：Describe what the issue is. / 描述问题是什么。

**Why it matters / 为什么重要**：Explain the impact and why this needs to be fixed.<br>说明其影响以及为何需要解决这一问题。

**Current behavior / 当前行为**：Show the problematic code or behavior. / 展示有问题的代码或行为。

**Expected behavior / 预期行为**：Describe what should happen instead. / 描述正确的行为。

### Code Example · 代码示例

#### Current (Problematic) · 当前代码（存在问题）

```typescript
// Shows the N+1 query problem — 展示 N+1 查询问题
const users = fetchUsers();
users.forEach(user => {
  const posts = fetchUserPosts(user.id); // Query per user! — 每个用户都要单独查询一次！
  renderUserPosts(posts);
});
```

#### Suggested Fix · 建议修复方案

```typescript
// Optimized with JOIN query — 用 JOIN 查询优化
const usersWithPosts = fetchUsersWithPosts();
usersWithPosts.forEach(({ user, posts }) => {
  renderUserPosts(posts);
});
```

### Impact Analysis · 影响分析

| Aspect / 方面 | Impact / 影响 | Severity / 严重程度 |
|--------|--------|----------|
| Performance / 性能 | 100+ queries for 20 users / 20 个用户共 100+ 次查询 | High / 高 |
| User Experience / 用户体验 | Slow page load / 页面加载速度慢 | High / 高 |
| Scalability / 可扩展性 | Breaks at scale / 规模扩大后会失效 | Critical / 严重 |
| Maintainability / 可维护性 | Hard to debug / 难以调试 | Medium / 中 |

### Related Issues · 相关问题

- Similar issue in `AdminUserList.tsx` line 120<br>`AdminUserList.tsx` 行 120 处存在类似问题
- Related PR: #456 / 相关 PR：#456
- Related issue: #789 / 相关问题：#789

### Additional Resources · 更多资源

- [N+1 Query Problem / N+1 查询问题](https://en.wikipedia.org/wiki/N%2B1_problem)
- [Database Join Documentation / 数据库 JOIN 文档](https://docs.example.com/joins)

### Reviewer Notes · 审查者备注

- This is a common pattern in this codebase / 这是该代码库中的常见模式
- Consider adding this to the code style guide / 考虑将其加入代码风格指南中
- Might be worth creating a helper function / 或许值得创建一个辅助函数

### Author Response (for feedback) · 作者回应（用于反馈）

*To be filled by the code author:* / *由代码作者填写：*

- [ ] Fix implemented in commit: `abc123` / 提交中实现的修复：`abc123`
- [ ] Fix status: Complete / In Progress / Needs Discussion<br>状态确定：已完成 / 进行中 / 需讨论
- [ ] Questions or concerns: (describe) / 问题或疑虑： (描述)

---

## Finding Statistics (for Reviewer) · 问题统计（供审查者使用）

When reviewing multiple findings, track: / 审查发现多个问题时，请记录以下数据。

- **Total Issues Found / 发现的总问题数**：X
- **Critical / 严重**：X
- **High / 高**：X
- **Medium / 中**：X
- **Low / 低**：X

**Recommendation / 建议**：✅ Approve / ⚠️ Request Changes / 🔄 Needs Discussion<br>✅ 批准 / ⚠️ 请求修改 / 🔄 需要讨论

**Overall Code Quality / 整体代码质量**：1-5 stars / 1-5 星

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
