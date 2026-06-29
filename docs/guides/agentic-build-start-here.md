---
title: "Agentic builds: start here"
description: Entry point and ordered reading path for setting up an agentic build and producing an approved spec.
tags: [agentic-builds, getting-started, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Agentic builds: start here

This is the front door to our documentation on agentic builds. It explains
what the workflow is, who these docs are for, and the exact order to read them
in to get from nothing to a point where you can start building.

## What an agentic build is

An agentic build runs a single **orchestrator** that never writes code itself.
It dispatches single-purpose AI **sub-agents** — one to write the spec, one to
design, one to write tests, one to implement, one to review, and so on —
through a fixed sequence of automated checks, with a human approving the work
at three deliberate **gates**. The output is consistent because the *process*
is consistent, not because any one prompt is clever.

If a term is unfamiliar, start with the
[glossary](../reference/agentic-build-glossary.md). It defines every word used
across these docs, and the rest of the path assumes you have it open.

## Who this is for

Anyone new to the team, new to agentic builds, or both. No prior knowledge of
the workflow is assumed. You do not need to have used Claude Code before.

## Where this path takes you

These docs cover three phases — **planning, scaffolding, and spec
generation** — which together get you to the *starting point*: the moment you
can hand a feature to the orchestrator and let the build loop run. By the end
you will have:

- the build engine installed on your machine,
- a new project created from the template and verified to work,
- an approved, validated OpenSpec change for your first feature.

The build loop itself — how the sub-agents actually turn that spec into tested,
reviewed, merged code — is documented separately and is not part of this path
yet (see [What is not covered yet](#what-is-not-covered-yet)).

## The reading path

Read these in order. The numbering runs straight through, 1 to 13; the bold
labels mark the phase each step belongs to.

1. **Orientation.** [What an agentic build is](../concepts/agentic-build-principles.md)
   — the nine non-negotiable principles behind it.
2. [The two environments](../concepts/agentic-build-two-environments.md) — the
   *cockpit* (a Claude Project) vs. the *build* (Claude Code), and the single
   most important operating habit.
3. [The orchestration model](../concepts/agentic-build-orchestration-model.md) —
   the orchestrator, the sub-agent roster, and how work is dispatched.
4. **Prerequisites.** [Prerequisites and toolchain](agentic-build-prerequisites.md)
   — accounts, access, and the toolchain, with how to confirm each piece is
   actually present.
5. **Scaffolding.** [Install the engine](agentic-build-install-engine.md) — the
   one-time install of the engine on your machine.
6. [Create a new project](agentic-build-create-project.md) — create a new
   project from the template.
7. [Environment preflight](agentic-build-environment-preflight.md) — prove every
   layer fires before you build, rather than trusting green checkmarks.
8. [Setup troubleshooting](../reference/agentic-build-setup-troubleshooting.md) —
   the common setup traps and how to tell them apart.
9. **Spec generation.** [Plan mode](agentic-build-plan-mode.md) — deciding
   *what* and *how* before anything executes.
10. [Discovery and grilling](agentic-build-discovery-grilling.md) — interrogating
    an idea to a completeness bar.
11. [Spec generation with OpenSpec](agentic-build-spec-generation.md) — turning
    the plan into a validated OpenSpec change that unlocks the build.
12. [Gate A and the handoff](agentic-build-gate-a-handoff.md) — the spec-approval
    gate and the handoff to the build stage.
13. **The starting point.** [Ready to build](agentic-build-ready-to-build.md) —
    the checklist that confirms you are ready to run the build loop.

## Reference (use as needed, not front to back)

- [Glossary](../reference/agentic-build-glossary.md) — the vocabulary of the
  workflow. Read this first.
- [Command reference](../reference/agentic-build-commands.md) — every command in
  one place.

## What is not covered yet

This path stops at the starting point. The following are documented in the
build-phase docs, which are still being written:

- the per-feature build loop (test author → implementer → verify → review →
  fix → merge),
- the quality-floor guardrails (linting, complexity caps, dead-code checks),
- the engineering invariants applied during a build.

## See also

- [How to add a doc](add-a-doc.md) — the workflow for contributing here.
- [Taxonomy](../../meta/taxonomy.md) and
  [style guide](../../meta/style-guide.md) — how this knowledge base is
  organised and written.
