---
title: Claude Code quickstart
description: Load ComoDocs context and skills when working in Claude Code.
tags: [claude-code, getting-started]
tools: [claude-code]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Claude Code quickstart

## Prerequisites

- Claude Code installed.
- Access to the ComoDocs repository.

## Steps

1. Open ComoDocs (or a project that includes it) with Claude Code. The root
   [`CLAUDE.md`](../../../CLAUDE.md) is loaded automatically.

2. Make skills available by syncing canonical sources into `.claude/skills/`:

   ```bash
   ./scripts/sync.sh
   ```

3. Use a skill by referring to it, e.g. ask Claude to follow the `doc-writer`
   skill when authoring a new document.

4. Scaffold a doc with the slash command:

   ```text
   /new-doc guide docs/guides/my-guide.md
   ```

## Next steps

- Read [how to add a doc](../../guides/add-a-doc.md).
- Review the [doc-writer skill](../../skills/doc-writer/SKILL.md).

## Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| Skill missing | Not synced | Run `./scripts/sync.sh` |
| Edits lost on sync | Edited the copy | Edit the source in `docs/skills/` |
