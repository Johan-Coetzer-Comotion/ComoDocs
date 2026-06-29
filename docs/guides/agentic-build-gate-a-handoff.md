---
title: "Gate A and the handoff to the build"
description: What the human approves at the spec gate, and the closed set of artifacts that crosses into the build stage.
tags: [agentic-builds, spec, gates, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Gate A and the handoff to the build

## The three gates, in brief

There are three human checkpoints in every build: **Gate A** (spec), **Gate B**
(design), and **Gate C** (merge). This doc covers Gate A and what crosses from
the spec phase into the build. Gates B and C live with the build-phase docs
(forthcoming).

## Gate A

Gate A comes after the spec is drafted, grilled, and validated to green. The
human decides one thing: **is this the right thing to build?** Not *how* to
build it — that is Gate B. Not whether the finished code ships — that is Gate C.

## What you approve

You approve the **validated OpenSpec change**. Because validation has already
caught the cheap holes — vague language, scenarios that do not stand alone,
vocabulary that drifts from `CONTEXT.md` — Gate A is spent on judgement: is the
scope right, is the intent correct, is anything important missing? You are not
hunting for a stray "etc."; the tooling did that.

## The handoff contract

The build stage consumes a **closed set of artifacts** and never needs the
discovery conversation. This is what makes a build resumable, parallelisable,
and resistant to context loss.

- **`CONTEXT.md`** — ubiquitous language, entity model, decisions.
- **the change folder** — `proposal.md`, `design.md`, `tasks.md`, and the
  `specs/` deltas.
- **orchestrator instructions** — the run plan and the dispatch and review
  rules.
- **the STATE ledger** — done / next / blocked.
- **a kickoff prompt** — the single standalone instruction that starts the
  build.

Because everything durable lives in these files, a fresh orchestrator can read
the plan plus the ledger and resume exactly where the last session stopped. That
is principle 2 — context lives in artifacts — turned into something you can act
on.

## Related

- [Spec generation with OpenSpec](agentic-build-spec-generation.md)
- [Ready to build](agentic-build-ready-to-build.md)
- [The orchestration model](../concepts/agentic-build-orchestration-model.md)
- [Glossary](../reference/agentic-build-glossary.md)
