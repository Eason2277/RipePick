# RipePick · 果时选

RipePick (果时选 in Chinese) is a breakfast decision tool for people who keep fruit at home and are rushed in the morning: tap what's at home, get a ready-to-eat breakfast in 10 seconds, and missing ingredients go onto a shopping list. Seasonality ranks and substitutes; an agent layer works in the background (parsing, pairing, explanation, substitution), with tap-to-select first and conversation only as a fallback. See [product direction](product/PRODUCT_DIRECTION.md) and [decision 0001](docs/decisions/0001-product-positioning.md).

The project is currently in its MVP stage. It provides general healthy-eating guidance and does not provide medical diagnosis or treatment.

## Current state

- The first journey is: tap what's at home (fruit, time available, dietary restrictions), receive a ready-to-eat breakfast pairing with reason and portion guidance, and missing ingredients go onto a shopping list. Free-text input is a fallback, not the front door.
- The frontend has a home input interface. Its current submit handler logs the input; the recommendation journey is not connected end to end.
- The Go API registers `POST /api/v1/recommendations`, but valid requests currently receive `503` while the recommendation service and grounded data path are being built. The complete recommendation contract is marked `planned` in [OpenAPI](backend/openapi.yaml).
- [Current progress](docs/PROGRESS.md) records the next working step and what remains unverified. Check the live code and Git state before relying on that snapshot.

## Repository structure

```text
RipePick/
├── frontend/   # Expo and React Native application
├── backend/    # Go and Gin API
├── product/    # Product documents, validation, prototypes, and design artifacts
│   ├── PRODUCT.md
│   ├── MVP_BRIEF.md
│   └── VALIDATION_PLAN.md
└── docs/       # Documentation, classified by purpose
    ├── README.md      # Documentation index
    ├── technical/     # Cross-module technical docs (PROJECT_PLAN.md, LOCAL_POSTGRES.md)
    ├── agent/         # Agent layer design and context management
    ├── decisions/     # Decision records
    ├── archive/       # Historical handoff snapshots
    ├── learning/      # Learning material (Go book draft, React practice)
    └── PROGRESS.md    # Current progress snapshot
```

## Frontend

Requirements: Node.js and npm.

```bash
cd frontend
npm install
npm start
```

From the Expo development server, press `i` for iOS, `a` for Android, or `w` for web.

Verification:

```bash
npm run lint
npx tsc --noEmit
```

## Backend

Requirements: Go 1.26 or a version compatible with `backend/go.mod`.

```bash
cd backend
go run .
```

The current API health endpoint is available at `GET /api/v1/ping`.

Verification:

```bash
go test ./...
go vet ./...
```

## Product scope

See [MVP_BRIEF.md](product/MVP_BRIEF.md) for the current implementation boundary and [PRODUCT.md](product/PRODUCT.md) for the longer-term product direction. Product prototypes and their inventory are in [`product/`](product/).

## Documentation

Start with the [documentation index](docs/README.md). Documents are classified by purpose: product (`product/`), technical (`docs/technical/` plus code-adjacent guides), agent (`docs/agent/`, including [AGENT_DESIGN.md](docs/agent/AGENT_DESIGN.md)), decisions (`docs/decisions/`), archive (`docs/archive/`), and learning (`docs/learning/`). The project plan lives at [docs/technical/PROJECT_PLAN.md](docs/technical/PROJECT_PLAN.md). [AGENTS.md](AGENTS.md) describes project collaboration rules.
