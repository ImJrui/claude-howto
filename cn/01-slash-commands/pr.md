---
description: "Clean up code, stage changes, and prepare a pull request — 清理代码、暂存变更并准备拉取请求。"
allowed-tools: Bash(git add:*), Bash(git status:*), Bash(git diff:*), Bash(npm test:*), Bash(npm run lint:*)
---

# 拉取请求准备清单

创建 PR 前，请依次完成以下操作：

1. 运行代码检查：`prettier --write .`
2. 运行测试：`npm test`
3. 查看 git 差异：`git diff HEAD`
4. 暂存变更：`git add .`
5. 按照 Conventional Commits 规范编写提交信息：
   - `fix:` 用于修复错误
   - `feat:` 用于新增功能
   - `docs:` 用于文档
   - `refactor:` 用于代码重构
   - `test:` 用于新增测试
   - `chore:` 用于维护

6. 生成 PR 摘要，包含以下内容：
   - 修改了什么
   - 为什么修改
   - 执行了哪些测试
   - 可能产生的影响

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/commands
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
