---
title: Prerequisites and toolchain
description: The accounts and tools you need before scaffolding an agentic build, and how to confirm each is actually present.
tags: [agentic-builds, getting-started, setup, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Prerequisites and toolchain

## Goal

Before you scaffold a project, make sure you have the accounts and tools the
workflow depends on — and confirm each one is *actually present*, not merely
believed to be installed.

## Accounts and access

- A **GitHub account** with access to the engine and template repositories, and
  to your team's organisation.
- A **Supabase account**, for the default stack.

## The toolchain

| Tool | What it is for | Confirm with |
| --- | --- | --- |
| **Node.js** (LTS) | Runtime for the JavaScript tooling | `node -v` |
| **pnpm** | Package manager | `pnpm -v` |
| **Git** + **GitHub CLI (`gh`)** | Version control and repo creation | `git --version`, `gh --version` |
| **Git Bash** (Windows) | The shell that hooks and `ctx` run under | Open a Git Bash terminal |
| **`jq`** | JSON processing inside hooks | `which jq` — **run this in Git Bash** |
| **Claude Code** (VS Code extension) | The build environment | `/help` inside Claude Code |
| **OpenSpec CLI** | The spec format and validator | wired by `openspec init` |
| **`knip`** | Dead-code detection | `npx knip --version` |
| **Vitest, RTL, Playwright, `@axe-core/playwright`** | The testing stack | installed per project |
| **Supabase CLI** | Local Postgres for integration and RLS tests | `supabase --version` |
| **`ctx`** | Observability; ships with the `project-context` plugin | `ctx --help` inside Claude Code |

## The rule that catches most setup pain

**"Installed" is not the same as "working."** A tool can be installed and still
be invisible to the program that needs it, because it is not on that program's
PATH. The two situations — *not installed* and *not on PATH* — produce the
**same error message**, so always confirm a tool responds *in the context that
will use it*: `jq` inside Git Bash (not PowerShell), `ctx` inside Claude Code's
environment.

After any change to PATH or to an installed tool, **restart VS Code entirely**.
It captures its environment when it launches, so a running editor and its child
terminals keep using the old PATH until a full restart.

## Windows note

PowerShell and Git Bash are **distinct execution contexts**. Node and npm tools
run fine from PowerShell once installed; `.sh` scripts and the engine's hooks run
from Git Bash. When something works in one shell and fails in the other, that
difference is usually the reason.

## Related

- [Install the engine](agentic-build-install-engine.md)
- [Environment preflight](agentic-build-environment-preflight.md)
- [Setup troubleshooting](../reference/agentic-build-setup-troubleshooting.md)
- [Glossary](../reference/agentic-build-glossary.md)
