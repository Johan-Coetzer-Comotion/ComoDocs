#!/usr/bin/env bash
# Validate YAML frontmatter on knowledge-base documents.
#
# Checks every Markdown file under docs/ and meta/:
#   - File must start with a `---` frontmatter block.
#   - SKILL.md files must define: name, description.
#   - All other docs must define: title, description, tags, tools, status,
#     owner, last_reviewed.
#
# Exits non-zero if any file fails. No external dependencies.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

STD_FIELDS=(title description tags tools status owner last_reviewed)
SKILL_FIELDS=(name description)
VALID_STATUS="draft review published deprecated"

errors=0
checked=0

fail() {
  echo "FAIL: $1" >&2
  errors=$((errors + 1))
}

extract_frontmatter_keys() {
  # Prints top-level YAML keys found in the frontmatter block of $1.
  awk '
    NR == 1 && $0 !~ /^---[[:space:]]*$/ { exit 3 }
    NR == 1 { infm=1; next }
    infm && $0 ~ /^---[[:space:]]*$/ { exit 0 }
    infm && $0 ~ /^[A-Za-z_][A-Za-z0-9_-]*:/ {
      key=$0; sub(/:.*/, "", key); print key
    }
  ' "$1"
}

get_status_value() {
  awk '
    NR == 1 { infm=1; next }
    infm && $0 ~ /^---[[:space:]]*$/ { exit }
    infm && $0 ~ /^status:/ { v=$0; sub(/^status:[[:space:]]*/, "", v); gsub(/["'\'' ]/, "", v); print v; exit }
  ' "$1"
}

while IFS= read -r -d '' file; do
  checked=$((checked + 1))

  keys="$(extract_frontmatter_keys "$file" 2>/dev/null)" || {
    fail "$file: missing or malformed frontmatter (must start with '---')"
    continue
  }

  if [[ "$(basename "$file")" == "SKILL.md" ]]; then
    required=("${SKILL_FIELDS[@]}")
  else
    required=("${STD_FIELDS[@]}")
  fi

  for field in "${required[@]}"; do
    if ! grep -qx "$field" <<<"$keys"; then
      fail "$file: missing required frontmatter field '$field'"
    fi
  done

  # Validate status enum for standard docs.
  if [[ "$(basename "$file")" != "SKILL.md" ]]; then
    status_val="$(get_status_value "$file")"
    if [[ -n "$status_val" ]] && [[ ! " $VALID_STATUS " == *" $status_val "* ]]; then
      fail "$file: invalid status '$status_val' (expected one of: $VALID_STATUS)"
    fi
  fi
done < <(find docs meta -type f -name '*.md' -print0 2>/dev/null)

echo "Checked $checked file(s)."
if [[ "$errors" -gt 0 ]]; then
  echo "Frontmatter validation failed with $errors error(s)." >&2
  exit 1
fi
echo "Frontmatter validation passed."
