# Output Templates · 输出模板

Blank markdown templates for the assessment results and learning path. The Step 3A/3B result templates and the Step 4 path-format template are duplicated verbatim in SKILL.md so results can be produced without re-reading this file.<br>用于评估结果和学习路径的空白 Markdown 模板。步骤 3A/3B 结果模板以及步骤 4 路径格式模板在 SKILL.md 中被完全复制，因此无需重新阅读该文件即可生成结果。

## Quick Assessment results (Step 3A) · 快速评估结果（步骤 3A）

```markdown
## Claude Code Skill Assessment Results — Claude Code 技能评估结果

### Your Level: [Level 1: Beginner / Level 2: Intermediate / Level 3: Advanced] — 你的水平：[一级初学者 / 二级中级 / 三级高级]

You checked **N/8** items. — 你勾选了 N/8 项。

[One-line motivational summary based on level] — [根据水平给出一句鼓励]

### Your Skill Profile — 你的技能概况

| Area — 领域 | Status — 状态 |
|------|--------|
| Basic CLI & Conversations — CLI 基础与对话 | [Checked/Gap] — [已勾选 / 待补习] |
| CLAUDE.md & Memory — CLAUDE.md 与记忆 | [Checked/Gap] — [已勾选 / 待补习] |
| Slash Commands (built-in) — 内置斜杠命令 | [Checked/Gap] — [已勾选 / 待补习] |
| Custom Commands & Skills — 自定义命令和技能 | [Checked/Gap] — [已勾选 / 待补习] |
| MCP Servers — MCP 服务器 | [Checked/Gap] — [已勾选 / 待补习] |
| Hooks — 钩子 | [Checked/Gap] — [已勾选 / 待补习] |
| Subagents — 子代理 | [Checked/Gap] — [已勾选 / 待补习] |
| Print Mode & CI/CD — 打印模式与 CI/CD | [Checked/Gap] — [已勾选 / 待补习] |

### Identified Gaps — 识别出的知识缺口

[For each unchecked item, provide a 1-line description of what to learn and a link to the tutorial] — [针对每个未勾选项，用一句话说明要学什么，并附上教程链接]

### Your Personalized Learning Path — 个性化学习路线

[Output the level-specific learning path — see Step 4] — [按水平给出学习路线，见第 4 步]
```

## Deep Assessment results (Step 3B) · 深度评估结果（步骤 3B）

```markdown
## Claude Code Skill Assessment Results — Claude Code 技能评估结果

### Overall Level: [Level 1 / Level 2 / Level 3] — 整体水平：[一级 / 二级 / 三级]

**Total Score: N/20 points** — 总分 N/20

[One-line motivational summary] — [一句鼓励性的总结]

### Your Skill Profile — 你的技能概况

| Feature Area — 功能领域 | Score — 得分 | Mastery — 掌握程度 | Status — 状态 |
|-------------|-------|---------|--------|
| Slash Commands — 斜杠命令 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Memory — 记忆 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Skills — 技能 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Hooks — 钩子 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| MCP | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Subagents — 子代理 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Checkpoints — 检查点 | N/1 | [None/Proficient] — [未掌握 / 熟练] | [Learn/Mastered] — [学习 / 已掌握] |
| Advanced Features — 高级功能 | N/3 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| Plugins — 插件 | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |
| CLI | N/2 | [None/Basic/Proficient] — [未掌握 / 基础 / 熟练] | [Learn/Review/Mastered] — [学习 / 复习 / 已掌握] |

**Mastery key:** 0 = None, 1 = Basic, 2 = Proficient — 掌握程度说明：0 分为未掌握，1 分为基础，2 分为熟练

### Strength Areas — 优势领域
[List topics with score 2/2 — these are mastered] — [列出得到 2/2 分的主题，这些内容已经掌握]

### Priority Gaps (Learn Next) — 优先补习的内容
[List topics with score 0 — these need attention first, ordered by dependency] — [按依赖关系排列得分为 0 的主题，优先学习这些内容]

### Review Areas — 需要复习的领域
[List topics with score 1/2 — basics known but advanced features not yet used] — [列出得到 1/2 分的主题，已掌握基础但尚未使用高级功能]

### Your Personalized Learning Path — 个性化学习路线

[Output gap-specific learning path — see Step 4] — [针对知识缺口给出学习路线，见第 4 步]
```

## Learning Path (Step 4) · 学习路径（步骤 4）

```markdown
### Your Personalized Learning Path — 个性化学习路线

**Estimated time**: ~N hours (adjusted for your current skills) — 预计用时约 N 小时，按当前水平调整

#### Phase 1: [Phase Name] (~N hours) — 阶段 1：[阶段名称]（约 N 小时）
[Only if they have gaps in these areas] — [仅在这些领域有知识缺口时加入]

**[Topic Name]** — [Learn from scratch / Deep dive into advanced features] — [主题名称]：[从头学习 / 深入学习高级功能]
- Tutorial: [link to tutorial directory] — 教程：[教程目录链接]
- Focus on: [specific sections/concepts they need] — 重点：[需要学习的章节或概念]
- Key exercise: [one concrete exercise to do] — 核心练习：[一项具体练习]
- You'll know it's done when: [specific success criterion] — 完成标准：[具体的成功判据]

**[Topic Name]** — ... — [主题名称]……

---

#### Phase 2: [Phase Name] (~N hours) — 阶段 2：[阶段名称]（约 N 小时）
...

---

### Recommended Practice Projects — 推荐练习项目

Based on your gaps, try these real-world exercises to solidify your learning: — 针对薄弱环节，通过以下实际项目巩固所学。

1. **[Project name]**: [1-line description combining 2-3 gap topics] — [项目名称]：[用一句话介绍结合 2–3 个薄弱主题的项目]
2. **[Project name]**: [1-line description] — [项目名称]：[一句话描述]
3. **[Project name]**: [1-line description] — [项目名称]：[一句话描述]
```

---

**Last Updated / 最后更新**：2026 年 9 月 2 日
**Claude Code Version / Claude Code 版本**：2.1.257
**Sources / 参考来源**
- https://code.claude.com/docs/en/overview
