---
name: doc-writer
description: Use when creating or editing a document in the ComoDocs knowledge base, or when unsure where a doc belongs or what frontmatter it needs.
---

# doc-writer

<!--
Generated copy. Do not edit here.
Source of truth: docs/skills/doc-writer/SKILL.md
Refresh with: ./scripts/sync.sh
-->

## Overview

Authoring discipline for ComoDocs. Ensures new and edited docs land in the right
folder, carry valid frontmatter, and follow the team's Markdown rules so they
serve both humans and LLMs.

## When to use

- Adding a new quickstart, guide, ruleset, skill, ADR, or concept note.
- Editing an existing doc and unsure about frontmatter or placement.
- Reviewing a doc PR for compliance.

When NOT to use: writing code or non-doc assets.

## Quick reference

| Step | Action |
| --- | --- |
| Pick type & location | Use the taxonomy decision tree |
| Scaffold | `./scripts/new-doc.sh <type> <path>` |
| Frontmatter | Fill `title`, `description`, `tags`, `tools`, `status`, `owner`, `last_reviewed` |
| Sync (skills/rules) | `./scripts/sync.sh` |
| Index | Add new top-level docs to `INDEX.md` |
| Check | `npm run lint` and `./scripts/validate-frontmatter.sh` |

## Steps

1. Determine the doc type and folder using `meta/taxonomy.md`.
2. Scaffold from the matching template in `templates/`.
3. Write one focused topic; lead with the answer; use relative links.
4. Fill in and validate the frontmatter (`meta/style-guide.md`).
5. Sync tool directories if you touched a skill or mirrored ruleset.
6. Update `INDEX.md` and run the doc checks.

## Common mistakes

- Editing the synced copy in `.claude/` instead of the source in `docs/` — fix
  by editing `docs/skills/<name>/SKILL.md` and re-running sync.
- Missing or invalid frontmatter — the validator will fail; copy the schema from
  the style guide.
- Absolute links — replace with relative paths.
