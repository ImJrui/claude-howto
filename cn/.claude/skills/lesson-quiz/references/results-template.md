# Results Report Template · 结果报告模板

The output format for Step 5 ("Score and Present Results"). Fill the bracketed placeholders; keep the headings and table columns as shown.<br>步骤 5 的输出格式（“得分与结果展示”）。填写括号中的占位符；保持标题和表格列的形式不变。

```markdown
## Lesson Quiz Results: [Lesson Name] — 课后测验结果：[课程名称]

**Score: N/10** — [Grade label] — 得分 N/10，[评级]
**Quiz timing**: [Before / During / After] the lesson — 测验时间：[课前 / 课中 / 课后]
**Question breakdown**: N conceptual correct, N practical correct — 答题情况：概念题答对 N 道，实践题答对 N 道

### Per-Question Results — 逐题结果

| # | Category — 类别 | Question (short) — 题目简述 | Your Answer — 你的答案 | Result — 结果 |
|---|----------|-----------------|-------------|--------|
| 1 | Conceptual — 概念题 | [abbreviated question] — [简化后的题目] | [their answer] — [所选答案] | [Correct / Incorrect] — [正确 / 错误] |
| 2 | Practical — 实践题 | ... | ... | ... |
| ... | ... | ... | ... | ... |

### Incorrect Answers — Review These — 需要复习的错题

[For each incorrect answer, show:] — [逐一展示每道错题的以下内容]

**Q[N]: [Full question text]** — 第 N 题：[完整题干]
- Your answer: [what they chose] — 你的答案：[所选选项]
- Correct answer: [correct option] — 正确答案：[正确选项]
- Explanation: [why it's correct] — 解析：[正确的原因]
- Review: [specific section of the lesson README to re-read] — 复习：[本课 README 中需要重读的章节]

### [Timing-specific message] — [按测验时间给出反馈]

[If pre-test]: — [课前测验]
**Pre-test score: N/10.** This gives you a baseline! Focus your study on the topics you missed. After completing the lesson, retake the quiz to measure your improvement. — 课前得分 N/10。这是你的起点。请重点学习答错的知识点，完成课程后再次测验，看看自己进步了多少。

[If during]: — [课中测验]
**Progress check: N/10.** [If 7 or above: Great progress — keep going! If 5-6: Review the incorrect topics before continuing. If 0-4: Consider re-reading from the beginning.] — 学习进度 N/10。7 分及以上可继续学习，5–6 分先复习错题，0–4 分建议从头重读。

[If after]: — [课后测验]
**Mastery check: N/10.** [If 9-10: You've mastered this lesson! Move on to the next. If 7-8: Almost there — review the missed topics and retake. If <7: Spend more time with the lesson, especially the sections marked above.] — 掌握程度 N/10。9–10 分表示已掌握，可进入下一课。7–8 分先复习错题再重测。低于 7 分请多花时间学习，重点复习上面标出的章节。

### Recommended Next Steps — 建议的下一步

[Based on score and timing:] — [根据得分与测验时间给出建议]
- [If mastered]: Proceed to the next lesson in the roadmap: [next lesson link] — [已掌握] 按学习路线进入下一课：[下一课链接]
- [If proficient]: Review these specific sections, then retake: [list sections] — [熟练] 复习指定章节后再测验：[章节列表]
- [If developing or below]: Re-read the full lesson: [lesson link]. Focus on: [list weak categories] — [仍在学习或尚未入门] 重读整课：[课程链接]，重点关注：[薄弱类别]
- [Offer]: "Would you like to retake this quiz, try a different lesson, or get help with a specific topic?" — [询问] 你想重新测验、换一课，还是针对某个主题获得帮助？
```

---

**Last Updated / 最后更新**：2026 年 9 月 2 日
**Claude Code Version / Claude Code 版本**：2.1.257
**Sources / 参考来源**
- https://code.claude.com/docs/en/overview
