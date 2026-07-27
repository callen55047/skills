---
name: take-note
description: Capture and structure any personal or work note — daily logs, standups, meetings, incidents, decisions, and more. Use when the user wants to record a note, log something, take a standup, or capture meeting or incident details.
---

# Take Note

Capture, classify, and write a structured note into the notes repository.

See [REFERENCE.md](REFERENCE.md) for the full spec (note types, categories, gap analysis, file naming, templates).
See [EXAMPLES.md](EXAMPLES.md) for worked examples.

## Workflow

### 1. Repo discovery

Default path: `~/repos/notes`

Check whether this directory exists. If it does not, ask: "I couldn't find ~/repos/notes. Is this the right path, or would you like to point me somewhere else?" Expand `~` before use and treat the result as `NOTES_REPO` for the rest of the workflow.

### 2. Capture

Ask: "What's on your mind?"

Let the user dictate freely. Do not impose structure or ask them to pick a note type.

### 3. Classify

Infer the note type from the captured content. Announce the classification in one sentence (e.g. "Treating this as a meeting note.") and let the user correct it before continuing.

**Log reports** (fixed categories, no gap questions):
`daily` / `weekly` / `monthly` / `yearly`

**Event notes** (structured sections + inline gap questions):
`standup` / `meeting` / `1on1` / `incident` / `decision` / `planning` / `project`

If the type cannot be inferred, ask: "Which note type fits best? Options: daily, weekly, monthly, yearly, standup, meeting, 1on1, incident, decision, planning, project."

### 4. Context review

Before writing anything:

1. Read `~/repos/notes/CONTEXT.md` if it exists — use it to recognize recurring terms, people, and systems
2. Search the `YYYY/MM/` directories for prior notes related to the same topic, project, or people (look in the current month and recent prior months)
3. Enrich the new note inline using the callout formats from REFERENCE.md — do not copy large blocks from prior notes

### 5. Organize and enrich

Apply the categories, key-info checklist, and enrichment rules for the detected note type from REFERENCE.md.

### 6. Gap analysis (event notes only)

Review organized content against the key-info checklist for that note type. For each missing piece, insert an inline `> **[?]**` question directly after the relevant content. See REFERENCE.md for format and guidelines.

### 7. Write the file

- Directory: `$NOTES_REPO/YYYY/MM/` — create if missing
- Filename: `noteType_dd_mm_yyyy.md` (or `noteType_dd_mm_yyyy_topic.md` for event notes with a clear topic)
- Use today's date unless the user specifies otherwise

### 8. Update CONTEXT.md

After saving the note, if any term, person, or system was defined or referenced that appears across multiple notes and is not already in `CONTEXT.md`:
- Append it under a `## Term` header with a 1–2 sentence definition
- Create `~/repos/notes/CONTEXT.md` with a `# Glossary` header if it does not yet exist

### 9. Announce

State the note type detected, the full file path written, and any terms added to CONTEXT.md.
