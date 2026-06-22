# ComoDocs

A centralized, version-controlled **knowledge base** for the documents, guides,
rules, and skills our team uses across AI tooling: **Cursor**, **Claude Code**,
**Claude Desktop**, **Vercel**, and more.

ComoDocs follows two complementary ideas:

- **Docs as code** — knowledge lives as plain Markdown in Git. Changes ship
  through branches, pull requests, review, and CI, just like source code.
- **The LLM Wiki / "Second Brain"** (context engineering) — we accumulate
  durable, well-organized notes that double as high-quality context for LLMs.

This repo is the **single source of truth**. Each tool either reads the files
in place (clone / submodule) or syncs a copy of them.

## Repository map

| Path | What lives here |
| --- | --- |
| [`docs/`](docs/) | The knowledge base itself (the "second brain") |
| [`docs/tools/`](docs/tools/) | Per-software docs (Cursor, Claude Code, Claude Desktop, Vercel) |
| [`docs/guides/`](docs/guides/) | Cross-cutting quick starts and how-tos |
| [`docs/rulesets/`](docs/rulesets/) | Reusable rule sets |
| [`docs/skills/`](docs/skills/) | Canonical `SKILL.md` sources |
| [`docs/reference/`](docs/reference/) | Cheat sheets and command references |
| [`docs/concepts/`](docs/concepts/) | Evergreen notes / mental models |
| [`templates/`](templates/) | Starter templates for each doc type |
| [`meta/`](meta/) | Taxonomy and style guide (how we organize and write) |
| [`scripts/`](scripts/) | Helper scripts (`new-doc.sh`, `sync.sh`) |
| [`.cursor/rules/`](.cursor/rules/) | Cursor rules for working in this repo |
| [`.claude/`](.claude/) | Claude Code skills and slash commands |
| [`INDEX.md`](INDEX.md) | The "wiki map" — full table of contents |

Start at [`INDEX.md`](INDEX.md) to browse, or read
[`CONTRIBUTING.md`](CONTRIBUTING.md) to add or change a doc.

## How each tool consumes ComoDocs

### Cursor

- Clone this repo (or add it as a submodule) into your project.
- `.cursor/rules/*.mdc` and [`AGENTS.md`](AGENTS.md) are picked up automatically
  and tell the agent how to use the knowledge base.
- Reference any doc inline with `@docs/...` in chat.

### Claude Code

- [`CLAUDE.md`](CLAUDE.md) at the root is loaded automatically.
- Skills under [`.claude/skills/`](.claude/skills/) are available as agent
  skills. Canonical sources live in [`docs/skills/`](docs/skills/) and are copied
  into `.claude/skills/` by [`scripts/sync.sh`](scripts/sync.sh).

### Claude Desktop (team Project)

1. Create a Project in Claude Desktop.
2. Preferred: connect the GitHub connector to this repo so knowledge stays live.
3. Fallback: upload the Markdown files from `docs/` as Project knowledge.

See [`docs/tools/claude-desktop/setup-as-project-knowledge.md`](docs/tools/claude-desktop/setup-as-project-knowledge.md)
for step-by-step instructions.

### Vercel and other software

- General guides and reference docs live in `docs/tools/<software>/` and
  `docs/guides/`. They are plain Markdown and need no special integration.

## Quick start

```bash
# Scaffold a new doc from a template
./scripts/new-doc.sh guide docs/guides/my-new-guide.md

# Propagate canonical skills/rules into tool directories
./scripts/sync.sh
```

## Conventions

Every document begins with YAML frontmatter (`title`, `description`, `tags`,
`tools`, `status`, `owner`, `last_reviewed`). The schema and folder taxonomy are
documented in [`meta/style-guide.md`](meta/style-guide.md) and
[`meta/taxonomy.md`](meta/taxonomy.md).
