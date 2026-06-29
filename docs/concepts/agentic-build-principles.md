---
title: "What an agentic build is"
description: The mental model behind agentic builds and the nine non-negotiable principles that hold for every project.
tags: [agentic-builds, concept, principles, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# What an agentic build is

## The short version

An agentic build runs a single **orchestrator** that never writes code. It
dispatches single-purpose AI **sub-agents** — one to write the spec, one to
design, one to write tests, one to implement, one to review, and so on —
through a fixed sequence of automated checks, with a human approving the work
at three **gates**. The output is consistent because the *process* is
consistent, not because any one prompt is clever.

## Why this shape

The failure mode of one-shot AI coding is a wall of plausible code produced
from skipped discovery, with no tests and a context window that drifts as the
session grows. Thin software comes from that, not from weak typing.

An agentic build attacks the problem three ways: it **separates concerns** (one
agent per job, so none of them is doing everything badly), it makes **context
durable** (decisions live in files, not in a chat that can be lost), and it
enforces quality with **tooling rather than trust** (a linter that errors and a
hook that blocks cannot be talked out of it).

The useful analogy is a construction site, not a sculptor. A sculptor — one
model, one prompt — produces whatever a single pass yields. A construction site
has a foreman who never lays a brick (the orchestrator), specialised trades (the
sub-agents), stamped drawings approved before anyone pours concrete (the spec),
and inspections that can halt the job (the gates). The building is sound because
the *process* is sound, not because any one worker is a genius.

## The nine principles

These hold for every project regardless of domain, framework, or scale. Remove
any one and a guarantee elsewhere in the workflow breaks.

1. **Spec before code.** No code is written until an approved, validated
   specification exists behind it. A precise spec is the cheapest place to
   resolve a problem.
2. **Context lives in artifacts, not the conversation.** The repository is the
   memory; the agent window is scratch. Every durable decision lands in a file
   the moment it is made — delete the chat and lose nothing.
3. **The orchestrator never writes code.** It plans, dispatches, verifies, and
   manages gates. Keeping it out of the editor keeps its judgement clear and its
   context light over a long run. A hook enforces this; it is not left to good
   intentions.
4. **Sub-agents return file paths, not content.** Each writes its output to disk
   and hands back only a path plus a short status object. The orchestrator never
   ingests walls of generated code.
5. **Generation and review are separate agents, and review runs in a clean
   context.** The reviewer sees only the spec, the diff, and the tests — never
   the implementer's reasoning. The thing that produces work never signs off on
   its own work.
6. **Gates are tooling, not instructions.** Linters fail, hooks block,
   validators reject, branch protection holds. A persuasive prompt can argue
   with an instruction; it cannot argue with an exit code.
7. **Every artifact stands alone.** Each requirement, scenario, or task must be
   implementable and testable by an agent reading it in isolation, with no
   outside context.
8. **The engine is separate from the app.** Generic build machinery lives
   outside any single project so it can be reused and improved centrally;
   per-app specifics live in the project.
9. **The human owns direction and the gates.** Agents propose; the human
   disposes at three deliberate checkpoints — spec, design, and merge.

## Related

- [The two environments: cockpit and build](agentic-build-two-environments.md)
- [The orchestration model](agentic-build-orchestration-model.md)
- [Glossary](../reference/agentic-build-glossary.md)
