#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$REPO_DIR/skills"
failed=0

echo "Validating skill paths..."

if grep -rEn '/Users/|/home/' "$SKILLS_DIR" --include='*.md' --include='*.sh'; then
  echo "ERROR: machine-specific paths found in skill files" >&2
  failed=1
fi

while IFS= read -r link; do
  target="$(readlink "$link")"
  if [[ "$target" == /* ]]; then
    echo "ERROR: absolute symlink $link -> $target" >&2
    failed=1
  fi
done < <(find "$SKILLS_DIR" -type l 2>/dev/null)

if [[ "$failed" -ne 0 ]]; then
  exit 1
fi

echo "Path validation passed."
