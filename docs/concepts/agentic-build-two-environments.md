---
title: "The two environments: cockpit and build"
description: Why agentic work splits across a Claude Project and Claude Code, and the single most important habit for keeping them straight.
tags: [agentic-builds, concept, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# The two environments: cockpit and build

There are two places the work happens, and keeping them straight is the single
most important operating habit in this workflow.

## The single most important habit

Shape an idea wherever you like — including in a Claude Project. But **the moment
you commit to building it, move into Claude Code and let the pipeline
manufacture the canonical spec as artifacts in the repo.** Do not carry durable
decisions in chat, and do not do the same discovery twice.

## The two environments

| | Cockpit (a Claude Project) | Build (Claude Code) |
| --- | --- | --- |
| **Purpose** | Ideation, teaching, gate decisions, deliverables, cross-build memory | Manufacturing and validating canonical artifacts: plan → spec → tests → code |
| **Memory model** | Project memory | The repository itself |
| **Writes to** | Chat and exported deliverables | The repo (files, commits, PRs) |
| **Runs** | Thinking, review, drafting | The orchestrator, sub-agents, hooks, gates, CI |

## Why keep them separate

The cockpit is where you think, learn, decide at gates, and produce things to
share; its memory is the project's accumulated context. The build is where the
canonical artifacts are *born and validated*; its memory is the repository.

The reason the boundary matters is principle 2: **context lives in artifacts,
not the conversation.** A decision made in chat and never written down is a
decision you will lose — or re-make, slightly differently, next week. A decision
written into the repo survives the chat being deleted, a session ending, or a
fresh agent picking the work up cold.

## The rule in practice

You can grill an idea into shape in the cockpit. When you do, hand the resulting
brief to the spec author in Claude Code for formalisation — do **not**
re-interrogate it from scratch. Canonical specs are born in Claude Code, not in
the cockpit; the cockpit's job at that point is done.

## Related

- [What an agentic build is](agentic-build-principles.md)
- [Plan mode](../guides/agentic-build-plan-mode.md)
- [Spec generation with OpenSpec](../guides/agentic-build-spec-generation.md)
- [Glossary](../reference/agentic-build-glossary.md)
