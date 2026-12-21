---
name: ripepick-local-postgres
description: Inspect or change RipePick's local PostgreSQL development database directly through the ripepick_dev connection. Use for live schema, rows, and authorized SQL changes; not for unexecuted DataGrip editor text.
---

# RipePick Local PostgreSQL

Apply this skill when the agent needs to inspect or change the local `ripepick_dev` database. Read [`docs/technical/LOCAL_POSTGRES.md`](../../../docs/technical/LOCAL_POSTGRES.md) for connection details; treat its recorded table contents and service status as historical snapshots.

- Connect directly to PostgreSQL for live schema and data reads and for SQL changes the user has authorized. On the documented macOS setup, use `/opt/homebrew/bin/psql -w -h localhost -p 5432 -d ripepick_dev`; confirm the database and role when the target is uncertain. Never put credentials in commands, files, or output.
- Keep reads focused. Before a change, identify the exact target and affected rows or objects. Scope writes with appropriate conditions, use `RETURNING` where useful, and read back the result. Do not repeat a non-idempotent write merely because its output is unclear.
- Use DataGrip to teach the owner when they are writing or running SQL themselves. The agent's own database inspection and authorized changes use the direct connection, without opening DataGrip's UI. If direct connection fails, report the error and determine the cause before choosing another access path.
- An unexecuted DataGrip console draft is editor content, not database state. Read the relevant saved `.sql` file or the user's pasted excerpt when possible; inspect the UI only when the task specifically requires unsaved editor content.

Reason: reading DataGrip's full accessibility tree for database work consumed excessive context even though direct local PostgreSQL access worked.
