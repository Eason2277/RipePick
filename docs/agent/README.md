# Agent 文档索引

RipePick 有 Agent 部分，但它在后台：前台是点选（家里有什么 / 几分钟 / 忌口），对话只做兜底，Agent 不是产品定位本身。定位决定见 [决策记录 0001](../decisions/0001-product-positioning.md)。

| 文档 | 职责 |
|---|---|
| [Agent 层设计](AGENT_DESIGN.md) | Agent 在产品中的位置、职责、工具与数据依赖、规则优先的分阶段路线、安全边界、失败兜底、成本延迟与评估方法。 |
| [上下文管理](CONTEXT_MANAGEMENT.md) | 编码任务与 RipePick 自身 LLM 请求的上下文、隐私和超时实践。改 prompt、对话历史或超时行为前先看它。 |
