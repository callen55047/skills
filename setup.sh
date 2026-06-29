#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$REPO_DIR/skills"

# Excluded category directories — skills inside these are not installed
EXCLUDED_CATEGORIES=("deprecated" "in-progress" "personal")

is_excluded() {
  local skill_path="$1"
  for cat in "${EXCLUDED_CATEGORIES[@]}"; do
    if [[ "$skill_path" == *"/$cat/"* ]]; then
      return 0
    fi
  done
  return 1
}

link_skills_to_dir() {
  local target_dir="$1"
  local count=0

  while IFS= read -r skill_md; do
    local skill_dir
    skill_dir="$(dirname "$skill_md")"

    if is_excluded "$skill_dir"; then
      continue
    fi

    local skill_name
    skill_name="$(basename "$skill_dir")"
    local link="$target_dir/$skill_name"

    if [[ -L "$link" ]]; then
      ln -sf "$skill_dir" "$link"
      echo "    updated: $skill_name"
    elif [[ -e "$link" ]]; then
      echo "    skipped: $skill_name (exists, not a symlink — remove manually to re-link)"
    else
      ln -s "$skill_dir" "$link"
      echo "    linked:  $skill_name"
    fi
    (( count++ )) || true
  done < <(find "$SKILLS_DIR" -name "SKILL.md")

  echo "    $count skill(s) processed"
}

setup_claude_code() {
  local skills_dir="$HOME/.claude/skills"

  if [[ ! -d "$HOME/.claude" ]]; then
    echo "  [skip] Claude Code config directory not found (~/.claude)"
    return
  fi

  mkdir -p "$skills_dir"
  echo "  target: $skills_dir"
  link_skills_to_dir "$skills_dir"
}

setup_cursor() {
  # Cursor global rules live in ~/.cursor/rules/
  # Each rule is a markdown file, not a directory — adapt as needed
  echo "  [todo] Cursor support not yet implemented"
}

setup_windsurf() {
  echo "  [todo] Windsurf support not yet implemented"
}

echo "=== callen-skills setup ==="
echo ""

echo "Claude Code:"
setup_claude_code
echo ""

echo "Cursor:"
setup_cursor
echo ""

echo "Windsurf:"
setup_windsurf
echo ""

echo "Done."
