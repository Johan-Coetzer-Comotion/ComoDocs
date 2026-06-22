---
title: Claude Code docs
description: Knowledge base entry point for using Claude Code with ComoDocs.
tags: [claude-code, getting-started]
tools: [claude-code]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Claude Code docs

How our team uses Claude Code with the ComoDocs knowledge base.

- [Quickstart](quickstart.md) — load ComoDocs context and skills in Claude Code.

## How Claude Code reads ComoDocs

- **CLAUDE.md:** [`CLAUDE.md`](../../../CLAUDE.md) at the repo root is loaded
  automatically and points to [`AGENTS.md`](../../../AGENTS.md).
- **Skills:** canonical sources live in [`docs/skills/`](../../skills/) and are
  mirrored into [`.claude/skills/`](../../../.claude/skills/) by
  [`scripts/sync.sh`](../../../scripts/sync.sh).
- **Commands:** slash commands live in
  [`.claude/commands/`](../../../.claude/commands/).
