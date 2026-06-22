#!/usr/bin/env bash
# Scaffold a new ComoDocs document from a template.
#
# Usage: ./scripts/new-doc.sh <type> <path>
#   <type>: quickstart | guide | skill | ruleset | adr
#   <path>: destination. For skills, pass the SKILL.md path, e.g.
#           docs/skills/my-skill/SKILL.md
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATES="$ROOT/templates"

usage() {
  echo "Usage: $0 <type> <path>" >&2
  echo "  type: quickstart | guide | skill | ruleset | adr" >&2
  exit 2
}

[ "$#" -eq 2 ] || usage
TYPE="$1"
DEST="$2"

case "$TYPE" in
  quickstart|guide|skill|ruleset|adr) ;;
  *) echo "Unknown type: $TYPE" >&2; usage ;;
esac

SRC="$TEMPLATES/$TYPE.md"
[ -f "$SRC" ] || { echo "Template not found: $SRC" >&2; exit 1; }

if [ -e "$DEST" ]; then
  echo "Refusing to overwrite existing file: $DEST" >&2
  exit 1
fi

mkdir -p "$(dirname "$DEST")"
cp "$SRC" "$DEST"

echo "Created $DEST from the $TYPE template."
echo "Next: fill in the frontmatter (see meta/style-guide.md) and add it to INDEX.md if needed."
