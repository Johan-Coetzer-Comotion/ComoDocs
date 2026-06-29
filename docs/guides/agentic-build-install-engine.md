---
title: Install the engine
description: Install the reusable build engine — the three Claude Code plugins — once per machine.
tags: [agentic-builds, setup, plugins, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Install the engine

## Goal

Install the build engine on your machine once. The engine is reusable
machinery, kept separate from any single app so it can be improved centrally —
you install it once and it serves every project. Per-app specifics stay in the
app (see [the orchestration model](../concepts/agentic-build-orchestration-model.md)
for why the separation matters).

## What you are installing

Three Claude Code plugins, from the engine marketplace.

| Plugin | Role |
| --- | --- |
| **`build-orchestrator`** | The brain: the orchestrator agent, the standard sub-agents, and the deterministic hooks. |
| **`guardrail-pack-ts-next`** | The quality enforcer: complexity and quality lint rules, architecture boundaries, and the independent reviewer. Swappable for other stacks. |
| **`project-context`** | The memory: the `ctx` CLI for on-demand project facts and observability. |

## The commands

Run these inside Claude Code:

```text
/plugin marketplace add g-amess/build-engine-marketplace
/plugin install build-orchestrator@build-engine
/plugin install guardrail-pack-ts-next@build-engine
/plugin install project-context@build-engine
/reload-plugins
```

The repository is `build-engine-marketplace`, but its **internal marketplace
name is `build-engine`** — that is the name used in the install commands, not
the repo name.

## Before and after

`jq` must be reachable from Git Bash, and `ctx` ships inside `project-context`
and wires into the engine environment automatically. Plugins execute code with
your privileges, so only install from sources you trust.

To confirm the install, `/agents` should list the expected sub-agents and the
skills should be registered. That is a first check, not the full one — proving
every layer actually *fires* is the [environment preflight](agentic-build-environment-preflight.md).

## Related

- [Prerequisites and toolchain](agentic-build-prerequisites.md)
- [Create a new project](agentic-build-create-project.md)
- [Environment preflight](agentic-build-environment-preflight.md)
- [Glossary](../reference/agentic-build-glossary.md)
