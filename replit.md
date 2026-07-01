# CloudHealth

A real-time cloud infrastructure monitoring app built with React, Vite, Supabase, and Tailwind CSS.

## Features

- **Live Dashboard** — server health, CPU/memory/disk metrics, uptime charts
- **Alert Management** — acknowledge and resolve infrastructure alerts
- **Server CRUD** — add, edit, and delete monitored servers
- **Authentication** — sign up, sign in, email confirmation, forgot password / reset flow
- **Notifications** — real-time notification dropdown with mark-as-read
- **Contact Form** — messages stored in the database
- **Dark Mode** — full light/dark theme toggle

## Run & Operate

```bash
# Install dependencies
pnpm install

# Start the frontend (dev)
pnpm --filter @workspace/cloudhealth run dev

# Start the API server (dev)
pnpm --filter @workspace/api-server run dev

# Full typecheck
pnpm run typecheck

# Push DB schema changes (dev only)
pnpm --filter @workspace/db run push
```

## Environment Variables

Create a `.env` file in `artifacts/cloudhealth/` with:

```
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your_anon_key_here
```

## Database Setup

Run these SQL files in your Supabase SQL Editor (in order):

1. `supabase/schema.sql` — creates tables and seeds data
2. `supabase/schema-updates.sql` — adds contact_messages, notifications, alert status column

## Supabase Auth Setup

In Supabase → Authentication → URL Configuration → Redirect URLs, add:

```
https://*.replit.dev/**
https://*.replit.app/**
```

## Stack

- **Frontend**: React 18, Vite, Tailwind CSS, shadcn/ui, Recharts, wouter
- **Auth & DB**: Supabase (PostgreSQL + Auth)
- **Forms**: react-hook-form + Zod
- **Monorepo**: pnpm workspaces, TypeScript 5.9
- **API**: Express 5, Drizzle ORM

## Where Things Live

| Path | Purpose |
|------|---------|
| `artifacts/cloudhealth/src/pages/` | All page components |
| `artifacts/cloudhealth/src/components/` | Shared UI components |
| `artifacts/cloudhealth/src/lib/` | Supabase client + data services |
| `artifacts/cloudhealth/src/hooks/` | Custom React hooks |
| `artifacts/cloudhealth/src/contexts/` | Auth context provider |
| `supabase/` | SQL schema files |
| `artifacts/api-server/` | Express API server |

## User Preferences

- Keep hook files separate from context provider files (React Fast Refresh requirement)
