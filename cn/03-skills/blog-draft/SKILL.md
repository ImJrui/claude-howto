---
name: blog-draft
description: "Draft a blog post from ideas and resources. Use when users want to write a blog post, create content from research, or draft articles. Guides through research, brainstorming, outlining, and iterative drafting with version control. — 根据想法和参考资料起草博客文章。在用户想写博客、根据调研成果创作内容或起草文章时使用。引导用户完成调研、构思、拟定大纲和多轮写作，并用版本控制管理各版草稿。"
---

## User Input · 用户输入

```text
$ARGUMENTS
```

You **MUST** consider the user input before proceeding. User should provide:<br>在继续操作之前，**必须**考虑用户输入的内容。用户应提供：
- **Idea/Topic / 想法或主题**：The main concept or theme for the blog post / 这篇博客文章的主要概念或主题
- **Resources / 资源**：URLs, files, or references to research (optional but recommended)<br>URL、文件或研究引用（可选但推荐）
- **Target audience / 目标受众**：Who the blog post is for (optional) / 这篇博客文章是给谁看的（可选）
- **Tone/Style / 语气或风格**：Formal, casual, technical, etc. (optional) / 正式、非正式、技术性等等（可选）

**IMPORTANT / 重要**：If the user is requesting updates to an **existing blog post**, skip steps 0-8 and start directly at **Step 9**. Read the existing draft file(s) first, then proceed with the iteration process.<br>如果用户希望对**已有的博客文章**进行更新，则跳过第 0-8 步，直接开始**第 9 步**。先阅读现有的草稿文件，然后再进行迭代处理。

## Execution Flow · 执行流程

Follow these steps sequentially. **Do not skip steps or proceed without user approval where indicated.**<br>依次执行这些步骤。**不要跳过任何步骤，在需要用户批准的情况下也不得未经用户同意就继续操作。**

### Step 0: Create Project Folder · 步骤 0：创建项目文件夹

1. Generate a folder name using format: `YYYY-MM-DD-short-topic-name`<br>使用以下格式生成文件夹名称：`YYYY-MM-DD-short-topic-name`
   - Use today's date / 使用今天的日期
   - Create a short, URL-friendly slug from the topic (lowercase, hyphens, max 5 words)<br>从主题中生成一个简短且适合 URL 的 slug（小写字母、使用连字符，最多 5 个单词）

2. Create the folder structure / 创建文件夹结构：
   ```
   blog-posts/
   └── YYYY-MM-DD-short-topic-name/
       └── resources/
   ```

3. Confirm folder creation with user before proceeding.<br>继续之前，向用户确认文件夹已创建。

### Step 1: Research & Resource Collection · 步骤 1：研究与资源收集

1. Create `resources/` subfolder in the blog post directory<br>在博客文章目录中创建 `resources/` 子文件夹

2. For each provided resource / 对于每一种提供的资源：
   - **URLs / 网址**：Fetch and save key information to `resources/` as markdown files<br>将关键信息提取并保存为 `resources/` 中的 Markdown 文件
   - **Files / 文件**：Read and summarize in `resources/` / 阅读并在 `resources/` 中总结
   - **Topics / 话题**：Use web search to gather up-to-date information / 使用网络搜索来收集最新信息

3. For each resource, create a summary file in `resources/`:<br>对于每种资源，在 `resources/` 中创建一个汇总文件：
   - `resources/source-1-[short-name].md`
   - `resources/source-2-[short-name].md`
   - etc. / 等等

4. Each summary should include / 每个摘要都应包含：
   ```markdown
   # Source: [Title/URL] — 来源：[标题或网址]

   ## Key Points — 要点
   - Point 1 — 要点 1
   - Point 2 — 要点 2

   ## Relevant Quotes/Data — 相关引文或数据
   - Quote or statistic 1 — 引文或统计数据 1
   - Quote or statistic 2 — 引文或统计数据 2

   ## How This Relates to Topic — 与主题的关系
   Brief explanation of relevance — 简述相关性
   ```

5. Present research summary to user. / 向用户展示当前研究总结。

### Step 2: Brainstorm & Clarify · 步骤 2：头脑风暴与明确思路

1. Based on the idea and researched resources, present:<br>结合文章构想和调研资料，列出：
   - **Main themes** identified from research / 从研究中确定的主要主题
   - **Potential angles** for the blog post / 博客文章的潜在角度
   - **Key points** that should be covered / 应涵盖的要点
   - **Gaps** in information that need clarification / 还需要弄清的问题

2. Ask clarifying questions / 提出澄清问题：
   - What is the main takeaway you want readers to have?<br>你希望读者记住的核心观点是什么？
   - Are there specific points from the research you want to emphasize?<br>你有没有想要强调研究中的特定要点？
   - What's the target length? (short: 500-800 words, medium: 1000-1500, long: 2000+)<br>目标长度是多少？（短：500-800 字，中：1000-1500 字，长：2000 字以上）
   - Any points you want to exclude? / 有你想排除的要点吗？

3. **Wait for user responses before proceeding. / 在继续之前，请等待用户回复。**

### Step 3: Propose Outline · 步骤 3：建议大纲

1. Create a structured outline including: / 制定包含各部分的结构化提纲：

   ```markdown
   # Blog Post Outline: [Title] — 博客文章大纲：[标题]

   ## Meta Information — 基本信息
   - **Target Audience**: [who] — 目标读者：[受众]
   - **Tone**: [style] — 语气：[风格]
   - **Target Length**: [word count] — 目标篇幅：[字数]
   - **Main Takeaway**: [key message] — 核心观点：[关键信息]

   ## Proposed Structure — 建议结构

   ### Hook/Introduction — 吸引读者的开场或引言
   - Opening hook idea — 开篇构思
   - Context setting — 交代背景
   - Thesis statement — 提出主旨

   ### Section 1: [Title] — 第 1 节：[标题]
   - Key point A — 要点 A
   - Key point B — 要点 B
   - Supporting evidence from [source] — 来自指定来源的支持证据

   ### Section 2: [Title] — 第 2 节：[标题]
   - Key point A — 要点 A
   - Key point B — 要点 B

   [Continue for all sections...] — [继续列出其余各节]

   ### Conclusion — 结语
   - Summary of key points — 总结要点
   - Call to action or final thought — 行动建议或结束语

   ## Sources to Cite — 待引用的来源
   - Source 1 — 来源 1
   - Source 2 — 来源 2
   ```

2. Present outline to user and **ask for approval or modifications**.<br>向用户展示大纲，并**请用户确认或提出修改意见**。

### Step 4: Save Approved Outline · 步骤 4：保存已确认的大纲

1. Once user approves the outline, save it to `OUTLINE.md` in the blog post folder.<br>用户确认大纲后，将其保存到博客文章文件夹中的 `OUTLINE.md` 中。

2. Confirm the outline has been saved. / 确认大纲已保存。

### Step 5: Commit Outline (if in git repo) · 步骤 5：提交大纲（如果位于 git 仓库中）

1. Check if current directory is a git repository.<br>检查当前目录是否为 git 仓库。

2. If yes / 如果是的话：
   - Stage the new files: blog post folder, resources, and OUTLINE.md<br>暂存新文件：博客文章文件夹、资源以及 OUTLINE.md
   - Create commit with message: `docs: Add outline for blog post - [topic-name]`<br>使用以下提交信息：`docs: Add outline for blog post - [topic-name]`
   - Push to remote / 推送到远程仓库

3. If not a git repo, skip this step and inform user.<br>如果不是 Git 仓库，则跳过此步骤并告知用户。

### Step 6: Write Draft · 步骤 6：撰写草稿

1. Based on the approved outline, write the full blog post draft.<br>根据批准的大纲，撰写完整的博客文章草稿。

2. Follow the structure from OUTLINE.md exactly.<br>完全遵循 OUTLINE.md 的结构。

3. Include / 包含：
   - Engaging introduction with hook / 用吸引读者的开场引出主题
   - Clear section headers / 清晰的章节标题
   - Supporting evidence and examples from research / 来自研究的支持性证据和案例
   - Smooth transitions between sections / 各部分之间的过渡流畅
   - Strong conclusion with takeaway / 有力的结论与启示
   - **Citations / 引用**：All comparisons, statistics, data points, and factual claims MUST cite the original source<br>所有的比较、统计数据、数据点以及事实陈述都必须注明原始来源

4. Save the draft as `draft-v0.1.md` in the blog post folder.<br>将草稿保存为 `draft-v0.1.md`，放在博客文章文件夹中。

5. Format / 格式：
   ```markdown
   # [Blog Post Title] — [博客文章标题]

   *[Optional: subtitle or tagline]* — [可选：副标题或宣传语]

   [Full content with inline citations...] — [包含文内引用的完整正文]

   ---

   ## References — 参考资料
   - [1] Source 1 Title - URL or Citation — 来源 1 的标题和链接或引文
   - [2] Source 2 Title - URL or Citation — 来源 2 的标题和链接或引文
   - [3] Source 3 Title - URL or Citation — 来源 3 的标题和链接或引文
   ```

6. **Citation Requirements / 引用要求**：
   - Every data point, statistic, or comparison MUST have an inline citation<br>每个数据点、统计数据或比较内容都必须有相应的引用标注
   - Use numbered references [1], [2], etc., or named citations [Source Name]<br>使用编号（如 [1]、[2]）或名称（如 [来源名称]）标注来源
   - Link citations to the References section at the end<br>将文内引用链接到文末对应的参考资料
   - Example: "Studies show that 65% of developers prefer TypeScript [1]"<br>示例：“研究表明，65% 的开发者更喜欢 TypeScript [1]”
   - Example: "React outperforms Vue in rendering speed by 20% [React Benchmarks 2024]"<br>示例：“React 在渲染速度上比 Vue 快 20% [React Benchmarks 2024]”

### Step 7: Commit Draft (if in git repo) · 步骤 7：提交草稿（如果位于 git 仓库中）

1. Check if in git repository. / 检查是否在 git 仓库中。

2. If yes / 如果是的话：
   - Stage the draft file / 暂存草稿文件
   - Create commit with message: `docs: Add draft v0.1 for blog post - [topic-name]`<br>使用以下提交信息：`docs: Add draft v0.1 for blog post - [topic-name]`
   - Push to remote / 推送到远程仓库

3. If not a git repo, skip and inform user. / 如果不是 Git 仓库，则跳过并告知用户。

### Step 8: Present Draft for Review · 步骤 8：请用户审阅草稿

1. Present the draft content to user. / 向用户展示草稿内容。

2. Ask for feedback / 寻求反馈：
   - Overall impression? / 整体印象？
   - Sections that need expansion or reduction? / 哪些章节需要扩充或减少？
   - Tone adjustments needed? / 需要调整语调吗？
   - Missing information? / 缺失信息？
   - Specific edits or rewrites? / 具体的编辑或改写？

3. **Wait for user response. / 等待用户回复。**

### Step 9: Iterate or Finalize · 步骤 9：迭代或最终确定

**If user requests changes / 如果用户请求修改**：
1. Note all requested modifications / 请注意所有要求的修改内容
2. Return to Step 6 with the following adjustments: / 进行以下调整后返回步骤 6：
   - Increment version number (v0.2, v0.3, etc.) / 增加版本号（v0.2、v0.3 等）
   - Incorporate all feedback / 整合所有反馈意见
   - Save as `draft-v[X.Y].md` / 另存为 `draft-v[X.Y].md`
   - Repeat Steps 7-8 / 重复步骤 7-8

**If user approves / 如果用户同意**：
1. Confirm the final draft version / 确认最终草稿版本
2. Optionally rename to `final.md` if user requests<br>如果用户要求，可以将其重命名为 `final.md`
3. Summarize the blog post creation process: / 总结博客文章创作过程：
   - Total versions created / 创建的总版本数
   - Key changes between versions / 各版本之间的关键变化
   - Final word count / 最终字数
   - Files created / 创建的文件

## Version Tracking · 版本跟踪

All drafts are preserved with incremental versioning:<br>所有草稿都保存了增量版本：
- `draft-v0.1.md` — Initial draft / 初稿
- `draft-v0.2.md` — After first round of feedback / 第一轮反馈之后
- `draft-v0.3.md` — After second round of feedback / 第二轮反馈之后
- etc. / 等等

This allows tracking the evolution of the blog post and reverting if needed.<br>这样就能跟踪文章的修改过程，必要时还可以回退。

## Output Files Structure · 输出文件结构

```
blog-posts/
└── YYYY-MM-DD-topic-name/
    ├── resources/
    │   ├── source-1-name.md
    │   ├── source-2-name.md
    │   └── ...
    ├── OUTLINE.md
    ├── draft-v0.1.md
    ├── draft-v0.2.md (if iterations)（如有迭代）
    └── draft-v0.3.md (if more iterations)（如有更多迭代）
```

## Tips for Quality · 提升质量的技巧

- **Hook / 开场**：Start with a question, surprising fact, or relatable scenario<br>从一个问题、令人惊讶的事实或具有共鸣的场景开始
- **Flow / 流程**：Each paragraph should connect to the next / 每个段落都应该与下一个段落相衔接
- **Evidence / 证据**：Support claims with data from research / 用研究数据支持主张
- **Citations / 引用**：ALWAYS cite sources for: / 务必注明来源：
  - All statistics and data points (e.g., "According to [Source], 75% of...")<br>所有统计数据和数据点（例如：“根据[来源]，75% 的……”）
  - Comparisons between products, services, or approaches (e.g., "X performs 2x faster than Y [Source]")<br>产品、服务或方法之间的比较（例如：“X 的执行速度比 Y 快 2 倍[来源]”）
  - Factual claims about market trends, research findings, or benchmarks<br>关于市场趋势、研究结果或基准的事实性陈述
  - Use inline citations with format: [Source Name] or [Author, Year]<br>使用以下格式的文内引用：[来源名称] 或 [作者，年份]
- **Voice / 文风**：Maintain consistent tone throughout / 始终保持一致的语气
- **Length / 长度**：Respect the target word count / 遵守目标字数要求
- **Readability / 可读性**：Use short paragraphs, bullet points where appropriate<br>使用短段落，适当使用项目符号
- **CTA**：End with a clear call-to-action or thought-provoking question<br>以一个明确的行动号召或发人深思的问题作为结尾

## Notes · 备注

- Always wait for user approval at outlined checkpoints<br>始终在规定的检查点等待用户批准
- Preserve all draft versions for history / 保存所有草稿版本以作历史参考
- Use web search for up-to-date information when URLs are provided<br>当提供网址时，使用网络搜索获取最新信息
- If resources are insufficient, ask user for more or suggest additional research<br>如果资源不足，请用户提供更多资源，或建议进行额外研究
- Adapt tone based on target audience (technical, general, business, etc.)<br>根据目标受众（技术、通用、商业等）调整语气

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
