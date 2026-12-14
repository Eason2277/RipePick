# 项目进度与续做入口

> 核对日期：2026-12-14（Asia/Shanghai）。这是工作树快照；续做前重新检查 `git status`、当前代码和产品文档。

## 当前目标

完成 MVP 的一条可验证链路：用户描述当前饮食场景，RipePick 基于结构化水果与搭配数据给出水果和早餐建议，展示理由、适量提示、替代方案与必要注意事项。范围以 [MVP Brief](../product/MVP_BRIEF.md) 为准；长期方向与技术栈以 [Product](../product/PRODUCT.md) 为准。

## 已核对的当前事实

- 前端位于 `frontend/`，使用 Expo、React Native、TypeScript 和 Expo Router。首页有情境输入和季节内容；当前 `frontend/src/app/(tabs)/index.tsx` 的提交回调只把输入写入控制台，尚未请求推荐 API。
- 后端位于 `backend/`，使用 Go 和 Gin。`backend/main.go` 注册了 `POST /api/v1/recommendations`；`backend/recommendation_handler.go` 对有效请求返回 HTTP `503`，尚未产出推荐结果。
- `backend/openapi.yaml` 描述完整推荐业务结果，操作仍标记 `x-maturity: planned`。`backend/README.md` 解释澄清、无匹配、不可用的区别；文档中的结果不能视为已经运行通过。
- 产品原型、页面地图和候选状态放在 `product/`；页面是否被确认应查看 [原型清单](../product/PROTOTYPE_INVENTORY.md)。
- 当前工作树已有前端、后端、产品文档和项目规则的未提交改动；其中有已暂存和未暂存内容。续做时应保留这些改动，按实时差异判断归属。

- 12 月 14 日已确认 pgx 已导入，仓储扫描循环已写。openDatabase 仍缺错误消息和非空分支返回值，后端构建失败。此前的编译通过记录属于旧版本。
- 本地只读查询得到 31 种水果、25 条营养记录、4 个来源、2 条含奶蛋早餐。Go 程序读取待验证。

## 下一步

按[全项目推进计划书](PROJECT_PLAN.md)第 4 节执行。先补完现有 openDatabase，恢复编译，再核验连接、读取与失败路径。并行整理替代搭配和证据。后续以真机试用和用户反馈判断是否公开分发。

## 尚未验证

推荐接口、AI、前后端联通、空库重建、双端安装及公开下载均未在本次检查中验证。完整验收项见计划书。
