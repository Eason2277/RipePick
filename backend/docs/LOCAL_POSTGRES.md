# 本地 PostgreSQL 连接说明

这份说明记录 RipePick 后端开发机上已核验的本地 PostgreSQL 连接信息，方便在 DataGrip 中操作，也方便开发工具直接查询数据库。这里的配置只适用于当前这台 macOS 开发机；不要把密码或其他凭据提交到仓库。

## 连接参数

| 项目 | 当前值 | 说明 |
| --- | --- | --- |
| 数据库服务 | 本机 Homebrew PostgreSQL 18 | PostgreSQL 是实际保存和查询数据的服务；DataGrip 是客户端。 |
| 主机 | `localhost`（也可用 `127.0.0.1`） | 连接本机，不是远程服务器。 |
| 端口 | `5432` | PostgreSQL 默认端口；本机服务当前在此端口接受连接。 |
| 数据库 | `ripepick_dev` | RipePick 本地开发数据库。 |
| Schema | `public` | 当前应用表所在的 schema。 |
| PostgreSQL 用户 | `zhengxin` | 已验证的本机连接身份。省略 `psql -U` 时客户端使用当前 macOS 用户名。 |
| DataGrip 数据源显示名 | `postgres@localhost` | 这是 DataGrip 中的连接标签，不代表实际 PostgreSQL 用户一定叫 `postgres`。 |

**注意：** 当前服务器没有名为 `postgres` 的 PostgreSQL 登录角色。用 `-U postgres` 连接会报 `role "postgres" does not exist`。请使用当前 macOS 用户（本机为 `zhengxin`），或先确认服务器上实际存在的数据库角色；不要仅凭 DataGrip 显示名推断登录用户名。

## 在 DataGrip 中连接

选中当前 PostgreSQL 数据源并打开 **Properties**，确认以下字段：

- Host：`localhost`
- Port：`5432`
- User：`zhengxin`
- Database：`ripepick_dev`
- Schema：选择并 introspect `public`

密码字段按这台机器当前已经验证可用的 DataGrip 配置保留；本说明不记录密码。连接后，确认查询控制台顶部选择的是 `ripepick_dev.public`。可执行：

```sql
SELECT current_user, current_database(), current_schema();
```

预期身份是 `zhengxin`，数据库是 `ripepick_dev`，schema 是 `public`。如果对象树没显示表，在 `public` 上刷新或重新 introspect；introspection 只让 DataGrip 读取数据库元数据并展示对象，不会创建或修改表。

## 通过终端或开发工具直接查询

本机 `psql` 位于 `/opt/homebrew/bin/psql`。在当前开发机上可以直接运行：

```sh
/opt/homebrew/bin/psql -w -h localhost -p 5432 -d ripepick_dev \
  -c 'SELECT current_user, current_database(), current_schema();'
```

省略 `-U` 会采用当前操作系统用户名；`-w` 表示不交互询问密码。此命令已在本机成功连接并确认用户 `zhengxin`、数据库 `ripepick_dev`。查询水果表：

```sh
/opt/homebrew/bin/psql -w -h localhost -p 5432 -d ripepick_dev \
  -c 'SELECT id, name FROM public.fruits ORDER BY id LIMIT 20;'
```

开发工具查询时使用相同的 host、port、database、role 和 schema。不要把密码写进命令、源代码或本文件；如果运行环境不能访问本机网络端口，需要在该工具的执行权限中允许访问 `localhost:5432`。

## 当前已核验的数据库对象

核验日期：2026-10-21。

- `ripepick_dev` 数据库存在，`public` schema 已有应用表。
- `public.fruits` 有两列：`id`（整数、自增、主键）和 `name`（文本、非空）。
- 查询当时看到两行数据，均为“苹果”。数据行会随着后续学习和开发变化；以现场查询结果为准。
- 当前可用的只读核验语句：

```sql
SELECT current_user, current_database(), current_schema();
SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
SELECT id, name FROM public.fruits ORDER BY id;
```

## PostgreSQL 服务启动状态

Homebrew 服务可能在关机、重启或手动停止后处于停止状态。先查看：

```sh
brew services list | rg 'postgresql@18'
```

如果状态是 stopped，才需要启动本地服务：

```sh
brew services start postgresql@18
```

服务停止时，DataGrip 和 `psql` 都无法连接；这与数据库名、schema 或表结构问题不同。
