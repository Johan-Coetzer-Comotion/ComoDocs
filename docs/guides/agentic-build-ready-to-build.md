---
title: "Ready to build: the starting-point checklist"
description: The definition of ready — everything that must be true before the per-feature build loop runs.
tags: [agentic-builds, getting-started, checklist, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Ready to build

## Goal

This is the checklist that confirms you have reached the *starting point* —
everything that must be true before the orchestrator runs the per-feature build
loop. It is the seam between the planning, scaffolding, and spec phases (this
series) and the build phase (forthcoming).

## The checklist

- [ ] **Engine installed.** `/agents` lists the standard roster. See
  [install the engine](agentic-build-install-engine.md).
- [ ] **Project created from the template.** `pnpm install` done and `ctx init`
  run. See [create a new project](agentic-build-create-project.md).
- [ ] **Preflight passed.** `jq` reachable in Git Bash, `ctx` responds, a
  `PreToolUse` hook provably blocks, branch protection on, commit gate live. See
  [environment preflight](agentic-build-environment-preflight.md).
- [ ] **A plan exists.** Discovery has been run to the completeness bar, with a
  plan file and `CONTEXT.md`. See [discovery and grilling](agentic-build-discovery-grilling.md).
- [ ] **An OpenSpec change is validated to green.** `openspec validate <change>
  --strict` passes with no warnings, and every scenario maps to a test you could
  write. See [spec generation with OpenSpec](agentic-build-spec-generation.md).
- [ ] **Gate A approved.** A human has confirmed this is the right thing to
  build. See [Gate A and the handoff](agentic-build-gate-a-handoff.md).
- [ ] **The handoff artifacts are present** — `CONTEXT.md`, the change folder,
  orchestrator instructions, the STATE ledger, and a kickoff prompt.

## What happens next

With every item above true, the orchestrator can run the per-feature build loop:
test author → implementer → verify → review → fix, through Gate B and Gate C to
merge. That loop, its gates, and the quality floor it enforces are documented in
the build-phase docs (forthcoming).

## Related

- [Spec generation with OpenSpec](agentic-build-spec-generation.md)
- [Gate A and the handoff](agentic-build-gate-a-handoff.md)
- [Environment preflight](agentic-build-environment-preflight.md)
- [Agentic builds: start here](agentic-build-start-here.md)
