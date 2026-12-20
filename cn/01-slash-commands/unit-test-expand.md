---
name: unit-test-expand
description: "Increase test coverage by targeting untested branches and edge cases — 针对未测试的分支和边界情况补充测试，提高测试覆盖率。"
---

# 扩展单元测试

扩展符合项目测试框架的现有单元测试：

1. **分析覆盖情况**：运行覆盖报告以识别未测试的分支、边缘情况以及覆盖度低的区域
2. **识别差距**：审查逻辑分支、错误路径、边界条件以及空/空值输入的代码
3. 使用项目的框架编写测试：
   - Jest/Vitest/Mocha (JavaScript/TypeScript)
   - pytest/unittest（Python）
   - 去测试/使用 testify（Go）
   - Rust 测试框架（Rust）
4. **针对特定场景**：
   - 错误处理和异常
   - 边界值（最小值/最大值、空值、null）
   - 边缘情况和特殊情况
   - 状态转换与副作用
5. **验证改进情况**：再次运行覆盖测试，确认有可测量的提升

仅提供新的测试代码块。遵循现有的测试模式和命名规范。

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/commands
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
