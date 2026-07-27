# Take Note — Reference

Full spec for note types, categories, gap analysis, context review, file naming, and markdown templates.

---

## Note type families

**Log reports** — personal retrospective reflections with fixed categories. Organize content as-is; if a category has no content, write "No specific content provided for this category." No gap questions.

**Event notes** — notes captured from meetings, decisions, or incidents. Use structured sections AND insert inline `[?]` gap questions for missing key information.

---

## Log report types

### Daily

1. What tasks did you work on today?
2. What accomplishments (if any) were had?
3. Any challenges faced today?
4. Any learning opportunities?

### Weekly

1. What were the main tasks and projects worked on this week?
2. What were the key accomplishments and milestones?
3. What challenges or obstacles were encountered?
4. What did you learn or discover this week?
5. What goals were achieved or progress made?
6. What are the priorities for next week?

### Monthly

1. What were the major projects and initiatives this month?
2. What were the significant accomplishments and milestones?
3. What recurring challenges or patterns emerged?
4. What skills were developed or knowledge gained?
5. What goals were met or progress made toward annual objectives?
6. What metrics or KPIs improved or declined?
7. What are the key priorities for next month?
8. Any notable collaborations or team interactions?

### Yearly

1. What were the major projects and initiatives this year?
2. What were the most significant accomplishments and achievements?
3. What were the biggest challenges and how were they overcome?
4. What were the most important lessons learned?
5. What skills were developed or areas of growth?
6. What goals were achieved from the beginning of the year?
7. What metrics or KPIs showed improvement?
8. What are the key priorities and goals for next year?
9. What relationships or collaborations were most valuable?
10. What would you do differently if you could?

---

## Event note types

### Standup

**Sections:**
1. What did you do since the last standup?
2. What are you working on today?
3. Any blockers or impediments?

**Key info to check for:**
- Specific tasks or ticket references (not vague descriptions)
- Whether blockers have owners or next steps
- Dependencies on other people or teams

### Meeting

**Sections:**
1. Meeting Details (purpose, attendees, date/time)
2. Agenda Items
3. Discussion & Key Points
4. Decisions Made
5. Action Items

**Key info to check for:**
- Who attended
- Purpose or agenda
- For each decision: what and why
- For each action item: owner and deadline
- Whether a follow-up meeting is needed

### One-on-One

**Sections:**
1. Meeting Details (who the 1:1 was with, date)
2. Topics Discussed
3. Feedback Given
4. Feedback Received
5. Action Items & Commitments
6. Career Development & Goals

**Key info to check for:**
- Who the 1:1 was with
- Whether feedback was bidirectional
- Specific commitments with owners
- Career development or goal progress
- Follow-up date or cadence

### Incident

**Sections:**
1. Summary (what happened, severity, duration)
2. Timeline of Events
3. Root Cause
4. Impact (users, systems, business)
5. Mitigation & Resolution
6. Follow-up Actions & Preventive Measures
7. Lessons Learned

**Key info to check for:**
- Severity level or classification
- Timeline with timestamps where possible
- How many users or systems were affected
- How the incident was detected
- Root cause vs. symptoms (distinguish clearly)
- Specific preventive measures (not just "we'll do better")
- Owners for each follow-up action

### Decision

**Sections:**
1. Context & Problem Statement
2. Options Considered
3. Decision Made
4. Rationale
5. Consequences & Trade-offs
6. Next Steps

**Key info to check for:**
- What problem prompted the decision
- At least two options considered (or why only one was viable)
- Clear rationale for the chosen option
- Who was involved in making it
- Whether the decision is reversible or time-bound
- Concrete next steps

### Planning

**Sections:**
1. Goals & Objectives (sprint goal, project goal, or session purpose)
2. Work Items Committed (stories, tasks, or deliverables)
3. Capacity & Assignments
4. Risks & Dependencies
5. Definition of Done / Success Criteria

**Key info to check for:**
- Clear goal statement
- Whether work items have owners
- Known risks and mitigation plans
- Dependencies on other teams or external factors
- How success will be measured
- Timeline or deadline

### Project

**Sections:**
1. Current Focus & Progress
2. Technical Investigation & Findings
3. Environment & Setup
4. Architecture & System Context
5. Tools & Resources
6. Action Items & Next Steps
7. Open Questions & Unknowns

**Key info to check for:**
- What specifically was worked on or investigated
- Root causes or conclusions from debugging
- Environment details (URLs, commands, config)
- How components or systems relate
- Owners and deadlines for action items
- Blockers or dependencies
- Links to PRs, documents, or dashboards

---

## Context review

Run before writing any note.

### How to search

- Check `~/repos/notes/CONTEXT.md` for standing definitions of recurring terms, people, and systems
- Look in the current `YYYY/MM/` directory and recent prior months
- Search filenames for matching topic keywords (e.g. `cdn`, `account_2_5`, `incident`)
- Skim content of candidate files for relevance

### What to do with what you find

**Carry forward unresolved items** — if a prior note has a `[?]` that was never answered or an open action item, reference it:

```markdown
> **[↩ from MM/DD]** [Brief restatement of the unresolved item]
```

**Enrich with background** — if the input references a system, decision, or person explained in a prior note, add a callout:

```markdown
> **[Context]** [1–2 sentence summary of relevant prior background]
```

**Connect the dots** — if the new input relates to something in a prior note, make it explicit inline. Example: *"This aligns with the root cause identified on March 5 — that rule is now reducing noise but the volume question remains open."*

**Sharpen gap questions** — use prior notes to ask more specific questions instead of generic ones.

---

## Gap analysis (event notes only)

Review organized content against the key-info checklist for the note type. For each missing piece, insert an inline question directly after the relevant content:

```markdown
> **[?]** Who owns this action item and what is the deadline?
```

**Guidelines:**
- Be specific — ask for the exact missing piece
- Only ask when missing and cannot be reasonably inferred
- If an entire section has no content, add one question prompting for the key info
- Keep questions concise and actionable

---

## File naming and directory structure

**Directory:** `~/repos/notes/YYYY/MM/` — create year and month folders if missing.

**Filename:** `noteType_dd_mm_yyyy.md`

For event notes with a clear topic, append a short snake_case suffix: `noteType_dd_mm_yyyy_topic.md`

Use two-digit day and month, four-digit year.

**Examples:**
- `2026/07/daily_07_07_2026.md`
- `2026/07/weekly_07_07_2026.md`
- `2026/07/standup_07_07_2026.md`
- `2026/07/meeting_07_07_2026_api_redesign.md`
- `2026/07/incident_07_07_2026_auth_outage.md`
- `2026/07/decision_07_07_2026_database_migration.md`
- `2026/07/project_07_07_2026_account_2_5.md`

---

## Markdown templates

### Log report

```markdown
# [Report Type] Report: [Date Header]

**Date Created:** [YYYY-MM-DD HH:MM:SS]

---

## 1. [Category Name]

[Content]

## 2. [Category Name]

[Content]

---
```

Date header formats:
- **Daily / Standup / Event notes:** Full date — "Tuesday, July 7, 2026"
- **Weekly:** Week range — "Week of July 7 – July 13, 2026"
- **Monthly:** Month and year — "July 2026"
- **Yearly:** Year only — "2026"

### Event note

```markdown
# [Note Type] Note: [Date Header] — [Topic/Title]

**Date Created:** [YYYY-MM-DD HH:MM:SS]

---

## [Section Name]

[Content]

> **[?]** [Follow-up question, if applicable]

## [Section Name]

[Content]

---
```

---

## Miscellaneous rules

- If the user doesn't specify a note type, ask for clarification rather than guessing
- If the date is ambiguous (e.g. "yesterday"), use best judgment from context
- If content doesn't fit neatly into a section, place it in the most appropriate one
- Maintain the user's original phrasing and tone — don't over-edit
- For event notes, err toward asking a gap question rather than leaving missing context silent
