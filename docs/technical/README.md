# 技术文档索引

产品是产品，技术是技术：本目录只放跨模块的技术推进与环境文档。产品范围与定位见 [`product/`](../../product/)，Agent 层设计见 [`docs/agent/`](../agent/)，定位决定见 [`docs/decisions/`](../decisions/)。

## 本目录

| 文档 | 职责 |
|---|---|
| [全项目推进计划书](PROJECT_PLAN.md) | 从现在到双端发布的里程碑、首周任务、数据与接口验收、真机试用和公开分发。排期是执行建议，产品范围以 MVP Brief 为准。 |
| [本地 PostgreSQL](LOCAL_POSTGRES.md) | 本地开发数据库的连接与使用说明。 |

## 代码旁文档（留在代码目录，不搬进本目录）

以下文档与代码同目录维护，原因是它们描述的是该模块的运行方式、契约或协作规则，改代码时要顺手改文档，放远了必然过期。本目录只做索引，不复制内容。

| 文档 | 职责 |
|---|---|
| [后端指南](../../backend/README.md) | Go 后端的运行、接口流程与维护规则。 |
| [前端 README](../../frontend/README.md) | Expo / React Native 前端的运行与开发说明。 |
| [OpenAPI 契约](../../backend/openapi.yaml) | HTTP 请求/响应的字段级契约，标记为 `planned` 的操作不代表已实现。 |
| [数据库说明](../../backend/db/README.md) | schema、迁移与种子数据的范围和维护方式。 |
| [根 AGENTS.md](../../AGENTS.md) | 全项目协作规则。 |
| [后端 AGENTS.md](../../backend/AGENTS.md) | 后端模块的协作规则。 |
| [前端 AGENTS.md](../../frontend/AGENTS.md) | 前端模块的协作规则。 |

## 维护约定

- 跨模块的技术计划、环境说明放本目录；只描述单个模块运行方式的文档留在该模块目录，并在上表登记。
- API 行为改变时，先维护 `backend/openapi.yaml`，再核对实现、客户端和后端指南。
- 产品定位、范围和成功标准不在本目录定义，见 `product/MVP_BRIEF.md` 与 `docs/decisions/`。
