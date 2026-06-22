---
title: Add a doc to the knowledge base
description: End-to-end steps to create a new document in ComoDocs the right way.
tags: [getting-started, authoring, contributing]
tools: [all]
status: published
owner: platform-team
last_reviewed: 2026-06-22
---

# Add a doc to the knowledge base

## Goal

Create a new, well-formed document that humans can read and LLMs can use.

## Before you start

- Decide the doc type and location using [taxonomy](../../meta/taxonomy.md).
- Skim the [style guide](../../meta/style-guide.md) for the frontmatter schema.

## Steps

1. Create a branch:

   ```bash
   git checkout -b docs/<short-description>
   ```

2. Scaffold from a template:

   ```bash
   ./scripts/new-doc.sh guide docs/guides/my-new-guide.md
   ```

   Types: `quickstart`, `guide`, `skill`, `ruleset`, `adr`.

3. Fill in the frontmatter and content. Keep it to one topic.
4. If you changed a skill or mirrored ruleset, sync the tool dirs:

   ```bash
   ./scripts/sync.sh
   ```

5. Add the doc to [`INDEX.md`](../../INDEX.md) if it is a new top-level entry.
6. Check locally:

   ```bash
   npm run lint
   ./scripts/validate-frontmatter.sh
   ```

7. Open a pull request using the template.

## Verify

- Frontmatter validates and lint passes.
- Links resolve and the doc appears under the right folder.

## Related

- [CONTRIBUTING](../../CONTRIBUTING.md)
- [Frontmatter fields](../reference/frontmatter-fields.md)
