# Backend Recommendation API Handoff

Updated: 2026-10-22

## Goal
Teach the project owner to implement the MVP recommendation API and become proficient with PostgreSQL through the same project, in small, reviewable steps, while keeping implementation aligned with the existing OpenAPI contract.

## Scope
### In
- Implement `POST /api/v1/recommendations` as a synchronous JSON endpoint.
- Learn the Gin request path: bind JSON, validate input, map errors into the response envelope, and call a service.
- Preserve clarification, recommendation, no-match, and unavailable-service semantics in the contract.

### Out
- Do not invent fruit, pairing, nutrition, seasonal, allergy, or safety facts.
- Do not add accounts, persistent health profiles, streaming, or other future-phase capabilities.
- Do not take over code edits unless the user explicitly switches from guided implementation to direct implementation.

## Acceptance Criteria
- The endpoint matches `backend/openapi.yaml` and `backend/README.md`.
- Success and error responses use `code`, `message`, `data`, and `request_id`.
- User-visible recommendations are grounded in structured data or identified sources; absent data yields an honest clarification/no-match/unavailable result.
- The user understands each small code change and can inspect it before moving on.

## Relevant Files or Evidence
- `backend/main.go` — Gin startup, ping route, and registered `POST /api/v1/recommendations` route.
- `backend/recommendation_request.go` — request DTO and message validation.
- `backend/api_response.go` — common response envelope.
- `backend/recommendation_handler.go` — request ID creation, JSON binding, validation, and current unavailable-service placeholder.
- `backend/recommendation_response.go` — response DTOs for recommended, clarification-required, and no-match outcomes.
- `backend/request_id.go` — UUID v4 request ID helper.
- `backend/openapi.yaml` — field-level contract; recommendation operation is marked `planned`.
- `backend/README.md` — endpoint workflow, business states, and maintenance rules.
- `product/MVP_BRIEF.md` and `product/PRODUCT.md` — product scope and health/factual-safety constraints.
- Local PostgreSQL 18/Homebrew — `ripepick_dev` is the local development database; its latest documented schema snapshot is in `db/schema.sql`.

## Confirmed Facts
- The contract defines `POST /api/v1/recommendations`; first request omits `session_id`, and later turns carry the server-issued temporary session ID.
- HTTP 200 business statuses are `recommended`, `clarification_required`, and `no_match`; service unavailability is HTTP 503, and unknown/expired session is HTTP 404.
- The request `message` must be nonblank and at most 2000 characters.
- `main.go` registers `POST /api/v1/recommendations` before starting Gin.
- Current `recommendation_request.go` validates blank and over-2000-character messages. Session UUID validation, strict unknown-field rejection, JSON body limits, and handler error mapping remain unimplemented.
- `api_response.go` currently has the correct JSON tags, including `data`.
- The handler currently returns HTTP 503 for valid requests because the recommendation service/data path is not implemented yet.
- The learner initially created an empty `ripepick_dev` database from a DataGrip query console and later added schema objects. An earlier `brew services list` reported PostgreSQL 18 as `started`; service status should be checked live before troubleshooting a connection.
- In DataGrip, `SELECT current_database();` executed successfully and returned `ripepick_dev`. Later DataGrip screenshots show the `public` schema expanded with `fruits` and `source`, so the earlier note that `public` needed introspection is outdated.
- `recommendation_response.go` now defines DTO shapes for recommended, clarification-required, and no-match outcomes. The new clarification/no-match types were added and pushed in commit `02f7b42` (`feat: add clarification and no-match response DTOs`).
- `RecommendedResult.Status` has now been changed to `RecommendationStatus`, matching the other result DTOs; the current edit has not yet been formatted or built.
- `NoMatchDetail.Suggestions` is a `[]string` with the `suggestions` JSON tag, matching the OpenAPI array field. Ensure response construction initializes arrays that must serialize as arrays rather than `null`.
- `request_id.go` contains a `crypto/rand`-based UUID v4 helper. A prior `go build ./...` passed before the latest response DTO changes; the current tree has not yet been formatted or built after those changes, and DTO behavior has not been covered by tests.
- On 2026-10-22, DataGrip showed two tables in `ripepick_dev.public`: `fruits` and `source`. Their schema snapshot is recorded in `db/schema.sql`; `fruit_seasons` was only a draft in the console and was not executed.
- The learner used the console for basic SQL and deleted the duplicate `fruits` row with `id = 2`; the visible result afterward contained only `id = 1, name = 苹果`. Treat row contents as a point-in-time observation, not a guarantee of current live data.
- The query console contains Chinese comments explaining the earlier SQL statements and their effects. Do not run the entire console script: it includes `CREATE TABLE` and `INSERT` statements that can fail or change data when repeated.
- The learner explicitly wants SQL written directly into DataGrip's console and wants an explanation beside each SQL statement. A computer-control attempt to append a harmless Barcelona comment was misdirected to the adjacent Codex pane and was not verified; no SQL was executed by that attempt.
- A DataGrip MCP tool namespace became available in this session, but its first `list_database_connections` request failed at the local HTTP transport. Its connectivity and ability to interact with the intended DataGrip project are not yet verified. Check available DataGrip tools before trying UI coordinate input again; do not claim that SQL was inserted or executed unless the tool result confirms it.

## Assumptions and Unknowns
- Structured fruit/pairing data and a recommendation provider are not yet visible in the backend. Inspect the live repository before deciding the first valid business response.
- Session storage and retention/expiration policy are not yet implemented or decided; do not add persistent user profiles.

## Constraints
- Follow root `AGENTS.md` and `backend/AGENTS.md`.
- Keep comments concise and add them at useful points because the user is learning backend development.
- Preserve unrelated frontend, product, and root instruction changes when committing backend work.
- A local `backend/ripepick` executable is a build artifact and should not be committed.
- No tests have been run for the current backend code. After the status-type edit, `gofmt` and `go build ./...` are still pending.

## Current Status
- Completed: request DTO; basic message validation; common response-envelope type; UUID v4 request ID helper drafted by the user; DTO type shapes for all three HTTP 200 business outcomes; `RecommendedResult.Status` aligned to `RecommendationStatus`; local `ripepick_dev` schema snapshot recorded in `db/schema.sql`.
- Previously verified: `gofmt` and `go build ./...` passed before the response DTO additions. The latest status-type edit still needs formatting/build verification. Request ID behavior is not yet covered by tests.
- Implemented as a first draft: recommendation route registration and a handler that binds/validates input and returns an unavailable-service placeholder.
- Not yet implemented: successful recommendation behavior, structured data/service path, session behavior, and several contract details such as strict unknown-field rejection and request-ID error-envelope consistency. The response DTOs define shapes only; they do not produce business outcomes.

## Next Action
Continue the PostgreSQL learning path from the schema that now exists: `public.fruits` and `public.source` are present, while `fruit_seasons` is still an unexecuted draft. First verify DataGrip MCP connectivity against the active `ripepick_dev` project; the initial connection-list request failed at transport. The user wants the assistant to write SQL directly into the console, with a brief Chinese explanation alongside each statement. If direct console insertion is not supported, state that clearly and offer a project `.sql` file or copyable SQL as the fallback; avoid further blind coordinate clicks. Any SQL guidance should start with a safe, read-only query, explain its purpose/result, and avoid rerunning the full historical script. For the backend API, keep OpenAPI maturity as `planned` until successful behavior is implemented and verified end to end. The pending Go check remains: `gofmt -w recommendation_response.go` and `go build ./...` have not yet been run.
