---
title: Docs as code
description: The principle of treating documentation like source code, and how ComoDocs applies it.
tags: [concept, docs-as-code, methodology]
tools: [all]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Docs as code

## The idea

Treat documentation with the same tools and rigor as source code: plain-text
formats (Markdown), version control (Git), peer review (pull requests), and
automation (CI). Knowledge becomes diffable, reviewable, and trustworthy.

## Why it matters here

- **Single source of truth.** One reviewed copy, not scattered wikis and docs.
- **History and accountability.** Every change has an author, a reason, and a
  diff.
- **Quality gates.** CI catches broken links and malformed frontmatter before
  merge.
- **LLM-friendly.** Clean, structured Markdown is exactly what AI tools ingest
  best.

## How ComoDocs applies it

| Practice | In this repo |
| --- | --- |
| Plain text | Markdown under [`docs/`](../../docs/) |
| Version control | Git, with feature branches |
| Review | Pull requests (`CONTRIBUTING.md`) |
| Automation | [`docs-ci.yml`](../../.github/workflows/docs-ci.yml): lint, link check, frontmatter validation |
| Templates | [`templates/`](../../templates/) |

## Related

- [LLM second brain](llm-second-brain.md)
- [CONTRIBUTING](../../CONTRIBUTING.md)
