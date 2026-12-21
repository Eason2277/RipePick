# RipePick 文档索引

文档按用途分类：产品是产品，技术是技术，Agent 在后台，历史交接进归档，学习材料单独放。从当前任务选择对应分类。产品和技术事实以当前文件、代码与 Git 状态为准；进度和交接文档是带日期的快照。

## 产品（`product/`）

产品文档的家。定位、范围、验证和原型都在这里，canonical 文档不搬家。

| 要了解什么 | 从哪里开始 | 文档职责 |
|---|---|---|
| 产品思路与当前方向 | [产品方向](../product/PRODUCT_DIRECTION.md) | 项目负责人 2026-12-17 至 12-18 确认的产品思路：1+2 结合、三条原则、Agent 的位置；产品文档入口。 |
| 当前 MVP 要验证什么 | [MVP Brief](../product/MVP_BRIEF.md) | 当前范围、目标用户、核心场景和完成标准；MVP 实现以此为准。 |
| 长期产品方向 | [Product](../product/PRODUCT.md) | 长期愿景与分阶段需求；与决策记录冲突的远期设想不自动进入 MVP。 |
| 定位如何用真人验证 | [人工验证方案](../product/VALIDATION_PLAN.md) | 8–12 人 × 5 个工作日的 concierge 测试：招募、每日流程、判断标准与结束访谈。 |
| 推荐流程如何验收 | [MVP 评估卡](../product/MVP_EVALUATION.md) | 把 MVP Brief 已有标准转成逐条可检查的记录，不新增产品需求。 |
| 界面与状态参考 | [原型清单](../product/PROTOTYPE_INVENTORY.md)、[页面关系图](../product/ripepick-mvp-page-map.svg)、[HTML/CSS 原型](../product/HTML-CSS/ripepick-home/) | 具体页面、交互和候选状态；以清单的确认状态为准。 |

## 技术（`docs/technical/` + 代码旁文档）

| 要了解什么 | 从哪里开始 | 文档职责 |
|---|---|---|
| 技术文档总览 | [技术文档索引](technical/README.md) | 跨模块技术文档与代码旁文档的登记表。 |
| 从现在到双端发布如何推进 | [全项目推进计划书](technical/PROJECT_PLAN.md) | 里程碑、首周任务、数据与接口验收、真机试用和公开分发。 |
| 本地数据库 | [本地 PostgreSQL](technical/LOCAL_POSTGRES.md)、[数据库说明](../backend/db/README.md) | 本地开发库连接方式；schema、迁移与种子数据范围。 |
| HTTP 请求和响应 | [OpenAPI](../backend/openapi.yaml)、[后端指南](../backend/README.md) | OpenAPI 是字段级契约；指南解释流程和维护方式。标记为 `planned` 的操作不代表完整实现。 |
| 前端与后端开发 | [前端 README](../frontend/README.md)、[后端 README](../backend/README.md) | 各模块的运行和开发说明，留在代码目录维护。 |

## Agent（`docs/agent/`）

App 有 Agent 部分，但它在后台：前台点选为主，对话只做兜底。

| 要了解什么 | 从哪里开始 | 文档职责 |
|---|---|---|
| Agent 层设计 | [AGENT_DESIGN.md](agent/AGENT_DESIGN.md) | Agent 的位置、职责、数据依赖、规则优先的分阶段路线、安全边界、兜底与评估。 |
| 上下文与隐私 | [CONTEXT_MANAGEMENT.md](agent/CONTEXT_MANAGEMENT.md) | 编码任务与 RipePick 自身 LLM 请求的上下文、隐私和超时实践。 |

## 决策（`docs/decisions/`）

| 要了解什么 | 从哪里开始 | 文档职责 |
|---|---|---|
| 定位为什么这样定 | [决策记录 0001：产品定位](decisions/0001-product-positioning.md) | 2026-12-18 拍板的三条决定、代价与重新评估条件。 |
| 决策记录怎么写 | [决策记录说明](decisions/README.md) | 新增决策记录的格式与同步基线的要求。 |

## 进度

| 要了解什么 | 从哪里开始 | 文档职责 |
|---|---|---|
| 现在做到哪里 | [项目进度](PROGRESS.md) | 当前目标、已核对事实、下一步和未验证项；续做时先核对现状。 |
| 协作规则 | [AGENTS.md](../AGENTS.md) | 全项目协作边界；模块规则见 `backend/AGENTS.md`、`frontend/AGENTS.md`。 |

## 归档（`docs/archive/`）

历史交接快照，不覆盖当前基线。引用前先核对路径与状态。清单与说明见 [归档索引](archive/README.md)。

## 学习（`docs/learning/`）

练手与学习材料，不进产品排期：[Go 工程书稿](learning/GO_BOOK_DRAFT.md)、[React 面试练习](learning/REACT_INTERVIEW_PRACTICE_2026-10-13.md)。

## 文档维护

- 产品定位、范围和成功标准有意改变时，更新 `product/MVP_BRIEF.md`，重大选择先写 `docs/decisions/` 决策记录并交叉链接。
- API 行为改变时，先维护 `backend/openapi.yaml`，再核对实现、客户端和后端指南。
- 跨模块技术文档放 `docs/technical/`；只描述单个模块运行方式的文档留在该模块目录，并在技术索引登记。
- Agent 能力、prompt、上下文或超时行为改变时，同步 `docs/agent/` 对应文档。
- 进度页只记录可核对的当前事实与下一步；历史交接保留历史语境，续做时以现场证据为准。
