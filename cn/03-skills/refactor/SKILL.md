---
name: refactor
description: "Systematic code refactoring based on Martin Fowler's methodology. Use when users ask to refactor code, improve code structure, reduce technical debt, clean up legacy code, eliminate code smells, or improve code maintainability. This skill guides through a phased approach with research, planning, and safe incremental implementation. — 依据 Martin Fowler 的方法系统地重构代码。用户希望重构代码、改进代码结构、减少技术债、清理遗留代码、消除代码异味或提高可维护性时使用。本技能引导用户分阶段完成调研、规划和安全的增量实施。"
---

# Code Refactoring Skill · 代码重构技能

A systematic approach to refactoring code based on Martin Fowler's *Refactoring: Improving the Design of Existing Code* (2nd Edition). This skill emphasizes safe, incremental changes backed by tests.<br>本技能基于 Martin Fowler 的 *Refactoring: Improving the Design of Existing Code*（第 2 版），提供一套系统化的代码重构方法。它强调在测试的保护下，安全地进行小步修改。

> "Refactoring is the process of changing a software system in such a way that it does not alter the external behavior of the code yet improves its internal structure." — Martin Fowler<br>“重构是在不改变代码外部行为的前提下，改进软件系统内部结构的过程。” —— Martin Fowler

## Core Principles · 核心原则

1. **Behavior Preservation / 保持行为不变**：External behavior must remain unchanged / 外部行为必须保持不变
2. **Small Steps / 小步前进**：Make tiny, testable changes / 进行微小的、可测试的修改
3. **Test-Driven / 测试驱动**：Tests are the safety net / 测试就是安全网
4. **Continuous / 持续改进**：Refactoring is ongoing, not a one-time event / 重构需要持续进行
5. **Collaborative / 协作**：User approval required at each phase / 每个阶段都需要用户批准

## Workflow Overview · 工作流概览

```
Phase 1: Research & Analysis — 阶段 1：调研与分析
    ↓
Phase 2: Test Coverage Assessment — 阶段 2：评估测试覆盖率
    ↓
Phase 3: Code Smell Identification — 阶段 3：识别代码异味
    ↓
Phase 4: Refactoring Plan Creation — 阶段 4：制订重构计划
    ↓
Phase 5: Incremental Implementation — 阶段 5：逐步实施
    ↓
Phase 6: Review & Iteration — 阶段 6：审查与迭代
```

---

## Phase 1: Research & Analysis · 阶段 1：研究与分析

### Objectives · 目标
- Understand the codebase structure and purpose / 了解代码库的结构与目的
- Identify the scope of refactoring / 确定重构的范围
- Gather context about business requirements / 收集有关业务需求的上下文

### Questions to Ask User · 向用户提问的问题
Before starting, clarify / 开始之前，先明确：

1. **Scope / 作用范围**：Which files/modules/functions need refactoring? / 哪些文件/模块/函数需要重构？
2. **Goals / 目标**：What problems are you trying to solve? (readability, performance, maintainability)<br>你试图解决哪些问题？（可读性、性能、可维护性）
3. **Constraints / 限制条件**：Are there any areas that should NOT be changed? / 有没有某些地方是不应该被改变的？
4. **Timeline pressure / 时间压力**：Is this blocking other work? / 这是在阻碍其他工作吗？
5. **Test status / 测试状态**：Do tests exist? Are they passing? / 有测试吗？它们通过了吗？

### Actions · 操作
- [ ] Read and understand the target code / 阅读并理解目标代码
- [ ] Identify dependencies and integrations / 识别依赖关系和集成情况
- [ ] Document current architecture / 记录当前架构
- [ ] Note any existing technical debt markers (TODOs, FIXMEs)<br>注意任何存在的技术债务标记（TODO、FIXME）

### Output · 输出
Present findings to user / 向用户展示当前结果：
- Code structure summary / 代码结构总结
- Identified problem areas / 已识别的问题领域
- Initial recommendations / 初步建议
- **Request approval to proceed / 请求批准继续进行**

---

## Phase 2: Test Coverage Assessment · 阶段 2：测试覆盖率评估

### Why Tests Matter · 为什么测试很重要
> "Refactoring without tests is like driving without a seatbelt." — Martin Fowler<br>“没有测试就重构，就像开车不系安全带。” —— Martin Fowler

Tests are the **key enabler** of safe refactoring. Without them, you risk introducing bugs.<br>测试是安全重构的**关键保障**。没有测试，就有可能引入错误。

### Assessment Steps · 评估步骤

1. **Check for existing tests / 检查现有的测试**
   ```bash
   # Look for test files — 查找测试文件
   find . -name "*test*" -o -name "*spec*" | head -20
   ```

2. **Run existing tests / 运行现有测试**
   ```bash
   # JavaScript/TypeScript
   npm test

   # Python
   pytest -v

   # Java
   mvn test
   ```

3. **Check coverage (if available) / 检查覆盖情况（如有）**
   ```bash
   # JavaScript
   npm run test:coverage

   # Python
   pytest --cov=.
   ```

### Decision Point: Ask User · 决策点：询问用户

**If tests exist and pass / 如果测试存在且通过**：
- Proceed to Phase 3 / 进入第三阶段

**If tests are missing or incomplete / 如果测试缺失或不完整**：
Present options / 向用户提供以下选项：
1. Write tests first (recommended) / 先编写测试（推荐做法）
2. Add tests incrementally during refactoring / 在重构过程中逐步添加测试
3. Proceed without tests (risky - requires user acknowledgment)<br>在没有测试的情况下继续（有风险，须经用户确认）

**If tests are failing / 如果测试失败**：
- STOP. Fix failing tests before refactoring / 停止。在重构之前先修复有问题的测试
- Ask user: Should we fix tests first? / 询问用户：我们应该先修复测试吗？

### Test Writing Guidelines (if needed) · 测试编写指南（如需要）

For each function being refactored, ensure tests cover:<br>对于每个需要重构的函数，确保测试能够覆盖：
- Happy path (normal operation) / 正常路径（正常运行）
- Edge cases (empty inputs, null, boundaries) / 边界情况（空输入、null、边界）
- Error scenarios (invalid inputs, exceptions) / 错误场景（无效输入、异常）

Use the "red-green-refactor" cycle / 使用“红绿重构”循环：
1. Write failing test (red) / 编写一个会失败的测试（红色）
2. Make it pass (green) / 让它通过（绿色）
3. Refactor / 重构

---

## Phase 3: Code Smell Identification · 阶段 3：识别代码异味

### What Are Code Smells? · 什么是代码异味？
Symptoms of deeper problems in code. They're not bugs, but indicators that the code could be improved.<br>代码中存在更严重问题的症状。这些并非错误，而是表明代码有待改进的迹象。

### Common Code Smells to Check · 需要检查的常见代码问题

See the complete catalog / 查看完整目录：[references/code-smells.md](references/code-smells.md)

#### Quick Reference · 速查表

| Smell / 异味 | Signs / 典型表现 | Impact / 影响 |
|-------|-------|--------|
| **过长函数（Long Method）** | Methods > 30-50 lines / 方法 > 30-50 行 | Hard to understand, test, maintain / 难以理解、测试和维护 |
| **Duplicated Code / 重复代码** | Same logic in multiple places / 同样的逻辑出现在多个地方 | Bug fixes needed in multiple places / 多个地方需要修复漏洞 |
| **过大的类（Large Class）** | Class with too many responsibilities / 类承担的职责过多 | Violates Single Responsibility / 违反单一职责原则 |
| **依恋情结（Feature Envy）** | Method uses another class's data more / 该方法使用其他类的数据 | Poor encapsulation / 封装不良 |
| **基本类型偏执（Primitive Obsession）** | Overuse of primitives instead of objects / 过度使用基本类型来表示本可以封装成对象的数据 | Missing domain concepts / 缺少明确的领域概念 |
| **过长参数列表（Long Parameter List）** | Methods with 4+ parameters / 包含 4 个以上参数的方法 | Hard to call correctly / 很难正确调用 |
| **数据泥团（Data Clumps）** | Same data items appearing together / 同一组数据反复一起出现 | Missing abstraction / 缺失的抽象 |
| **过多的 switch 语句（Switch Statements）** | Complex switch/if-else chains / 复杂的 switch 或 if-else 链 | Hard to extend / 难以扩展 |
| **夸夸其谈的通用性（Speculative Generality）** | Code "just in case" / “以防万一”的代码 | Unnecessary complexity / 不必要的复杂性 |
| **死代码（Dead Code）** | Unused code / 未使用的代码 | Confusion, maintenance burden / 混乱，维护负担 |

### Analysis Steps · 分析步骤

1. **Automated Analysis** (if scripts available) / **自动化分析**（如果有脚本的话）
   ```bash
   python scripts/detect-smells.py <file>
   ```

2. **Manual Review / 人工审查**
   - Walk through code systematically / 系统地浏览代码
   - Note each smell with location and severity / 记录每种异味的位置和严重程度
   - Categorize by impact (Critical/High/Medium/Low)<br>按影响程度分类（关键/高/中/低）

3. **Prioritization / 优先级排序**
   Focus on smells that: / 优先处理符合以下条件的代码异味。
   - Block current development / 阻碍当前开发工作
   - Cause bugs or confusion / 容易引发缺陷或造成混淆
   - Affect most-changed code paths / 影响修改最频繁的代码路径

### Output: Smell Report · 输出：异味报告

Present to user / 呈现给用户：
- List of identified smells with locations / 已识别的异味清单及位置
- Severity assessment for each / 每种的严重程度评估
- Recommended priority order / 推荐的优先顺序
- **Request approval on priorities / 请求对优先级进行审批**

---

## Phase 4: Refactoring Plan Creation · 阶段 4：制定重构计划

### Selecting Refactorings · 选择重构操作

For each smell, select an appropriate refactoring from the catalog.<br>对于每种异味，从目录中选择合适的重构方案。

See the complete catalog / 查看完整目录：[references/refactoring-catalog.md](references/refactoring-catalog.md)

#### Smell-to-Refactoring Mapping · 异味与重构映射

| Code Smell / 代码异味 | Recommended Refactoring(s) / 推荐的重构方案 |
|------------|---------------------------|
| 过长函数（Long Method） | Extract Method, Replace Temp with Query / 提炼函数、以查询取代临时变量 |
| Duplicated Code / 重复代码 | Extract Method, Pull Up Method, Form Template Method / 提炼函数、函数上移、塑造模板函数 |
| 过大的类（Large Class） | Extract Class, Extract Subclass / 提炼类，提取子类 |
| 依恋情结（Feature Envy） | Move Method, Move Field / 移动方法，移动字段 |
| 基本类型偏执（Primitive Obsession） | Replace Primitive with Object, Replace Type Code with Class<br>以对象取代基本类型、以类取代类型码 |
| 过长参数列表（Long Parameter List） | Introduce Parameter Object, Preserve Whole Object / 引入参数对象，保留完整对象 |
| 数据泥团（Data Clumps） | Extract Class, Introduce Parameter Object / 提炼类，引入参数对象 |
| 过多的 switch 语句（Switch Statements） | 以多态取代条件表达式（Replace Conditional with Polymorphism） |
| 夸夸其谈的通用性（Speculative Generality） | Collapse Hierarchy, Inline Class, Remove Dead Code / 折叠层级，内联类，移除死代码 |
| 死代码（Dead Code） | Remove Dead Code / 删除死代码 |

### Plan Structure · 计划结构

Use the template / 使用模板：[templates/refactoring-plan.md](templates/refactoring-plan.md).

For each refactoring / 对于每一次重构：
1. **Target / 目标**：What code will change / 哪些代码会发生变化
2. **Smell / 异味**：What problem it addresses / 它解决了什么问题？
3. **Refactoring / 重构**：Which technique to apply / 应采用哪种技术
4. **Steps / 步骤**：Detailed micro-steps / 拆分后的详细步骤
5. **Risks / 风险**：What could go wrong / 可能出现哪些问题
6. **Rollback / 回退**：How to undo if needed / 如果需要，如何取消操作

### Phased Approach · 分阶段策略

**CRITICAL / 关键要求**：Introduce refactoring gradually in phases. / 分阶段逐步实施重构。

**Phase A: Quick Wins** (Low risk, high value)<br>**阶段 A：快速成果**（低风险，高价值）
- Rename variables for clarity / 为了清晰起见，给变量重新命名
- Extract obvious duplicate code / 提取明显的重复代码
- Remove dead code / 删除死代码

**Phase B: Structural Improvements** (Medium risk)<br>**阶段 B：结构改进**（中等风险）
- Extract methods from long functions / 从长函数中提取方法
- Introduce parameter objects / 引入参数对象
- Move methods to appropriate classes / 将方法移至适当的类中

**Phase C: Architectural Changes** (Higher risk)<br>**阶段 C：架构调整**（风险更高）
- Replace conditionals with polymorphism / 用多态性替换条件语句
- Extract classes / 提炼类
- Introduce design patterns / 引入设计模式

### Decision Point: Present Plan to User · 决策点：向用户展示当前计划

Before implementation / 实施前：
- Show complete refactoring plan / 展示完整的重构计划
- Explain each phase and its risks / 说明每个阶段及其风险
- Get explicit approval for each phase / 获取每个阶段的明确批准
- **Ask / 询问**："Should I proceed with Phase A?" / “我应该继续进行阶段 A 吗？”

---

## Phase 5: Incremental Implementation · 阶段 5：增量实施

### The Golden Rule · 黄金法则
> "Change → Test → Green? → Commit → Next step"<br>“修改 → 测试 → 通过？ → 提交 → 下一步”

### Implementation Rhythm · 实施节奏

For each refactoring step / 对于每一个重构步骤：

1. **Pre-check / 预检查**
   - Tests are passing (green) / 测试通过（绿色）
   - Code compiles / 代码可以编译了

2. **Make ONE small change / 只做一项小改动**
   - Follow the mechanics from the catalog / 按照目录中的说明来操作
   - Keep changes minimal / 尽量减少改动

3. **Verify / 验证**
   - Run tests immediately / 立即运行测试
   - Check for compilation errors / 检查编译错误

4. **If tests pass (green) / 如果测试通过（绿色）**
   - Commit with descriptive message / 提交并附上描述性消息
   - Move to next step / 进入下一步

5. **If tests fail (red) / 如果测试失败（红色）**
   - STOP immediately / 立即停止
   - Undo the change / 撤销更改
   - Analyze what went wrong / 分析出了什么问题
   - Ask user if unclear / 若有疑问，请向用户确认

### Commit Strategy · 提交策略

Each commit should be / 每个提交都应该是：
- **Atomic / 原子**：One logical change / 一项独立的逻辑修改
- **Reversible / 可逆的**：Easy to revert / 容易恢复
- **Descriptive / 描述性**：Clear commit message / 清晰的提交信息

Example commit messages / 示例提交消息：
```
refactor: Extract calculateTotal() from processOrder() — 从 processOrder() 中提取 calculateTotal()
refactor: Rename 'x' to 'customerCount' for clarity — 将 x 重命名为 customerCount，使含义更清楚
refactor: Remove unused validateOldFormat() method — 移除未使用的 validateOldFormat() 方法
```

### Progress Reporting · 进展报告

After each sub-phase, report to user: / 每个子阶段结束后，向用户报告：
- Changes made / 所做的更改
- Tests still passing? / 测试仍然通过？
- Any issues encountered / 遇到的任何问题
- **Ask / 询问**："Continue with next batch?" / “继续处理下一批吗？”

---

## Phase 6: Review & Iteration · 阶段 6：回顾与迭代

### Post-Refactoring Checklist · 重构后检查清单

- [ ] All tests passing / 所有测试均通过
- [ ] No new warnings/errors / 没有新的警告/错误
- [ ] Code compiles successfully / 代码编译成功
- [ ] Behavior unchanged (manual verification) / 行为未改变（人工验证）
- [ ] Documentation updated if needed / 如有需要，更新文档
- [ ] Commit history is clean / 提交记录干净

### Metrics Comparison · 指标对比

Run complexity analysis before and after: / 在重构前后分别分析复杂度：
```bash
python scripts/analyze-complexity.py <file>
```

Present improvements / 展示改进效果：
- Lines of code change / 代码行数变化
- Cyclomatic complexity change / 圈复杂度变化
- Maintainability index change / 可维护性指数变化

### User Review · 请用户审阅

Present final results / 呈现最终结果：
- Summary of all changes / 所有更改的汇总
- Before/after code comparison / 前后代码对比
- Metrics improvements / 指标提升
- Remaining technical debt / 剩余的技术债务
- **Ask / 询问**："Are you satisfied with these changes?" / “你对这些改变满意吗？”

### Next Steps · 后续步骤

Discuss with user / 与用户讨论：
- Additional smells to address? / 还有哪些异味需要处理？
- Schedule follow-up refactoring? / 安排后续重构工作？
- Apply similar changes elsewhere? / 在其他地方也应用类似的修改吗？

---

## Important Guidelines · 重要指南

### When to STOP and Ask · 何时停止并询问

Always pause and consult user when / 遇到以下情况时，先暂停并向用户确认：
- Unsure about business logic / 不确定业务逻辑
- Change might affect external APIs / 变化可能会影响外部 API
- Test coverage is inadequate / 测试覆盖率不足
- Significant architectural decision needed / 需要做出重要的架构决策
- Risk level increases / 风险等级上升
- You encounter unexpected complexity / 遇到意料之外的复杂情况

### Safety Rules · 安全规则

1. **Never refactor without tests** (unless user explicitly acknowledges risk)<br>**未经测试绝不进行重构**（除非用户明确承认风险）
2. **Never make big changes** - break into tiny steps<br>**避免大幅改动**，把改动拆成小步骤
3. **Never skip the test run** after each change / 每次修改后都必须运行测试
4. **Never continue if tests fail** - fix or rollback first<br>**如果测试失败，切勿继续操作** - 先修复或回滚
5. **Never assume** - when in doubt, ask / **切勿妄下结论** - 有疑问时，就询问

### What NOT to Do · 不可做的事情

- Don't combine refactoring with feature additions / 不要将重构与功能添加混在一起
- Don't refactor during production emergencies / 在生产紧急状况时不要进行重构
- Don't refactor code you don't understand / 不要重构你不理解的代码
- Don't over-engineer - keep it simple / 不要过度设计——保持简单即可
- Don't refactor everything at once / 不要一下子把所有东西都重构

---

## Quick Start Example · 快速启动示例

### Scenario: Long Method with Duplication · 场景：包含重复代码的长方法

**Before / 修改前**：
```javascript
function processOrder(order) {
  // 150 lines of code with: — 共 150 行代码，包含以下问题
  // - Duplicated validation logic — 重复的校验逻辑
  // - Inline calculations — 内联计算
  // - Mixed responsibilities — 职责混杂
}
```

**Refactoring Steps / 重构步骤**：

1. **Ensure tests exist** for processOrder()<br>确保有针对 processOrder() 的测试
2. **Extract** validation into validateOrder()<br>将校验逻辑提取到 validateOrder() 中
3. **Test** - should pass / **测试** - 应该通过
4. **Extract** calculation into calculateOrderTotal()<br>将计算逻辑提取到 calculateOrderTotal()
5. **Test** - should pass / **测试** - 应该通过
6. **Extract** notification into notifyCustomer()<br>将通知逻辑提取到 notifyCustomer() 中
7. **Test** - should pass / **测试** - 应该通过
8. **Review** - processOrder() now orchestrates 3 clear functions<br>**检查结果**。现在 processOrder() 负责协调三个职责清晰的函数

**After / 修改后**：
```javascript
function processOrder(order) {
  validateOrder(order);
  const total = calculateOrderTotal(order);
  notifyCustomer(order, total);
  return { order, total };
}
```

---

## References · 参考资料

- [Code Smells Catalog / 代码异味目录](references/code-smells.md) — Complete list of code smells / 代码异味完整列表
- [Refactoring Catalog / 重构手法目录](references/refactoring-catalog.md) — Refactoring techniques / 重构技术
- [Refactoring Plan Template / 重构计划模板](templates/refactoring-plan.md) — Planning template / 规划模板

## Scripts · 脚本

- `scripts/analyze-complexity.py` — Analyze code complexity metrics / 分析代码复杂度指标
- `scripts/detect-smells.py` — Automated smell detection / 自动化异味检测

## Version History · 版本历史

- v1.0.0 (2025-01-15) Initial release with Fowler methodology, phased approach, user consultation points / 首次发布，采用 Fowler 方法论和分阶段实施方式，包含用户咨询环节

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
