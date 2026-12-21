# 从 RipePick 学 Go：AI 时代移动应用的后端实战

> 工作书稿 · Markdown 版 · 资料核对日期：2026-12-08  
> 读者：有 Vue、React 或移动端开发经验，准备系统学习 Go 后端的工程师。

## 写在前面：先把一条请求走通

一个用户在手机上问：“昨晚吃得比较油腻，今天早上吃什么比较好？”这句话看似简单，后端却要完成几件不同的工作：接收和校验输入、查找有来源的水果与早餐搭配、判断现有资料能支持怎样的回答、处理资料不足或服务故障，最后按稳定的 HTTP 契约返回结果。模型可以帮助理解意图，却不能凭空决定某种水果有治疗作用。

本书用 RipePick 作为贯穿案例，研究一条真实业务链，而不是把 Go 语法拆成互不相干的知识卡。当前项目是**可下载安装的 iPhone 与 Android App**，首批内容和 MVP 验证面向中国大陆用户，长期目标面向全球。这个背景决定了后端要把来源、地区和不确定性当作数据的一部分。[产品范围](../../product/MVP_BRIEF.md)、[长期规划](../../product/PRODUCT.md)

> **实现状态说明**：截至本稿日期，Gin 已注册推荐路由，处理函数能解析和校验部分请求，但有效请求仍返回 HTTP 503；仓储函数已写出查询与逐行读取，pgx 驱动模块已加入 `go.mod`，但主程序尚未创建数据库连接或调用该函数。下文凡写“将来”“下一步”，均表示尚未实现。代码摘录以当前工作树为准，不代表已通过端到端验证。

## 本书路线

| 篇章 | 要解决的工程问题 | 当前代码状态 |
| --- | --- | --- |
| 第一篇：请求进入后端 | Go 程序、路由、Handler、输入校验、错误与响应 | 已有基础代码 |
| 第二篇：让数据说话 | `context.Context`、`database/sql`、SQL、仓储层、来源追溯 | 读取函数已写，连接与调用尚未接通 |
| 第三篇：形成推荐闭环 | Service、场景理解、澄清与无匹配、前后端契约 | 设计与 DTO 已有，行为待实现 |
| 第四篇：把 AI 放在可靠边界里 | 工具调用、事实校验、超时、降级、评估与观测 | 产品与技术要求，尚非运行能力 |

---

# 第一篇　请求进入后端

## 第 1 章　从一句早餐提问到一个 Go 函数

### 1.1 用户动作如何到达后端

RipePick 的目标请求链是：

```text
手机 App 输入场景
    → HTTP POST /api/v1/recommendations
    → Gin 路由
    → Handler 校验请求
    → Service 判断业务结果
    → Repository 查询 PostgreSQL
    → 统一响应返回手机 App
```

当前代码只覆盖路由和 Handler 的前半段。先明确这点很重要：项目里有一个函数或一份 OpenAPI 文档，不等于用户已经拿得到推荐。

### 1.2 `main`：Go 程序从哪里开始

[后端入口](../../backend/main.go)的关键部分是：

```go
func main() {
    r := gin.Default()
    r.POST("/api/v1/recommendations", createRecommendation)
    r.Run(":8080")
}
```

Go 可执行程序从 `main` 包的 `main` 函数开始。`r.POST` 把 HTTP 方法和路径映射到 `createRecommendation`，因此请求到来时，Gin 才知道调用哪个函数。它与前端路由“路径对应页面”有一点相似，但这里处理的是**进入服务器的 HTTP 请求**，不是切换手机界面。`r.Run` 启动监听；当前代码未处理它返回的启动错误，后续交付前需要补上。

**工程判断**：路由只负责“请求由谁接”，不负责“苹果是否适合用户”。把事实查询和推荐规则都塞进路由函数，起步似乎快，后来却难以定位错误、复用数据或验证安全边界。

### 1.3 Handler：把 HTTP 输入变成 Go 值

[请求结构](../../backend/recommendation_request.go)写道：

```go
type RecommendationRequest struct {
    SessionID *string `json:"session_id"`
    Message   string  `json:"message"`
}
```

`struct` 把一个请求组织成有类型的字段；`json` 标签说明 JSON 字段名。`SessionID` 使用 `*string`，允许首次请求不带会话编号。这里的星号表示**指针类型**，并非“字符串乘法”；它也不等于 JavaScript 的 `undefined` 机制。当前写法会把 JSON 中缺失或 `null` 的 `session_id` 都解析为 `nil`，两者暂时没有被区分。

[Handler](../../backend/recommendation_handler.go)调用 `c.ShouldBindJSON(&request)`，由 Gin 读取请求体并填充这个结构。`&request` 取得变量地址，解析器才能修改它。随后 `request.Validate()` 负责项目自己的输入规则；HTTP 解析成功不意味着业务输入一定有效。

### 1.4 Go 的错误是返回值

当前校验至少做了两件事：`strings.TrimSpace` 防止仅输入空白，`utf8.RuneCountInString` 限制消息不超过 2000 个 Unicode 码点。后者数的是码点，不是 UTF-8 字节数，也不严格等同于用户眼中的“字”。这一区别在中文输入和组合字符出现时尤其值得注意。[Go UTF-8 文档](https://go.dev/blog/strings)

校验函数返回 `error`；没有问题则返回 `nil`。Handler 用 `if err := request.Validate(); err != nil` 检查并提前返回 HTTP 400。与 JavaScript 常见的异常流程相比，Go 在这里把失败明写在函数返回值里，调用方必须决定如何处理。当前只校验了消息是否为空和码点长度；会话编号格式、未知 JSON 字段及请求体大小限制仍待实现。

### 动手观察 1：区分“接口存在”和“功能可用”

先启动本地后端，再发送一个合法请求：

```sh
curl -i -X POST http://localhost:8080/api/v1/recommendations \
  -H 'Content-Type: application/json' \
  -d '{"message":"昨晚吃得比较油腻，今天早上吃什么比较好？"}'
```

`-X POST` 选择 HTTP 方法，`Content-Type` 告诉服务器请求体是 JSON，`-d` 提供用户消息。**预期**：当前 Handler 对合法消息返回 HTTP 503，并带统一错误结构和随机生成的 `request_id`。这说明路由、解析和基本校验走到了占位分支；它不能证明推荐已经可用。若连接失败，先检查服务是否真的监听 `8080`，不要立刻归因于 JSON 或数据库。此练习是读者可执行的检查，本稿未替读者运行。

### 本章小结

`main` 负责启动和注册路由；Handler 把 HTTP 与 Go 的请求、错误和响应衔接起来；校验阻止明显无效的输入进入后续业务层。到这里，程序已经能明确说“现在不能推荐”，却尚不能给出一份可信的早餐方案。

---

## 第 2 章　响应结构：为什么“有字段”不等于“有功能”

[统一响应](../../backend/api_response.go)定义 `code`、`message`、`data` 和 `request_id`。其中 `Data any` 允许放入不同业务结果，但 `any` 只说明 Go 编译器允许多种值；它**不会自动验证**返回内容是否符合 [OpenAPI 契约](../../backend/openapi.yaml)。推荐、澄清和无匹配的 DTO 已在 [响应类型](../../backend/recommendation_response.go)中定义，当前 Handler 还没有构造这些结果。

请求编号由 [request_id.go](../../backend/request_id.go)中的 `newRequestID` 生成。它用 `crypto/rand` 获取随机字节，设置 UUID v4 的版本与变体位，再编码成字符串。编号的作用是把客户端报告的失败和服务端日志关联起来；不要因此把用户的饮食文字直接写进日志。当前随机数生成失败时，Handler 只返回空的 HTTP 500，没有统一 JSON 错误体，这也是契约与实现之间的一个待修复缺口。

**AI 时代的现实问题**：当一个回答来自模型、数据库和外部服务，单看最终文字很难知道哪一层出了错。公司里的实际工程通常需要稳定错误码、请求编号、分层耗时与来源记录。它们不是“上线前再说”的装饰，而是排查错误推荐、超时和成本异常的基础。RipePick 目前只完成了请求编号与部分响应结构，尚未建立完整观测链。

---

# 第二篇　让数据说话

## 第 3 章　Go 与 PostgreSQL：查询语句从哪里运行

PostgreSQL 保存数据并执行 SQL；Go 后端负责何时查询、如何处理结果；DataGrip 和 GoLand 是开发工具。三者可以独立存在。GoLand 能显示表结构，不代表正在运行的 Go 程序已经建立了数据库连接。

[当前仓储草稿](../../backend/fruit_pairing_repository.go)的函数签名如下；这里只展示签名，不是可独立编译的程序：

```go
func listBreakfastPairings(ctx context.Context, db *sql.DB) ([]BreakfastPairingRecord, error)
```

`*sql.DB` 是 Go 标准库 `database/sql` 的数据库句柄类型，管理可复用的连接池；星号表示传入指向它的指针。`ctx` 传递请求取消和超时信号。`[]BreakfastPairingRecord` 是一组记录，`error` 告诉调用方查询或读取失败。Go 标准库提供通用数据库接口；项目已下载 pgx 的 `stdlib` 适配层，但尚未在程序中导入、创建连接和验证实际查询。[Go 数据库连接说明](https://go.dev/doc/database/open-handle)、[取消操作说明](https://go.dev/doc/database/cancel-operations)

函数中的 SQL 使用 `p`、`f`、`s` 作为三张表在**这一条查询内**的别名：

```sql
FROM public.fruit_pairings AS p
JOIN public.fruits AS f ON f.id = p.fruit_id
JOIN public.source AS s ON s.id = p.source_id
```

因此 `p.id` 是搭配记录编号，`f.id` 是水果编号。查询结果中的列顺序，必须与 `rows.Scan` 传入的字段地址顺序一致。当前函数已用 `rows.Next` 遍历、`rows.Scan` 填入结构体、`rows.Err` 检查遍历错误，并用 `defer rows.Close()` 释放资源；它仍没有调用方，也没有接受真实数据库连接。不能因为 SQL 能在 DataGrip 运行或 Go 代码能编译，就声称这条查询链已经跑通。[Go 查询文档](https://go.dev/doc/database/querying)

### 动手观察 2：先预测，再读取代码

看着当前代码回答：数据库里已有苹果和香蕉搭配，直接启动当前 `main` 后，手机 App 能拿到这两条记录吗？请沿 `main → Handler → Repository` 找调用关系。**参考结论**：不能；仓储函数虽然具备逐行读取的代码，但没有被 `main` 或 Handler 调用，推荐 Handler 对合法请求仍返回 503。下一节应建立数据库连接，验证仓储函数确实读到了两条记录，再决定 Service 如何使用这些事实。

---

# 第三篇与第四篇的写作边界

未来章节将把 Service 的场景判断、推荐或澄清、数据库事实溯源、模型工具调用、固定评估集、超时与降级串成完整闭环。到 2026-12-07 为止，这些是**待实现的工程任务**，不是 RipePick 的现有能力。[MVP 范围](../../product/MVP_BRIEF.md)、[当前交接](../archive/HANDOFF-project.md)

模型通过工具访问业务数据、评估工具选择与中间步骤、用追踪定位失败，已是多个 AI 平台公开文档中的工程主题；例如 [OpenAI 工具文档](https://developers.openai.com/api/docs/guides/tools)、[OpenAI 工作流评估文档](https://developers.openai.com/api/docs/guides/agent-evals) 与 [AWS 的有依据 Agent 工作流指南](https://docs.aws.amazon.com/pdfs/prescriptive-guidance/latest/agentic-ai-serverless/agentic-ai-serverless.pdf)。这些资料说明可借鉴的行业做法，**不表示本项目已经采用对应平台或实现其全部能力**。后续写到具体厂商 API、模型能力或公司案例时，应重新核对版本、发布日期与原始来源。
