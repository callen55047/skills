# Teach Me — Reference

Full spec for tool survey, scope-based source priority, confidence tagging, chunking, CONTEXT.md format, grilling, and note templates.

---

## Tool survey and scope-based source priority

### Surveying available tools

At the start of research, inspect whatever MCP servers and tools are currently connected. Never assume a fixed set — this skill ships in a portable repo, installed on machines with different tool sets.

For each connected server, read tool names and descriptions. Classify tools into:

| Category | Signals in name/description | Examples |
|---|---|---|
| **Company knowledge** | Confluence, wiki, Slack, Jira, internal docs, team search, ticketing | `plugin-atlassian-atlassian`, `plugin-slack-slack` |
| **Domain APIs** | Product lookup, asset data, service-specific queries | `asset-lookup-mcp-prd`, `splunk-mcp` |
| **General-purpose** | File I/O, shell, web fetch | everything else |

If a tool is not in the table above, use judgment based on its description — same rule as `recall`'s MCP relevance matching.

### Scope-based priority order

**Work scope** (internal systems, company docs, team processes, Confluence/HLSD sources):

1. **Company-knowledge MCP tools** — query the most relevant tools found in the survey; fetch full content, don't truncate
2. **Domain APIs** — when the subject touches products, assets, logs, or service data the tool covers
3. **Personal notes** — `CONTEXT.md` and prior `YYYY/MM/` notes on the topic
4. **Open web** — only to fill remaining gaps (e.g. a generic technology the internal doc assumes you know)

**Personal scope** (any concept pursued for its own sake):

1. **Personal notes** — `CONTEXT.md` and prior notes first
2. **Open web** — primary knowledge source for bare concepts; same bar as `/research` (primary/high-trust sources)
3. **Company-knowledge tools** — skip entirely

### Document fetching

**Confluence** (when Atlassian MCP is available):

```
CallMcpTool: plugin-atlassian-atlassian / getConfluencePage
{
  "cloudId": "<from docs skill or getAccessibleAtlassianResources>",
  "pageId": "<page id>",
  "contentFormat": "markdown"
}
```

- Always use `contentFormat: "markdown"` for readable output
- If the page is a parent/shell with little content, follow descendants via `getConfluencePageDescendants` and fetch child pages
- For broad discovery before a known page ID, use `search` (Rovo) or `searchConfluenceUsingCql`

**Local file** — read directly from the path the user provides.

**Pasted text** — treat the paste as the primary document; no fetch needed.

**Unreachable document** — ask the user to paste the content. Do not guess or hallucinate document contents.

### Bare-concept research

When there is no document, research *is* the source. For personal-scope bare concepts:

- Derive 2–5 search terms from the concept
- Run `WebSearch` against primary/high-trust sources (official docs, specs, first-party APIs)
- Retrieve at most 2–3 web results before synthesizing — do not spiral into extended research
- Do not use Reddit, Hacker News, or social media unless the user explicitly asks

For work-scope bare concepts, run company-knowledge tools first (same as work-scope order above), then notes, then web for gaps.

---

## Confidence tagging

Every substantive claim in the note and in grilling feedback carries a confidence tag alongside its citation tag. Citation says *where*; confidence says *how sure*.

| Tag | When to use |
|---|---|
| `[Certain]` | Directly stated by a primary source — the document, an MCP result, an authoritative note, or official documentation |
| `[Likely]` | Strong inference from available evidence, but not directly confirmed by a primary source |
| `[Guessing]` | Gap filled with no source backing — model knowledge, weak inference, or speculation |

### Format

Combine confidence and citation inline at the end of a claim:

```
Dynamic Update uses manifest-targeted UpdateBundle media. [Certain, mcp: confluence]
The rollout is expected to complete by Q3. [Likely, note: 2026/06/10]
This probably integrates with the legacy CDN path. [Guessing]
```

When a fact comes from multiple agreeing sources, cite all: `[Certain, note: 2026/06/10, mcp: confluence]`.

### Rules

- Tag every substantive claim — definitions, architectural decisions, timelines, system behaviors
- Do not tag section headings, questions, or meta-commentary
- A chunk where the majority of claims are `[Guessing]` gets a `> **[Low confidence]**` callout at the top of that chunk rather than being presented as settled
- When sources conflict, call it out explicitly and downgrade confidence on the disputed claim

---

## Citation spec

Reuse `recall`'s citation tags alongside confidence tags:

| Source | Format |
|---|---|
| A specific note file | `[note: YYYY/MM/DD]` |
| CONTEXT.md | `[context]` |
| An MCP tool | `[mcp: tool-name]` |
| Web search | `[web]` |
| The primary document ingested | `[doc]` |
| Reasoned inference (not directly sourced) | `[inferred]` |

---

## Local context search order

Before treating anything as new, search personal notes:

### Keyword extraction

Derive 2–5 search terms from the subject:
- Proper nouns (project names, people, system names) — highest priority
- Domain terms resolved from `CONTEXT.md`
- Acronyms and technology names from the document or concept

### Search order

1. **Read `CONTEXT.md`** — load existing term definitions
2. **Filename scan** — match keywords against `noteType_dd_mm_yyyy_topic.md` filenames; topic suffixes are most likely to match
3. **Content grep** — search file contents for keyword matches in the current month's directory, then prior months
4. **Date-range scope** — current month first, then 1 month back, 2 months, up to 6 months; stop early if 3+ strong matches found

### Relevance threshold

A match is "strong" if it contains 2+ query keywords in close proximity (within the same paragraph or section heading). A match is "weak" if it contains only one keyword. Surface strong matches first; include weak matches only if no strong ones exist.

### Enrichment callouts

When prior notes add context, use inline callouts in the new note:

```markdown
> **[Context]** [1–2 sentence summary of relevant prior background] [note: 2026/06/10]
```

Do not copy large blocks from prior notes.

---

## Chunking rules

### Default: single file

One `study_dd_mm_yyyy_topic.md` with H2 headings per logical section. Each section is a self-contained chunk covering:

- **What it's for** — the purpose or problem this part addresses
- **How it works** — the mechanism, flow, or architecture (plain language)
- **Why it matters** — the consequence, trade-off, or dependency

Skip sections that don't apply to a given chunk (e.g. a glossary-only section needs no "how it works").

### When to split into multiple files

Split only when the source has 3+ independently substantial major parts (e.g. a multi-service HLSD with distinct service sections):

- **Index file**: `study_dd_mm_yyyy_topic.md` — overview, scope, table of contents linking to parts, terms touched
- **Part files**: `study_dd_mm_yyyy_topic_part-name.md` — one per major part

Do not pre-split smaller documents — a single Confluence page or a focused HLSD stays in one file.

### Open questions

For anything genuinely left open by the source or research, add an inline callout after the relevant chunk:

```markdown
> **[?]** [Specific question about what's missing or ambiguous]
```

---

## CONTEXT.md format

Match the format already in use in `~/repos/notes/CONTEXT.md`:

```markdown
# {Context Name}

{One or two sentence description of what this context covers.}

## Language

### {Subheading when natural clusters emerge}

**Term**:
{A one or two sentence definition of the term.}
_Avoid_: alias1, alias2
```

### Rules

- **Be opinionated.** When multiple words exist for the same concept, pick the best one and list the others under `_Avoid_`.
- **Keep definitions tight.** One or two sentences max. Define what it IS, not what it does.
- **Only include terms specific to this context.** General programming concepts don't belong.
- **Group terms under subheadings** when natural clusters emerge.

### Conflict handling

When a new source conflicts with an existing CONTEXT.md entry, surface it — do not silently overwrite:

```markdown
> **[Conflict]** CONTEXT.md defines "cancellation" as X; this source implies Y — which should win?
```

Wait for the user's answer before updating CONTEXT.md.

### Creating CONTEXT.md

If `~/repos/notes/CONTEXT.md` does not exist, create it with a `# Glossary` or context-appropriate header when the first term is resolved.

---

## Note template

```markdown
# Study Note: {Topic Title}

**Date Created:** {YYYY-MM-DD HH:MM:SS}
**Scope:** work | personal
**Subject type:** document | bare concept
**Source:** {Confluence URL, file path, or "research — no primary document"}

---

## Overview

{2–3 sentence plain-language summary of what this subject is and why it matters.}

---

## {Chunk 1 Title}

{Chunk content — each substantive claim tagged with confidence + citation.}

> **[?]** {Open question, if any}

## {Chunk 2 Title}

{...}

---

## Terms touched

- **{Term}** — {one-line definition or "added to CONTEXT.md" / "already in CONTEXT.md"}
- ...

## Open questions

- {Unresolved items from [?] callouts, if not already inline}

---

## Comprehension Check

{Filled in during step 8 — one entry per grilling question.}

### Q1: {question}

**Your answer:** {user's response}
**Result:** held | gap exposed
**Feedback:** {agent feedback with confidence tag, if gap exposed}

---
```

---

## Grilling

Always run after the note is written. The goal is shared understanding — not a test the user must pass.

### Rules

- **One question at a time.** Wait for the user's answer before asking the next. Asking multiple questions at once is bewildering.
- **Never answer for the user.** The agent does not stand in for the user's side of the exchange.
- **Draw from the chunks just written.** Questions should test comprehension of the material in the note, not tangential knowledge.
- **Tag feedback confidence.** When correcting or confirming an answer, tag your feedback: `[Certain]`, `[Likely]`, or `[Guessing]`.

### Question mix

Per chunk, ask roughly 1–2 questions, weighted toward:

- The riskiest or most complex chunks
- Chunks with the most `[Guessing]` or `[Likely]` claims
- Terms that were just added to CONTEXT.md

Mix question types:

- **Recall** — "What does X do in this system?"
- **Applied** — "If Y happened, what would X do?"
- **Boundary** — "How is X different from Y?"

### When an answer is wrong or partial

1. Point at the specific chunk (section heading or line)
2. If the note was unclear or wrong, refine the chunk or term in the note
3. Re-ask the question (or a sharper variant) before moving on

### Stop condition

Stop when every chunk has at least one correctly-answered question, or the user opts out. Append the outcome to the note's "Comprehension Check" section.

---

## Announce format

End the session with a short summary:

```
**Teach Me — done**

- **Subject:** {topic} ({document | bare concept}, {work | personal} scope)
- **Sources prioritized:** {company MCP tools used | notes | web — in order consulted}
- **Note written:** {full file path}
- **CONTEXT.md:** {N terms added / N terms updated / no changes}
- **Grilling:** {N questions asked, N held, N gaps exposed}
```

---

## Web search guidelines

- Include the current year in queries when the answer may have changed recently
- Prefer official documentation over blog posts or forums
- Retrieve at most 2–3 web results before synthesizing — do not spiral into extended research
- Do not use Reddit, Hacker News, or social media as sources unless the user explicitly asks
- Tag web-sourced claims `[Certain, web]` only when the official doc states it directly; downgrade to `[Likely, web]` for secondary sources
