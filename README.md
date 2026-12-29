# skills

收录 [mattpocock/skills](https://github.com/mattpocock/skills/tree/558baad362af1352fb24c7998d758ba15ed8d581) 的 10 个简体中文译本。每个技能独立成目录，保留上游英文标识、配套文件、执行流程和调用策略。点击技能名称即可阅读中文说明。

## 设计与重构

| 技能 | 用途 | 调用方式 |
| --- | --- | --- |
| [codebase-design](./codebase-design/SKILL.md) | 从调用方的角度判断如何简化接口、封装复杂行为和安排测试。 | 手动或自动 |
| [grilling](./grilling/SKILL.md) | 先核实事实，再按决策之间的依赖分轮提问，每题附建议。 | 手动或自动 |
| [domain-modeling](./domain-modeling/SKILL.md) | 对照代码澄清业务概念，随讨论更新术语表，必要时提议记录架构决策。 | 手动或自动 |
| [improve-codebase-architecture](./improve-codebase-architecture/SKILL.md) | 扫描重构机会，生成改动前后的 HTML 对比报告，再深入讨论选中的方案。 | 仅手动 |

## 审查、排错与调研

| 技能 | 用途 | 调用方式 |
| --- | --- | --- |
| [code-review](./code-review/SKILL.md) | 给定 Git 比较基线，分别检查项目编码规范与原始需求的落实情况。 | 手动或自动 |
| [diagnosing-bugs](./diagnosing-bugs/SKILL.md) | 复现并缩小故障范围，验证根因，修复后重跑原始场景。 | 手动或自动 |
| [research](./research/SKILL.md) | 在后台查阅一手资料，将逐项注明出处的调研结果保存到仓库。 | 手动或自动 |

## 交接与复盘

| 技能 | 用途 | 调用方式 |
| --- | --- | --- |
| [handoff](./handoff/SKILL.md) | 在系统临时目录生成脱敏的会话交接文档，引用已有计划和代码变更。 | 仅手动 |
| [writing-for-agents](./writing-for-agents/SKILL.md) | 编写技能说明、项目指引与参考资料，明确触发条件和完成标准。 | 手动或自动 |
| [retro](./retro/SKILL.md) | 复盘指定会话，按问题的严重程度提出工具、检查和项目规范方面的改进建议。 | 仅手动 |

## 关联与使用说明

- `improve-codebase-architecture` 生成报告时使用 `codebase-design`，选定方案后调用 `grilling` 和 `domain-modeling`。原版要求用简明英语撰写报告，样式和图表通过 CDN 加载。
- `retro` 会调用 `writing-for-agents`。未指定会话时，默认复盘当前会话。
- `code-review` 支持指定本地规格文档。缺少工单系统配置时，原版会提示运行 `setup-matt-pocock-skills`，本仓库未收录该配置技能。
- 调用方式沿用每个技能的 `agents/openai.yaml`。仅手动的技能还保留了上游 `SKILL.md` 中的 `disable-model-invocation` 字段，`handoff` 同时保留 `argument-hint`。

上游版本为 `558baad`，版权归 Matt Pocock 所有。原始许可见 [MIT License](./LICENSE)。
