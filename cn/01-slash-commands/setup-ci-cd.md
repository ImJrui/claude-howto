---
name: setup-ci-cd
description: "Implement pre-commit hooks and GitHub Actions for quality assurance — 配置 pre-commit 钩子和 GitHub Actions，保障代码质量。"
---

# 设置 CI/CD 流水线

实施适合项目类型的全面 DevOps 质量检查点：

1. **分析项目**：检测语言、框架、构建系统和现有工具
2. 使用适合项目语言的工具**配置 pre-commit 钩子**：
   - 格式化：Prettier、Black、gofmt、rustfmt 等。
   - 静态检查：ESLint、Ruff、golangci-lint、Clippy 等。
   - 安全检查：Bandit、gosec、cargo-audit、npm audit 等。
   - 类型检查：TypeScript/mypy/flow（如适用）
   - 测试：运行相关的测试套件
3. **创建 GitHub 动作工作流** (.github/workflows/)：
   - 镜像预提交对推送/PR 的检查
   - 多版本/平台矩阵（如适用）
   - 构建与测试验证
   - 部署步骤（如需要）
4. **验证管道**：在本地测试，创建测试 Pull 请求，确认所有检查均通过

使用免费/开源工具。尊重现有配置。确保执行速度快。

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/commands
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
