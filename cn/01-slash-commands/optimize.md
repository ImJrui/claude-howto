---
description: "Analyze code for performance issues and suggest optimizations — 分析代码中的性能问题并给出优化建议。"
---

# 代码优化

请按以下优先级检查提供的代码：

1. **性能瓶颈** - 找出时间复杂度为 O(n²) 的操作和低效循环
2. **内存泄漏** - 查找未释放的资源和循环引用
3. **算法改进** - 推荐更合适的算法或数据结构
4. **可以使用缓存的地方** - 找出重复计算
5. **并发问题** - 查找竞态条件或线程问题

请在回复中包含以下信息：
- 问题严重程度（严重、高、中、低）
- 问题在代码中的位置
- 解析
- 推荐的修复方案及代码示例

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/commands
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
