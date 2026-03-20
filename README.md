# CycleLegend

A gamified cycling performance tracker — real-world rides earn XP for a virtual cycling team.

## Stack

| Layer    | Technology                              |
|----------|-----------------------------------------|
| API      | Fastify 5 + TypeScript + Prisma (PostgreSQL) |
| App      | Flutter 3 (web first; iOS + Android later) |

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
