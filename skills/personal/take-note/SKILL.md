---
name: take-note
description: Capture any note — personal thought, learning, decision, or project update. Use when the user wants to record a thought, observation, lesson, decision, or project note.
---

# Take Note

Capture any note in the notes repository. Classify the note type from what the user shares, fill gaps from prior notes and public sources before asking follow-ups, then structure and write the file.

## 1. Repo discovery

- Default path: `~/repos/notes`
- Check whether this directory exists
- If it does not exist, ask: "I couldn't find ~/repos/notes. Is this the right path, or would you like to point me somewhere else?"
- Resolve the path the user confirms and expand `~` before use
- Create the directory if the user confirms a new path and it does not exist yet

## 2. Capture

Ask: "What's on your mind?"

Let the user dictate freely. Do not impose structure or ask them to pick a note type.

## 3. Classify

Determine the note type from the captured content:

| Type | Signals |
|------|---------|
| **personal** | Observation, thought, or reminder with no clear dev context |
| **learning** | Mistake, outcome, insight, or retrospective signal |
| **decision** | Choice made, trade-off, or "we decided to…" |
| **project** | Mentions a named project — use that project name for the file prefix |

Announce the classification in one short sentence (e.g. "Treating this as a learning note.") and allow the user to correct it before continuing.

## 4. Fill gaps

Before asking the user anything else:

1. Read prior notes in the repository for context that fills missing fields
2. For public or objective facts (library names, dates, known behaviours), look them up

Only ask the user for gaps that are genuinely large and cannot be inferred from what they said, prior notes, or public sources.

Type-specific fields — ask only when missing and cannot be inferred:

- **learning**: situation, what happened, key insight, what you'd do differently
- **decision**: what was decided, why, alternatives considered, trade-offs
- **project**: project name (if not clear from content)
- **personal**: none — free prose, no required fields

Ask follow-up questions **one at a time**, waiting for the user's answer before continuing.

## 5. Backward link scan

Run after content is captured and structured, before writing the file.

- Read all `.md` files in the notes repository recursively
- Identify semantically related past notes based on the captured content
- Surface the 1–5 most relevant matches
- Extract each note's title and relative path from the notes repo root
- If there are no meaningful connections, omit the Related Notes section entirely

When matches exist, append this section to the note:

```markdown
## Related Notes
- [{title}]({relative path}) — {one-line reason for connection}
```

## 6. Write the note

Build the note body from the template for the detected type (below). Append the Related Notes section from step 5 when matches exist.

**Path and filename:**

- Directory: `$NOTES_REPO/YYYY/MM/` — create year and month folders if missing (e.g. `2026/06/`)
- Filename: `{type-or-project-name}-{mmmdd-HHMMam}.md` using current local time
  - **personal**, **learning**, **decision**: use the type as the prefix (e.g. `learning-jun28-718pm.md`)
  - **project**: use the kebab-case project name (e.g. `my-project-jun28-718pm.md`)

Confirm the file path with the user after writing.

### Templates

**personal**

```markdown
# Personal Note — {date}

{cleaned prose}
```

**learning**

```markdown
# Learning Note — {date}

## Situation
{content}

## What Happened
{content}

## Key Insight
{content}

## What I'd Do Differently
{content}
```

**decision**

```markdown
# Decision — {date}

## Context
{content}

## Decision
{content}

## Alternatives Considered
{content}

## Trade-offs
{content}
```

**project**

```markdown
# {Project Name} — {date}

{content structured by what was shared}
```

## 7. Announce outcome

After writing, state:

- The note type detected
- The file path written
- Any related notes found (from the backward link scan)
