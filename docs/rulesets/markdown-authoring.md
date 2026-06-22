---
title: Markdown authoring rules
description: Reusable rules for writing Markdown docs; apply when authoring or reviewing any doc in ComoDocs.
tags: [rules, markdown, authoring]
tools: [all]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Markdown authoring rules

Rules that keep ComoDocs consistent, lint-clean, and useful as LLM context.
Apply when writing or reviewing any document.

## Rules

1. **Start with frontmatter.** Every doc opens with the YAML block from the
   [style guide](../../meta/style-guide.md). No exceptions.
2. **One `#` heading per file.** It states the topic; everything else is `##`+.
3. **Lead with the answer.** Most useful content first.
4. **Relative links only.** Use `../path/to/doc.md`, never absolute repo URLs,
   so links survive cloning, submoduling, and ingestion.
5. **Fence and tag code blocks.** Always include a language (` ```bash `).
6. **Prefer tables and lists** over long paragraphs for scannable reference.
7. **Sentence-case headings**; no trailing punctuation.
8. **No time-relative wording.** Use versions or ISO dates.
9. **One topic per file.** Split and link rather than combine.
10. **Update `last_reviewed`** on substantive edits.

## Examples

```text
# Good
[See the style guide](../../meta/style-guide.md)

# Bad
[See the style guide](https://github.com/org/ComoDocs/blob/main/meta/style-guide.md)
```

## Exceptions

`SKILL.md` files use the Anthropic skill frontmatter (`name` + `description`)
instead of the standard schema, for Claude Code compatibility. This is the only
sanctioned frontmatter deviation.
