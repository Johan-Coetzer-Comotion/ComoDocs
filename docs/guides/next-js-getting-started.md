---
title: Getting started with Next.js
description: "How to scaffold, structure, and ship Next.js projects at Comotion: conventions, tooling, and standards."
tags: [next.js, react, typescript, frontend]
tools: [next.js, vercel, supabase, typescript]
status: draft
owner: comotion-dev
last_reviewed: 2026-06-25
---

# Getting started with Next.js

Next.js is our standard framework for web applications at Comotion. This guide covers how we scaffold projects, the structure and conventions we follow, and how Next.js fits into our broader stack alongside Supabase and Vercel.

## 1. Scaffolding a new project

Always use `create-next-app` to bootstrap. We use the **App Router**. Do not start new projects on the Pages Router.

The quickest path accepts all recommended defaults in one command:

```bash
npx create-next-app@latest comotion-<project-name> --yes
```

`--yes` enables TypeScript, Tailwind CSS, ESLint, App Router, `src/` directory, and the `@/*` import alias. It also includes an `AGENTS.md` file to help coding agents write up-to-date Next.js code.

If you need to customise (e.g. to opt into the React Compiler, or to swap ESLint for Biome), run without `--yes` and step through the prompts:

```bash
npx create-next-app@latest comotion-<project-name>
```

The interactive prompts let you choose between **ESLint** (our default) and **Biome** (a faster combined linter and formatter). Stick with ESLint unless the project lead has decided otherwise.

After scaffolding, immediately:

1. Initialise a Git repo and push to the **Comotion GitHub org** (not a personal account).
2. Connect to Vercel (see the [Vercel guide](vercel-getting-started.md)).
3. Add a `.env.example` file with all required variable names (no values).

## 2. Project structure

We follow a feature-adjacent structure within `src/`. The goal is that a new team member can find things without asking:

```text
src/
├── app/                    # App Router pages and layouts
│   ├── (auth)/             # Route group for auth-required pages
│   ├── (public)/           # Route group for public pages
│   ├── api/                # API route handlers
│   ├── layout.tsx          # Root layout
│   └── page.tsx            # Root page
│
├── components/
│   ├── ui/                 # Primitive, reusable UI components (buttons, inputs, etc.)
│   └── <feature>/          # Feature-specific components grouped by domain
│
├── lib/
│   ├── supabase.ts         # Supabase client (anon)
│   ├── supabase-admin.ts   # Supabase admin client (service role, server-side only)
│   └── utils.ts            # Shared utility functions
│
├── hooks/                  # Custom React hooks
├── types/                  # Shared TypeScript types and interfaces
└── constants/              # App-wide constants and config values
```

**Rules:**

- Components that are used in only one place live next to where they're used, not in `components/`.
- `lib/` is for singletons and utilities, not for business logic. Business logic goes in `app/` server components, Server Functions, or API routes.
- No barrel files (`index.ts` re-exporting everything), as they hurt tree-shaking and make refactoring harder.
- Prefix any folder with `_` (e.g. `_components/`, `_lib/`) to mark it as non-routable. Next.js will exclude it from the routing system entirely, which is useful for utility files colocated inside the `app/` directory.

## 3. TypeScript conventions

TypeScript is non-negotiable. A few specific standards we follow:

**Strict mode on:**

```json
// tsconfig.json
{
  "compilerOptions": {
    "strict": true
  }
}
```

**Types over interfaces for most things.** Use `interface` only when you need declaration merging or `extends`:

```ts
// Prefer
type UserProfile = {
  id: string
  email: string
  role: 'admin' | 'member'
}

// Use interface when extending or for class shapes
interface AdminProfile extends UserProfile {
  permissions: string[]
}
```

**No `any`.** If you're reaching for `any`, use `unknown` and narrow, or define the actual type. `// eslint-disable-next-line @typescript-eslint/no-explicit-any` should appear zero times in production code.

**Type your API responses.** If you're fetching from Supabase or an external API, type the expected shape. Use Supabase's generated types (see [Section 6](#6-supabase-integration)) rather than writing them by hand.

## 4. Styling

We use **Tailwind CSS** for all styling. No CSS Modules, no styled-components, no plain CSS files (except for `globals.css` for resets and CSS variables).

**Comotion brand colours are defined as CSS variables in `globals.css`:**

```css
:root {
  --color-navy:      #1A3B66;
  --color-sky:       #4DBFED;
  --color-green:     #8CC240;
  --color-magenta:   #D61C5E;
  --color-grey-light: #F0F0F0;
}
```

And extended in `tailwind.config.ts`:

```ts
theme: {
  extend: {
    colors: {
      navy:    'var(--color-navy)',
      sky:     'var(--color-sky)',
      green:   'var(--color-green)',
      magenta: 'var(--color-magenta)',
    }
  }
}
```

This means you can use `bg-navy`, `text-magenta`, etc. in Tailwind classes.

**Component library:** We use [shadcn/ui](https://ui.shadcn.com/) for primitive components. Install components individually (`npx shadcn@latest add button`); do not install the whole library. shadcn components are copied into `src/components/ui/` and are ours to modify.

## 5. Routing and data fetching

We use the **App Router** exclusively. A few patterns we've standardised on:

### Server Components by default

Every component is a Server Component unless it needs interactivity. Add `'use client'` only when necessary (event handlers, browser APIs, React state/effects). Keeping components on the server means faster pages and simpler data fetching.

### Data fetching in Server Components

Fetch data directly in Server Components. Avoid `useEffect` and client-side fetching for initial data:

```tsx
// app/dashboard/page.tsx
export default async function DashboardPage() {
  const { data: snapshots } = await supabaseAdmin
    .from('spend_snapshots')
    .select('*')
    .order('created_at', { ascending: false })
    .limit(30)

  return <SpendTable snapshots={snapshots ?? []} />
}
```

Two things to be aware of with data fetching in the App Router:

**Requests are not cached by default.** Each request will re-fetch unless you explicitly opt in with the `use cache` directive. Add it to a helper function wrapping the fetch when you want to cache the result:

```ts
import { cacheLife } from 'next/cache'

async function getSnapshots() {
  'use cache'
  cacheLife('minutes')
  return supabaseAdmin.from('spend_snapshots').select('*')
}
```

**Slow fetches block the whole route.** Wrap slow data dependencies in `<Suspense>` to stream them in without blocking the rest of the page, or add a `loading.tsx` file next to the page to show a skeleton while the entire route loads.

### Server Functions and Server Actions

The current Next.js docs distinguish between **Server Functions** (the broader term for any async function that runs on the server) and **Server Actions** (Server Functions used specifically for form submissions and mutations). In practice, you'll hear both terms used interchangeably.

Use Server Functions for mutations rather than API routes, unless you need a publicly reachable HTTP endpoint:

```ts
// app/actions/update-profile.ts
'use server'

export async function updateProfile(formData: FormData) {
  const email = formData.get('email') as string
  // validate, then update via supabaseAdmin
}
```

Always authenticate inside every Server Function. They are reachable via direct POST requests, not just through the UI.

### API routes

Use `app/api/` routes when you need a real HTTP endpoint (webhooks, public APIs, third-party integrations). Keep them thin: validation and response shaping only. Business logic lives elsewhere.

## 6. Supabase integration

See the [Supabase guide](supabase-getting-started.md) for full detail. The short version for Next.js:

- Use `@supabase/ssr` for cookie-based session management in the App Router.
- The anon client (`src/lib/supabase.ts`) is safe to use in Server and Client Components.
- The admin client (`src/lib/supabase-admin.ts`, `service_role` key) is for server-side use only: Server Components, Server Actions, API routes. Never import it in a Client Component.
- Generate TypeScript types from your Supabase schema:

```bash
npx supabase gen types typescript --project-id <project-ref> > src/types/database.types.ts
```

Commit `database.types.ts` to the repo and regenerate when the schema changes.

## 7. Environment variables

```text
# Public (available in browser)
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
NEXT_PUBLIC_APP_URL=
NEXT_PUBLIC_APP_ENV=

# Private (server-side only, never prefix with NEXT_PUBLIC_)
SUPABASE_SERVICE_ROLE_KEY=
```

Always keep `.env.example` up to date. Never commit `.env.local` (it should be in `.gitignore` by default). Add all variables to Vercel project settings; see the [Vercel guide](vercel-getting-started.md).

## 8. Linting and formatting

We use **ESLint** for linting and **Prettier** for formatting. Both are set up by `create-next-app`.

ESLint now uses the flat config format. The config file should be `eslint.config.mjs` at the root, not the legacy `.eslintrc.*` format. If your project was scaffolded recently this will already be correct.

> **Note:** As of Next.js 16, `next build` no longer runs the linter automatically. Run linting explicitly via npm scripts before pushing.

Add Prettier if it wasn't included during setup:

```bash
npm install -D prettier eslint-config-prettier
```

`.prettierrc`:

```json
{
  "semi": false,
  "singleQuote": true,
  "trailingComma": "es5",
  "printWidth": 100,
  "tabWidth": 2
}
```

Run both before committing:

```bash
npx eslint --fix .
npx prettier --write .
```

Or wire them into a pre-commit hook with [lint-staged](https://github.com/lint-staged/lint-staged). This is highly recommended.

## 9. Common gotchas

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| `Error: async/await is not yet supported in Client Components` | `async` function marked `'use client'` | Move data fetching to a Server Component or use a Server Action |
| `supabaseAdmin` leaking to the browser bundle | Imported in a Client Component | Check your import chain; the admin client must only be imported server-side |
| Tailwind classes not applying | Class name constructed dynamically (string interpolation) | Use full class strings, as Tailwind's scanner can't detect partial strings. See [Tailwind docs on dynamic classes](https://tailwindcss.com/docs/detecting-classes-in-source-files#dynamic-class-names) |
| `NEXT_PUBLIC_` variable is `undefined` | Added after the last build | Rebuild; these are baked at build time |
| Hydration mismatch | Server and client render different HTML | Check for browser-only APIs used during SSR, or random/Date values not stabilised |
| Type errors on Supabase query results | `database.types.ts` is stale | Regenerate types from the current schema |

## Related docs

- [Getting started with Vercel](vercel-getting-started.md) - deployment
- [Getting started with Supabase](supabase-getting-started.md) - database
- [Cursor tool docs](../tools/cursor/) - Cursor rules for Next.js projects
- [Markdown authoring rules](../rulesets/markdown-authoring.md) - reusable rule sets
