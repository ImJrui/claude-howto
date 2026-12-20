# 功能：`functionName`

## 描述
对该功能的简要说明。

## 签名
```typescript
function functionName(param1: Type1, param2: Type2): ReturnType
```

## 参数

| 参数 | 类型 | 必需 | 描述 |
|-----------|------|----------|-------------|
| param1 | 类型 1 | 是 | param1 的描述 |
| param2 | 类型 2 | 否 | param2 的描述 |

## 回报
**类型**：`ReturnType`

返回内容的描述。

## 投掷
- `Error`：当接收到无效输入时
- `TypeError`：当传递错误类型时

## 示例

### 基本用法
```typescript
const result = functionName('value1', 'value2');
console.log(result);
```

### 进阶用法
```typescript
const result = functionName(
  complexParam1,
  { option: true }
);
```

## 备注
- 其他说明或警告
- 性能考量
- 最佳实践

## 另请参阅
- [相关功能](#)
- [API 文档](#)

---

**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/plugins
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
