---
title: Set up ComoDocs as Claude Desktop Project knowledge
description: Share the knowledge base with the team through a Claude Desktop Project, live via GitHub or by upload.
tags: [claude-desktop, getting-started, sharing]
tools: [claude-desktop]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Set up ComoDocs as Claude Desktop Project knowledge

Goal: a shared team Project in Claude Desktop where Claude answers using the
ComoDocs knowledge base.

## Option A — GitHub connector (recommended, live)

Keeps knowledge in sync with the repo automatically.

1. In Claude Desktop, create a new **Project** (e.g. "ComoDocs").
2. Open **Settings → Connectors** and enable the **GitHub** connector; authorize
   access to the ComoDocs repository.
3. In the Project, add the repository as a knowledge source and scope it to the
   `docs/` directory.
4. Ask a question that the knowledge base answers; confirm Claude cites files
   from `docs/`.

Because the connector reads the repo, merged PRs flow into the Project without
re-uploading.

## Option B — Manual upload (fallback)

Use when connectors are unavailable.

1. Create the Project.
2. Download the Markdown files under `docs/` (and `INDEX.md`).
3. Upload them as **Project knowledge**.
4. Re-upload when the repo changes substantively.

## Tips

- Add [`INDEX.md`](../../../INDEX.md) so Claude has a map of the whole base.
- The frontmatter (`title`, `description`, `tags`) helps Claude judge relevance.
- Keep docs small and single-topic for better retrieval.

## Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| Stale answers | Manual upload out of date | Re-upload, or switch to the connector |
| Claude misses a doc | Not in the knowledge scope | Widen the connector scope or upload it |
