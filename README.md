# Callen's skills

**Skills your future self will thank you for using.**

This repo is a version-controlled collection of [agent skills](https://docs.cursor.com/context/skills) — reusable instructions that shape how coding agents think, decide, and work. Not one-off prompts. Not chat history. **Behaviors you own, iterate on, and install.**

Skills live here. `setup.sh` symlinks them into your agent's config. Edit in git, re-run setup, and every session picks up the change.

---

## How it works

A skill is a directory with a `SKILL.md` at its root. The setup script finds every `SKILL.md` under `skills/`, then symlinks each skill folder into your agent's skills directory.

```
skills/
  my-skill/
    SKILL.md          ← lives here in the repo
         │
         │  ./setup.sh
         ▼
~/.claude/skills/my-skill   ← symlinked here, picked up by Claude Code
```

No copying. No drift. Your repo stays the source of truth.

---

## Quickstart

```bash
git clone https://github.com/callenegan/skills ~/.skills
cd ~/.skills
./setup.sh
```

Re-run `./setup.sh` any time you add, rename, or move a skill.

> **Note:** Claude Code and Cursor are supported today. Windsurf is stubbed in `setup.sh` — coming soon. Use `./setup.sh --personal` to also install skills under `skills/personal/`.

---

## Anatomy of a skill

Every skill starts with a `SKILL.md`: YAML frontmatter for discovery, markdown body for instructions.

```
skills/
  commit-messages/
    SKILL.md
    reference.md      # optional — deep docs the agent reads on demand
    scripts/          # optional — helpers the agent can run
```

Minimal example:

```markdown
---
name: commit-messages
description: >-
  Write commit messages in Conventional Commits format. Use when the user
  asks for a commit message or is about to commit.
---

# Commit Messages

Follow Conventional Commits: `type(scope): subject`

## Types
- feat — new capability
- fix — bug fix
- refactor — behavior-preserving restructure
- chore — tooling, deps, config

## Rules
- Subject line ≤ 72 characters, imperative mood
- Body explains *why*, not *what* — the diff shows what
```

The `description` field is how agents decide when to reach for a skill. Write it like a trigger: **what it does** + **when to use it**.

---

## Directory conventions

```
skills/
  notes/              # live skills — installed by default
  in-progress/        # WIP — excluded from install
  deprecated/         # retired — excluded from install
  personal/           # private workflows — excluded from install
```

Skills inside `deprecated/`, `in-progress/`, or `personal/` are automatically skipped by `setup.sh`. Keep experiments and dead weight out of your active agent without deleting anything.

---

## Path conventions

Skills must stay portable across machines. Follow these rules when authoring or editing skill files:

- **Never** use absolute user paths (`/Users/...`, `/home/...`).
- **Default notes repo:** `~/repos/notes` — expand `~` before filesystem operations.
- **Other workspace roots:** prefer `~/repos/<name>` over full paths.
- **Symlinks in skill folders:** avoid self-referential or absolute symlinks; `setup.sh` creates install symlinks outside the repo.
- If a skill needs a user-specific override, discover or ask at runtime — do not bake paths into committed files.

`./setup.sh` runs `scripts/validate-paths.sh` before linking skills to catch violations.

---

## IDE support

| IDE | Status |
|-----|--------|
| Claude Code | **Live** — symlinks to `~/.claude/skills/` |
| Cursor | **Live** — symlinks to `~/.cursor/skills/` |
| Windsurf | Planned |

---

## Fork this

This is a template, not a product. Fork it, gut it, fill it with your own skills.

```bash
git clone https://github.com/callenegan/skills ~/.skills && cd ~/.skills && ./setup.sh
```

Some ideas to get you started:

- **Code review** — your team's standards, not generic best practices
- **Commit messages** — your format, your scopes, your voice
- **Domain workflows** — how *you* deploy, debug, or model data
- **Creative constraints** — tone rules, naming conventions, architecture opinions

Skills compound. The first one feels like a nice prompt. Ten skills in, your agent works like someone who's been on your team for months.

Build something only you would build.

---

*By [Callen Egan](mailto:callenegan94@gmail.com)*
