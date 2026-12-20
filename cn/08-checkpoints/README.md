<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# 检查点与回退

检查点可以保存对话状态，让你在 Claude Code 会话中随时回到之前的节点。尝试不同的做法、纠正错误或比较备选方案时，这个功能尤其有用。

## 概述

检查点会保存对话状态，方便你随时回退，安心尝试不同的方案。每个检查点都是一份对话状态快照，包含以下内容：
- 双方往来的全部消息
- 对文件所做的修改
- 工具调用历史
- 会话上下文

在探索不同做法、纠正错误或比较备选方案时，检查点尤其有用。

## 核心概念

| 概念 | 描述 |
|---------|-------------|
| **检查点** | 对话状态的快照，包含消息、文件和上下文 |
| **回退** | 回到先前的检查点，放弃之后的更改 |
| **分支起点** | 以此为起点尝试多种方案的检查点 |

## 访问检查点

你可以通过两种主要方式访问和管理检查点：

### 使用键盘快捷键
按 `Esc` 两次（`Esc` + `Esc`），即可打开检查点界面并浏览已保存的检查点。

### 使用斜杠命令
使用 `/rewind` 命令（别名：`/checkpoint`、`/undo`）以便快速访问：

```bash
# Open rewind interface — 打开回退界面
/rewind

# Or use the alias — 也可以使用别名
/checkpoint
```

## 回退选项

当你回退时，会看到最多六个选项的菜单：

1. **恢复代码和对话**——将文件和消息都回退到那个检查点
2. **恢复对话**——仅回退消息，当前代码保持不变
3. **恢复代码**——仅撤销文件更改，保留完整的对话记录
4. **从这里开始总结**——将此后的对话内容压缩成由人工智能生成的摘要，从而释放上下文窗口的空间。选定点之前的消息仍然完整保留。磁盘上的文件不会被修改。原始消息则保存在会话记录中。你也可以提供相关说明，以让摘要专注于特定主题。
5. **总结到这里为止**——反向操作则是：将所选点之前的所有内容压缩成由人工智能生成的摘要，而后续的内容则保持不变。结合“从此处开始总结”的功能，就可以实现对上下文窗口的双向、有针对性的压缩处理。磁盘上的文件不会受到任何影响，原始消息则仍保存在会话记录中。
6. **不用在意**——取消然后回到原来的状态

这两种代码恢复选项仅在所选检查点存在需要恢复的文件更改时才会出现；而当设置 `DISABLE_COMPACT` 时，这两种总结选项则会被隐藏（v2.1.311+ 版本）。

> **注意**：恢复对话或选择“从此处总结”后，所选消息的原始内容会重新出现在输入栏中，这样你就可以重新发送或编辑它。而选择“到此为止总结”则会让输入栏变为空白，此时你处于对话的末尾状态。

> **提示**：在回放结束后退出之前，先向 Claude 发送提示信息。Claude Code 会保存回放时的对话以及该提示信息，因此如果你先退出，回放后的消息就能恢复。要再次删除这些消息，运行 `/rewind`，选择相同的提示信息，然后选择**恢复对话**。恢复后的文件会保持回放时的状态。

> **`/clear` 不再是一个硬性边界（v2.1.191+）**：`/rewind` 可以从在运行 `/clear` 之前创建的 checkpoint 中恢复。清除对话后，之前的状态并不会被永久删除——如果需要再次使用之前的代码或上下文，就可以通过清除对话来回到之前的状态。

## 自动检查点

Claude Code 会自动为你创建检查点：

- **每个用户提示** - 每次用户输入都会创建一个新的检查点
- **持续** - 检查点会与对话一起保存，因此当你重新启动会话后，`/rewind` 仍然可以正常使用
- **自动清洁** - 检查点在 30 天后会自动被清理掉

这意味着你可以随时回到对话中的任何之前节点，从几分钟前到几天前都可以。

## 使用场景

| 场景 | 工作流程 |
|----------|----------|
| **探索方法** | 保存 → 尝试 A → 保存 → 回退 → 尝试 B → 对比 |
| **安全重构** | 保存 → 重构 → 测试 → 如果失败：回退 |
| **A/B 测试** | 保存 → 设计 A → 保存 → 回退 → 设计 B → 对比 |
| **错误恢复** | 发布通知 → 恢复到最佳状态 |

## 使用检查点

### 查看检查点并回退

点击 `Esc` 两次，或使用 `/rewind` 来打开检查点浏览器。你会看到所有可用检查点的列表以及对应的时间戳。选择任意一个检查点即可回到该状态。

### 检查点详情

每个检查点都显示：
- 创建时的时间戳
- 被修改的文件
- 对话中的消息数量
- 使用的工具

## 实用示例

### 示例 1：探索不同的方法

```
User: Let's add a caching layer to the API

Claude: I'll add Redis caching to your API endpoints...
[Makes changes at checkpoint A]

User: Actually, let's try in-memory caching instead

Claude: I'll rewind to explore a different approach...
[User presses Esc+Esc and rewinds to checkpoint A]
[Implements in-memory caching at checkpoint B]

User: Now I can compare both approaches
```

### 示例 2：从错误中恢复

```
User: Refactor the authentication module to use JWT

Claude: I'll refactor the authentication module...
[Makes extensive changes]

User: Wait, that broke the OAuth integration. Let's go back.

Claude: I'll help you rewind to before the refactoring...
[User presses Esc+Esc and selects the checkpoint before the refactor]

User: Let's try a more conservative approach this time
```

### 示例 3：安全地尝试新方案

```
User: Let's try rewriting this in a functional style
[Creates checkpoint before experiment]

Claude: [Makes experimental changes]

User: The tests are failing. Let's rewind.
[User presses Esc+Esc and rewinds to the checkpoint]

Claude: I've rewound the changes. Let's try a different approach.
```

### 示例 4：从检查点尝试不同分支

```
User: I want to compare two database designs
[Takes note of checkpoint - call it "Start"]

Claude: I'll create the first design...
[Implements Schema A]

User: Now let me go back and try the second approach
[User presses Esc+Esc and rewinds to "Start"]

Claude: Now I'll implement Schema B...
[Implements Schema B]

User: Great! Now I have both schemas to choose from
```

## 检查点保留期限

Claude Code 会自动管理你的检查点：

- 用户每次输入提示词时，系统都会自动创建检查点
- 旧检查点会被保留最多 30 天
- 检查点会被自动清理，以防止存储量无限增长

## 工作流模式

### 探索不同方案的分支策略

在探索多种方法时：

```
1. Start with initial implementation → Checkpoint A — 从初始实现开始 → 检查点 A
2. Try Approach 1 → Checkpoint B — 尝试方案 1 → 检查点 B
3. Rewind to Checkpoint A — 回退到检查点 A
4. Try Approach 2 → Checkpoint C — 尝试方案 2 → 检查点 C
5. Compare results from B and C — 对比 B 与 C 的结果
6. Choose best approach and continue — 选择最佳方案并继续
```

### 安全重构模式

当进行重大变更时：

```
1. Current state → Checkpoint (auto) — 当前状态 → 自动创建检查点
2. Start refactoring — 开始重构
3. Run tests — 运行测试
4. If tests pass → Continue working — 测试通过 → 继续工作
5. If tests fail → Rewind and try different approach — 测试失败 → 回退并尝试其他方案
```

## 最佳实践

由于检查点会被自动创建，你可以专注于自己的工作，无需担心手动保存状态的问题。不过，还是要记住这些做法：

### 有效使用检查点

✅ **推荐做法：**
- 在回退之前，先检查可用的检查点
- 想要探索不同方向时，使用回放功能
- 保留检查点以比较不同的方法
- 了解每个回放选项的作用（恢复代码和对话、恢复对话、恢复代码或总结）

❌ **应避免的做法：**
- 仅依赖检查点来保存代码
- 期望检查点能够跟踪外部文件系统的变化
- 使用检查点来替代 git commit

## 配置

检查点是 Claude Code 中的内置默认功能，无需任何配置即可启用。每个用户提示词都会自动创建一个检查点。

有两种设置可以决定检查点行为——是否进行快照，以及快照的保留时间：

```json
{
  "fileCheckpointingEnabled": true,
  "cleanupPeriodDays": 30
}
```

| 设置项 | 默认值 | 效果 |
|---------|---------|--------|
| `fileCheckpointingEnabled` | `true` | 每次编辑前都会生成快照文件，这样 `/rewind` 就可以恢复它们。需要 v2.1.119+ 版本。`/config` 中的这些表面被称为**回放代码（检查点）**。对应的环境版本为 `CLAUDE_CODE_DISABLE_FILE_CHECKPOINTING` |
| `cleanupPeriodDays` | `30` | 保留会话历史和检查点的天数 |

Claude Code 会保留**最近 100 个检查点**的快照；超出保留期的旧检查点则会被删除。

> **v2.1.117 更新版**：`cleanupPeriodDays` 现在负责管理许多磁盘缓存的保留机制，而不仅仅是检查点（只是一个选项；会话记录、`file-history/`、`plans/`、`debug/`、`paste-cache/` 等也包含在内）：
>
> - 会话 检查点
> - `~/.claude/tasks/` — 持续的任务列表
> - `~/.claude/shell-snapshots/` — 捕获的壳环境快照
> - `~/.claude/backups/` — `~/.claude.json` 的早期版本（最新的五个被保留）
>
> 现在，单一设置可以在相同天数后均匀删除这些目录。

## 限制

检查点存在以下限制：

- **仅以 Bash 执行的文件更改未被跟踪** - 一旦 Claude 使用文件编辑工具对文件进行了修改，`/rewind` 就会撤销 Bash 命令对该文件所做的修改；那些仅通过 Bash 命令修改过的文件则不会被跟踪。从 v2.1.309 开始，`sed -i` 就被视为普通的 Bash 编辑内容
- **未跟踪外部变化** - 在 Claude Code 中之外进行的更改（在编辑器、终端、其他会话中等）通常不会被记录，除非这些更改涉及了 Claude 在本会话中编辑过的文件——这时恢复代码操作就会覆盖这些更改（从 v2.1.311 开始，/rewind 警告就提示了这一点）
- **不能替代版本控制功能** - 使用 git 来实现对代码库的永久且可审计的修改
- **子代理编辑的内容没有恢复** - A 子代理对那些在你们的对话中尚未被 Claude 编辑过的文件的修改没有被记录，因此 `/rewind` 会保持这些修改不变（通过 git 恢复这些修改）；不过， foreground `context: fork` 技能的修改则会被恢复，就像主对话中的修改一样

> **v2.1.216 更新版**：`/rewind` 不再通过符号链接或硬链接在被跟踪的路径上恢复或删除文件。如果某个被跟踪路径通过符号链接或硬链接来解析，则“Rewind”功能会跳过该路径，而不是跟随符号链接（自 v2.1.319 起，目录符号链接不再被跟随），同时还会显示因为此原因而跳过了多少条路径。

> **v2.1.326 更新版**：在 macOS、Linux 和 WSL 上，当沙箱模式开启时，`/rewind` 会保留某些文件不变，并将它们标记为被跳过。这一情况来自更新日志，而关于检查点的文档中尚未提及。

## 故障排查

### 缺失的检查点

**问题**：预期的检查点未找到

**解决方案**：
- 检查是否清除了检查点
- 检查磁盘空间
- 确保 `cleanupPeriodDays` 设置得足够高（默认：30 天）

### 回退失败

**问题**：无法回退到检查点

**解决方案**：
- 确保没有未提交的更改冲突
- 检查是否检查点被损坏了
- 尝试回退到不同的检查点
- 将代码恢复到 `/branch` 之前的检查点时出现 `No files were restored`。此问题已在 v2.1.319 中修复，请更新 Claude Code

## 与 Git 的集成

检查点补充组件（但不要替代）git：

| 功能 | Git | 检查点 |
|---------|-----|-------------|
| 作用范围 | 文件系统 | 对话 + 文件 |
| 持久性 | 永久 | 按会话保存 |
| 粒度 | 提交 | 任何点 |
| 速度 | 更慢 | 即时 |
| 分享 | 是 | 有限 |

同时使用两者：
1. 使用检查点进行快速实验
2. 使用 git commit 来记录最终确定的变更
3. 在 git 操作之前创建检查点
4. 成功将检查点状态提交到 git 中

## 快速入门指南

### 基本工作流

1. **正常工作** - Claude Code 会自动创建检查点
2. **想回去吗？** - 按 `Esc` 两次或使用 `/rewind`
3. **选择检查点** - 从列表中选择以回退
4. **选择要恢复的内容** - 可以选择从恢复代码和对话中恢复，恢复对话，恢复代码，从这里总结，总结到此处，或者取消
5. **继续工作** - 你又回到了那个状态

### 键盘快捷键

- **`Esc` + `Esc`** - Open 检查点浏览器
- **`/rewind`** - 访问检查点的另一种方式
- **`/checkpoint`**, **`/undo`** - `/rewind` 的别名

## 监控上下文，判断何时回退

检查点让你能回到过去，但*什么时候*该回退？对话越长，Claude 的上下文窗口越满，模型输出的质量也会在不知不觉中下降。你可能在模型已经看不全上下文时，就把它生成的代码发布了。

**[cc-context-stats](https://github.com/luongnv89/cc-context-stats)** 在 Claude Code 状态栏中实时显示**上下文用量区间**，帮你判断回退时机。它会跟踪上下文窗口的使用情况，从 **Plan**（绿色，可放心规划和编码）到 **Code**（黄色，避免启动新计划），再到 **Dump**（橙色，收尾并回退）。区间的变化会提醒你何时该创建检查点、重新开始，避免在输出质量下降后仍勉强继续。

## 相关概念

- **[高级功能](../09-advanced-features/)** - 规划模式及其他高级功能
- **[记忆管理](../02-memory/)** - 管理对话历史和上下文
- **[斜杠命令](../01-slash-commands/)** - 由用户触发的快捷操作
- **[钩子](../06-hooks/)** - 事件驱动的自动化
- **[插件](../07-plugins/)** - 捆绑式扩展套餐

## 更多资源

- [官方检查点文档](https://code.claude.com/docs/en/checkpointing)
- [高级功能指南](../09-advanced-features/) - 扩展思考及其他能力

## 总结

Claude Code 会在每次用户提交提示词时自动创建检查点。你可以随时回到本次会话之前的任一节点，放心尝试不同方案，无需担心丢失工作成果。

主要优势：
- 大胆地尝试多种方法
- 迅速从错误中恢复
- 将不同的解决方案并排比较
- 与版本控制系统安全集成

请记住，检查点适合快速试验。需要长期保存代码改动时，仍应使用 git。

---

**最后更新**：2026 年 11 月 21 日
**Claude Code 版本**：2.1.330
**参考来源**：
- https://code.claude.com/docs/en/checkpointing
- https://code.claude.com/docs/en/settings
- https://github.com/anthropics/claude-code/releases/tag/v2.1.117
- https://code.claude.com/docs/en/model-config
- https://code.claude.com/docs/en/commands
- https://code.claude.com/docs/en/claude-directory
- https://code.claude.com/docs/en/changelog#2-1-309
- https://code.claude.com/docs/en/checkpointing#bash-command-changes-not-tracked
- https://code.claude.com/docs/en/checkpointing#subagent-edits-not-restored
- https://code.claude.com/docs/en/checkpointing#rewound-messages-can-return-if-you-exit-before-your-next-prompt
- https://code.claude.com/docs/en/checkpointing#external-changes-not-tracked
- https://code.claude.com/docs/en/changelog#2-1-311
- https://code.claude.com/docs/en/checkpointing#rewind-and-summarize
- https://code.claude.com/docs/en/errors#no-files-were-restored
- https://code.claude.com/docs/en/changelog#2-1-319
- https://code.claude.com/docs/en/changelog#2-1-326
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
