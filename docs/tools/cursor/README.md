---
title: Cursor docs
description: Knowledge base entry point for using Cursor with ComoDocs.
tags: [cursor, getting-started]
tools: [cursor]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Cursor docs

How our team uses [Cursor](https://cursor.com) alongside the ComoDocs knowledge
base.

- [Quickstart](quickstart.md) — connect a project to ComoDocs and use its rules.

## How Cursor reads ComoDocs

- **Rules:** `.cursor/rules/*.mdc` are loaded automatically. The repo-level rules
  live in [`.cursor/rules/`](../../../.cursor/rules/).
- **AGENTS.md:** [`AGENTS.md`](../../../AGENTS.md) provides cross-tool guidance.
- **Inline references:** type `@docs/...` in chat to pull a specific doc into
  context.
