---
name: ripepick-go-book
description: Write and revise RipePick's Markdown Go engineering book from verified project code, with rigorous textbook structure, hands-on exercises, and sourced AI-era engineering context. Use for book chapters and learning material, not ordinary code changes.
---

# RipePick Go 实战写书

用本技能维护 `docs/learning/GO_BOOK_DRAFT.md` 及后续分章 Markdown（学习材料已归入 `docs/learning/`，与产品、技术文档分开）。先阅读全局 `apply-magellan-leadership` 技能中与编程教学有关的部分，采用其“目标—操作—原理—可观察结果—边界”学习方式；历史人物故事只在有可靠史料且确实帮助理解工程问题时出现，不把比喻当作技术证据。

## 写作定位

- 面向有前端经验、正在学习 Go 后端和 AI 工程的读者。以 RipePick 的真实用户场景贯穿手机 App、HTTP、Gin、Go、PostgreSQL 与未来的模型服务；讲清它们各自负责什么，以及数据如何流动。
- 以人民邮电出版社常见技术图书的严谨、平实、循序渐进的阅读体验为参照，包括章首问题、术语定义、可运行代码、逐层解释、工程取舍、练习、预期现象和小结；不声称采用其官方体例，也不模仿或复制具体书籍文本。
- 每个知识点先讲它解决的实际问题，再解释机制。用熟悉的 Vue/React 概念帮助入门时，要指出 Go 与 JavaScript 在类型、错误、指针、并发和运行位置上的真实差别。
- 章节既能被初学者读懂，也能让工作中的工程师看到接口契约、验证、隐私、数据来源、成本、超时和故障处理。公司实践案例须有可核实的公开来源；不要把行业热词或未经证实的公司做法写成事实。

## 事实与代码边界

- 写作前核对 `product/PRODUCT_DIRECTION.md`、`docs/decisions/0001-product-positioning.md`、`product/MVP_BRIEF.md`、`backend/openapi.yaml`（`product/PRODUCT.md` 仅作长期背景，早期 AI-first 内容已被 2026-12-18 定位决定取代） 及本章涉及的当前 Go/SQL 文件，保留用户已有改动。用“已实现、已写但未接入、计划、示意代码”标记状态；编译通过、SQL 可执行、接口可用、产品有价值是不同层次的证据。
- 代码摘录必须与仓库一致，注明相对文件路径；教学改写要标为示例，并解释输入来源、状态变化、输出去向及失败路径。不要给尚未完成的函数编造运行结果。
- 涉及 Go 标准库、Gin、PostgreSQL、AI 平台或行业现状时，优先引用当时有效的官方文档；时效性内容标注核对日期和适用版本。把稳定原理与容易变化的 API、模型、价格、平台能力分开写。
- AI 章节将 Agent 定位为后台能力层（点选为主、对话兜底，规则优先、LLM 后置，见 `docs/agent/AGENT_DESIGN.md`），模型负责自由输入解析与语言组织；水果、营养、季节、搭配及安全事实来自结构化数据和明确来源。覆盖工具调用、校验、超时、无结果、降级、评估和可观测性时，说明 RipePick 哪些仍待实现。
- 遵守项目健康边界：不写疾病诊断、治疗或“水果抵消油腻”等断言，不把一般膳食指南说成个人处方。

## 每章最小成品

1. 一个真实场景和明确的学习目标。
2. 该场景在完整请求链中的位置，附当前实现状态。
3. 一段来自仓库的关键代码或经标注的示例，配合由浅入深的解释；每段只服务一个核心概念。
4. 一个能由读者亲手观察的练习，说明操作、预期结果、常见失败及其定位方法。
5. 工程判断：为何这样设计、何时需要改变、与 AI 时代的真实系统有什么关系。
6. 简短小结与可追溯来源；无法核实的结论留作待查，不凑满篇幅。

理由：项目负责人希望边亲手开发边形成可出版气质的 Go 实战书；先前将未完成的数据库查询误写成已可用，说明书稿必须严格区分代码形状与运行证据。
