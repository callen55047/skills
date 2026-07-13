---
name: recall
description: Answer a question by searching personal notes first, then escalating to available MCP servers and web research. Synthesizes findings across all sources with citations. Use when the user wants to find something from past notes, recall a decision or meeting outcome, look up domain-specific information, or research a question that may span personal records and external knowledge.
---

# Recall

Answer a question by searching personal notes, domain MCP tools, and the web — in that order — stopping when the question is fully answered.

See [REFERENCE.md](REFERENCE.md) for MCP relevance rules, synthesis format, and citation spec.

## Workflow

### 1. Accept query

Take the user's question as-is. Do not reformulate or narrow it unless genuinely ambiguous. If ambiguous, ask one clarifying question before proceeding.

### 2. Resolve context

Read `~/repos/notes/CONTEXT.md` if it exists. Extract definitions for any terms, people, or systems mentioned in the query — use these to sharpen keyword searches in step 3.

### 3. Search notes

Search `~/repos/notes/YYYY/MM/*.md` files for relevant content.

- Start with the current month, walk backward up to 6 months
- Search filenames first (topic keywords in snake_case), then file contents
- Collect excerpts — file path, date, and the relevant passage
- Stop walking back if 3+ strong matches are found early

If no notes are found, state that explicitly rather than silently skipping.

### 4. Check MCP servers

Inspect available MCP tools. For each tool whose domain is relevant to the query, call it.

See [REFERENCE.md](REFERENCE.md) for domain-to-tool matching rules. Skip this step if no tool is relevant.

### 5. Web research (conditional)

If the query has an external or factual component not answered by notes + MCP, run `WebSearch`. Use today's date in queries when currency matters.

Skip if notes + MCP already provide a complete answer.

### 6. Synthesize

Produce a single coherent answer. Do not dump raw excerpts or API responses.

- State what each source contributed
- Cite every claim: `[note: YYYY/MM/DD]`, `[mcp: tool-name]`, `[web]`
- Flag contradictions between sources explicitly
- If no source answered the question, say so clearly

### 7. Offer capture

If step 5 was used and produced useful external information, offer: "Want me to take a note on this?" — this triggers the take-note skill with the synthesized content pre-loaded.
