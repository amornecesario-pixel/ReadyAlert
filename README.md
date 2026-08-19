# ReadyAlert

ReadyAlert is a Flutter mobile application and TypeScript backend for structured earthquake communication among school-based youth volunteers.

## Project layout

```text
.
├── lib/                    # Flutter presentation, features, networking, and shared code
├── test/                   # Flutter tests
├── backend/                # TypeScript backend and Drizzle database layer
│   ├── src/db/             # Neon connection and PostgreSQL schema
│   ├── src/modules/        # Bounded contexts: auth, users, groups, alerts
│   └── drizzle/            # Generated migrations (created by Drizzle Kit)
├── pubspec.yaml            # Flutter dependencies
└── Insruction/             # Project requirements
```

## Prerequisites

- Flutter SDK 3.19+
- Node.js 20+
- pnpm
- A Neon PostgreSQL database

## Setup

```bash
# Flutter dependencies
flutter pub get

# Backend dependencies
cd backend
pnpm install
cp .env.example .env
# Set DATABASE_URL in .env, then create/apply the first migration:
pnpm db:generate
pnpm db:migrate
```

The database layer is intentionally separated from the future HTTP transport so authentication, authorization, and alert workflows can be added without coupling them to the mobile UI.
