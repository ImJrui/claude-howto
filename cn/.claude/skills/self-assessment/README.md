# Self-Assessment & Learning Path Advisor · 自我评估与学习路径顾问

> Comprehensive Claude Code proficiency assessment that evaluates 10 feature areas, identifies skill gaps, and generates a personalized learning path to level up.<br>全面的 Claude Code 能力评估，涵盖 10 个领域，识别技能差距，并生成个性化学习路径以提升能力。

## Highlights · 亮点

- Two assessment modes: Quick (8 questions, 2 min) and Deep (5 rounds, 5 min)<br>两种评估模式：快速（8 题，2 分钟）和深入（5 轮，5 分钟）
- Evaluates 10 feature areas: Slash Commands, Memory, Skills, Hooks, MCP, Subagents, Checkpoints, Advanced Features, Plugins, CLI<br>评估 10 个功能领域：斜杠命令、记忆、技能、钩子、MCP、子代理、检查点、高级功能、插件、CLI
- Per-topic scoring with mastery levels (None / Basic / Proficient)<br>按主题进行评分，并设定掌握程度（无/基础/熟练）
- Gap analysis with dependency-aware prioritization / 找出薄弱项，根据主题间的依赖关系安排学习顺序
- Personalized learning path with specific exercises and success criteria<br>为个人学习路线配备具体练习和达标标准
- Follow-up actions: start learning, deep dive, practice project, or retake<br>后续行动：开始学习、深入钻研、实践项目或重新考试

## When to Use · 适用场景

| Say this... / 可以这样说 | Skill will... / 技能的响应 |
|---|---|
| "assess my level" / “评估我的水平” | Run the assessment quiz and determine your level / 参加评估测验，确定你的水平 |
| "where should I start" / “我应该从哪里开始” | Evaluate your experience and suggest a starting point / 评估你的经验，并提出一个起点 |
| "check my skills" / “检查我的技能” | Produce a detailed skill profile across all 10 areas / 生成所有 10 个领域的详细技能清单 |
| "what should I learn next" / “接下来我应该学什么” | Identify gaps and build a prioritized learning path / 找出差距，制定优先级高的学习路径 |

## How It Works · 工作原理

```mermaid
graph TD
    A["Choose assessment mode<br/>选择评估方式"] --> B["Answer quiz questions<br/>回答测验题"]
    B --> C["Score per-topic proficiency<br/>按主题评估掌握程度"]
    C --> D["Generate personalized learning path<br/>生成个性化学习路线"]
    D --> E["Start learning or deep dive<br/>开始学习或深入探索"]
    style A fill:#4CAF50,color:#fff
    style E fill:#2196F3,color:#fff
```

## Assessment Modes · 评估方式

### Quick Assessment (~2 min) · 快速评估（约 2 分钟）
- 8 yes/no experience questions across 2 rounds / 2 轮中 8 个是/否体验问题
- Determines overall level: Beginner / Intermediate / Advanced<br>确定整体水平：初学者/中级/高级
- Lists specific gaps with tutorial links / 列出具体的空白点及教程链接
- Best for: first-time users, quick check-ins / 适合：首次使用用户，快速签到

### Deep Assessment (~5 min) · 深度评估（约 5 分钟）
- 5 rounds of questions covering 10 feature areas (2 topics per round)<br>5 轮问题，涵盖 10 个领域（每轮 2 个主题）
- Per-topic scoring (0-2 points each, 20 points maximum — Checkpoints contributes 0-1, Advanced Features 0-3)<br>按主题评分（每主题 0-2 分，最高 20 分——检查点得 0-1 分，高级功能得 0-3 分）
- Mastery table with strength areas, priority gaps, and review items<br>掌握表，包含力量优势、优先级差距和审查事项
- Dependency-aware learning path with phases and time estimates<br>具有阶段和时间估计的依赖关系意识学习路径
- Recommended practice projects combining gap topics<br>推荐的实践项目，结合空白主题
- Best for: experienced users wanting to level up, periodic skill reviews<br>适合：希望提升水平的经验丰富用户，需要定期进行技能评估

## Usage · 用法

```text
/self-assessment
```

## Output · 输出

### Skill Profile Table · 技能概况表
Shows per-topic score, mastery level, and status (Learn / Review / Mastered).<br>每个主题的展示得分、掌握程度以及状态（学习/复习/掌握）。

### Personalized Learning Path · 个性化学习路径
- Organized into phases based on dependency order / 按照依赖顺序按阶段进行组织
- Each topic includes: tutorial link, focus areas, key exercise, success criterion<br>每个主题包括：教程链接、重点内容、关键练习、成功标准
- Time estimate adjusted for topics already mastered<br>根据已掌握的主题调整后的时间估计
- Practice projects combining multiple gap areas / 结合多个空白领域的实践项目

### Follow-up Actions · 后续行动
After results, choose to / 结果出来后，选择：
- Start the first gap tutorial with guided exercises<br>开始第一个间隙教程，包含指导性练习
- Deep dive into a specific gap area / 深入探究特定的空白领域
- Set up a practice project covering your gaps / 开展一个实践项目来弥补你的不足
- Retake in a different assessment mode / 以不同的评估方式重新考试
