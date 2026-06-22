# AGENTS.md

Cross-tool instructions for AI agents working in **ComoDocs**, a centralized
knowledge base for our team's documents, guides, rules, and skills.

This file follows the open [AGENTS.md](https://agents.md) convention and is read
by Cursor, and other agent tools. Claude Code reads
[`CLAUDE.md`](CLAUDE.md), which points back here.

## What this repo is

ComoDocs is a **docs-as-code** knowledge base (an LLM "second brain"). All
content is Markdown. The canonical source of truth is the [`docs/`](docs/)
directory. Tool-specific folders (`.cursor/`, `.claude/`) contain generated or
pointer copies — never edit those by hand; edit the source in `docs/` and run
[`scripts/sync.sh`](scripts/sync.sh).

## Golden rules

1. **Edit the source, not the copy.** Skills live canonically in
   [`docs/skills/`](docs/skills/); `.claude/skills/` is synced from there.
2. **Every doc needs frontmatter.** See [`meta/style-guide.md`](meta/style-guide.md)
   for the required YAML schema. Do not create docs without it.
3. **Put content in the right place.** Follow the taxonomy in
   [`meta/taxonomy.md`](meta/taxonomy.md). When unsure, prefer `docs/concepts/`
   for evergreen notes or `docs/guides/` for how-tos.
4. **Use templates.** Start new docs from [`templates/`](templates/) (or run
   `./scripts/new-doc.sh <type> <path>`).
5. **Keep it reviewable.** One topic per file. Make changes via small,
   focused commits and pull requests (see [`CONTRIBUTING.md`](CONTRIBUTING.md)).
6. **Keep links relative** so they work both in Git hosting and when files are
   ingested by other tools.

## Where to find things

- Browse everything from [`INDEX.md`](INDEX.md).
- Per-software docs: [`docs/tools/`](docs/tools/).
- Reusable rule sets: [`docs/rulesets/`](docs/rulesets/).
- Reference / cheat sheets: [`docs/reference/`](docs/reference/).

## When asked to add or update knowledge

1. Identify the doc type (quickstart, guide, skill, ruleset, ADR, concept).
2. Scaffold from the matching template; fill in the frontmatter.
3. Place it in the correct folder per the taxonomy.
4. Update [`INDEX.md`](INDEX.md) if you added a new top-level doc.
5. If you edited a skill or ruleset that is mirrored into a tool dir, run
   `./scripts/sync.sh`.
6. Run the doc checks before finishing: `npm run lint` (markdownlint) and the
   frontmatter validator (`./scripts/validate-frontmatter.sh` via CI).
