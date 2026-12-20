---
description: "Create comprehensive API documentation from source code — 根据源代码生成完整的 API 文档。"
---

# API 文档生成器

按照以下步骤生成 API 文档：

1. 扫描 `/src/api/` 中的所有文件
2. 提取函数签名和 JSDoc 注释
3. 按端点或模块组织内容
4. 编写包含示例的 Markdown 文档
5. 补充请求和响应的数据结构
6. 添加错误说明

输出格式：
- 保存在 `/docs/api.md` 中的 Markdown 文件
- 为所有端点提供 curl 示例
- 添加 TypeScript 类型

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/commands
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
