---
description: "Stage all changes, create commit, and push to remote (use with caution) — 暂存全部变更，创建提交并推送到远程仓库。请谨慎使用。"
allowed-tools: Bash(git add:*), Bash(git status:*), Bash(git commit:*), Bash(git push:*), Bash(git diff:*), Bash(git log:*), Bash(git pull:*)
---

# 提交并推送全部变更

⚠️ **提醒**：暂存**所有**更改，提交并推送到远程仓库。仅在确认所有更改都应一并提交时使用。

## 工作流程

### 1. 分析变更
并行运行：
- `git status` - 显示已修改、新增、删除和未跟踪的文件
- `git diff --stat` - 显示变更统计
- `git log -1 --oneline` - 查看最近的提交，了解提交信息的风格

### 2. 安全检查

**❌ 如果检测到以下情况，请停止并发出警告：**
- 秘密：`.env*`、`*.key`、`*.pem`、`credentials.json`、`secrets.yaml`、`id_rsa`、`*.p12`、`*.pfx`、`*.cer`
- API 密钥：任何具有实际值的 `*_API_KEY`、`*_SECRET`、`*_TOKEN` 变量（而非像 `your-api-key`、`xxx`、`placeholder` 这样的占位符）
- 大文件：`>10MB`，无需使用 Git LFS
- 构建产物：`node_modules/`, `dist/`, `build/`, `__pycache__/`, `*.pyc`, `.venv/`
- 临时文件：`.DS_Store`、`thumbs.db`、`*.swp`、`*.tmp`

**API 密钥验证：**
检查修改过的文件是否有类似模式：
```bash
OPENAI_API_KEY=sk-proj-xxxxx  # ❌ Real key detected! — 检测到真实密钥！
AWS_SECRET_KEY=AKIA...         # ❌ Real key detected! — 检测到真实密钥！
STRIPE_API_KEY=sk_live_...    # ❌ Real key detected! — 检测到真实密钥！

# ✅ Acceptable placeholders: — 可用的占位符
API_KEY=your-api-key-here
SECRET_KEY=placeholder
TOKEN=xxx
API_KEY=<your-key>
SECRET=${YOUR_SECRET}
```

**✅ 验证：**
- `.gitignore` 配置正确
- 没有合并冲突
- 正确的分支（如果 main/master 则发出警告）
- API 密钥只是占位符而已

### 3. 请求确认

当前总结：
```
📊 Changes Summary: — 改动概览
- X files modified, Y added, Z deleted — 修改 X 个文件，新增 Y 个，删除 Z 个
- Total: +AAA insertions, -BBB deletions — 合计新增 AAA 行，删除 BBB 行

🔒 Safety: ✅ No secrets | ✅ No large files | ⚠️ [warnings] — 安全检查通过，未发现密钥或大文件，另列警告
🌿 Branch: [name] → origin/[name] — 本地分支 → 对应的远程分支

I will: git add . → commit → push — 将依次暂存全部改动、提交并推送

Type 'yes' to proceed or 'no' to cancel. — 输入 yes 继续，或输入 no 取消
```

**在继续之前，请等待明确的“是”答复。**

### 4. 执行（确认后）

依次运行：
```bash
git add .
git status  # Verify staging — 核对暂存区
```

### 5. 生成提交消息

分析变更并创建常规提交：

**格式：**
```
[type]: Brief summary (max 72 characters)

- Key change 1
- Key change 2
- Key change 3
```

**类型：** `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `perf`, `build`, `ci`

**示例：**
```
docs: Update concept README files with comprehensive documentation

- Add architecture diagrams and tables
- Include practical examples
- Expand best practices sections
```

### 6. 提交与推送

```bash
git commit -m "$(cat <<'EOF'
[Generated commit message]
EOF
)"
git push  # If fails: git pull --rebase && git push — 失败时先变基拉取，再重新推送
git log -1 --oneline --decorate  # Verify — 核对结果
```

### 7. 确认成功

```
✅ Successfully pushed to remote! — 已成功推送到远程仓库

Commit: [hash] [message] — 提交哈希值与提交信息
Branch: [branch] → origin/[branch] — 本地分支 → 对应的远程分支
Files changed: X (+insertions, -deletions) — 已修改的文件数及增删行数
```

## 错误处理

- **git add 失败**：检查权限，锁定文件，确认仓库已初始化
- **git commit 失败**：修复 pre-commit 钩子，检查 git 配置（user.name/email）
- **git push 失败**：
  - 不快进：`git pull --rebase && git push`
  - 没有远程分支：`git push -u origin [branch]`
  - 受保护分支：使用 PR 工作流

## 适用场景

✅ **正例：**
- 多文件文档更新
- 带有测试和文档的功能
- 文件中的漏洞修复
- 项目整体格式调整/重构
- 配置更改

❌ **避免：**
- 不确定正在发生什么
- 包含秘密/敏感数据
- 未经审查的受保护分支
- 存在合并冲突
- 想要详细的提交历史记录
- 预提交钩子失败

## 替代方案

如果用户希望控制，建议：
1. **选择性分期**：审查/阶段特定文件
2. **交互式排练**：`git add -p` 用于选片
3. **PR 工作流程**：创建分支 → 推送 → PR（使用 `/pr` 命令）

**⚠️ 请记住**：在推送之前，务必仔细审查所有更改。如有疑问，使用单独的 Git 命令以获得更多控制。

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/commands
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
