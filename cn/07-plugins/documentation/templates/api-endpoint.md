# [METHOD] /api/v1/[endpoint]

## 描述
简要说明此端点的功能。

## 身份验证
说明所需的身份验证方式，例如 Bearer token。

## 参数

### 路径参数
| 名称 | 类型 | 必需 | 描述 |
|------|------|----------|-------------|
| id | string | 是 | 资源 ID |

### 查询参数
| 名称 | 类型 | 必需 | 描述 |
|------|------|----------|-------------|
| page | integer | 否 | 页码（默认为 1） |
| limit | integer | 否 | 每页条目数（默认为 20） |

### 请求体
```json
{
  "field": "value"
}
```

## 响应

### 200 OK
```json
{
  "success": true,
  "data": {
    "id": "123",
    "name": "Example"
  }
}
```

### 400 Bad Request（错误请求）
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Invalid input"
  }
}
```

### 404 Not Found（未找到资源）
```json
{
  "success": false,
  "error": {
    "code": "NOT_FOUND",
    "message": "Resource not found"
  }
}
```

## 示例

### cURL
```bash
curl -X GET "https://api.example.com/api/v1/endpoint" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json"
```

### JavaScript
```javascript
const response = await fetch('/api/v1/endpoint', {
  headers: {
    'Authorization': 'Bearer token',
    'Content-Type': 'application/json'
  }
});
const data = await response.json();
```

### Python
```python
import requests

response = requests.get(
    'https://api.example.com/api/v1/endpoint',
    headers={'Authorization': 'Bearer token'}
)
data = response.json()
```

## 速率限制
- 经过认证的用户每小时可发送 1000 次请求
- 公共端点每小时最多允许 100 次请求

## 相关端点
- [GET /api/v1/related](#)
- [POST /api/v1/related](#)

---

**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/plugins
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
