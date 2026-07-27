---
name: teach-me
description: Ingest any concept, HLSD, Confluence page, or dense document — scoped as work or personal — chunk it into understandable notes tagged with confidence levels, crystallize its terms into CONTEXT.md, and grill the user to confirm shared understanding. Use when the user wants to learn, study, get up to speed on, or understand a concept, design doc, spec, RFC, or Confluence page.
---

# Teach Me

Turn any concept or dense source doc into notes you actually understand: fetch or research it, cross-check it against what you already know, chunk it into digestible sections, crystallize its terms into the glossary, then grill the user until the material and the user's head agree.

See [REFERENCE.md](REFERENCE.md) for the full spec (source fetching, scope-based source priority, chunking rules, CONTEXT.md format, confidence tagging, grilling approach, templates).

## Workflow

### 1. Repo discovery

Default path: `~/repos/notes`. If it does not exist, ask: "I couldn't find ~/repos/notes. Is this the right path, or would you like to point me somewhere else?" Expand `~` before use and treat the result as `NOTES_REPO` for the rest of the workflow.

### 2. Identify the subject and scope

Ask what to learn if not already given, and classify it along two axes:

- **Document vs. bare concept** — a **document** is a Confluence URL/page id, an HLSD reference, a pasted block of text, or a local file path; local file/pasted text is read directly. A **bare concept** is a topic with nothing to fetch (e.g. "teach me event sourcing") — no document exists, so the research step (4) carries the weight fetching would otherwise carry. Document expected but unreachable → ask the user to paste it rather than guessing.
- **Work vs. personal scope** — a Confluence page/HLSD is always **work** scope by construction. A bare concept is classified from context (tied to the user's job, systems, or team vs. pursued for its own sake); ask only if genuinely ambiguous. Scope decides source priority in step 4.

### 3. Survey available tools

Inspect whatever MCP tools/servers are currently connected — never assume a fixed set. Note which ones are shaped like company knowledge (Confluence, Slack, Jira, internal wikis, ticketing, internal search) versus general-purpose. This survey feeds the priority order in step 4.

### 4. Research (scope-ordered)

Ground the subject before chunking, in this order:

- **Work scope**: company-knowledge MCP tools found in step 3 first (fetch full content, don't truncate) → `~/repos/notes/CONTEXT.md` and prior notes on the topic → open web only to fill remaining gaps (e.g. a generic technology the doc assumes you know).
- **Personal scope**: `~/repos/notes/CONTEXT.md` and prior notes first → open web research as the primary knowledge source (same bar as `/research` — primary/high-trust sources) → skip company-knowledge tools entirely.

See REFERENCE.md for the local-notes search order and web research guidelines. Tag every claim gathered here with its confidence (`[Certain]` / `[Likely]` / `[Guessing]`) and its source — see REFERENCE.md for the exact format; carry both tags through to the note in step 7.

### 5. Chunk

Break the material gathered in step 4 into self-contained, plain-language sections — see REFERENCE.md for the default single-file layout and when to split into an index + parts. Each chunk gets an inline `> **[?]**` callout for anything genuinely left open.

### 6. Crystallize terms

For each domain term, acronym, or system name the material introduces:

- Check it against existing CONTEXT.md entries — surface conflicts, don't silently overwrite
- Add new terms using the format in REFERENCE.md
- Create `~/repos/notes/CONTEXT.md` if missing

### 7. Write the note

- Directory: `$NOTES_REPO/YYYY/MM/`
- Filename: `study_dd_mm_yyyy_topic.md`
- Template in REFERENCE.md — scope, chunks (each claim carrying its confidence + citation tags), source link, terms touched, open questions

### 8. Grill

Always run this step. Quiz the user one question at a time, drawn from the chunks just written, waiting for their answer before asking the next — never answer for them. If an answer is wrong or partial, point at the specific chunk, refine the note or term if it was the note's fault, then re-ask before moving on. Tag your own feedback's confidence too. See REFERENCE.md for question mix and stop condition.

Append the outcome to the note as a "Comprehension Check" section: each question, the user's answer, and whether it held or exposed a gap.

### 9. Announce

State: subject ingested (document or concept, work or personal scope), which sources were prioritized, file path(s) written, terms added/updated in CONTEXT.md, and the grilling outcome.
