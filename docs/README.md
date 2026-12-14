# RipePick 文档索引

从当前任务选择对应文档。产品和技术事实以当前文件、代码与 Git 状态为准；进度和交接文档是带日期的快照。

| 要了解什么 | 从哪里开始 | 文档职责 |
| --- | --- | --- |
| 当前 MVP 要验证什么 | [MVP Brief](../product/MVP_BRIEF.md) | 当前范围、用户流程、输出和完成标准；MVP 实现以此为准。 |
| 长期产品方向和技术选择 | [Product](../product/PRODUCT.md) | 长期愿景、分阶段需求、架构与技术栈；其中的未来能力不自动进入 MVP。 |
| 界面与状态参考 | [原型清单](../product/PROTOTYPE_INVENTORY.md)、[页面关系图](../product/ripepick-mvp-page-map.svg)、[HTML/CSS 原型](../product/HTML-CSS/ripepick-home/) | 具体页面、交互和候选状态；以清单的确认状态为准。 |
| 推荐流程如何验收 | [MVP 评估卡](../product/MVP_EVALUATION.md) | 把 MVP Brief 已有标准转成逐条可检查的记录，不新增产品需求。 |
| HTTP 请求和响应 | [OpenAPI](../backend/openapi.yaml)、[后端指南](../backend/README.md) | OpenAPI 是字段级契约；指南解释流程和维护方式。标记为 `planned` 的操作不代表完整实现。 |
| 前端与后端开发 | [前端 README](../frontend/README.md)、[后端 README](../backend/README.md) | 各模块的运行和开发说明。 |
| 从现在到双端发布如何推进 | [全项目推进计划书](PROJECT_PLAN.md) | 里程碑、首周任务、数据与接口验收、真机试用和公开分发。 |
| 现在做到哪里 | [项目进度](PROGRESS.md) | 当前目标、已核对事实、下一步和未验证项；续做时先核对现状。 |
| 历史交接 | [产品交接](../product/AGENT_HANDOFF.md)、[前端交接](../frontend/docs/AGENT_HANDOFF.md)、[后端交接](../backend/docs/AGENT_HANDOFF.md) | 旧任务的上下文，不能覆盖当前代码、Git 状态或产品基线。 |
| 协作和上下文规则 | [AGENTS.md](../AGENTS.md)、[上下文管理](../product/CONTEXT_MANAGEMENT.md) | 协作边界；后者专用于上下文、隐私和超时相关工作。 |

## 文档维护

- 产品定位、范围和成功标准有意改变时，更新 `product/MVP_BRIEF.md` 或 `product/PRODUCT.md`，并核对两者一致。
- API 行为改变时，先维护 `backend/openapi.yaml`，再核对实现、客户端和必要的后端指南说明。
- 重大技术或产品选择需要保留背景、选择、依据、风险与重新评估条件；写法见[决策记录说明](decisions/README.md)。不要为了记录普通进度而新增决策。
- 进度页只记录可核对的当前事实与下一步。历史交接保留历史语境，续做时以现场证据为准。
