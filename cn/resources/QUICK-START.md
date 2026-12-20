# 快速启动 - 品牌资产

## 将资产复制到你的项目中

```bash
# Copy all resources to your web project — 将所有资源复制到你的网页项目中
cp -r resources/ /path/to/your/website/

# Or just the favicons for web — 也可以只复制网站图标
cp resources/favicons/* /path/to/your/website/public/
```

## 添加到 HTML（复制粘贴）

```html
<!-- Favicons — 网站图标 -->
<link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-32.svg" sizes="32x32">
<link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-16.svg" sizes="16x16">
<link rel="apple-touch-icon" href="/resources/favicons/favicon-128.svg">
<link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-256.svg" sizes="256x256">
<meta name="theme-color" content="#000000">
```

## 用于 Markdown/文档中

```markdown
# Claude How To

![Claude How To Logo](resources/logos/claude-howto-logo.svg)

![Icon](resources/icons/claude-howto-icon.svg)
```

## 推荐尺寸

| 用途 | 大小 | 文件 |
|---------|------|------|
| 网站标题 | 520×120 | `logos/claude-howto-logo.svg` |
| 应用图标 | 256×256 | `icons/claude-howto-icon.svg` |
| 浏览器标签页 | 32×32 | `favicons/favicon-32.svg` |
| 移动房屋屏幕 | 128×128 | `favicons/favicon-128.svg` |
| 桌面应用 | 256×256 | `favicons/favicon-256.svg` |
| 小头像 | 64×64 | `favicons/favicon-64.svg` |

## 颜色值

```css
/* Use these in your CSS — 在 CSS 中使用这些值 */
--color-primary: #000000;
--color-secondary: #6B7280;
--color-accent: #22C55E;
--color-bg-light: #FFFFFF;
--color-bg-dark: #0A0A0A;
```

## 图标设计含义

**带代码括号的指南针**：
- 指南针环 = 导航，有组织的学习路径
- 绿色北针 = 方向、进展、指导
- 黑色南针 = 接地，稳固基础
- `>` 括号 = 终端提示、代码、CLI 上下文
- 刻度线 = 精确性，有组织的步骤

这象征着“在清晰的指导下通过代码找到方向”。

## 该用在什么地方

### 网站
- **标题**：标志（`logos/claude-howto-logo.svg`）
- **图标**：32 像素（`favicons/favicon-32.svg`）
- **社交预览**：图标（`icons/claude-howto-icon.svg`）

### GitHub
- **README 徽章**：图标（`icons/claude-howto-icon.svg`）位于 64-128 像素之间
- **仓库头像**：图标（`icons/claude-howto-icon.svg`）

### 社交媒体
- **个人资料照片**：图标（`icons/claude-howto-icon.svg`）
- **横幅**：标志（`logos/claude-howto-logo.svg`）
- **缩略图**：256×256 像素的图标

### 文档
- **章节标题**：标志或图标（按比例缩放以适应）
- **导航图标**：图标缩略图（32-64 像素）

---

完整文档请参见 [README.md](README.md)。
