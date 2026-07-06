---
title: Getting started with Supabase
description: "How to create, configure, and connect Supabase projects at Comotion: setup, security standards, and team conventions."
tags: [supabase, database, postgres, auth, storage]
tools: [supabase, next.js]
status: draft
owner: comotion-dev
last_reviewed: 2026-06-25
---

# Getting started with Supabase

Supabase is our primary managed Postgres platform. We use it for application databases, real-time subscriptions, auth, and lightweight file storage. This guide covers project creation, our security baseline, connection patterns, and the conventions we follow across Comotion projects.

## 1. Access and organisation

All Comotion Supabase projects live under the **Comotion organisation** on Supabase. Do not create projects under a personal account.

1. Log in at [supabase.com](https://supabase.com) using your `Comotion` email and password. Store the password in your personal Bitwarden vault. See the **Bitwarden Setup and Use** file on the [Everyone at Comotion SharePoint site](https://comotionbusiness.sharepoint.com/sites/everyoneatcomotion/SitePages/Home.aspx) if you haven't set that up yet.
2. Switch to the **Comotion** organisation via the org selector.
3. If you can't see it, ask your line manager to add you.

## 2. Cost sign-off

Every new Supabase project needs sign-off before you create it.

1. Message your line manager with:
   - Project name
   - Purpose
   - Estimated monthly cost
   - Expected duration / lifespan (e.g. ongoing, 3-month pilot, until project X ships)
2. Your line manager clears it with finance and confirms back to you.
3. Only create the project once you have that confirmation.

If the project's usage or cost later grows beyond your original estimate, message your line manager again with the new estimate. **Important:** The extra cost needs its own sign-off, not just the original.

## 3. Creating a new project

1. In the Comotion org, click **New Project**.
2. **Name:** Use `comotion-<project>` (e.g. `comotion-cortex`). Lowercase, hyphens, no spaces.
3. **Database password:** Generate a strong password using Bitwarden and save it immediately to your personal Bitwarden vault (e.g. under `Supabase / <project-name>`). You cannot retrieve this later.
4. **Region:** `eu-west-1` (Ireland) unless there is a specific data-residency requirement.
5. Click **Create new project** and wait for provisioning (~2 minutes).

Comotion is on the Supabase **Pro** plan. Check [Supabase's pricing page](https://supabase.com/pricing) for current plan limits (compute, storage, egress) before provisioning something at scale.

## 4. Security baseline (do this before anything else)

Every Comotion Supabase project must be hardened before any data goes in. These are not optional.

### 4.1 Enable Row Level Security on every table

```sql
ALTER TABLE your_table ENABLE ROW LEVEL SECURITY;
```

A table with RLS disabled is readable and writable by any authenticated user with your anon key. Enable RLS first, then write policies. A table with RLS enabled and no policies is locked down by default; nothing can read or write it until you explicitly allow it.

### 4.2 Disable automatic table exposure via PostgREST

By default, Supabase exposes every table in the `public` schema via the auto-generated REST API. Disable this for any table that should not be publicly queryable.

The safest pattern is to create tables in a private schema and expose only specific views or functions:

```sql
-- Create a private schema for raw tables
CREATE SCHEMA private;

-- Create your table there (not in public)
CREATE TABLE private.spend_snapshots ( ... );

-- Expose only what external callers need, via a view in public
CREATE VIEW public.spend_summary AS
  SELECT user_email, total_spend FROM private.spend_snapshots;
```

Alternatively, keep tables in `public` but ensure RLS policies are in place and remove the `anon` role's default grants:

```sql
REVOKE ALL ON public.your_table FROM anon;
```

### 4.3 Use the service role key only server-side

| Key | Where to use it | What it bypasses |
| --- | --- | --- |
| `anon` (public) | Client-side / browser | Nothing (respects RLS) |
| `service_role` (secret) | Server-side only (API routes, backend scripts) | RLS entirely |

Never expose the `service_role` key in client-side code, `.env` files committed to Git, or anywhere it could be logged.

## 5. Connecting to Supabase

### From a Next.js app

Install the Supabase client:

```bash
npm install @supabase/supabase-js
```

Create a single client instance (don't instantiate per request):

```ts
// lib/supabase.ts
import { createClient } from '@supabase/supabase-js'

export const supabase = createClient(
  process.env.NEXT_PUBLIC_SUPABASE_URL!,
  process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
)
```

For server-side operations (API routes, Server Actions) that need elevated access:

```ts
// lib/supabase-admin.ts  -- server-side only, never import in client components
import { createClient } from '@supabase/supabase-js'

export const supabaseAdmin = createClient(
  process.env.NEXT_PUBLIC_SUPABASE_URL!,
  process.env.SUPABASE_SERVICE_ROLE_KEY!   // note: not NEXT_PUBLIC_
)
```

### Environment variables

Add these to your `.env.local` (and to Vercel project settings; see the [Vercel guide](vercel-getting-started.md)):

```text
NEXT_PUBLIC_SUPABASE_URL=https://<project-ref>.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=<anon-key>
SUPABASE_SERVICE_ROLE_KEY=<service-role-key>   # server-side only
```

Keys are in Settings → API Keys inside your Supabase project, and should also be saved to your personal Bitwarden vault.

## 6. Database conventions

### Naming

| Thing | Convention | Example |
| --- | --- | --- |
| Tables | `snake_case`, plural | `spend_snapshots`, `user_profiles` |
| Columns | `snake_case` | `created_at`, `user_email` |
| Primary keys | `id uuid DEFAULT gen_random_uuid()` | |
| Timestamps | `created_at`, `updated_at` (both `timestamptz`) | |

### Migrations

Use **Supabase migrations** to version-control schema changes. Don't make ad-hoc changes in the SQL editor in production without a corresponding migration file checked into the repo.

```bash
supabase migration new add_spend_snapshots_table
# Edit the generated file in supabase/migrations/
supabase db push   # apply to linked project
```

Schema changes go through a PR like any other code change.

### Indexes

Add indexes on columns you filter or join on frequently. The most common oversight:

```sql
CREATE INDEX idx_spend_snapshots_user_email ON spend_snapshots(user_email);
CREATE INDEX idx_spend_snapshots_created_at ON spend_snapshots(created_at DESC);
```

## 7. Auth (if used)

Supabase Auth is appropriate for user-facing applications. For internal tooling or service-to-service connections, use the `service_role` key with RLS policies instead.

If using Supabase Auth:

- Enable only the providers you need (disable Email/Password if you're using Google SSO only, for example).
- Set **Site URL** and **Redirect URLs** in Auth → URL Configuration before going to production.
- Use the `@supabase/ssr` package for Next.js App Router projects, as it handles cookie-based session management correctly.

## 8. Storage (if used)

Supabase Storage uses buckets. Create buckets as **private by default** and use signed URLs for access rather than making buckets public.

```sql
-- RLS on storage objects (do this for every private bucket)
CREATE POLICY "Authenticated users can read their own files"
ON storage.objects FOR SELECT
USING (auth.uid()::text = (storage.foldername(name))[1]);
```

## 9. Monitoring and logs

- **Query performance:** Database → Query Performance in the Supabase dashboard shows slow queries. Check this before deploying significant schema or query changes.
- **Logs:** Database → Logs and API → Logs. Useful for debugging PostgREST errors (these surface as `{"message": "..."}` responses from the API).
- **Usage:** keep an eye on database size and API request counts in the Supabase org billing page. Large snapshot tables can grow quickly.

## 10. Common gotchas

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| `new row violates row-level security` | RLS enabled, no matching policy | Add an appropriate RLS policy for the operation |
| `permission denied for table` | `anon` role has been revoked | Use `service_role` key server-side, or add a policy granting the right role |
| PostgREST returns empty array instead of error | RLS policy blocks the row (PostgREST returns `[]` not `403`) | Check your policies; use the SQL editor to test as the target role |
| Service role key accidentally in client bundle | `SUPABASE_SERVICE_ROLE_KEY` prefixed with `NEXT_PUBLIC_` | Remove the `NEXT_PUBLIC_` prefix and only use it in server-side code |
| Migration out of sync with production | Ad-hoc SQL editor change not captured in a migration file | Pull the current schema with `supabase db dump` and reconcile |

## Related docs

- [Getting started with Next.js](next-js-getting-started.md) - Next.js setup
- [Getting started with Vercel](vercel-getting-started.md) - deployment
