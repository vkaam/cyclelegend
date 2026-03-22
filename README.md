# CycleLegend

A gamified cycling performance tracker — real-world rides earn XP for a virtual cycling team.

## Stack

| Layer    | Technology                              |
|----------|-----------------------------------------|
| API      | Fastify 5 + TypeScript + Prisma (PostgreSQL) |
| App      | Flutter 3 (web first; iOS + Android later) |

## GitHub Codespaces

The repo ships a `.devcontainer` that provisions everything automatically:

1. Click **Code → Codespaces → Create codespace on main** (or your branch).
2. Wait for the container to build and `setup.sh` to finish (~3–5 min on first boot).
3. Everything is ready — no manual steps required.

**Run the API:**
```bash
pnpm dev          # starts Fastify on port 3000 (auto-forwarded)
```

**Run the Flutter web app:**
```bash
cd packages/app
flutter run -d web-server --web-port 8080
```
Then open the forwarded port 8080 in the Codespaces browser tab.

> The devcontainer installs Node 22, Flutter 3, PostgreSQL 16, pnpm, and VS Code extensions (Dart, Flutter, ESLint, Prettier, Prisma). The `DATABASE_URL` in `packages/api/.env` is pre-configured to point at the local Postgres instance.

---

## Prerequisites

- Node.js >= 20 + pnpm >= 10
- Flutter SDK >= 3.3
- PostgreSQL

## Setup

### API

```bash
pnpm install
cp packages/api/.env.example packages/api/.env
# Edit DATABASE_URL in packages/api/.env
pnpm --filter @cyclelegend/api db:push
pnpm dev
```

### Flutter app (web)

```bash
cd packages/app
flutter pub get
flutter run -d chrome   # web-first
# flutter run            # pick device (iOS/Android later)
```

## Structure

```
cyclelegend/
├── packages/
│   ├── api/   # Fastify + TypeScript + Prisma (port 3000)
│   └── app/   # Flutter app (web first; iOS + Android later)
```

## Scripts (API / Node)

| Command       | Description                    |
|---------------|--------------------------------|
| `pnpm dev`    | Start API in watch mode        |
| `pnpm build`  | Build API                      |
| `pnpm lint`   | Lint TypeScript                |
| `pnpm test`   | Run API tests                  |
