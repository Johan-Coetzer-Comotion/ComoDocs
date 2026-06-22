---
description: Scaffold a new ComoDocs document from a template
argument-hint: <type> <path>
---

# /new-doc

Create a new knowledge-base document from a template.

Usage: `/new-doc <type> <path>`

- `<type>`: one of `quickstart`, `guide`, `skill`, `ruleset`, `adr`.
- `<path>`: destination path under `docs/` (for skills, a folder containing
  `SKILL.md`).

Steps to perform:

1. Run `./scripts/new-doc.sh $ARGUMENTS` to copy the template into place.
2. Open the new file and fill in the frontmatter per `meta/style-guide.md`.
3. Place it correctly per `meta/taxonomy.md` and add it to `INDEX.md` if it is a
   new top-level doc.
4. If a skill or mirrored ruleset changed, run `./scripts/sync.sh`.
5. Verify with markdownlint and `./scripts/validate-frontmatter.sh`.

Follow the `doc-writer` skill while doing this.
