---
allowed-tools: Bash(git add:*), Bash(git status:*), Bash(git commit:*), Bash(git diff:*)
argument-hint: [message]
description: "Create a git commit with context — 根据当前变更及其上下文创建一次 git 提交。"
---

## 上下文

- 当前 git 状态：!`git status`
- 当前 git 差异：!`git diff HEAD`
- 当前分支：!`git branch --show-current`
- 最近的提交：!`git log --oneline -10`

## 你的任务

根据以上变更创建一次 git 提交。

如果通过参数提供了提交信息，请直接使用：$ARGUMENTS

否则，请分析这些变更，遵循 Conventional Commits 规范编写合适的提交信息：
- `feat:` 用于新增功能
- `fix:` 用于修复错误
- `docs:` 用于修改文档
- `refactor:` 用于重构代码
- `test:` 用于新增测试
- `chore:` 用于日常维护

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/commands
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
