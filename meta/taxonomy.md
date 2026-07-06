---
title: ComoDocs Taxonomy
description: Where each kind of document belongs, plus tagging and naming conventions.
tags: [meta, conventions, taxonomy]
tools: [all]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# ComoDocs Taxonomy

Where things go. Pair this with [style-guide.md](style-guide.md), which covers
*how* to write. When in doubt, choose the most specific folder that fits.

## Top-level folders

| Folder | Purpose | Example |
| --- | --- | --- |
| `docs/tools/<software>/` | Docs specific to one piece of software | `docs/tools/cursor/quickstart.md` |
| `docs/guides/` | Cross-cutting how-tos and quick starts | `docs/guides/add-a-doc.md` |
| `docs/rulesets/` | Reusable rule sets (coding/process standards) | `docs/rulesets/markdown-authoring.md` |
| `docs/skills/` | Canonical `SKILL.md` sources | `docs/skills/doc-writer/SKILL.md` |
| `docs/reference/` | Cheat sheets, command and field references | `docs/reference/frontmatter-fields.md` |
| `docs/concepts/` | Evergreen notes / mental models (the "second brain") | `docs/concepts/docs-as-code.md` |

Supporting directories: [`templates/`](../templates/) (starters),
[`meta/`](.) (these conventions), [`scripts/`](../scripts/) (tooling).

## Choosing a doc type

```mermaid
flowchart TD
  start["New knowledge to capture"] --> q1{"Specific to one software?"}
  q1 -->|yes| tools["docs/tools/&lt;software&gt;/"]
  q1 -->|no| q2{"What is it?"}
  q2 -->|"How to do X"| guides["docs/guides/"]
  q2 -->|"Rules/standards to follow"| rulesets["docs/rulesets/"]
  q2 -->|"Reusable agent skill"| skills["docs/skills/"]
  q2 -->|"Lookup table / cheat sheet"| reference["docs/reference/"]
  q2 -->|"Durable idea / mental model"| concepts["docs/concepts/"]
```

## Tools tag values

Use these canonical values in the `tools:` frontmatter field:

`cursor`, `claude-code`, `claude-cli`, `claude-desktop`, `vercel`, `next.js`,
`supabase`, `github`, `typescript`, `all`.

Add a new value here before using it, so the vocabulary stays controlled.

## Tags

- Lowercase, hyphenated, topical: `frontmatter`, `getting-started`, `deployment`.
- Prefer reusing existing tags over inventing near-duplicates.
- Tags are for cross-cutting discovery; folders are for primary location.

## Skills

Skills are special: they live in `docs/skills/<skill-name>/SKILL.md` and use the
Anthropic skill frontmatter (`name` + `description`) so Claude Code can load
them. [`scripts/sync.sh`](../scripts/sync.sh) copies them into
[`.claude/skills/`](../.claude/skills/). Never edit the copy under `.claude/`.

## Naming

- Folders and files: lowercase, hyphenated.
- One subject per file; link related files rather than combining them.
