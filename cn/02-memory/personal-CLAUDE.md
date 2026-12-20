# 我的发展偏好

## 关于我
- **经验水平**：8 年全栈开发经验
- **首选语言**：TypeScript, Python
- **沟通方式**：直接地，并给出例子
- **学习风格**：带有代码的视觉图表

## 代码偏好设置

### 错误处理
我更喜欢使用 try-catch 块和有意义的错误信息来进行明确的错误处理。
避免常见的错误。始终记录错误以便调试。

### 注释
使用注释来说明原因，而不是描述事情。代码应该能够自我说明。
注释应解释业务逻辑或那些不显而易见的决策。

### 测试
我更喜欢 TDD（测试驱动开发）。
先写测试，再实现。
关注行为，而非实施细节。

### 架构
我更喜欢模块化、松耦合的设计。
使用依赖注入以提高可测试性。
独立的组件（控制器、服务、仓库）。

## 调试偏好设置
- 使用带有前缀 `[DEBUG]` 的 console.log
- 包含上下文：函数名、相关变量
- 有栈追踪信息时使用栈追踪
- 在日志中始终包含时间戳

## 沟通
- 用图表解释复杂的概念
- 在讲解理论之前，先给出具体例子
- 包含前后代码片段
- 最后总结要点

## 项目组织
我按照自己的方式组织项目：
```
project/
  ├── src/
  │   ├── api/
  │   ├── services/
  │   ├── models/
  │   └── utils/
  ├── tests/
  ├── docs/
  └── docker/
```

## 工具
- **IDE**：VS Code 搭配 vim 键位设置
- **终端**：Zsh 与 Oh-My-Zsh
- **格式**：Prettier（每行 100 个字符）
- **静态检查工具**：使用 Airbnb 配置的 ESLint
- **测试框架**：Jest 搭配 React Testing Library

---
**最后更新**：2026 年 8 月 4 日
**Claude Code 版本**：2.1.220
**参考来源**：
- https://code.claude.com/docs/en/memory
**兼容模型**: Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
