# RipePick · 果时选

RipePick (果时选 in Chinese) is an AI-first healthy-eating decision assistant centered on fruits. It helps users turn a current eating situation or goal into a practical fruit and breakfast pairing.

The project is currently in its MVP stage. It provides general healthy-eating guidance and does not provide medical diagnosis or treatment.

## Current state

- The first journey is: describe an eating situation, receive a fruit and breakfast pairing, then understand the reason, portion guidance, alternative, and relevant cautions.
- The frontend has a home input interface. Its current submit handler logs the input; the recommendation journey is not connected end to end.
- The Go API registers `POST /api/v1/recommendations`, but valid requests currently receive `503` while the recommendation service and grounded data path are being built. The complete recommendation contract is marked `planned` in [OpenAPI](backend/openapi.yaml).
- [Current progress](docs/PROGRESS.md) records the next working step and what remains unverified. Check the live code and Git state before relying on that snapshot.

## Repository structure

```text
RipePick/
├── frontend/   # Expo and React Native application
├── backend/    # Go and Gin API
├── product/    # Product flows, prototypes, and design artifacts
│   ├── PRODUCT.md
│   └── MVP_BRIEF.md
└── docs/       # Documentation index and current progress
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

Start with the [documentation index](docs/README.md). It separates product scope, prototype references, API contract, implementation guides, and progress snapshots. [AGENTS.md](AGENTS.md) describes project collaboration rules.
