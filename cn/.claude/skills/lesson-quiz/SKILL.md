---
name: lesson-quiz
description: "Test a learner on a single Claude Code tutorial lesson (01-10) with 10 questions, scoring answers and flagging weak spots. Use before, during, or after a lesson. Don't use for whole-tutorial assessment or explaining a topic instead of testing it. — 用 10 道题考查 Claude Code 教程中的单个模块（01–10），为答案评分并指出薄弱环节。可在课前、课中或课后使用。若要评估整套教程的掌握情况，或用户想听主题讲解而非参加测验，请勿使用此技能。"
effort: high
metadata:
  version: 1.6.11
  author: Luong NGUYEN
---

# Lesson Quiz · 单课测验

Interactive quiz that tests understanding of a specific Claude Code lesson with 10 questions, provides per-question feedback, and identifies areas to review.<br>互动测验，通过 10 道问题检验对特定 Claude Code 课程的理解程度，每道题都会提供反馈，并指出需要复习的环节。

## Prerequisites · 准备工作

This skill requires / 这项技能需要：

- The tutorial repo checked out, so the lesson directories `01-slash-commands/` … `10-cli/` and each `README.md` are readable.<br>教程仓库已成功下载，因此 `01-slash-commands/` … `10-cli/` 这些目录及其 README.md 都可读取。
- `references/question-bank.md` present in this skill (the source of all questions).<br>`references/question-bank.md` 存在于这项技能中（所有问题的来源）。

Before starting, confirm the target lesson's `README.md` exists. If it is missing, do not fabricate questions — warn the user and ask them to check the repository structure (see Error Handling).<br>在开始之前，请确认目标课程的 `README.md` 存在。如果缺失，不要自行编造问题——应提醒用户检查仓库结构（参见错误处理）。

**Guardrails / 注意事项**：

- **Never invent questions or answers.** Ask only questions drawn from `references/question-bank.md` for the selected lesson; if the bank lacks entries for a lesson, say so rather than making them up.<br>**不要编造问题或答案。** 只提出与所选课程相关的 `references/question-bank.md` 中的问题；如果课程没有相关记录，就说明这一点，而不是编造出来。
- **Score accurately.** Track which shuffled position holds the correct answer for every question and validate each response against it — never guess a score.<br>**得分准确无误。** 记录每个问题在何种随机排列中对应正确答案，并据此验证每个回答——切勿猜测得分。
- **Confirm timing before scoring.** The pre/during/after choice changes how results are framed; do not skip it.<br>在计分前确认时间。选择“课前/课中/课后”会改变结果的呈现方式，不可遗漏。

## Instructions · 操作说明

### Step 1: Determine the Lesson · 步骤 1：确定课程

If the user provided a lesson as an argument (e.g., `/lesson-quiz hooks` or `/lesson-quiz 03`), map it to the lesson directory:<br>如果用户提供了某课程作为参数（例如 `/lesson-quiz hooks` 或 `/lesson-quiz 03`），则将其映射到课程目录中：

**Lesson mapping / 课程对应关系**：
- `01`, `slash-commands`, `commands` → 01-slash-commands
- `02`, `memory` → 02-memory
- `03`, `skills` → 03-skills
- `04`, `subagents`, `agents` → 04-subagents
- `05`, `mcp` → 05-mcp
- `06`, `hooks` → 06-hooks
- `07`, `plugins` → 07-plugins
- `08`, `checkpoints`, `checkpoint` → 08-checkpoints
- `09`, `advanced`, `advanced-features` → 09-advanced-features
- `10`, `cli` → 10-cli

If no argument was provided, present a selection prompt using AskUserQuestion:<br>如果没有提供任何参数，则使用 AskUserQuestion 给出选择提示：

**Question 1** (header: "Lesson") / **问题 1**（标题：“课程”）：
"Which lesson do you want to quiz on?" / “你想测试哪一课？”
Options / 选项：
1. "Slash Commands (01)" — Custom commands, skills, frontmatter, arguments<br>“斜杠命令 (01)” — 自定义命令、技能、文件头元数据、参数
2. "Memory (02)" — CLAUDE.md, memory hierarchy, rules, auto memory<br>“记忆（02）” — CLAUDE.md，记忆层次结构，规则，自动记忆
3. "Skills (03)" — Progressive disclosure, auto-invocation, SKILL.md<br>“技能 (03)” — 渐进式披露，自动调用，SKILL.md
4. "Subagents (04)" — Task delegation, agent config, isolation<br>“子代理 (04)” — 任务分配，代理配置，隔离

**Question 2** (header: "Lesson") / **问题 2**（标题：“课程”）：
"Which lesson do you want to quiz on? (continued)"<br>“你想测试哪一课？（继续）”
Options / 选项：
1. "MCP (05)" — External integration, transport, servers, tool search<br>“MCP (05)” — 外部集成、传输、服务器、工具搜索
2. "Hooks (06)" — Event automation, PreToolUse, exit codes, JSON I/O<br>“钩子 (06)” — 事件自动化，PreToolUse，退出码，JSON I/O
3. "Plugins (07)" — Bundled solutions, marketplace, plugin.json<br>“插件（07）”——打包解决方案、插件市场、plugin.json
4. "More lessons..." — Checkpoints, Advanced Features, CLI<br>“更多课程……” — 检查点，高级功能，CLI

If "More lessons..." is selected, present: / 如果选择了“更多课程…”，则展示：

**Question 3** (header: "Lesson") / **问题 3**（标题：“课程”）：
"Select your lesson:" / “选择你的课程”
Options / 选项：
1. "Checkpoints (08)" — Rewind, restore, safe experimentation<br>“检查点 (08)” — 回退、恢复、安全实验
2. "Advanced Features (09)" — Planning, permissions, print mode, thinking<br>“高级功能（09）” — 规划、权限、打印模式、思考
3. "CLI Reference (10)" — Flags, output formats, scripting, piping<br>“CLI 参考（10）” — 标志、输出格式、脚本编写、管道操作

### Step 2: Read the Lesson Content · 步骤 2：阅读课程内容

Read the lesson README.md file to refresh context:<br>阅读课程的 README.md，回顾课程内容：
- Read file: `<lesson-directory>/README.md`<br>读取文件：`<lesson-directory>/README.md`

Then use the question bank from `references/question-bank.md` for that lesson (10 pre-written questions with answers and explanations). To stay within the context budget, read only the one selected lesson's README — not all ten.<br>然后使用 `references/question-bank.md` 中该课的题库——其中包含 10 道带答案和解析的预编问题。为节省上下文，只读取所选课程的 README，无需读取全部十课的 README。

### Step 3: Present the Quiz · 步骤 3：展示测验

Ask the user about quiz timing context: / 询问用户关于测验时间安排的情况：

Use AskUserQuestion (header: "Timing"):<br>使用 AskUserQuestion（标题：“时间”）：
"When are you taking this quiz relative to the lesson?"<br>“你是在学习这节课的哪个阶段参加测验的？”
Options / 选项：
1. "Before (pre-test)" — I haven't read the lesson yet, testing my prior knowledge<br>“课前（预测试）”——我还没有阅读课程内容，正在检验我的先前知识
2. "During (progress check)" — I'm partway through the lesson<br>“课中（进度检查）”——我正在学习课程的中段
3. "After (mastery check)" — I've completed the lesson and want to verify understanding<br>“课后（检查掌握程度）”——我已经完成了课程，想要确认自己的理解程度

This context affects how the results are framed (see Step 5).<br>这种上下文会影响结果的呈现方式（参见步骤 5）。

### Step 4: Present Questions in Rounds · 步骤 4：分轮出题

Present 10 questions from the question bank in rounds of 2 questions each (5 rounds total). Each question uses AskUserQuestion with the question text and 3-4 answer options.<br>以每轮 2 题的形式从题库中呈现 10 道题（共 5 轮）。每道题都使用 AskUserQuestion 标记，并附有题目说明以及 3-4 个选项。

**IMPORTANT / 重要**：Use AskUserQuestion with max 4 options per question, 2 questions per round.<br>使用 AskUserQuestion，每个问题最多有 4 个选项，每轮有 2 个问题。

For each round, present 2 questions. After the user answers each round, immediately show per-question feedback: whether each answer was correct or incorrect, and if incorrect, show the correct answer and a brief explanation. Then proceed to the next round. After all 5 rounds, proceed to final scoring.<br>每轮会提出 2 个问题。用户回答完每轮问题后，立即给出针对每个问题的反馈：说明该答案是否正确，如果不正确，则展示正确答案及简要解释。之后进入下一轮。完成 5 轮后，进行最终评分。

**Question format per round / 每轮问题的形式**：

Each question from the question bank has: / 题库中的每个问题都是：
- `question` — The question text / 问题文本
- `options` — 3-4 answer choices (one correct, labeled in the bank)<br>3-4 个选项（一个正确，在表格中标注）
- `correct` — The correct answer label / 正确的答案标签
- `explanation` — Why the answer is correct / 为什么答案是正确的
- `category` — "conceptual" or "practical" / “概念题”或“实践题”

**CRITICAL — Shuffle answer options / 重要——随机排列选项**：For each question, you MUST randomize the order of the answer options before presenting them via AskUserQuestion. Do NOT present them in the order they appear in the question bank (A, B, C, D), and do NOT place the correct answer first. Use a different random permutation for each question. Track which shuffled position contains the correct answer so you can score accurately.<br>对于每个问题，必须在通过 AskUserQuestion 呈现答案选项之前对选项顺序进行随机排列。不要按照问题库中出现的顺序（A、B、C、D）来呈现选项，也不要将正确答案放在最前面。每个问题都应使用不同的随机排列方式。记录下包含正确答案的随机排列位置，这样就能准确得分了。

Example: If the question bank lists options A (correct), B, C, D — you might present them as: C, A, D, B. The correct answer is now in position 2.<br>例如：如果题库中选项为 A（正确）、B、C、D，你可以将其排列为：C、A、D、B。此时正确答案位于第 2 位。

Present each question using AskUserQuestion. Record the user's answer for each.<br>每个问题都用 AskUserQuestion 表示。记录用户的回答。

### Step 5: Score and Present Results · 步骤 5：评分并展示结果

After all rounds, calculate the score and present results.<br>所有轮次结束后，计算得分并展示结果。

**Scoring / 评分**：
- Each correct answer = 1 point / 每个正确答案 = 1 分
- Total possible = 10 points / 总可能得分 = 10 分

**Grade scale / 等级标准**：
- 9-10: Mastered — Excellent understanding / 9-10：掌握程度高——理解非常出色
- 7-8: Proficient — Good grasp, minor gaps / 7-8：熟练 — 掌握良好，有一些细微不足
- 5-6: Developing — Fundamentals understood, needs review<br>5-6：发展阶段——基础概念已掌握，需进行回顾
- 3-4: Beginning — Significant gaps, review recommended<br>3-4：开始阶段——存在重大差距，建议进行审查
- 0-2: Not yet — Start from the beginning of this lesson<br>0-2：尚未开始——从本课开头学起

**Output format / 输出格式**：Follow the report template in `references/results-template.md`. It defines the score line, the per-question results table, the "Incorrect Answers — Review These" block, the timing-specific message (pre-test / during / after), and the "Recommended Next Steps" section. Fill its bracketed placeholders with this run's data.<br>遵循 `references/results-template.md` 中的报告模板。该模板包含评分标准、每道题目的结果表格、“错误答案——请查看”部分、与测试时间相关的信息（预测试/测试过程中/测试后），以及“建议下一步措施”部分。请将模板中的占位符用本次测试的数据填充。

### Step 6: Offer Follow-up · 步骤 6：提供后续选项

After presenting results, use AskUserQuestion:<br>展示结果后，使用 AskUserQuestion：

"What would you like to do next?" / “你接下来想做什么？”
Options / 选项：
1. "Retake this quiz" — Try the same lesson quiz again<br>“重新做这个测验” — 再试一次同一课的测验
2. "Quiz another lesson" — Switch to a different lesson<br>“换一课测验” — 切换到另一节课
3. "Explain a topic I missed" — Get a detailed explanation of an incorrect answer<br>“解释我没懂的课题” — 获得对错误答案的详细解释
4. "Done" — End the quiz session / “完成” — 结束测验环节

If **Retake**: Go back to Step 4 (skip timing question, use same timing).<br>如果选择**重新尝试**：则返回步骤 4（跳过测验时机问题，使用上次选定的测验时机）。
If **Quiz another lesson**: Go back to Step 1.<br>如果**再测试一课**：回到步骤 1。
If **Explain a topic**: Ask which question number, then read the relevant section from the lesson README.md and explain it with examples.<br>如果**讲解某个主题**：先询问问题编号，然后阅读课程 README.md 中的相关部分，并用例子进行讲解。

## Acceptance Criteria · 验收标准

A completed quiz run must satisfy all of these — verify each before presenting final results:<br>完成的测验必须满足所有要求——在呈现最终结果之前，需逐一验证这些要求是否得到满足：

- Exactly one lesson (01-10) was resolved before any question was asked.<br>在提出任何问题之前，已确定且只选定了一节课（01-10）。
- The timing context (before / during / after) was captured via AskUserQuestion.<br>时间上下文（课前/课中/课后）通过 AskUserQuestion 被记录下来。
- 10 questions from `references/question-bank.md` for that lesson were presented, in 5 rounds of 2, with answer options shuffled per question.<br>该课程共提出了 10 道 `references/question-bank.md` 题，分为 5 轮，每轮 2 题，每题的选项顺序都进行了打乱。
- Every answer was scored against the tracked correct-position, producing an integer score in the range 0-10.<br>每个答案都根据正确位置来评分，得到 0 到 10 之间的整数分数。
- **Expected output / 预期输出**：a `## Lesson Quiz Results` report containing the score line (`Score: N/10` with a grade label), the per-question results table, an "Incorrect Answers — Review These" block for each miss, and a timing-specific message.<br>一份 `## Lesson Quiz Results` 报告，包含得分行（带有等级标签的 `Score: N/10`）、每题结果表格、针对每道错误题目的“错误答案——请查看”板块，以及与答题时间相关的提示信息。
- The follow-up prompt (retake / another lesson / explain / done) was offered.<br>提供了后续提示（重做/换一课/讲解/完成）。

Example: for a 7/10 "after" run on Hooks, the report asserts `Score: 7/10 — Proficient`, lists all 10 rows in the results table, and expands the 3 incorrect questions with correct answer, explanation, and a review pointer.<br>例如：对于在钩子上进行的 7/10“之后”的测试，报告会列出 `Score: 7/10 — Proficient` 值，同时列出结果表中的所有 10 行数据；对于 3 个错误的问题，则提供正确答案、解释以及点评提示。

## Edge Cases & Error Handling · 边缘情况与错误处理

### Invalid lesson argument · 无效的课程参数
If the argument doesn't match any lesson, show the valid lesson list and ask the user to pick one.<br>如果该参数与任何课程都不匹配，则显示有效的课程列表，让用户选择其中一个。

### User wants to quit mid-quiz · 用户希望在考试中途退出
If the user indicates they want to stop during any round, present partial results for the questions answered so far (score out of the number attempted, not out of 10).<br>如果用户表示希望在某一轮中停止，则显示已回答问题的部分结果（以已答题数为分母）。

### Lesson README not found · 找不到课程 README 文件
If the README.md file doesn't exist at the expected path, inform the user and suggest checking the repository structure. Do not proceed with fabricated content.<br>如果 README.md 文件不存在于预期路径中，请告知用户，并建议检查仓库结构。不要使用伪造的内容进行后续操作。

### Question bank missing entries for a lesson · 题库缺少所选课程的题目
If `references/question-bank.md` has no questions for the resolved lesson, tell the user and stop — never invent questions to fill the gap.<br>如果 `references/question-bank.md` 中没有所选课程的题目，请告知用户并停止，切勿自行编题。

## Validation · 验证

### Triggering test suite · 触发测试套件

**Should trigger / 应该触发**：
- "quiz me on hooks" / “用钩子来考我”
- "lesson quiz" / “课程测验”
- "test my knowledge of lesson 3" / “测试我对第 3 课的了解”
- "practice quiz for MCP" / “MCP 练习测验”
- "do I understand skills" / “我理解技能吗”
- "quiz me on slash commands" / “用斜杠命令问我问题”
- "lesson-quiz 06" / “课程测验 06”
- "test me on checkpoints" / “在检查点测试我”
- "how well do I know the CLI" / “我对 CLI 了解得怎么样”
- "quiz me before I start the memory lesson" / “在开始记忆课程之前先考考我”

**Should NOT trigger / 不应触发**：
- "assess my overall level" (use /self-assessment)<br>“评估我的整体水平”（用 /self-assessment 表示）
- "explain hooks to me" / “给我解释一下钩子”
- "create a hook" / “创建钩子”
- "what is MCP" / “MCP 是什么”
- "review my code" / “审查我的代码”
