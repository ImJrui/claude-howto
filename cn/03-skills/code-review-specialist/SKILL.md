---
name: code-review-specialist
description: "Comprehensive code review with security, performance, and quality analysis. Use when users ask to review code, analyze code quality, evaluate pull requests, or mention code review, security analysis, or performance optimization. — 全面审查代码，分析安全性、性能和代码质量。用户要求审查代码、分析代码质量或评估拉取请求，或提及代码审查、安全分析、性能优化时使用。"
---

# Code Review Skill · 代码审查技能

This skill provides comprehensive code review capabilities focusing on:<br>该技能具备全面的代码审查能力，重点在于：

1. **Security Analysis / 安全分析**
   - Authentication/authorization issues / 认证/授权问题
   - Data exposure risks / 数据泄露风险
   - Injection vulnerabilities / 注入漏洞
   - Cryptographic weaknesses / 加密实现中的薄弱环节
   - Sensitive data logging / 敏感数据记录

2. **Performance Review / 性能审查**
   - Algorithm efficiency (Big O analysis) / 算法效率（大 O 分析）
   - Memory optimization / 内存优化
   - Database query optimization / 数据库查询优化
   - Caching opportunities / 可以使用缓存的地方
   - Concurrency issues / 并发问题

3. **Code Quality / 代码质量**
   - SOLID principles / SOLID 原则
   - Design patterns / 设计模式
   - Naming conventions / 命名规范
   - Documentation / 文档
   - Test coverage / 测试覆盖率

4. **Maintainability / 可维护性**
   - Code readability / 代码可读性
   - Function size (should be < 50 lines) / 函数大小（应小于 50 行）
   - Cyclomatic complexity / 圈复杂度
   - Dependency management / 依赖关系管理
   - Type safety / 类型安全

## Reference Files · 参考文件

This skill includes supporting files that you should read when performing reviews:<br>这项技能包括一些辅助文件，在进行审核时应该阅读这些文件：

- **`templates/review-checklist.md`** — Structured checklist covering security, performance, quality, and testing. Read this file and use it as a guide to ensure no category is missed during review.<br>包含安全、性能、质量和测试方面的结构化检查清单。阅读此文件并将其作为指导，以确保在审查过程中不遗漏任何类别。
- **`templates/finding-template.md`** — Standard template for documenting individual findings with severity, location, code examples, and impact analysis. Read this file and use its format when reporting issues.<br>用于记录各项问题的标准模板，包含严重程度、位置、示例及影响分析等内容。在报告问题时，请使用此模板的格式。
- **`scripts/analyze-metrics.py`** — Python script that calculates code metrics (function count, class count, average line length, complexity score). Run this on the file under review to gather quantitative data.<br>这是一个 Python 脚本，用于计算代码指标，包括函数数量、类数量、平均行长度以及复杂度得分。对待审查的文件运行此脚本，以收集定量数据。
- **`scripts/compare-complexity.py`** — Python script that compares cyclomatic and cognitive complexity between two versions of a file. Run this with the before and after versions when reviewing refactoring changes.<br>这是一个 Python 脚本，用于比较文件的两个版本之间的圈复杂度与认知复杂度。在审查重构更改时，对这两个版本运行此脚本即可。

## Review Template · 审查模板

For each piece of code reviewed, provide: / 每次审查代码时，请提供以下内容：

### Summary · 总结
- Overall quality assessment (1-5) / 整体质量评估（1-5）
- Key findings count / 关键问题数量
- Recommended priority areas / 推荐的优先领域

### Critical Issues (if any) · 关键问题（如有）
- **Issue / 问题**：Clear description / 清晰描述
- **Location / 位置**：File and line number / 文件和行号
- **Impact / 影响**：Why this matters / 为什么这很重要
- **Severity / 严重程度**：Critical/High/Medium / 关键/高/中等
- **Fix / 修复方法**：Code example / 代码示例

### Findings by Category · 按类别划分的结果

#### Security (if issues found) · 安全（如发现问题）
List security vulnerabilities with examples / 列出安全漏洞及示例

#### Performance (if issues found) · 性能（若发现问题）
List performance problems with complexity analysis / 列出性能问题及其复杂度分析

#### Quality (if issues found) · 质量（若发现问题）
List code quality issues with refactoring suggestions<br>列出代码质量问题及重构建议

#### Maintainability (if issues found) · 可维护性（若发现问题）
List maintainability problems with improvements / 列出可维护性问题和改进建议

## Version History · 版本历史

- v1.0.0 (2024-12-10) Initial release with security, performance, quality, and maintainability analysis / 首次发布版本，包含安全性、性能、质量和可维护性分析

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
