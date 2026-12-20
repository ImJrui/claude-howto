---
name: doc-generator
description: "Generate comprehensive, accurate API documentation from source code. Use when creating or updating API documentation, generating OpenAPI specs, or when users mention API docs, endpoints, or documentation. — 从源代码生成全面、准确的 API 文档。用户需要创建或更新 API 文档、生成 OpenAPI 规范，或提及 API 文档、端点、文档编写时使用。"
---

# API Documentation Generator Skill · API 文档生成器技能

## Generates · 生成的内容

- OpenAPI/Swagger specifications / OpenAPI/Swagger 规范
- API endpoint documentation / API 端点文档
- SDK usage examples / SDK 使用示例
- Integration guides / 集成指南
- Error code references / 错误码速查表
- Authentication guides / 认证指南

## Documentation Structure · 文档结构

### For Each Endpoint · 对于每个端点

````markdown
## GET /api/v1/users/:id

### Description — 描述
Brief explanation of what this endpoint does — 简要说明此端点的功能

### Parameters — 参数

| Name — 名称 | Type — 类型 | Required — 是否必填 | Description — 描述 |
|------|------|----------|-------------|
| id | string | Yes — 是 | User ID — 用户 ID |

### Response — 响应

**200 Success** — 成功
```json
{
  "id": "usr_123",
  "name": "John Doe",
  "email": "john@example.com",
  "created_at": "2025-01-15T10:30:00Z"
}
```

**404 Not Found** — 未找到资源（接口消息意为“用户不存在”）
```json
{
  "error": "USER_NOT_FOUND",
  "message": "User does not exist"
}
```

### Examples — 示例

**cURL**
```bash
curl -X GET "https://api.example.com/api/v1/users/usr_123" \
  -H "Authorization: Bearer YOUR_TOKEN"
```

**JavaScript**
```javascript
const user = await fetch('/api/v1/users/usr_123', {
  headers: { 'Authorization': 'Bearer token' }
}).then(r => r.json());
```

**Python**
```python
response = requests.get(
    'https://api.example.com/api/v1/users/usr_123',
    headers={'Authorization': 'Bearer token'}
)
user = response.json()
```
````

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
