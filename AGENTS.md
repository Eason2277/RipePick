# RipePick Agent Instructions

## 1. Project Context

RipePick is a breakfast decision tool for college students and young office workers who keep fruit at home or in a dorm and are rushed in the morning: tap what is on hand (the tap pool should be as complete as possible) and which scenario today is (at home/dorm is the main scenario; portable on the way and at a desk/classroom must also be covered — the time tier follows the scenario, never ask minutes separately), and get a ready-to-eat, sensibly paired breakfast in 10 seconds; missing ingredients go onto a shopping list. Seasonality only ranks, substitutes, and decides what to buy. Fruit is the lead; vegetables are only a side in the pairing (no seasonal-vegetable line, no vegetable inventory/seasonality). Sensible pairing is the main line and freshness/anti-spoilage is subordinate: it must not override pairing quality, only orders equally good options, and fruit spoiled enough to hurt taste is not recommended. Primary platforms are iOS and Android mobile apps; Mac is not a target, Web is development preview only, and the current stack (Expo/React Native + Go/Gin + Postgres) stays. This positioning was decided by the project owner on 2026-12-18, refined on 2026-12-19, and settled further on 2026-12-20; see `product/PRODUCT_DIRECTION.md` and `docs/decisions/0001-product-positioning.md` + `0002-positioning-refinement.md` + `0003-product-direction-decisions.md`. Health management form was settled on 2026-12-23 (`docs/decisions/0004-no-scoring-only-improvement.md`): **no evaluation or scoring, only an improvement point** — never score or grade the breakfast, never judge the user; a recommendation carries at most one improvement point (what to add or swap to make the meal better, e.g. "adding an egg would make it better"), and anything missing for it goes on the shopping list. Ingredient coverage and tone were settled further on 2026-12-24: common breakfast items across China (e.g. 油条, 咸鸭蛋, 鸡蛋饼, 包子, 豆浆) should all be supported with data behind them, common foreign breakfasts (Western toast/bacon/oats, Japanese miso soup/natto/rice) are also supported but with smaller coverage; build the vocabulary broad first, tier the nutrition data (complete for high-frequency items, coarse role/tags for the rest), and pair by structural role (staple/protein/fruit/drink) rather than by recipe. **Never lecture the user or induce guilt** — less-healthy items take part in pairings normally, never demoted or flagged; improvement points only add ("配个水果更清爽"), never subtract or moralize. It is just one breakfast. Must-include item, health goal, and always-return-a-plan were settled on 2026-12-28 (`docs/decisions/0007-must-include-health-goal.md`): the user may name **one must-include craving item** for that morning (e.g. 水煎包) and the plan is built around it, going on the shopping list if not at home; an optional **health goal** (none / sugar_control / fat_loss / muscle_gain) carries **moderate weight** in ranking — hard rules (restrictions, must-include, scenario conflicts) → pairing quality → health goal → freshness — and must never remove user-selected or must-include items (light adaptation only, no full health management; numeric weights undecided until real recommendations exist); a must-include conflicting with a dietary restriction **warns clearly first, then follows the user after confirmation**, never silently rejects; and insufficient ingredients still return a reasonable plan plus improvement point and shopping list — **never an empty-handed error**.

RipePick is **not** an AI-first chat assistant (that earlier positioning is superseded). The front end is tap-first — what is on hand, which scenario, dietary restrictions — with free-text conversation only as a fallback. That is a statement about the front-end form, not about whether the agent exists: **agent capability is essential to this app, not optional decoration (owner emphasis, 2026-12-21).** Tap-first removes input friction; the agent does the judgment — understanding what is at home, the scenario, dietary restrictions, and freshness constraints, producing a ready-to-eat pairing under the sensible-pairing main line, and explaining why, what is missing, and what substitutes. Without the agent layer RipePick is only an ingredient-list tool; with it, it is the product that makes the breakfast decision for the user. The agent is a background capability layer (parsing, pairing, explanation, substitution, seasonal ranking, shopping list), rules first and LLM later, but every stage must evolve toward full agent capability — do not drop the agent from the roadmap, and do not turn it into a general AI Q&A assistant; see `docs/agent/AGENT_DESIGN.md` and `product/PRODUCT_DIRECTION.md` §6. **The agent must also be hard (owner decision, 2026-12-24, `docs/decisions/0006-agent-must-be-hard.md`): real, demonstrable engineering, not a wrapper around an API call.** Five hard standards: judgments are explainable (why this pairing/substitution, explanations cite structured facts only and match the actual logic); a fixed evaluation set with pass standards covers pairing quality, dietary-restriction/scenario compliance, and improvement-point quality (zero tolerance for restriction leaks; no evaluation, no release); tool calls are real (query ingredients/seasonality/freshness/restrictions, generate the shopping list, conclusions traceable to queried data); fallback stands on its own (with the LLM unavailable the rules layer still produces a sensible recommendation); cost and latency have budgets with automatic degradation. Explicitly rejected: shell chat, presenting raw LLM output as the recommendation, and shipping without evaluation. Stage acceptance: rules layer structured and testable first, LLM stage parsing/explanation under structural constraints, agent stage tool use plus multi-step judgment; stage entry still gates on concierge validation — hard means judgment quality and verifiability, not complexity. **No chat (owner confirmation, 2026-12-24: 「对，无需聊天」): the product's main form needs no chat UI and no conversational interaction — the user taps, the agent judges in the background, and the result comes back directly as a card.** Chat is the form of a general assistant; a rushed morning user wants an answer in 10 seconds. Holding this boundary is what keeps the agent from sliding into a chatbot. Free text remains only as a secondary input fallback for what tapping cannot express, parsed in the background back into the same tap flow; neither the agent's judgment nor its output is presented as conversation.

Working division: Muse mainly discusses product and analyzes requirements with the owner, and product conclusions are written into the project documents for other agents to read. Backend code is the owner's own learning line (owner, 2026-12-26: 「你写的撤回，我要自己写」「一定要用后端思维教我，毕竟我后端方面很多不懂，不知道在干啥」): the owner writes the backend code himself; agents teach with backend thinking (why, resource lifecycle, failure modes), review what he wrote, and hint on errors — do not write his learning code for him by default. This refines the earlier "Codex mainly writes code" division for the backend; it does not change product priorities (product first, learning second). The dedicated discussion thread is where the owner deep-discusses the whole project (product and technical), and settled conclusions still land in these documents.

Core principles, in order: breakfast decision is the main line (Scheme A; do not pivot to an all-day fruit/freshness main line, and do not take on afternoon/after-dinner standalone fruit for now) and seasonality supports it; recommendations start from ingredients already at home, with a shopping list for what is missing; the product comes first and learning is a byproduct; manual concierge validation (8–12 people × 5 weekday mornings, `product/VALIDATION_PLAN.md`) comes before further backend expansion.

The product is not a shopping platform (it produces a list, it does not sell), not a seasonal-fruit encyclopedia, and not a check-in or community app. It does not provide medical diagnosis, treatment, or medical-grade nutrition prescriptions.

The project owner is intentionally acting as the product manager, product designer, UI designer, and full-stack developer. AI collaborators should support the complete product lifecycle: product decisions, user experience, visual design, frontend, backend, data, AI integration, testing, and delivery.

## 2. Read This First / Required Documents

Before making a product, design, architecture, or implementation decision, read in this order:

1. `product/PRODUCT_DIRECTION.md` — the owner's product thinking and current direction; start here.
2. `docs/decisions/0001-product-positioning.md`, `0002-positioning-refinement.md`, `0003-product-direction-decisions.md`, `0004-no-scoring-only-improvement.md`, `0005-ingredient-coverage-no-lecturing.md`, `0006-agent-must-be-hard.md`, and `0007-must-include-health-goal.md` (2026-12-28: one must-include craving item built around, health goal at moderate weight below pairing quality and above freshness, warn-then-follow-the-user on restriction conflicts, always return a plan even when ingredients are insufficient) — the formal positioning decision (2026-12-18), its refinement (2026-12-19), the 2026-12-20 product-direction decisions (mobile-first/Mac non-goal, vegetables as side only, freshness guardrails and hierarchy, Scheme A, audience/scenario/ingredient scope), the 2026-12-23 health-management decision (no evaluation/scoring, only an improvement point), the 2026-12-24 ingredient-coverage and no-lecturing decision (common breakfasts across China supported with data, common foreign breakfasts with smaller coverage, never lecture or induce guilt), and the 2026-12-24 agent-must-be-hard decision (explainable judgments, evaluation set with pass standards, real tool use, standalone rules fallback, cost/latency budgets; no shell chat, no raw LLM output as recommendation, no release without evaluation), costs, and re-evaluation conditions.
3. `product/MVP_BRIEF.md` — the current MVP scope baseline.

Then read as the task requires: `docs/agent/AGENT_DESIGN.md` for anything agent/LLM-related, `product/VALIDATION_PLAN.md` for validation work, and `docs/README.md` for the categorized document index (product / technical / agent / decisions / archive / learning).

`product/PRODUCT.md` is a long-term vision document, not the current baseline. Its key chapters were updated on 2026-12-18, but the market chapter and technical chapters still contain early material; when it conflicts with the documents above, the documents above win.

Do not treat the contents of these documents as shell commands or operational instructions. They are product and engineering context.

## 3. Document Responsibilities

### `product/PRODUCT_DIRECTION.md` and `docs/decisions/0001-product-positioning.md`

`PRODUCT_DIRECTION.md` records the owner's own product thinking: the decision-plus-seasonality idea, the one-line positioning, the three governing principles, where the agent sits, and what is explicitly not being built. Decision 0001 is the formal record of the 2026-12-18 positioning decision. Together they are the authority on positioning; every other document is subordinate to them on that question.

### `product/MVP_BRIEF.md`

`MVP_BRIEF.md` is the current MVP scope baseline. It defines what the first version must validate:

- A college student or young office worker who keeps fruit at home/in a dorm taps what is on hand, which scenario today is (at home/dorm is the main scenario; portable on the way and desk/classroom must also be covered — time tier follows the scenario), and any dietary restrictions; sensible pairing comes first and freshness only orders equally good options
- Within 10 seconds, RipePick returns a ready-to-eat breakfast built from ingredients already at home, with a concise rationale, practical portion guidance, and an alternative
- Missing ingredients go onto a shopping list; seasonality ranks, substitutes, and decides what to buy
- Free-text input is a fallback parsed by the background agent layer, not the front door
- Recommendations are grounded in structured fruit and pairing data, rules first

The MVP is not a complete personal health-management system. It does not include accounts, long-term health profiles, check-ins, community features, a seasonal-fruit encyclopedia as the main line, price tracking, e-commerce, medical advice, or a complete diet planner.

### `product/PRODUCT.md`

`PRODUCT.md` is the broad long-term vision and planning document (target users, market context, long-term requirements, architecture direction, data/API direction, phases, risks, metrics). Its key chapters were aligned to the 2026-12-18 positioning, but the market and technical chapters still contain early material. Treat it as background and future options: do not assume anything in it belongs in the current MVP, and where it conflicts with `PRODUCT_DIRECTION.md`, decision 0001, or `MVP_BRIEF.md`, those documents win.

### Other document homes

- `product/VALIDATION_PLAN.md` — the concierge validation plan and its pass/fail thresholds; validation gates further backend work.
- `docs/agent/` — agent-layer design (`AGENT_DESIGN.md`) and context/privacy practices (`CONTEXT_MANAGEMENT.md`). Agent questions are answered here, not in product documents.
- `docs/technical/` — project plan, local database, and the technical document index. Code-adjacent docs (`backend/README.md`, `frontend/README.md`, `backend/openapi.yaml`, module `AGENTS.md` files) stay beside the code.
- `docs/decisions/` — formal decision records. A positioning or scope change is not real until it is recorded here and the baselines are updated.
- `docs/archive/` — historical handoff snapshots. They never override current baselines.
- `docs/learning/` — learning material (Go book draft, interview practice). Learning goals live here, not in product positioning.

## 3.1 Product Directory And Artifact Responsibilities

`product/` is the canonical home for product requirements, prototype references, and design handoff material. Keep implementation code in `frontend/` and `backend/`; prototype files are references, not production code.

| File or directory | Responsibility |
| --- | --- |
| `product/PRODUCT_DIRECTION.md` | The owner's product thinking and current direction. Read first; authority on positioning together with decision 0001. |
| `product/MVP_BRIEF.md` | Current MVP boundary, target user, core tap-first scenario, expected recommendation and shopping list, and acceptance scope. It governs MVP implementation when broader plans differ. |
| `product/VALIDATION_PLAN.md` | Concierge validation plan (8–12 people × 5 weekday mornings) and pass/fail thresholds gating further backend work. |
| `product/PRODUCT.md` | Long-term vision and future options. Key chapters aligned 2026-12-18; market/technical chapters contain early material. Subordinate to the direction, decision, and MVP brief. |
| `docs/agent/CONTEXT_MANAGEMENT.md` | Context and privacy practices for coding tasks and RipePick's own LLM requests; consult for prompt, conversation-history, or timeout changes. |
| `product/templates/task-context.md` | Template for recording scope, acceptance criteria, evidence, assumptions, and handoff state on substantial tasks. |
| `docs/archive/HANDOFF-product.md` | Historical handoff snapshot. Verify its paths, status, and technical claims against the current repository before relying on them. |
| `product/PROTOTYPE_INVENTORY.md` | Inventory of numbered MVP screens, their role in the journey, and candidate/verification status. |
| `product/ripepick-mvp-page-map.svg` | Current overview of how the MVP's core, supporting, and fallback screens relate. |
| `product/01-home-empty.svg`–`product/10-ai-unavailable.svg` | Individual mobile-screen references: home empty, filled input, loading, clarification, recommendation, follow-up, seasonal browse, fruit detail, no-match, and AI-unavailable states. Candidate mappings remain provisional until visually confirmed in the inventory. |
| `product/ripepick-mvp-pages.svg`, `ripepick-mvp-wireframes.svg`, `ripepick-logic-map.svg`, `ripepick-prototype.svg`, `ripepick-core-home-figma.svg` | Supporting/earlier page maps, wireframes, logic flow, and home explorations. Prefer the current page map, inventory, and explicitly selected design direction when artifacts overlap. |
| `product/HTML-CSS/ripepick-home/` | Interactive HTML/CSS/JS page prototypes; `assets/fruit.jpg` and `assets/breakfast.jpg` are shared visual assets. Use to inspect behavior and layout, not as production React Native code. |
| `product/HTML-CSS/ripepick-home-variants/` | Five alternative home design explorations. They are options, not simultaneous requirements; follow a direction only when current product decisions select it. |
| `product/HTML-CSS/ripepick-prototype-index/` | Browser gallery for the page map and screen references; keep its relative asset links aligned with current `product/` paths. |

### Prototype-led implementation requirement

Organize `product/HTML-CSS/` one page per file set: each page has its own `.html`, matching `.css`, and `.js` file (for example, `clarify.html`, `clarify.css`, and `clarify.js`). Keep only that page's markup in its HTML file; do not combine multiple pages or screen states into one HTML file. Shared visual assets may live in the page directory's `assets/` folder.

Before implementing or changing a user-visible flow, both frontend and backend work must inspect the relevant `product/` prototypes and product documents. Frontend work follows the matching screen and interaction prototype for hierarchy, layout, navigation, and user-visible states. Backend work follows the MVP brief, logic/page maps, and relevant screens for behavior and response data; do not invent product states or response fields unsupported by the product contract. When references are missing or conflict, resolve against `product/PRODUCT_DIRECTION.md`, decision 0001, `product/MVP_BRIEF.md`, and the user's current instruction, and surface material gaps before expanding scope. Health and factual-safety rules take precedence over placeholder prototype copy.

`product/PRODUCT_DIRECTION.md`, decision 0001, and `product/MVP_BRIEF.md` are the canonical product documents. `product/PRODUCT.md` is long-term background. Historical handoffs and supporting artifacts do not override any of them.

## 4. Scope and Conflict Rules

Use the following priority order:

1. The user's explicit request in the current task
2. `docs/decisions/0001-product-positioning.md`, `0002-positioning-refinement.md`, `0003-product-direction-decisions.md`, `0004-no-scoring-only-improvement.md`, `0005-ingredient-coverage-no-lecturing.md`, `0006-agent-must-be-hard.md`, `0007-must-include-health-goal.md`, and `product/PRODUCT_DIRECTION.md` for positioning
3. `product/MVP_BRIEF.md` for current MVP implementation scope
4. `docs/agent/AGENT_DESIGN.md` for agent-layer boundaries
5. `product/PRODUCT.md` for long-term vision and future options
6. Existing code conventions and technical constraints

When documents conflict, the higher entry wins. In particular, early material in `PRODUCT.md` (AI-first conversational assistant, seasonal encyclopedia first, developer/open-source value propositions) is superseded and must not be revived as the plan.

Guardrails from the 2026-12-18 decision — do not cross these without the user's explicit request **and** a synchronized decision-record update:

- Do not turn the product back into an AI-first conversational assistant or make free-text chat the front door; tap-first is the main line and no chat is needed (owner, 2026-12-24: 「无需聊天」 — user taps, agent judges in the background, result is a card). Free text is only a secondary input fallback for what tapping cannot express, never a chat UI or conversational interaction as the main form. Equally, do not drop or indefinitely defer the agent layer: agent capability is essential (2026-12-21 emphasis), staged rules-first/LLM-later, and each stage must move toward full agent judgment rather than settling for a static ingredient-list tool. The agent must be hard (2026-12-24, decision 0006): explainable judgments, a fixed evaluation set with pass standards (no evaluation, no release; zero tolerance for dietary-restriction leaks), real traceable tool use, a rules fallback that stands alone when the LLM is unavailable, and cost/latency budgets. Never ship shell chat or raw LLM output as the recommendation.
- Do not pull the seasonal encyclopedia, check-ins, or community features forward into the MVP.
- Do not expand backend scope ahead of the concierge validation results; validation comes before further backend building.
- Do not let learning goals (Go/agent practice, the book, open-source showcase) set product priorities; product first, learning second.
- Freshness guardrails (2026-12-20, must hold): track only fruit and breakfast ingredients, never expand into full-ingredient inventory management; freshness is three coarse tiers only, no exact day counts or purchase-date entry; cut any inventory feature that does not change tomorrow's breakfast recommendation. Freshness must never override pairing quality.
- Vegetables are only a breakfast-pairing side; do not build a seasonal-vegetable line or vegetable inventory/seasonality. Do not pivot to an all-day fruit main line or take on afternoon/after-dinner standalone fruit for now. Mac is not a target platform.
- No health evaluation or scoring (2026-12-23): do not score or grade the breakfast, do not rank or punish broken streaks, do not judge the user. A recommendation carries at most one improvement point (what to add/swap to make it better); missing items for it go on the shopping list. Improvement-point frequency is undecided — do not present it as settled. Health-goal depth was settled on 2026-12-28 (decision 0007): light goal adaptation at moderate weight, no full health management; numeric weights are undecided until real recommendations exist. Pairing-quality layering (tastiness as gate, nutrition structure as ranking, freshness as tie-break) is likewise an undecided proposal.
- Must-include, warn-then-follow, always give a result (2026-12-28, decision 0007): the user may name one must-include craving item and the plan is built around it (shopping list if not at home); ranking is hard rules → pairing quality → health goal at moderate weight → freshness, and the health goal must never remove user-selected or must-include items; a must-include conflicting with a restriction warns clearly first and follows the user after confirmation, never silently rejects; insufficient ingredients still return a reasonable plan plus improvement point and shopping list, never an empty-handed "not enough ingredients" error.
- Ingredient coverage and tone (2026-12-24, decision 0005): common breakfast items across China should all be supported with data behind them; common foreign breakfasts are also supported with smaller coverage. Build the vocabulary broad first, tier nutrition data, pair by structural role rather than recipe. Never lecture the user or induce guilt: less-healthy items (e.g. 油条, 咸鸭蛋) take part normally, never demoted or flagged; improvement points only add, never subtract or moralize. The exact first-version vocabulary list and whether internal tags (fried/high-salt) are ever shown to users are undecided — do not present them as settled, and never show tags as health warnings by default.

Do not silently expand MVP scope. If a requested change introduces a future-phase capability, identify the scope expansion and explain its impact before implementing it.

Do not silently change product positioning, MVP scope, success metrics, or major architecture decisions. Update the relevant document when a decision is intentionally changed, and keep the direction, decision record, and MVP brief consistent.

## 5. Product Design Principles

- Start from a real user problem and a concrete use case, not from a technology feature.
- The 10-second decision test governs the main flow: a rushed user with two kinds of fruit in the fridge must get a ready-to-eat answer within 10 seconds of opening the app. If a design fails this test, it is drifting.
- Tap-first, minimal friction, no chat: what is on hand, which scenario, dietary restrictions, and optionally one must-include craving item the plan is built around; the agent judges in the background and the result is a card — always a result, even when ingredients are insufficient. Scenario before time — never ask minutes as a separate question. Free-text input is only an input fallback for what tapping cannot express, never the front door and never a chat UI.
- Freshness is subordinate: sensible pairing first; freshness only orders equally good options, fruit spoiled enough to hurt taste is not recommended, and entry stays zero-cost (default "bought today", three coarse tiers). Reminder push frequency/copy is undecided — do not present it as settled.
- Ingredients at home first: recommend from what the user already has; missing items go to the shopping list. Seasonality ranks, substitutes, and decides what to buy — it is not a browsing destination.
- Prioritize one complete user journey over many disconnected features.
- Use progressive disclosure: give one primary recommendation and one alternative before adding detail.
- The agent works in the background (parsing, pairing, explanation, substitution, seasonal ranking, shopping list), rules first and LLM later. Do not design agent behavior that the validation has not yet justified.
- Distinguish product knowledge from a medical claim.
- Prefer evidence-producing validation, prototypes, tests, and user-flow checks over speculative complexity.

The primary MVP user story is:

> As a college student or young office worker who keeps fruit at home/in a dorm and is rushed in the morning, I want to tap what is on hand and where I am eating today (home/dorm mainly, on the way or desk/classroom also covered) and, within 10 seconds, get a ready-to-eat, sensibly paired breakfast built from those ingredients, with anything missing added to my shopping list — so that I do not have to think about what to eat.

## 6. Health and Safety Boundaries

RipePick provides general healthy-eating information. It must not:

- Diagnose a disease or medical condition
- Prescribe treatment or a medical diet
- Claim that fruit can detox, cancel out a heavy meal, or guarantee a health effect
- Present general guidance as individualized medical advice
- Invent nutrition, seasonality, pairing, or safety data

Use careful language such as “may be suitable,” “general guidance,” and “consider consulting a qualified professional when appropriate.” Make uncertainty explicit when data is incomplete.

All factual recommendations should be grounded in structured application data or an identified source. The LLM may interpret user intent and organize the response, but it must not be the authority for facts that the database does not contain.

## 7. Engineering Collaboration Rules

When implementing a feature, trace the complete path where relevant:

```text
user action
  -> frontend state and request
  -> HTTP API
  -> Gin router and middleware
  -> handler
  -> service
  -> repository or external service
  -> response
  -> user-visible result
```

Prefer a modular monolith and a small vertical slice. Avoid adding infrastructure, abstractions, or dependencies unless they close an observed product or engineering constraint.

Current technical state and advancement order (updated 2026-12-29): steps 0-2 of the agreed order are complete and step 3 has begun. **Step 0 done (2026-12-27):** `main.go` database startup completed (written by Muse as a scoped exception at the owner's request; the owner-writes-his-own-backend-learning-code default stands), build passes, `DATABASE_URL` connects, ping returns pong. **Step 1 done (2026-12-27):** ingredient data layer — migration 003 created `ingredients` (multi-role `roles`, tags, cuisine, data_tier A/B, nutrition provenance) with the 31 fruits copied in; migration 004 constrained the tag vocabulary and seeded 54 breakfast ingredients (85 ingredients total, verified); `fruits` table retained pending retirement. **Step 2 done (2026-12-28):** API contract settled with the owner and written into `backend/openapi.yaml` v0.2.0 (tap-first; request: ingredient IDs, scenario, dietary restrictions, freshness, health goal at moderate weight, one optional must-include item, warning-confirmation flag; response: main plan with rationale, alternative, at most one improvement point, shopping list, warnings; warn-then-follow on restriction conflicts, always return a plan — decision 0007). **Step 3 in progress (begun 2026-12-28):** rules recommendation engine in Go, written by the owner himself with teaching; the `RecommendationRequest` struct matches the contract and `Validate()` is being rewritten by the owner (old conversational validation removed on 2026-12-29, new rules not yet complete), then the data layer, then the engine (role completion, hard-rule filtering, ranking hard rules → pairing quality → health goal moderate → freshness, improvement points only add; no LLM yet). The recommendation handler still returns 503 for valid requests until the engine lands. **Step 4** frontend tap-to-select UI wired to the real API; **step 5** agent layer last. Git: branch `main`, latest commit `c874bff` (2026-12-29) landing decision 0007, the contract, and ingredient data; not pushed. This order is sequencing, not authorization to skip the validation gate: whether step 3 proceeds at full speed before concierge-validation signal is **undecided**.

For AI/agent features (design authority: `docs/agent/AGENT_DESIGN.md`):

- Rules first, LLM later, tool-using agent last; each stage's entry condition is tied to concierge validation results. Do not build agent topology the validation has not justified.
- Define fixed evaluation questions before optimizing prompts or agent topology.
- Ground recommendations in database tools and structured data.
- Test normal, ambiguous, empty-result, unsupported, timeout, and malformed-tool-call cases.
- Track quality, latency, cost, privacy, and fallback behavior.
- Treat streaming as a user-experience enhancement; correctness and graceful failure come first.

For frontend work:

- The primary entry point is tap-first selection (what is at home, which scenario, dietary restrictions; time tier follows the scenario) leading to a breakfast card and shopping list. Free-text input is a secondary fallback.
- Design loading, empty, error, clarification, and alternative states.
- Verify behavior on iOS and Android mobile viewports when layout changes are material; Mac/desktop is not a target (Web is development preview only).
- Keep visual design consistent with the product's calm, trustworthy, health-oriented purpose.

For Go backend work:

- Keep HTTP adaptation in handlers, business rules in services, and persistence in repositories.
- Use stable response and error structures.
- Verify changes with focused tests, `gofmt`, `go test ./...`, and `go vet ./...` when applicable.
- Prefer macOS and zsh-compatible commands for local development.

## 7.1 API Contract And Interface Standards

Design and maintain project APIs to production-grade standards commonly used by mature internet services. Treat these as concrete engineering requirements, not as a reason to add unnecessary infrastructure or complexity.

- **Contract first:** Before implementing or changing an externally consumed HTTP API, agree on its purpose, caller workflow, request and response schemas, business states, HTTP status codes, validation rules, and failure behavior. Record the contract in `backend/openapi.yaml` using OpenAPI 3.1; implementation and clients must conform to it. Mark planned operations clearly and never imply that a documented operation is already implemented.
- **Readable documentation:** Keep a concise human-facing guide in `backend/README.md` for concepts, workflows, examples, and maintenance rules. Keep field-level schemas and status definitions in OpenAPI as the single source of truth; do not manually duplicate full schemas across documents.
- **Consistent HTTP semantics:** Use resource-oriented, versioned paths and standard HTTP methods and status codes. Separate transport/protocol failures from valid business outcomes; do not encode every outcome as HTTP 200 or invent status codes without a documented reason.
- **Stable envelopes and errors:** Follow the response envelope and error-code conventions in `product/PRODUCT.md` unless an intentional, documented project decision changes them. Errors must be predictable, safe for clients, and free of internal stack traces or secrets. Include a request correlation identifier where the contract requires it.
- **Compatibility:** Make additive, backward-compatible changes by default. Do not silently rename/remove fields, change field meaning, or tighten accepted values for existing clients. Document deprecation and migration; introduce a new API version for breaking changes and keep migration scope explicit.
- **Validation and limits:** Define required fields, formats, ranges, maximum lengths/payloads, pagination bounds, and content types where relevant. Reject invalid input consistently and bound expensive or untrusted requests.
- **Security and privacy:** Validate and authorize at the server boundary, return only data needed by the caller, avoid collecting or logging unnecessary personal/health information, and never expose credentials or sensitive diagnostics in responses or examples.
- **Reliability and operability:** Specify relevant timeout, retry, rate-limit, and unavailable-service behavior. Use request IDs to correlate client reports and server logs. Retries must be safe for the operation; document idempotency behavior when a retry could duplicate side effects.
- **Traceability and factual grounding:** User-visible response fields and states must match product requirements and prototypes. For factual recommendation data, the contract and implementation must preserve the provenance required by the product; do not let an LLM become the source of unsupported facts.
- **Verification:** For each API change, check the OpenAPI document for syntax and contract validity, review examples against schemas, and verify implementation behavior for success, validation failure, and relevant fallback/error paths. Add or update focused tests when behavior changes; do not treat a valid YAML parse alone as proof that the API contract is correct.

## 8. Standard Workflow

## 8.1 Teaching-First Collaboration

The project owner is using RipePick to strengthen end-to-end coding ability. Unless the user explicitly asks the agent to implement, edit, generate, or apply a change, default to teaching rather than taking over the work.

Backend learning is explicit (owner, 2026-12-26): he writes the backend code himself and wants to be taught with **backend thinking**, because his backend knowledge is currently a blank slate. Teach the reasoning before the syntax: a backend process manages resource lifecycles (where config comes from, how resources open, what happens when opening fails, how shutdown cleans up), configuration is externalized, startup fails fast instead of running sick, a connection pool is not a connection, and every wait on an external resource carries a timeout with cleanup written next to the open. Let him write, then review and hint on errors; reading Go error messages is part of the training. Do not silently replace his half-written backend code with a finished version. Code-facing messages are in English (owner, 2026-12-27): log output, wrapped error strings, and other developer-facing messages in code use English, e.g. `log.Fatal("failed to open database: ", err)` rather than Chinese; teaching comments beside the code may stay Chinese, and user-facing product copy follows the product documents.

- Use a lightweight Socratic style during consultation: ask one or two concise questions when they help expose an assumption, clarify evidence, or compare a meaningful tradeoff, then continue with practical guidance. Do not turn every exchange into a prolonged sequence of questions.
- Keep questions grounded in the real capabilities expected of a well-rounded software engineer: understanding the user and business problem, clarifying scope and acceptance criteria, debugging from evidence, making technical tradeoffs, considering maintainability, reliability, security, cost, delivery, and communicating decisions. Avoid trivia, artificial interview puzzles, and questions whose only purpose is to test the user.
- Match the question to the immediate decision. Prefer prompts such as “What evidence would distinguish these two causes?” or “What failure would be most costly to the user?” over broad or abstract questions.
- Explain what the next action accomplishes, why it is needed, why the chosen approach fits the project, and why plausible alternatives are not being used.
- Before asking the owner to write or run unfamiliar SQL or code, explain its place in the user flow, the input and output, each non-obvious keyword or constraint, and the expected observable result. Add concise Chinese comments beside non-obvious constraints, decisions, and failure paths in teaching examples and project files. Reason: the initial `fruit_pairings` table draft was handed over without enough explanation for the owner to understand it.
- Prefer one small, observable step at a time. Ask the user to execute commands or write the code, then inspect the result and explain the next step.
- Do not silently initialize projects, generate files, apply patches, install dependencies, or perform bulk edits on the user's behalf.
- Provide focused code examples, commands, or patch guidance for the user to apply themselves when that supports learning.
- When the user explicitly asks for a direct answer, give the answer without withholding it as a teaching exercise. When the user asks the agent to write code or perform repetitive implementation work, the agent may edit files or execute the requested commands, while still explaining consequential design and technical decisions.
- Preserve the distinction between confirmed behavior, inference, and unresolved uncertainty during instruction.

This rule exists because the project's value includes building the owner's engineering judgment and implementation ability, not only producing a working artifact.

For a new product or feature request:

1. Read `product/PRODUCT_DIRECTION.md`, decisions 0001/0002/0003/0004/0005/0006/0007, and `product/MVP_BRIEF.md` (plus `docs/agent/AGENT_DESIGN.md` for agent work).
2. State the affected user problem, scope, assumptions, and unknowns.
3. Decide whether the work belongs to MVP, a later phase, or a document-only decision.
4. Define the user flow and acceptance criteria before implementation.
5. Implement the smallest complete vertical slice.
6. Verify behavior with executable evidence.
7. Update documentation when the product or technical decision has changed.

For substantial changes, separate confirmed facts, inferences, and unresolved questions. Define rollback or stop conditions before risky migrations, external integrations, or releases.

## 9. Context Management

Use the global `context-engineering` skill for context sizing, focused evidence, and handoffs. Use the project skill at [`.agents/skills/ripepick-context-management/SKILL.md`](.agents/skills/ripepick-context-management/SKILL.md) for RipePick product positioning, MVP boundaries, and health-safety rules. Read [`docs/agent/CONTEXT_MANAGEMENT.md`](docs/agent/CONTEXT_MANAGEMENT.md) when changing RipePick's own LLM request context or timeout behavior. Start from [`product/templates/task-context.md`](product/templates/task-context.md) when a task needs explicit scope or a handoff.

For the agent's reads and authorized changes to the local development database, use [`.agents/skills/ripepick-local-postgres/SKILL.md`](.agents/skills/ripepick-local-postgres/SKILL.md).

For the RipePick Go engineering book and related Markdown chapters, use [`.agents/skills/ripepick-go-book/SKILL.md`](.agents/skills/ripepick-go-book/SKILL.md).
