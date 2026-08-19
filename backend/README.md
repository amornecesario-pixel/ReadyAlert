# ReadyAlert backend

The backend is a strict TypeScript workspace. Drizzle ORM provides type-safe PostgreSQL access through Neon’s serverless driver.

## Database workflow

1. Copy `.env.example` to `.env`.
2. Set `DATABASE_URL` to the pooled connection string from Neon.
3. Run `pnpm db:generate` after schema changes.
4. Run `pnpm db:migrate` to apply committed migrations.

Use `pnpm db:push` only for local prototyping. Production changes should go through generated, reviewed migrations.
