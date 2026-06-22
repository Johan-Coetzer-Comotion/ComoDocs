---
title: Cursor quickstart
description: Connect a project to ComoDocs and use its rules in Cursor.
tags: [cursor, getting-started]
tools: [cursor]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Cursor quickstart

Get Cursor using the ComoDocs knowledge base in a few minutes.

## Prerequisites

- Cursor installed.
- Access to the ComoDocs repository.

## Steps

1. Bring ComoDocs into your workspace. Either open this repo directly, or add it
   as a submodule of an existing project:

   ```bash
   git submodule add <comodocs-repo-url> .comodocs
   ```

2. Cursor automatically loads `.cursor/rules/*.mdc` and `AGENTS.md` from the
   repo root. No extra configuration is required when you open ComoDocs itself.

3. Reference a specific doc in chat with an `@` mention:

   ```text
   @docs/rulesets/markdown-authoring.md follow these rules while editing.
   ```

4. Verify: ask the agent "what rules apply in this repo?" — it should cite the
   knowledge-base rules.

## Next steps

- Read [how to add a doc](../../guides/add-a-doc.md).
- Browse the [INDEX](../../../INDEX.md).

## Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| Rules not applied | Repo not opened at root | Open the folder containing `.cursor/` |
| Doc not found on `@` | Wrong relative path | Check the path against `INDEX.md` |
