---
title: Discovery and grilling
description: Interrogate an idea to a completeness bar before any human sees it, and capture the vocabulary in CONTEXT.md.
tags: [agentic-builds, spec, discovery, claude-code]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Discovery and grilling

## Goal

Turn a vague idea into a plan complete enough to specify, by interrogating it to
a **completeness bar** — before any human sees it.

## Why grill first

Adversarial interrogation surfaces contradictions and gaps *cheaply*, so the
spec gate (Gate A) is spent on judgement rather than on catching obvious holes.
The cheapest place to find a missing rule or a contradiction is here, in a
conversation, not later in code.

## How to grill

- **Read everything supplied first.** Never re-ask what the input already
  answers.
- **Interrogate one question at a time.** A wall of questions overwhelms.
- **Lead with questions that change the *structure* of the system.** Those are
  the ruinously expensive ones to get wrong late.
- **Offer the most likely answer** rather than asking open-ended. That turns
  each question into a fast yes-or-adjust instead of an essay.

## The completeness bar

The stop condition is a fixed discovery taxonomy. Grilling continues until each
category is either substantively answered or explicitly recorded as an
assumption:

- **Data** — the entities and their shape.
- **Rules** — the behaviour and constraints that govern them.
- **Roles** — who can do what.
- **Integrations** — external systems and boundaries.
- **Constraints** — performance, security, compliance, platform limits.
- **Success criteria** — how you will know it works.

## CONTEXT.md, the ubiquitous-language document

As it grills, `grill-with-docs` produces a `CONTEXT.md`: the project's
vocabulary, its entity model, and the decisions made along the way. Every agent
reads it first, which keeps naming consistent across the whole build and cuts
token cost. This is the project's **ubiquitous language** written down.

## Where this runs, and what it produces

This happens in [plan mode](agentic-build-plan-mode.md), and it produces a
**plan file plus `CONTEXT.md`** — not a spec. The skills involved are `grill-me`
and `grill-with-docs` (sharing a common grilling loop).

## Next

Hand the plan to the spec author to author and validate the OpenSpec change —
see [spec generation with OpenSpec](agentic-build-spec-generation.md).

## Related

- [Plan mode](agentic-build-plan-mode.md)
- [Spec generation with OpenSpec](agentic-build-spec-generation.md)
- [The two environments: cockpit and build](../concepts/agentic-build-two-environments.md)
- [Glossary](../reference/agentic-build-glossary.md)
