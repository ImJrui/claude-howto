# Refactoring Plan Template · 重构计划模板

Use this template to document and track your refactoring effort.<br>使用这个模板来记录和跟踪你的重构工作。

---

## Project Information · 项目信息

| Field / 字段 | Value / 值 |
|-------|-------|
| **Project/Module / 项目或模块** | [Project name / 项目名称] |
| **Target Files / 目标文件** | [List of files to refactor / 需要重构的文件列表] |
| **Date Created / 创建日期** | [Date / 日期] |
| **Author / 作者** | [Name / 姓名] |
| **Status / 状态** | Draft / In Review / Approved / In Progress / Completed<br>草稿/正在审核/已批准/进行中/完成 |

---

## Executive Summary · 执行摘要

### Goals · 目标
- [ ] [Primary goal: e.g., Improve readability of payment processing / 主要目标：例如，提高支付处理的可读性]
- [ ] [Secondary goal: e.g., Reduce code duplication / 次要目标：例如，减少代码重复]
- [ ] [Tertiary goal: e.g., Improve testability / 第三目标：例如，提高可测试性]

### Constraints · 限制条件
- [ ] [Constraint 1: e.g., Cannot change public API / 约束条件 1：例如，无法修改公共 API]
- [ ] [Constraint 2: e.g., Must maintain backward compatibility / 约束条件 2：例如，必须保持向后兼容性]
- [ ] [Constraint 3: e.g., No changes to database schema / 约束条件 3：例如，数据库架构不得更改]

### Risk Level · 风险等级
- [ ] Low - Minor changes, well-tested code / 低风险，小幅修改经过充分测试的代码
- [ ] Medium - Moderate changes, some risk / 中等风险，改动幅度适中
- [ ] High - Significant changes, careful attention needed / 高风险，改动幅度大，需要格外小心

---

## Pre-Refactoring Checklist · 重构前检查清单

### Test Coverage Assessment · 测试覆盖率评估

| Metric / 指标 | Current / 当前 | Target / 目标 | Status / 状态 |
|--------|---------|--------|--------|
| Unit Test Coverage / 单元测试覆盖率 | __%  | ≥80% | |
| Integration Tests / 集成测试 | Yes（是）/ No（否） | Yes / 是 | |
| All Tests Passing / 所有测试均通过 | Yes（是）/ No（否） | Yes / 是 | |

### Required Before Starting · 开始前必须具备的条件
- [ ] All tests passing / 所有测试均通过
- [ ] Code reviewed and understood / 代码已审核并理解
- [ ] Backup/version control in place / 备份/版本控制到位
- [ ] User approval obtained / 获得用户批准

---

## Identified Code Smells · 已识别的代码异味

### Summary · 总结

| # | Smell / 异味 | Location / 位置 | Severity / 严重程度 | Priority / 优先级 |
|---|-------|----------|----------|----------|
| 1 | [e.g., Long Method / 例如，长方法] | [file:line / 文件：行] | High / 高 | P1 |
| 2 | [e.g., Duplicate Code / 例如，重复代码] | [file:line / 文件：行] | Medium / 中 | P2 |
| 3 | [e.g., Feature Envy / 例如，嫉妒特性] | [file:line / 文件：行] | Low / 低 | P3 |

### Detailed Analysis · 详细分析

#### Smell #1: [Name] · 异味 #1：[名称]

**Location / 位置**：`path/to/file.js:45-120`

**Description / 描述**：[Detailed description of the problem / 问题的详细描述]

**Impact / 影响**：
- [Impact 1 / 影响 1]
- [Impact 2 / 影响 2]

**Proposed Solution / 提议解决方案**：[Brief overview of how to fix / 关于如何修复的简要说明]

---

## Refactoring Phases · 重构阶段

### Phase A: Quick Wins (Low Risk) · 阶段 A：快速见效（低风险）

**Objective / 目的**：Simple improvements with immediate value / 简单的改进，立即见效

**Estimated Changes / 预计变化**：[X files, Y methods / X 个文件，Y 个方法]

**User Approval Required / 需要用户批准**：Yes（是）/ No（否）

| # | Task / 任务 | File / 文件 | Refactoring / 重构 | Status / 状态 |
|---|------|------|-------------|--------|
| A1 | Rename variable `x` to `userCount` / 将变量 `x` 更名为 `userCount` | utils.js:15 | 变量改名（Rename Variable） | [ ] |
| A2 | Remove unused `oldHandler()` / 移除未使用的 `oldHandler()` | api.js:89 | Remove Dead Code / 删除死代码 | [ ] |
| A3 | Extract duplicate validation / 提取重复验证内容 | form.js:23,67 | 提炼函数（Extract Method） | [ ] |

**Rollback Plan / 回退计划**：Revert commits A1-A3 / 回退 A1 到 A3 的提交

---

### Phase B: Structural Improvements (Medium Risk) · 阶段 B：结构改进（中等风险）

**Objective / 目的**：Improve code organization and clarity / 改善代码的组织和清晰度

**Estimated Changes / 预计变化**：[X files, Y methods / X 个文件，Y 个方法]

**User Approval Required / 需要用户批准**：Yes / 是

**Dependencies / 依赖关系**：Phase A must be complete / 阶段 A 必须完成

| # | Task / 任务 | File / 文件 | Refactoring / 重构 | Status / 状态 |
|---|------|------|-------------|--------|
| B1 | Extract `calculatePrice()` from long method / 从长方法中提炼 `calculatePrice()` | order.js:45 | 提炼函数（Extract Method） | [ ] |
| B2 | Introduce `OrderDetails` parameter object / 引入 `OrderDetails` 参数对象 | order.js:12 | 引入参数对象（Introduce Parameter Object） | [ ] |
| B3 | Move `formatAddress()` to Address class / 将 `formatAddress()` 搬移到 Address 类 | customer.js:78 | 搬移函数（Move Method） | [ ] |

**Rollback Plan / 回退计划**：Revert to post-Phase-A commit / 回退到阶段 A 完成时的提交

---

### Phase C: Architectural Changes (Higher Risk) · 阶段 C：架构调整（风险更高）

**Objective / 目的**：Address deeper structural issues / 解决更深层次的结构问题

**Estimated Changes / 预计变化**：[X files, Y methods / X 个文件，Y 个方法]

**User Approval Required / 需要用户批准**：Yes / 是

**Dependencies / 依赖关系**：Phases A and B must be complete / 阶段 A 和 B 必须完成

| # | Task / 任务 | File / 文件 | Refactoring / 重构 | Status / 状态 |
|---|------|------|-------------|--------|
| C1 | Replace price switch with polymorphism / 用多态性替换价格切换机制 | pricing.js:30 | 以多态取代条件表达式（Replace Conditional with Polymorphism） | [ ] |
| C2 | Extract `NotificationService` class / 提取 `NotificationService` 类 | user.js:100 | 提炼类（Extract Class） | [ ] |

**Rollback Plan / 回退计划**：Revert to post-Phase-B commit / 回退到阶段 B 完成时的提交

---

## Detailed Refactoring Steps · 详细的重构步骤

### Task [ID]: [Task Name] · 任务 [ID]: [任务名称]

**Smell Addressed / 异味处理**：[Smell name / 异味名称]

**Refactoring Technique / 重构技术**：[Technique name / 技术名称]

**Risk Level / 风险等级**：Low / Medium / High / 低 / 中 / 高

#### Context · 上下文

**Before** (Current State) / **之前**（当前状态）：
```javascript
// Paste current code here — 在此粘贴当前代码
```

**After** (Expected State) / **之后**（预期状态）：
```javascript
// Paste expected code here — 在此粘贴预期代码
```

#### Step-by-Step Mechanics · 逐步机制

1. [ ] **Step 1 / 步骤 1**：[Description / 描述]
   - Test: Run tests after this step / 测试：在此步骤之后运行测试
   - Expected: All tests pass / 预期：所有测试均通过

2. [ ] **Step 2 / 步骤 2**：[Description / 描述]
   - Test: Run tests after this step / 测试：在此步骤之后运行测试
   - Expected: All tests pass / 预期：所有测试均通过

3. [ ] **Step 3 / 步骤 3**：[Description / 描述]
   - Test: Run tests after this step / 测试：在此步骤之后运行测试
   - Expected: All tests pass / 预期：所有测试均通过

#### Verification · 验证

- [ ] All tests passing / 所有测试均通过
- [ ] Behavior unchanged / 行为不变
- [ ] Code compiles / 代码可以编译了
- [ ] No new warnings / 没有新的警告

#### Commit Message · 提交消息
```
refactor: [Describe the refactoring] — [描述本次重构]
```

---

## Progress Tracking · 进度跟踪

### Phase Status · 阶段状态

| Phase / 阶段 | Status / 状态 | Started / 开始 | Completed / 完成 | Tests Passing / 测试通过 |
|-------|--------|---------|-----------|---------------|
| A | Not Started / In Progress / Done / 未开始 / 进行中 / 完成 | | | |
| B | Not Started / In Progress / Done / 未开始 / 进行中 / 完成 | | | |
| C | Not Started / In Progress / Done / 未开始 / 进行中 / 完成 | | | |

### Issues Encountered · 遇到的问题

| # | Issue / 问题 | Resolution / 决议 | Status / 状态 |
|---|-------|------------|--------|
| 1 | [Description / 描述] | [How resolved / 解决程度如何] | Open / Resolved / 打开 / 解决 |

---

## Metrics Comparison · 指标对比

### Before Refactoring · 重构前

| Metric / 指标 | File 1 / 文件 1 | File 2 / 文件 2 | Total / 合计 |
|--------|--------|--------|-------|
| Lines of Code / 代码行数 | | | |
| Cyclomatic Complexity / 圈复杂度 | | | |
| Maintainability Index / 可维护性指数 | | | |
| Number of Methods / 方法数量 | | | |
| Avg Method Length / 平均方法长度 | | | |

### After Refactoring · 重构后

| Metric / 指标 | File 1 / 文件 1 | File 2 / 文件 2 | Total / 合计 | Change / 改变 |
|--------|--------|--------|-------|--------|
| Lines of Code / 代码行数 | | | | |
| Cyclomatic Complexity / 圈复杂度 | | | | |
| Maintainability Index / 可维护性指数 | | | | |
| Number of Methods / 方法数量 | | | | |
| Avg Method Length / 平均方法长度 | | | | |

---

## Post-Refactoring Checklist · 重构后检查清单

- [ ] All tests passing / 所有测试均通过
- [ ] No new warnings or errors / 没有新的警告或错误
- [ ] Code compiles successfully / 代码编译成功
- [ ] Manual verification completed / 手动验证完成
- [ ] Documentation updated (if needed) / 文档已更新（如需要）
- [ ] Code reviewed / 代码审查
- [ ] Metrics improved / 指标得到了改善
- [ ] User sign-off obtained / 已获得用户确认

---

## Lessons Learned · 经验教训

### What Went Well · 哪些做得好
- [Item 1 / 项目 1]
- [Item 2 / 项目 2]

### What Could Be Improved · 还有什么可以改进的地方
- [Item 1 / 项目 1]
- [Item 2 / 项目 2]

### Recommendations for Future · 对未来的建议
- [Item 1 / 项目 1]
- [Item 2 / 项目 2]

---

## Approvals · 批准

| Role / 角色 | Name / 名称 | Date / 日期 | Signature / 签名 |
|------|------|------|-----------|
| Plan Author / 计划作者 | | | |
| Technical Lead / 技术负责人 | | | |
| Product Owner / 产品负责人 | | | |

---

## Appendix · 附录

### A. Related Documentation · A. 相关文件资料
- [Link to relevant docs / 相关文档链接]

### B. Reference Materials · B. 参考资料
- [Link to code smells catalog / 代码异味目录链接]
- [Link to refactoring catalog / 重构目录链接]

### C. Tools Used · C. 使用的工具
- [Testing framework / 测试框架]
- [Linting tools / 清理工具]
- [Complexity analysis tools / 复杂性分析工具]

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
