---
name: gaokao-chinese-score-analysis
description: Analyze a single high-school Chinese exam score table for teachers. Use when the user asks to analyze 高中语文单次考试成绩, 小题分, 班级质量分析, 语文模块得分率, 作文分层, 学生分层, 共性短板题, 个人相对短板, 讲评课优先级, or wants to turn score data into actionable teaching diagnosis.
---

# 高中语文单次考试成绩分析

## Core Task

Turn one high-school Chinese exam score table into teacher-actionable diagnosis:

1. 小题失分诊断
2. 模块短板诊断
3. 学生分层名单
4. 作文关注名单
5. 讲评课优先级
6. 后续教学干预建议

Do not stop at average score and ranking. The goal is to answer: this exam shows what teaching problem, which students need follow-up, and what should be taught or practiced next.

## Required Workflow

1. Read the spreadsheet structure first: title, sheet names, header rows, student rows, score columns, total score column.
2. Identify question numbers, full marks, student identifiers, total score, and essay score.
3. Apply the rules in `references/rules.md`.
4. Use the output structure in `references/output-template.md`.
5. Follow privacy and interpretation boundaries in `references/privacy-boundaries.md`.
6. If the user asks for a sample style or the output feels under-specified, read `references/example-analysis.md` for a validated anonymized example.

## Minimum Inputs

- A score table with student identifier, question-level scores, and total score.
- Full marks for each question, either from the table or supplied by the user.
- Chinese exam total score, defaulting to 150 only when confirmed or strongly implied.

If the table does not include module mapping, ask the user to provide question-to-module mapping before producing module diagnosis.

## Output Principles

- Separate class-wide problems from individual student problems.
- Do not label students negatively.
- Do not infer attitude, family background, intelligence, or personality from scores.
- For public/demo/GitHub materials, anonymize student names.
- Mark uncertain conclusions as requiring manual review with the exam paper, answer sheets, or classroom observation.

## References

- Analysis rules: `references/rules.md`
- Output template: `references/output-template.md`
- Privacy boundaries: `references/privacy-boundaries.md`
- Anonymized example output: `references/example-analysis.md`
