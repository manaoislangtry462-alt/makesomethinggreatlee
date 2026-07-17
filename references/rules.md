# 高中语文单次考试成绩分析规则

## 1. Field Understanding

Expected fields:

| Field | Meaning |
| --- | --- |
| 考号 | Student identifier |
| 班级 | Class |
| 姓名 | Student name, allowed only for local/private analysis |
| 方向/选考班 | Track or elective class |
| 小题得分 | Question-level scores |
| 总分 | Chinese exam total score |

For external display, GitHub, demo video, poster, or public examples, anonymize names and use student IDs or masked exam IDs.

## 2. Module Mapping

Use this mapping when the exam follows the confirmed structure:

| Questions | Module |
| --- | --- |
| 1-5 | 论述类文本 |
| 6-9 | 文学类文本 |
| 10-14 | 文言文 |
| 15-16 | 诗歌鉴赏 |
| 17 | 默写 |
| 18-22 | 语言文字运用 |
| 23 | 作文 |

If a future exam uses a different structure, ask the user to confirm the mapping.

## 3. Question Loss Diagnosis

Separate question diagnosis into two categories.

### 3.1 共性短板题

Purpose: guide whole-class lecture and review.

Mark a question as class-wide weakness when:

- Class scoring rate is below 60%, or
- It is among the lowest five questions by scoring rate.

Output:

- Question number
- Full mark
- Average score
- Scoring rate
- Zero-score count if available
- Module
- Whether it should enter lecture priority

### 3.2 个人相对短板题

Purpose: guide individual follow-up.

Use both rules:

1. Lower-than-self-level rule: the student's question scoring rate is below 60% and clearly lower than the student's non-essay overall scoring rate.
2. Others-can-but-this-student-cannot rule: the class scoring rate for the question is at least 60%, but the student's question scoring rate is below 60%.

Do not use class-wide collapsed questions alone to label individual weakness. Put those into whole-class lecture priority.

## 4. Module Diagnosis

For each module, calculate:

- Module full mark
- Module average score
- Module scoring rate
- Number of students below 60%
- Module weakness rank

Use this interpretation:

| Scoring Rate | Interpretation |
| --- | --- |
| >= 70% | 相对稳定 |
| 60%-69% | 可提升 |
| 45%-59% | 明显短板 |
| < 45% | 严重短板 |

Important module-specific notes:

- 语言文字运用 below 45% should enter first-priority lecture review.
- 文言文 and 默写 below 60% should enter foundational consolidation.
- 作文 should not only use below-60% as weakness; also check whether there are students above 49.

## 5. Total Score Layering

Chinese full score: 150.

| Layer | Standard |
| --- | --- |
| 尖子保持 | Total >= 120 |
| 高分潜力 | 105-119 |
| 重点冲刺 | 95-104 |
| 可提升临界 | 85-94 |
| 基础补救 | 70-84 |
| 重点关注 | < 70 |

## 6. 高分潜力 Subtypes

For students in 105-119, evaluate both essay and non-essay scores.

| Type | Rule |
| --- | --- |
| 作文提分型 | Total 105-119 and essay < 49 |
| 小题提分型 | Total 105-119, essay >= 49, but question/module weakness is obvious |
| 稳定冲高型 | Total 105-119, essay and question/module performance are both relatively stable |

## 7. Essay Layering

Essay full score: 60.

| Essay Layer | Standard |
| --- | --- |
| 作文重点关注 | Essay < 45 |
| 作文临界提升 | Essay 45-48 |
| 作文高分突破 | Essay >= 49 |

Analyze:

- Whether essay drags down total score.
- Whether high-score students are blocked below 120 by essay.
- Whether the class lacks 49+ essays.
- Whether low essay scores are individual or class-wide.

## 8. Teaching Interpretation

Translate data into teaching actions:

- Whole-class weak modules -> lecture priority.
- Common weak questions -> review examples and methods.
- Personal relative weakness -> individual follow-up or small-group practice.
- Essay layer -> writing intervention strategy.

Always connect suggestions to the data that triggered them.
