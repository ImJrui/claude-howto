<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../resources/logos/claude-howto-logo-dark.svg">
  <img alt="Claude How To" src="../resources/logos/claude-howto-logo.svg">
</picture>

# 构建脚本

该目录中包含两个生成器，可以将教程的 Markdown 文件转换为可发布的格式：

- [**EPUB 构建器**](#epub-构建器脚本) — `build_epub.py`
- [**静态网站构建器**](#静态网站构建器) — `build_website.py`

两者都将 `.md` 文件视为唯一真实来源——在编辑 Markdown 后重新运行相关脚本以生成输出结果。

---

# EPUB 构建器脚本

从 Claude How-To markdown 文件创建 EPUB 电子书。

## 功能

- 按文件夹结构对章节进行整理（01-斜杠-命令，02-记忆等）
- 将 Mermaid 图转换为 SVG 图像，使用由 Node.js 运行的 [Pele](https://github.com/obsidianmd/pele) 作为固定包；CSS 变量则被简化为白色背景上的纯色，这样任何 EPUB 阅读器都能正确显示它们
- 缓存相同的图表，因此每个独特的图表只显示一次
- 从项目标志生成封面图片
- 将内部 Markdown 链接转换为 EPUB 章节引用
- 严格错误模式——如果任何图表无法显示，则会出现错误

## 要求

- Python 3.10+
- [uv](https://github.com/astral-sh/uv)
- 对于 Mermaid 图表的渲染，当 `PATH` 满足 Node.js >= 20 时即可。首次运行时会下载固定的 Pele 包（需要网络连接一次），该包经过 sha256 验证，并存储在 `scripts/.vendor-cache/pele/` 中

## 快速上手

```bash
# Simplest way - uv handles everything — 最简方式，全部交给 uv 处理
uv run scripts/build_epub.py
```

## 开发设置

```bash
# Create virtual environment — 创建虚拟环境
uv venv

# Activate and install dependencies — 激活环境并安装依赖
source .venv/bin/activate
uv pip install -r requirements-dev.txt

# Run tests — 运行测试
pytest scripts/tests/ -v

# Run the script — 运行脚本
python scripts/build_epub.py
```

## 命令行选项

```
usage: build_epub.py [-h] [--root ROOT] [--output OUTPUT] [--verbose]
                     [--lang {en,vi,zh,ja,ko,fa}]

options:
  -h, --help            show this help message and exit
  --root, -r ROOT       Root directory (default: repo root)
  --output, -o OUTPUT   Output path (default: claude-howto-guide.epub)
  --verbose, -v         Enable verbose logging
  --lang {en,vi,zh,ja,ko,fa}  Language to build (default: en)
```

## 示例

```bash
# Build with verbose output — 构建时输出详细日志
uv run scripts/build_epub.py --verbose

# Custom output location — 指定输出位置
uv run scripts/build_epub.py --output ~/Desktop/claude-guide.epub

# Build a translated edition — 构建翻译版本
uv run scripts/build_epub.py --lang vi
```

## 输出

在仓库根目录中创建 `claude-howto-guide.epub`。

该 EPUB 包含：
- 带有项目标志的封面图片
- 包含嵌套章节的目录
- 所有 markdown 内容都被转换为 EPUB 兼容的 HTML
- 以 SVG 图像形式呈现的 Mermaid 图表

## 运行测试

```bash
# With virtual environment — 使用虚拟环境
source .venv/bin/activate
pytest scripts/tests/ -v

# Or with uv directly — 也可以直接用 uv
uv run --with pytest --with pytest-asyncio \
    --with ebooklib --with markdown --with beautifulsoup4 \
    --with pillow \
    pytest scripts/tests/ -v
```

## 依赖关系

通过 PEP 723 内联脚本元数据进行管理：

| 包装 | 用途 |
|---------|---------|
| `ebooklib` | EPUB 生成 |
| `markdown` | Markdown 到 HTML 转换 |
| `beautifulsoup4` | HTML 解析 |
| `pillow` | 封面图片生成 |

## 故障排查

**构建失败，错误代码为 `Pele is unavailable`**：安装 Node.js >= 20，并确保 `node` 位于 `PATH`（`node --version`）上。

**Pele 包下载或校验和失败**：第一次构建时会从 cdn.jsdelivr.net 下载已固定的 Pele 包，并检查每个文件的 sha256 值。在离线或通过代理访问的情况下，可以仅使用网络访问权限进行一次构建；后续构建则使用 `scripts/.vendor-cache/pele/<version>/` 中的缓存。如果校验和不一致，说明下载过程被篡改或被截断：删除该文件夹后重新进行构建。

**缺失标志**：如果找不到 `claude-howto-logo.png`，脚本会生成纯文本封面。

---

# 静态网站构建器

从与 EPUB 构建相同的 Markdown 文件中，生成一个美观且适合移动设备的静态网站。该网站为最终呈现的页面；而 `.md` 文件则仍是唯一的信息来源。

## 功能

- 每个 Markdown 源对应一个 HTML 页面——内部的 `.md` 链接会被重写成网站上的相应页面
- 对非 Markdown 仓库文件（模板、脚本、JSON）的引用会转化为 GitHub blob URL，从而在 github.com 上打开源文件
- Mermaid 图在客户端通过 Pele（`pele.global.js`）进行渲染，该服务从构建好的站点提供（运行时无需 CDN）；它们还支持深色模式切换功能
- 使用独立命令行工具编译的 Tailwind CSS（采用 Go 二进制格式，无需 Node.js 环境），并从构建好的网站中提供服务——具有侧边栏导航、页面内目录、深色模式切换功能以及上一页/下一页导航的响应式布局
- Inter + JetBrains 单字字体是自行托管于 CSS 中的——在页面加载时无需第三方请求
- 遵循 EPUB 课程顺序（`01-` … `10-` 以及顶级文档）
- 可作为简单的静态文件被托管——旨在部署到 GitHub Pages 上

## 快速上手

```bash
# Build the English website into ./site/ — 将英文网站构建到 ./site/
uv run scripts/build_website.py

# Preview locally — 本地预览
python -m http.server --directory site 8080
# then open http://localhost:8080 — 随后打开本地预览地址
```

## 命令行选项

```
usage: build_website.py [-h] [--root ROOT] [--output OUTPUT]
                        [--lang {en,vi,zh,ja,uk,ko,fa}] [--repo-url REPO_URL]
                        [--branch BRANCH] [--verbose]

options:
  --root, -r ROOT       Source root (default: repo root)
  --output, -o OUTPUT   Output directory (default: <repo>/site)
  --lang LANG           Language to build: en | vi | zh | ja | uk | ko | fa
  --repo-url URL        GitHub repo for blob links (default: luongnv89/claude-howto)
  --branch BRANCH       Branch for blob links (default: main)
  --verbose, -v         Enable verbose logging
```

## GitHub 页部署

仓库在 `.github/workflows/pages.yml` 阶段启动一个工作流，该工作流会在每次向 `main` 推送时（即任何 `.md` 或生成文件发生更改时）构建网站，并通过 `actions/deploy-pages` 进行发布。在仓库设置中启用 GitHub 页面，选择**来源：GitHub 操作**即可激活该功能。

## 架构

`build_website.py` 复用了 `build_epub.py` 的章节排序逻辑，并在 `scripts/website_templates/` 下生成 HTML 模板：

- `page.html.j2` — 每页的 Jinja2 模板，包含侧边栏导航、目录、上一页/下一页
- `tailwind.config.js`、`tailwind.input.css`——用于 Tailwind 独立 CLI 的配置文件与 CSS 样式；该 CLI 会扫描已生成的 HTML 文件，然后生成仅包含实际使用的工具的 `site/assets/tailwind.css` 文件
- `site.css` — 少量特定场景的样式，加上 Pygments 主题

在首次构建时，Tailwind CLI 二进制文件、Pele 包以及字体文件会被下载到 `scripts/.vendor-cache/` 中（被 git 忽略了）——详见 `scripts/vendor_assets.py`。

引导锚点是通过与 `check_cross_references.heading_to_anchor` 中相同的算法生成的，因此 `#anchor` 链接在预提交钩子解析后，能够在渲染后的网站上正确解析。
