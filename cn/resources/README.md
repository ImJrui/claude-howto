<picture>
  <source media="(prefers-color-scheme: dark)" srcset="logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="logos/claude-howto-logo.svg">
</picture>

# Claude How To 品牌素材

Claude How To 项目所需的所有徽标、图标和 favicon 都已收集齐全。所有资源都采用 V3.0 设计风格：一个带有代码括号(`>`)符号的指南针，象征着通过代码进行引导式导航——使用黑/白/灰配色方案，并以亮绿色(#22C55E)作为点缀。

## 目录结构

```
resources/
├── logos/
│   ├── claude-howto-logo.svg       # Main logo - Light mode (520×120px) — 主标志，浅色模式
│   └── claude-howto-logo-dark.svg  # Main logo - Dark mode (520×120px) — 主标志，深色模式
├── icons/
│   ├── claude-howto-icon.svg       # App icon - Light mode (256×256px) — 应用图标，浅色模式
│   └── claude-howto-icon-dark.svg  # App icon - Dark mode (256×256px) — 应用图标，深色模式
└── favicons/
    ├── favicon-16.svg              # Favicon - 16×16px — 网站图标
    ├── favicon-32.svg              # Favicon - 32×32px (primary) — 主要网站图标
    ├── favicon-64.svg              # Favicon - 64×64px — 网站图标
    ├── favicon-128.svg             # Favicon - 128×128px — 网站图标
    └── favicon-256.svg             # Favicon - 256×256px — 网站图标
```

`assets/logo/` 中的其他资产：
```
assets/logo/
├── logo-full.svg       # Mark + wordmark (horizontal) — 图形与文字标志横向排列
├── logo-mark.svg       # Compass symbol only (120×120px) — 仅罗盘图形
├── logo-wordmark.svg   # Text only — 仅文字
├── logo-icon.svg       # App icon (512×512, rounded) — 圆角应用图标
├── favicon.svg         # 16×16 optimized — 针对 16×16 尺寸优化
├── logo-white.svg      # White version for dark backgrounds — 适合深色背景的白色版本
└── logo-black.svg      # Black monochrome version — 黑色单色版本
```

## 资产概况

### 设计概念（V3.0）

**带代码括号的指南针** — 指导与规范相符合：
- **指南针环** = 导航，寻找方向
- **北针（绿色）** = 学习路径的方向与进展
- **南针（黑色）** = 接地，稳固基础
- **`>` 括号** = 终端提示、代码、CLI 上下文
- **刻度线** = 精确性，有结构的学习

### 标志

**文件**：
- `logos/claude-howto-logo.svg` （轻模式）
- `logos/claude-howto-logo-dark.svg` （深色模式）

**规格参数**：
- **大小**：520×120 像素
- **用途**：主标题/品牌标识与文字标记
- **用法**：
  - 网站标题
  - README 徽章
  - 营销材料
  - 印刷材料
- **格式**：SVG（完全可缩放）
- **模式**：亮色（白色后台）与暗色（#0A0A0A 后台）

### 图标

**文件**：
- `icons/claude-howto-icon.svg` （轻模式）
- `icons/claude-howto-icon-dark.svg` （深色模式）

**规格参数**：
- **大小**：256×256 像素
- **用途**：应用图标、头像、缩略图
- **用法**：
  - 应用图标
  - 个人资料头像
  - 社交媒体缩略图
  - 文档标题
- **格式**：SVG（完全可缩放）
- **模式**：亮色（白色后台）与暗色（#0A0A0A 后台）

**设计元素**：
- 带有北经和中经刻度线的罗盘环
- 绿色北针（方向/指引）
- 黑色南针（基础）
- `>` 代码位于中心位置（终端/CLI）
- 绿色中心点强调

### 图标首标

适用于网页使用的多种尺寸优化版本：

| 文件 | 大小 | DPI | 用法 |
|------|------|-----|-------|
| `favicon-16.svg` | 16×16 像素 | 1x | 浏览器标签页（旧浏览器） |
| `favicon-32.svg` | 32×32 像素 | 1x | 标准浏览器图标 |
| `favicon-64.svg` | 64×64 像素 | 1x-2x | 高分辨率像素显示 |
| `favicon-128.svg` | 128×128 像素 | 2x | Apple 触控图标、书签 |
| `favicon-256.svg` | 256×256 像素 | 4x | 现代浏览器，PWA 图标 |

**优化说明**：
- 16px：极简几何风格——仅包含环、针和 V 形图案
- 32px：添加主要刻度标记
- 64px+：具有完整的细节，包含十字线刻度
- 所有元素都与主图标保持视觉一致性
- SVG 格式能确保在任何尺寸下都能清晰显示

## HTML 集成

### 基本徽标设置

```html
<!-- Browser favicon — 浏览器网站图标 -->
<link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-32.svg">
<link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-16.svg" sizes="16x16">

<!-- Apple touch icon (mobile home screen) — Apple 触控图标，用于移动设备主屏幕 -->
<link rel="apple-touch-icon" href="/resources/favicons/favicon-128.svg">

<!-- PWA & modern browsers — 适用于 PWA 与现代浏览器 -->
<link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-256.svg" sizes="256x256">
```

### 完整设置

```html
<head>
  <!-- Primary favicon — 主要网站图标 -->
  <link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-32.svg" sizes="32x32">
  <link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-16.svg" sizes="16x16">

  <!-- Apple touch icon — Apple 触控图标 -->
  <link rel="apple-touch-icon" href="/resources/favicons/favicon-128.svg">

  <!-- PWA icons — PWA 图标 -->
  <link rel="icon" type="image/svg+xml" href="/resources/favicons/favicon-256.svg" sizes="256x256">

  <!-- Android -->
  <link rel="shortcut icon" href="/resources/favicons/favicon-256.svg">

  <!-- PWA manifest reference (if using manifest.json) — 使用 manifest.json 时引用 PWA 清单 -->
  <meta name="theme-color" content="#000000">
</head>
```

## 色彩调色板

### 原色
- **黑色**：`#000000` （原文、笔画、南针）
- **白色**：`#FFFFFF` （浅色后台）
- **灰色**：`#6B7280` （次要文本，小刻度标记）

### 强调色
- **亮绿色**：`#22C55E` （北针、中心点、强调线——仅作为突出部分，从不作为后台）

### 深色模式
- **后台**：`#0A0A0A` （接近黑色）

### CSS 变量
```css
--color-primary: #000000;
--color-secondary: #6B7280;
--color-accent: #22C55E;
--color-bg-light: #FFFFFF;
--color-bg-dark: #0A0A0A;
```

### Tailwind 配置
```js
colors: {
  brand: {
    primary: '#000000',
    secondary: '#6B7280',
    accent: '#22C55E',
  }
}
```

### 使用指南
- 使用黑色来标注主要文本和结构元素
- 使用灰色来表示次要/辅助元素
- 仅使用绿色用于强调效果——如针状图案、点状图案、强调线等
- 永远不要将绿色作为背景颜色使用
- 保持 WCAG AA 对比度（最低 4.5:1）

## 设计指南

### 标志使用
- 适用于白色或深色后台（#0A0A0A）
- 比例缩放
- 在标志周围留出足够的空间（最小为：标志高度/2）
- 使用提供的明暗模式，以适配不同的后台效果

### 图标使用
- 在标准尺寸下使用：16、32、64、128、256 像素
- 保持指南针的比例
- 比例缩放

### 图标使用
- 根据上下文选择合适的尺寸
- 16-32px：浏览器标签页、书签
- 64 像素：徽标网站图标
- 128px 及以上：Apple/Android 主屏幕

## SVG 优化

所有 SVG 文件都是平面设计，没有渐变或滤镜效果：
- 基于清洁笔画的几何形状
- 没有嵌入的栅格数据
- 优化路径
- 响应式 viewBox

为了网页优化：
```bash
# Compress SVG while maintaining quality — 在保持画质的同时压缩 SVG
svgo --config='{
  "js2svg": {
    "indent": 2
  },
  "plugins": [
    "convertStyleToAttrs",
    "removeRasterImages"
  ]
}' input.svg -o output.svg
```

## PNG 转换

将 SVG 转换为 PNG，以便支持旧浏览器：

```bash
# Using ImageMagick — 使用 ImageMagick
convert -density 300 -background none favicon-256.svg favicon-256.png

# Using Inkscape — 使用 Inkscape
inkscape -D -z --file=favicon-256.svg --export-png=favicon-256.png
```

## 无障碍功能

- 高对比度色彩比例（符合 WCAG AA 标准——最低为 4.5:1）
- 各种大小的清晰几何图形
- 可扩展向量格式
- 图标中没有文本（文本在字标中单独添加）
- 不存在红绿颜色依赖性的问题

## 归属

这些资产是 Claude How To 项目的一部分。

**许可证**：MIT（见项目许可文件）

## 版本历史

- **v3.0**（2026 年 2 月）：采用黑/白/灰搭配绿色点缀的指南针式支架设计
- **v2.0**（2026 年 1 月）：受 Claude 启发设计的 12 条射线星暴图案，采用绿宝石色调
- **v1.0**（2026 年 1 月）：基于六边形的初始进度图标设计

---

**最后更新**：2026 年 2 月
**当前版本**：3.0（Compass-Bracket）**所有资产**：已准备好用于生产的 SVG 文件，具有完全可缩放性，符合 WCAG AA 标准
