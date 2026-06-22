# CLAUDE.md

Guidance for **Claude Code** when working in the **ComoDocs** knowledge base.

> The full cross-tool instructions live in [`AGENTS.md`](AGENTS.md). Read that
> file first — everything below is Claude-specific and additive.

## Project summary

ComoDocs is a docs-as-code, version-controlled knowledge base (an LLM "second
brain") for the team. Content is plain Markdown under [`docs/`](docs/), which is
the single source of truth. It is consumed by Cursor, Claude Code, Claude
Desktop, and Vercel.

## Skills

Reusable skills live canonically in [`docs/skills/`](docs/skills/) and are mirrored
into [`.claude/skills/`](.claude/skills/) by [`scripts/sync.sh`](scripts/sync.sh).

- To **use** a skill, read its `SKILL.md`.
- To **edit or add** a skill, change the source in `docs/skills/<name>/SKILL.md`,
  then run `./scripts/sync.sh`. Do not edit `.claude/skills/` directly.

## Slash commands

- `/new-doc` — scaffold a new document from a template. See
  [`.claude/commands/new-doc.md`](.claude/commands/new-doc.md).

## Working rules

1. Edit sources in `docs/`, never the synced copies in `.claude/`.
2. Every doc must have the YAML frontmatter defined in
   [`meta/style-guide.md`](meta/style-guide.md).
3. Place content per the taxonomy in [`meta/taxonomy.md`](meta/taxonomy.md).
4. Keep changes small and follow [`CONTRIBUTING.md`](CONTRIBUTING.md).
5. Before completing a task, run markdownlint and the frontmatter validator.
