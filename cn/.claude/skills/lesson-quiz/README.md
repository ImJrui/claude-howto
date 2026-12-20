# Lesson Quiz · 课后测验

> Interactive quiz that tests your understanding of a specific Claude Code lesson with 10 questions, per-question feedback, and targeted review guidance.<br>互动测验，通过 10 道题目测试你对特定 Claude Code 课程的理解程度，每题都有反馈，还有针对性的复习指导。

## Highlights · 亮点

- 10 questions per lesson mixing conceptual understanding and practical application<br>每节课有 10 个问题，结合概念理解与实际应用
- Covers all 10 lessons (01-Slash Commands through 10-CLI)<br>涵盖全部 10 节课（01-斜杠命令到 10-CLI）
- Three timing modes: pre-test, progress check, or mastery verification<br>三种测试模式：预测试、进度检查或掌握度验证
- Per-question feedback with correct answers and explanations<br>每个问题的反馈都包含正确答案和解释
- Targeted review recommendations pointing to specific lesson sections<br>针对特定课程章节的审查建议
- 100-question bank across all lessons in `references/question-bank.md`<br>`references/question-bank.md` 所有课程中的 100 题题库

## When to Use · 适用场景

| Say this... / 可以这样说 | Skill will... / 技能的响应 |
|---|---|
| "quiz me on hooks" / “用钩子来考我” | Run a 10-question quiz on Lesson 06: Hooks / 在第 06 课进行 10 题测验：钩子 |
| "lesson quiz 03" / “课程测验 03” | Test your knowledge of Lesson 03: Skills / 测试你对第 03 课的了解：技能 |
| "do I understand MCP" / “我理解 MCP 吗” | Assess your understanding of Lesson 05: MCP / 检验你对第 05 课 MCP 的掌握程度 |
| "practice quiz" / “练习测验” | Let you pick a lesson, then quiz you / 让你选择一课，然后进行测验 |

## How It Works · 工作原理

```mermaid
graph TD
    A["Select lesson<br/>选择课程"] --> B["Choose timing: pre/during/after<br/>选择测验时间：课前、课中或课后"]
    B --> C["Answer 10 questions in 5 rounds<br/>分 5 轮回答 10 道题"]
    C --> D["Score and review feedback<br/>查看得分和反馈"]
    style A fill:#4CAF50,color:#fff
    style D fill:#2196F3,color:#fff
```

## Usage · 用法

```text
/lesson-quiz [lesson-name-or-number]
```

Examples / 示例：
```text
/lesson-quiz hooks
/lesson-quiz 03
/lesson-quiz advanced-features
/lesson-quiz           # (prompts for lesson selection) — 提示选择课程
```

## Output · 输出

### Score Report · 成绩报告
- Total score out of 10 with grade (Mastered / Proficient / Developing / Beginning / Not yet)<br>总分为 10 分，并标注等级（掌握 / 熟练 / 发展中 / 初学者 / 尚未）
- Breakdown by question category (conceptual vs. practical)<br>按问题类别划分（概念性与实用性）

### Per-Question Feedback · 问题反馈
For each incorrect answer / 对于每一个错误的答案：
- What you answered vs. the correct answer / 你给出的答案与正确答案的差异
- Explanation of why the correct answer is right / 说明为什么正确答案是正确的
- Specific section of the lesson to review / 课程中需要复习的具体章节

### Timing-Aware Guidance · 时间感知引导
- **Pre-test / 预测试**：Establishes baseline, highlights areas to focus on while studying<br>建立基准，指出学习时需要重点关注的区域
- **During / 在……期间**：Identifies what you've grasped and what to revisit<br>识别你已经掌握的内容以及需要重新学习的内容
- **After / 修改后**：Confirms mastery or pinpoints remaining gaps / 确认掌握情况或指出剩余不足之处

## Resources · 资源

| Path / 路径 | Description / 描述 |
|---|---|
| `references/question-bank.md` | 100 pre-written questions (10 per lesson) with answers, explanations, and review pointers<br>100 个预写好的问题（每课 10 个），包含答案、解释和复习提示 |

---

**Last Updated / 最后更新**：2026 年 11 月 1 日
**Claude Code Version / Claude Code 版本**：2.1.316
**Sources / 参考来源**
- https://code.claude.com/docs/en/mcp#tool-search-through-an-llm-gateway
- https://code.claude.com/docs/en/sub-agents#resume-subagents
- https://code.claude.com/docs/en/permission-modes
- https://code.claude.com/docs/en/changelog#2-1-311
