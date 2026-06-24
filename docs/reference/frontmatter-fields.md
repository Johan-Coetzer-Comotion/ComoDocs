---
title: Frontmatter fields
description: Reference for every frontmatter field used by ComoDocs documents.
tags: [reference, frontmatter, conventions]
tools: [all]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Frontmatter fields

Reference for the YAML frontmatter on every doc. For the rationale and writing
rules, see the [style guide](../../meta/style-guide.md).

## Standard schema (docs, guides, references, concepts, rulesets)

| Field | Required | Type | Notes |
| --- | --- | --- | --- |
| `title` | yes | string | Human-readable; non-empty |
| `description` | yes | string | One sentence; used by LLMs for relevance |
| `tags` | yes | list | Lowercase, hyphenated; may be `[]` |
| `tools` | yes | list | From the controlled vocabulary below |
| `status` | yes | enum | `draft`, `review`, `published`, `deprecated` |
| `owner` | yes | string | Responsible team or person |
| `last_reviewed` | yes | date | ISO `YYYY-MM-DD`; update on edits |

### `tools` vocabulary

`cursor`, `claude-code`, `claude-cli`, `claude-desktop`, `vercel`, `all`.

Add new values to [taxonomy](../../meta/taxonomy.md) before using them.

## Skill schema (`SKILL.md` only)

| Field | Required | Type | Notes |
| --- | --- | --- | --- |
| `name` | yes | string | Letters, numbers, hyphens only |
| `description` | yes | string | Start with "Use when..."; triggers only |

## Example

```yaml
---
title: Vercel quickstart
description: Where Vercel knowledge lives in ComoDocs and how to contribute.
tags: [vercel, getting-started]
tools: [vercel]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---
```
