#!/usr/bin/env bash
# Mirror canonical sources into tool-specific directories.
#
# Source of truth:
#   docs/skills/<name>/SKILL.md  ->  .claude/skills/<name>/SKILL.md
#
# Generated copies get a "do not edit" banner. Re-run after editing any skill.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_SKILLS="$ROOT/docs/skills"
DST_SKILLS="$ROOT/.claude/skills"

BANNER=$'<!--\nGenerated copy. Do not edit here.\nSource of truth: docs/skills/%s/SKILL.md\nRefresh with: ./scripts/sync.sh\n-->'

sync_skill() {
  local src="$1" name="$2" dst_dir="$3" dst="$4"
  mkdir -p "$dst_dir"
  # Insert the banner after the closing frontmatter fence and the first heading.
  awk -v name="$name" '
    BEGIN { fm=0; inserted=0 }
    /^---[[:space:]]*$/ { print; fm++; next }
    fm < 2 { print; next }
    {
      print
      if (!inserted && $0 ~ /^# /) {
        printf "\n<!--\nGenerated copy. Do not edit here.\nSource of truth: docs/skills/%s/SKILL.md\nRefresh with: ./scripts/sync.sh\n-->\n", name
        inserted=1
      }
    }
  ' "$src" > "$dst"
  echo "synced: $name"
}

count=0
if [ -d "$SRC_SKILLS" ]; then
  for skill_md in "$SRC_SKILLS"/*/SKILL.md; do
    [ -e "$skill_md" ] || continue
    name="$(basename "$(dirname "$skill_md")")"
    dst_dir="$DST_SKILLS/$name"
    sync_skill "$skill_md" "$name" "$dst_dir" "$dst_dir/SKILL.md"
    count=$((count + 1))
  done
fi

echo "Done. Synced $count skill(s) into .claude/skills/."
