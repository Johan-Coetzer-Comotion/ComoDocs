---
title: ComoDocs Style Guide
description: Frontmatter schema and writing conventions for every document in the knowledge base.
tags: [meta, conventions, frontmatter]
tools: [all]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# ComoDocs Style Guide

How we write documents so they are consistent for humans and useful as LLM
context. Pair this with [taxonomy.md](taxonomy.md), which covers *where* things
go.

## Frontmatter (required)

Every Markdown doc in `docs/`, `templates/`, and `meta/` starts with a YAML
frontmatter block. This powers the index, filtering, freshness tracking, and
gives LLMs structured context.

```yaml
---
title: Human-readable title
description: One sentence on what this doc is and when to use it.
tags: [topic, another-topic]
tools: [cursor, claude-code, claude-desktop, vercel, all]
status: draft        # draft | review | published | deprecated
owner: team-or-person
last_reviewed: 2026-06-22   # ISO date (YYYY-MM-DD)
---
```

Field reference lives in
[`docs/reference/frontmatter-fields.md`](../docs/reference/frontmatter-fields.md).

### Field rules

- `title` — required, non-empty string.
- `description` — required, one sentence; this is what LLMs read to decide
  relevance, so make it concrete.
- `tags` — required list (may be empty `[]`); lowercase, hyphenated.
- `tools` — required list; use `[all]` when not tool-specific.
- `status` — required; one of `draft`, `review`, `published`, `deprecated`.
- `owner` — required; a team or person responsible for keeping it accurate.
- `last_reviewed` — required ISO date; update on substantive edits.

> Skill files (`SKILL.md`) use the Anthropic skill frontmatter (`name` +
> `description`) instead of the schema above, to stay compatible with Claude
> Code. See [taxonomy.md](taxonomy.md#skills).

## Writing conventions

- **One topic per file.** Split large topics into linked docs.
- **Lead with the answer.** Put the most useful information first; LLMs and
  busy humans both benefit.
- **Be concrete.** Prefer commands, examples, and tables over prose.
- **Use relative links** (`../reference/foo.md`) so they resolve in Git hosting
  and when files are copied into tools.
- **Headings are sentence case** and form a logical outline (`#` once per file).
- **Code blocks are fenced and language-tagged.**
- **Avoid time-relative phrasing** ("recently", "last week"); state versions or
  dates instead.

## Filenames

- Lowercase, hyphenated: `add-a-doc.md`, not `Add A Doc.md`.
- Name by topic, not by author or date.

## Lifecycle

`draft` → `review` → `published`. Mark superseded docs `deprecated` and link to
the replacement rather than deleting, so inbound links and LLM memories degrade
gracefully.
