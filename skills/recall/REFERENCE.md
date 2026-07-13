# Recall — Reference

Full spec for MCP relevance matching, notes search strategy, synthesis format, and citation rules.

---

## MCP relevance matching

When checking available MCP tools in step 4, match the query domain to tools using the table below. If the MCP tool is not in the list, use judgment based on the tool's description.

| Query domain | Relevant MCP tool(s) |
|---|---|
| Autodesk products, UPI2s, PLCs, components, bundles, delivery pipeline | `asset-lookup-mcp-prd`, `asset-lookup-mcp-stg` |
| Jira issues, tickets, sprint status, project tracking | Atlassian MCP tools |
| Confluence pages, team docs, design specs | Atlassian MCP tools |
| GitHub PRs, issues, repo state | `gh` CLI (via shell, not MCP) |

**Matching rules:**
- Use the production MCP (`-prd`) by default; use staging (`-stg`) only if the user specifies staging or the query is about pre-production state
- Call at most 2–3 MCP tools per query — if more seem relevant, pick the most specific ones
- Do not call an MCP tool "just in case" — there must be a clear domain match

---

## Notes search strategy

### Keyword extraction

Before searching, derive 2–5 search terms from the query:
- Proper nouns (project names, people, system names) — highest priority
- Domain terms resolved from `CONTEXT.md`
- Action words (e.g. "decided", "blocked", "shipped") — lowest priority

### Search order

1. **Filename scan** — match keywords against `noteType_dd_mm_yyyy_topic.md` filenames; topic suffixes are most likely to match
2. **Content grep** — search file contents for keyword matches in the current month's directory, then prior months
3. **Date-range scope** — current month first, then 1 month back, 2 months, up to 6 months; stop early if 3+ strong matches found

### Relevance threshold

A match is "strong" if it contains 2+ query keywords in close proximity (within the same paragraph or section heading). A match is "weak" if it contains only one keyword. Surface strong matches first; include weak matches only if no strong ones exist.

### Excerpt format

When reporting a note match in the synthesized answer:

```
[note: 2026/07/05] meeting_05_07_2026_cdn_review.md
> "...relevant passage from the note..."
```

Keep excerpts to 2–4 sentences. Do not quote entire sections.

---

## Synthesis format

Structure the answer as follows:

```markdown
## Answer

[Direct answer to the question in 1–3 sentences, citing sources inline]

## Sources used

- **Notes** (N matches): [list of file paths and dates]
- **MCP** (tool-name): [brief description of what was found]
- **Web**: [search terms used, key URLs or facts retrieved]

## Gaps

[If the question was only partially answered, state what is still unknown]
```

Omit sections that were not used (e.g. if no MCP was queried, omit that line).

**Do not:**
- Reproduce full note files or full MCP API responses
- List sources that contributed nothing useful
- Present conflicting information without flagging it

---

## Citation spec

Every factual claim in the answer must be tagged with its source:

| Source | Format |
|---|---|
| A specific note file | `[note: YYYY/MM/DD]` |
| CONTEXT.md | `[context]` |
| An MCP tool | `[mcp: tool-name]` |
| Web search | `[web]` |
| Reasoned inference (not directly sourced) | `[inferred]` |

When a fact comes from multiple sources that agree, cite all: `[note: 2026/06/10, mcp: asset-lookup]`.

When sources conflict, call it out explicitly:

```
The incident was resolved on June 10 [note: 2026/06/10] but the MCP record shows the component remained in preview state until June 14 [mcp: asset-lookup-mcp-prd].
```

---

## Escalation decision tree

```
Query received
  └─ Notes answered it completely? → Synthesize, skip MCP + web
  └─ Notes partially answered?
       └─ MCP tool relevant? → Query MCP
            └─ MCP + notes answered it completely? → Synthesize, skip web
            └─ Still gaps?
                 └─ External/factual component? → Web search → Synthesize
                 └─ No external component? → Synthesize with gaps noted
```

Use `WebSearch` only for questions with an external component — public documentation, general technical knowledge, current events, or facts not captured in personal notes or domain APIs.

---

## Web search guidelines

- Include the current year in queries when the answer may have changed recently
- Prefer official documentation over blog posts or forums
- Retrieve at most 2–3 web results before synthesizing — do not spiral into extended research
- Do not use Reddit, Hacker News, or social media as sources unless the user explicitly asks
