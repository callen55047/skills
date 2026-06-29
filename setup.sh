#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$REPO_DIR/skills"
INCLUDE_PERSONAL=false

# Excluded category directories — skills inside these are not installed by default
EXCLUDED_CATEGORIES=("deprecated" "in-progress" "personal")

usage() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Symlink skills from this repo into your agent's skills directory.

Options:
  --personal    Also install skills under skills/personal/ (owner-only workflows)
  -h, --help    Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --personal)
      INCLUDE_PERSONAL=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

is_excluded() {
  local skill_path="$1"
  for cat in "${EXCLUDED_CATEGORIES[@]}"; do
    if [[ "$cat" == "personal" && "$INCLUDE_PERSONAL" == true ]]; then
      continue
    fi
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
  local skills_dir="$HOME/.cursor/skills"

  if [[ ! -d "$HOME/.cursor" ]]; then
    echo "  [skip] Cursor config directory not found (~/.cursor)"
    return
  fi

  mkdir -p "$skills_dir"
  echo "  target: $skills_dir"
  link_skills_to_dir "$skills_dir"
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
