---
title: Command reference
description: Every command for setting up the engine, scaffolding a project, and generating a spec, in one place.
tags: [agentic-builds, reference, commands, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Command reference

Every command for the planning, scaffolding, and spec phases, grouped by stage.
Tool surfaces evolve, so verify flags against the current docs before relying on
them.

## Engine install (in Claude Code)

```text
/plugin marketplace add g-amess/build-engine-marketplace
/plugin install build-orchestrator@build-engine
/plugin install guardrail-pack-ts-next@build-engine
/plugin install project-context@build-engine
/reload-plugins
```

The marketplace's internal name is `build-engine`, used in the install commands.

## New project

```bash
gh repo create acme-newapp --template g-amess/build-template --private --clone
cd acme-newapp
pnpm install
npx -y @fission-ai/openspec@latest init --tools claude   # if not pre-wired
ctx init                                                  # name the app, choose autonomy
```

## Environment checks

```bash
which jq            # run inside Git Bash, not PowerShell
ctx --help          # run inside Claude Code's environment
node -v
pnpm -v
gh --version
supabase --version
```

In Claude Code, `/agents` lists the sub-agents and confirms the plugins loaded.

## OpenSpec

```bash
openspec list                       # active changes
openspec list --specs               # current specifications
openspec show <change-name>         # change details  (--json for agents)
openspec validate <change> --strict # warnings also fail in strict mode
openspec validate <change> --strict --json   # machine-readable form
openspec view                       # interactive dashboard
openspec archive <change> --yes     # fold deltas into specs/, move to archive/
```

## Observability and dead code

```bash
ctx init            # name the app, set the autonomy level
ctx                 # where the pipeline is, open tasks, gate history
npx knip            # unused files, exports, and dependencies
```

## Plan mode (in Claude Code)

```text
Shift+Tab (twice)   # cycle into plan mode
/plan               # enter plan mode
```

Session default and plans folder, in `.claude/settings.json`:

```json
{ "permissions": { "defaultMode": "plan" }, "plansDirectory": "./plans" }
```

## Related

- [Install the engine](../guides/agentic-build-install-engine.md)
- [Create a new project](../guides/agentic-build-create-project.md)
- [Spec generation with OpenSpec](../guides/agentic-build-spec-generation.md)
- [Glossary](agentic-build-glossary.md)
