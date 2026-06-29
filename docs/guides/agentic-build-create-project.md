---
title: Create a new project
description: Stand up a new app from the build template, ready to build.
tags: [agentic-builds, setup, getting-started, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Create a new project

## Goal

Stand up a new application from the template so that a fresh clone is ready to
build. The engine you installed once is the factory; this is the per-app
starting point that factory works on.

## The commands

```bash
gh repo create acme-newapp --template g-amess/build-template --private --clone
cd acme-newapp
pnpm install
npx -y @fission-ai/openspec@latest init --tools claude   # if not pre-wired
ctx init                                                  # name the app, choose autonomy
```

## What each step does

`gh repo create --template` clones `build-template`, a GitHub template
repository that arrives **pre-wired** — spec folders, settings, and hooks are
already in place, so you are not hand-assembling the skeleton.

`pnpm install` pulls the project's dependencies.

`openspec init` wires the spec commands into the project, if the template did
not already include them.

`ctx init` names the app and sets its autonomy level. While you are learning,
choose the **supervised** setting with **plan mode as the session default**.

## After this

Run the [environment preflight](agentic-build-environment-preflight.md) before
you build — confirm every layer actually fires. Then start a feature in
[plan mode](agentic-build-plan-mode.md): give the orchestrator one standalone
instruction describing what to build, and it drafts the plan before anything
executes.

## Related

- [Install the engine](agentic-build-install-engine.md)
- [Environment preflight](agentic-build-environment-preflight.md)
- [Plan mode](agentic-build-plan-mode.md)
- [Glossary](../reference/agentic-build-glossary.md)
