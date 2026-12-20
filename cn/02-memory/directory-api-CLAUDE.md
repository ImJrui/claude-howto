# API 模块标准

该文件补充了根 CLAUDE.md，/src/api/. 记忆中的所有文件都与之相关
合并后不会被覆盖——根 CLAUDE.md 仍然有效，Claude Code
当该子树中的文件被读取、写入或编辑时，就会按需加载此文件。

## API 特定标准

### 请求验证
- 使用 Zod 进行模式验证
- 始终验证输入数据
- 返回 400，包含验证错误
- 包含字段级错误细节

### 身份验证
- 所有端点都需要 JWT 令牌
- 授权头中的令牌
- token 在 24 小时后失效
- 实施刷新令牌机制

### 回复格式

所有回复都必须遵循这种结构：

```json
{
  "success": true,
  "data": { /* actual data — 实际数据 */ },
  "timestamp": "2025-11-06T10:30:00Z",
  "version": "1.0"
}
```

错误响应：
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "User message",
    "details": { /* field errors — 字段错误详情 */ }
  },
  "timestamp": "2025-11-06T10:30:00Z"
}
```

### 分页
- 使用光标式分页（而非偏移量）
- 包含 `hasMore` 布尔值
- 将最大页面大小限制为 100
- 默认页面大小：20

### 速率限制
- 经过认证的用户每小时可发送 1000 次请求
- 每小时有 100 次对公共端点的请求
- 超过时返回 429
- 包含重试后标题

### 缓存
- 使用 Redis 进行会话缓存
- 缓存时长：默认 5 分钟
- 在写入操作时使其无效
- 将缓存键与资源类型关联起来

---
**最后更新**：2026 年 10 月 10 日
**Claude Code 版本**：2.1.296
**参考来源**：
- https://code.claude.com/docs/en/memory
- https://github.com/anthropics/claude-code/releases/tag/v2.1.288
- https://github.com/anthropics/claude-code/releases/tag/v2.1.293
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
