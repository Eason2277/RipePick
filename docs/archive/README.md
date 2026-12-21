# 归档：历史交接快照

本目录存放过去阶段的交接文档。它们是带日期的历史快照，记录当时做到哪里、卡在哪里，**不覆盖当前基线**：产品范围以 [`product/MVP_BRIEF.md`](../../product/MVP_BRIEF.md) 为准，定位决定以 [`docs/decisions/`](../decisions/) 为准，当前进度以 [`docs/PROGRESS.md`](../PROGRESS.md) 和现场代码、Git 状态为准。

引用本目录内容前，先核对其中路径、状态和技术说法是否还成立；与当前文件冲突时，以当前文件为准。

| 文档 | 原位置 | 内容 |
|---|---|---|
| [HANDOFF-project.md](HANDOFF-project.md) | `docs/AGENT_HANDOFF.md` | 项目级交接：推进计划、数据库种子、Go 书稿等阶段记录。 |
| [HANDOFF-product.md](HANDOFF-product.md) | `product/AGENT_HANDOFF.md` | 产品交接：早期布局与原型状态，部分路径已过时。 |
| [HANDOFF-backend.md](HANDOFF-backend.md) | `backend/docs/AGENT_HANDOFF.md` | 后端交接：接口、DTO、Handler 的阶段状态。 |
| [HANDOFF-frontend.md](HANDOFF-frontend.md) | `frontend/docs/AGENT_HANDOFF.md` | 前端交接：Expo 导航与模板状态。 |

新交接不要再往本目录加：当前状态写进 `docs/PROGRESS.md`，重要决定写进 `docs/decisions/`。
