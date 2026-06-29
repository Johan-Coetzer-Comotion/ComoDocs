---
title: Plan mode
description: Use Claude Code's read-only plan mode to decide what and how before any code is written.
tags: [agentic-builds, claude-code, plan-mode]
tools: [claude-code]
status: draft
owner: Geoff Amess
last_reviewed: 2026-06-29
---

# Plan mode

## The rule

**Plan mode is for deciding *what* and *how*; normal mode is for *doing* it.**
It is an enforced read-only state in Claude Code: it can read, search, ask
questions, and write a plan file, but `Write`, `Edit`, and mutating `Bash` are
blocked. It is where you read and challenge the approach before anything
executes — and the recommended session default while you are learning.

## Toggles and settings

- `Shift+Tab` (twice) to cycle into plan mode, or type `/plan`.
- Set it as the session default while learning, in `.claude/settings.json`:

  ```json
  { "permissions": { "defaultMode": "plan" } }
  ```

- Point plans at a version-controlled folder so they are reviewable, in
  `.claude/settings.json`:

  ```json
  { "plansDirectory": "./plans" }
  ```

## When to be in which mode, starting a build

1. **Plan mode first.** Discovery and spec-shaping: the grill runs, Claude
   explores inputs, and drafts the plan to disk. Read it. Challenge it. Nothing
   else is written.
2. **Exit to normal mode to write the spec.** The spec author materialises the
   OpenSpec change from the approved plan and validates it. Writing files is a
   write, so it happens out of plan mode.
3. **Stay in normal mode for the build loop.** It writes and commits, so it
   cannot run in plan mode.
4. **Drop back into plan mode any time mid-build** when you want to think before
   Claude touches code — a refactor decision, a "how does this work" question, a
   debugging strategy.

## The one thing not to do

Never try to run the autonomous build loop while still in plan mode — plan mode
blocks exactly the actions the loop needs.

## Plan is not spec

Plan mode produces a *plan file*, not a spec. OpenSpec is downstream of it: the
plan does the exploring; the spec author converts it into validated deltas.
**Gate A approves the spec, not the plan.**

## Related

- [The two environments: cockpit and build](../concepts/agentic-build-two-environments.md)
- [Discovery and grilling](agentic-build-discovery-grilling.md)
- [Spec generation with OpenSpec](agentic-build-spec-generation.md)
- [Glossary](../reference/agentic-build-glossary.md)
