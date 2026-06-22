---
title: LLM second brain
description: The "LLM wiki / second brain" idea (context engineering) and how ComoDocs serves as durable LLM context.
tags: [concept, second-brain, context-engineering, methodology]
tools: [all]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# LLM second brain

## The idea

A "second brain" is an external, well-organized store of durable notes you
return to instead of re-deriving knowledge. Applied to LLMs (a framing
popularized by Andrej Karpathy), the same store becomes **context**: curated
Markdown the model reads to act with your team's knowledge rather than guessing.

This is **context engineering** — deliberately shaping what an LLM sees so it
produces accurate, on-brand results.

## What makes notes good LLM context

- **Atomic.** One topic per file; easy to retrieve the relevant piece.
- **Self-describing.** Frontmatter (`title`, `description`, `tags`) lets a model
  judge relevance before reading the whole file.
- **Durable.** Evergreen wording, not "as discussed last week".
- **Linked.** Relative links form a graph the model (and humans) can traverse.
- **Fresh.** `last_reviewed` and `status` signal trustworthiness.

## How ComoDocs serves as the second brain

- [`docs/concepts/`](.) holds the evergreen notes.
- [`INDEX.md`](../../INDEX.md) is the map an LLM skims first.
- The same files feed Cursor, Claude Code, and a shared Claude Desktop Project,
  so every tool draws on one brain.

## Related

- [Docs as code](docs-as-code.md)
- [Set up as Claude Desktop Project knowledge](../tools/claude-desktop/setup-as-project-knowledge.md)
