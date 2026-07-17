# GitHub 发布信息

## 推荐仓库名

```text
gaokao-chinese-score-analysis
```

## 仓库短描述

```text
高中语文单次考试成绩分析 Skill：基于小题分表生成模块诊断、作文分层、学生分层和讲评课优先级建议。
```

## Topics

```text
education
chinese
gaokao
score-analysis
teacher-tools
codex-skill
learning-analytics
```

## About 文案

这是一个面向高中语文教师的成绩分析 Skill。它把单次考试的小题分表转化为可执行的教学诊断，重点输出全班共性短板、学生分层名单、作文关注对象、模块得分率和讲评课优先级。项目强调真实教学场景中的可用性，同时设置隐私边界：公开仓库只保留规则、模板和脱敏示例，不上传真实学生姓名、考号和原始成绩表。

## GitHub README 开头推荐语

```text
本项目用于高中语文单次考试质量分析。输入班级小题分表后，Skill 会按题型模块计算得分率，识别共性短板题，划分学生跟进层级，并生成讲评课优先级建议。它适合教师在考后快速完成从“成绩数据”到“教学行动”的转化。
```

## 首次上传命令模板

先在 GitHub 新建一个空仓库，不要勾选自动生成 README、LICENSE 或 .gitignore。然后在本地项目目录中执行：

```powershell
git remote add origin https://github.com/你的用户名/gaokao-chinese-score-analysis.git
git push -u origin main
```

如果仓库名不同，把命令中的 `gaokao-chinese-score-analysis` 替换为你的实际仓库名。

## 隐私提醒

发布前再次确认：

- 不上传真实成绩表。
- 不上传含真实姓名、完整考号、班级敏感信息的文件。
- 示例分析只使用 `S01`、`S02` 这类脱敏编号。
- 如果后续加入截图、海报或视频，也只展示脱敏数据。
