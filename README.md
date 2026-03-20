# CycleLegend

A cycling performance tracking app.

## Prerequisites

- Node.js >= 20
- pnpm >= 10
- PostgreSQL

## Setup

```bash
# Install dependencies
pnpm install

# Configure environment
cp packages/api/.env.example packages/api/.env
# Edit packages/api/.env and set DATABASE_URL

# Push database schema
cd packages/api && pnpm db:push

# Start development servers
pnpm dev
```

## Structure

```
cyclelegend/
├── packages/
│   ├── api/   # Fastify + TypeScript + Prisma (port 3000)
│   └── web/   # React + Vite + TypeScript + Tailwind (port 5173)
```

## Scripts

| Command       | Description                          |
|---------------|--------------------------------------|
| `pnpm dev`    | Start both API and web in watch mode |
| `pnpm build`  | Build all packages                   |
| `pnpm lint`   | Lint all packages                    |
| `pnpm test`   | Run all tests                        |
| `pnpm format` | Format all files with Prettier       |
