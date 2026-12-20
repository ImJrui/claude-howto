---
name: doc-refactor
description: "Restructure project documentation for clarity and accessibility — 重新组织项目文档，使内容更清晰、更易查阅。"
---

# 重构文档

重构项目文档结构，以适应不同的项目类型：

1. **分析项目**：确定类型（库/API/网络应用/CLI/微服务）、架构以及用户角色
2. **集中管理文档**：将技术文档移动到 `docs/` 位置，并添加适当的交叉引用
3. **根 README.md**：以概览、快速入门、模块/组件摘要、许可证、联系方式等形式为入口点，实现简化操作
4. **组件文档**：添加包含设置和测试说明的模块/包/服务级别的 README 文件
5. 按相关类别对 `docs/` 进行整理：
   - 架构、API 参考、数据库、设计、故障排除、部署、贡献（根据项目需求调整）
6. **创建指南**（选择适用项）：
   - 用户指南：应用程序的最终用户文档
   - API 文档：端点、认证、API 示例
   - 开发指南：设置、测试、贡献工作流程
   - 部署指南：服务/应用程序的生产部署
7. **所有图表（架构、流程、模式）都使用 Mermaid**

保持文件简洁易读，且与项目类型相关。

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/commands
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
