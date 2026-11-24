---
name: user-reviews
description: Research and synthesize genuine end-user reviews for a product. Use when the user asks for real user reviews, owner experiences, what users think, Reddit or forum opinions, long-term reliability feedback, hands-on impressions, or wants authentic sentiment separated from paid, affiliate, SEO, astroturfed, fanboy, or unsupported hater noise.
---

# User Reviews

Research authentic end-user feedback for a product and report credibility-audited findings.

## Inputs

- **Required:** Product name.
- **Helpful:** Model/version/generation, use case, region, timeframe, specific concerns.
- **Ambiguity rule:** If missing context could materially change results, ask. Otherwise state the smallest reasonable assumption and proceed.

## Workflow

- [ ] **Scope the product**: Normalize exact model/generation/variant. Define what counts as the same product.
- [ ] **Collect sources**: Use `websearch` and `webfetch`. Attempt **>=10 distinct sources/pages**. Prioritize end-user venues: Reddit threads/comments, independent forums, owner communities, GitHub issues/discussions (software), app-store or retailer reviews only when detailed and specific.
- [ ] **Filter low-trust sources**: Do not count as end-user evidence: paid/sponsored/affiliate content, SEO "best X" listicles, manufacturer/PR pages, media/company reviews, thin AI-generated review sites, coupon/deal aggregators. Use only as background context if needed, and label it.
- [ ] **Evaluate credibility** for each included review:
  - **Specificity**: Real usage context, duration, environment, concrete pros/cons/failure modes.
  - **Grounding**: Claims include reasons or observable detail; exclude fanboy praise or hate with no grounded reason.
  - **User signals (best-effort)**: Visible account history/activity, spam/promotion patterns, copy-paste or single-purpose posting. Treat unavailable signals as a limitation, not proof.
  - **Corroboration**: Prefer claims repeated across independent users/sources. Mark isolated substantive claims `[Uncertain]`.
- [ ] **Read deeply**: For Reddit/forums, read comments, not just the top post or score. Check visible user history when relevant. Upvotes alone are not credibility evidence.
- [ ] **Synthesize**: Separate consensus, notable dissent, and use-case splits. Use `[Certain]`, `[Likely]`, `[Uncertain]` only on substantive contested claims. Report limitations transparently.
- [ ] **Derive verdict**: From synthesis only—not critic scores or manufacturer claims—produce the scored verdict block in the report format.
  - Weight **credible, corroborated** end-user themes; ignore excluded/low-trust noise even when volume is high (e.g. review-bomb spam).
  - Assign **x/10** as an **evidence synthesis**: “If credible owner feedback were averaged into one informed judgment, where would it land?”
  - Use **half-point or whole-point** precision (e.g. `7.5/10`); avoid false precision when the sample is thin.
  - If evidence is **insufficient** (fewer than ~3 credible sources, or product too new for meaningful patterns), output `Verdict: Insufficient evidence (no score)` and still list tentative pros/cons tagged `[Uncertain]`.
  - When consensus **splits by use case**, give one headline score plus a one-line **best for / weak for** qualifier in **Score basis**—still a single number unless the user asked for per-persona scores.

## Credibility Rubric

| Include | Caution | Exclude as user evidence |
| --- | --- | --- |
| Detailed owner experience, specific tradeoffs, reproducible issues, corroborated reports | Retailer/app-store reviews with limited detail; media quoting users; anonymous but specific reports | Sponsored/affiliate/PR content, SEO listicles, manufacturer pages, astroturf/spam, unsupported fanboy/hater posts |

## Report Format

```markdown
## User Review Research: <product>
- **Scope/assumptions:** 
- **Source audit:** Attempted <N>; included <N>; excluded <N> (link + brief reason)

### Consensus
- [Likely] ...

### Notable dissent / edge cases
- [Uncertain/Likely] ...

### Representative evidence
- "<short quote or paraphrase>" — <link> (why credible)

### Caveats / limits
- Source visibility, possible bias, missing history signals, low sample size.

### Verdict: x/10
- **Score basis:** One sentence—what evidence dominated (corroboration, tenure of ownership, launch window, etc.).
- **Confidence:** High | Medium | Low (tied to source count, corroboration, and timeframe).

### Favorite points
1. … (why users love it; [Likely]/[Certain] if contested)
2. …
3. …
(3–5 bullets; rank by corroboration, not hype.)

### Biggest drawbacks
1. … (grounded complaint repeated across independent users)
2. …
3. …
(3–5 bullets; include notable dissent themes that materially affect satisfaction.)

### Bottom line
- 2–3 sentences tying the score to favorite points and drawbacks; no new claims beyond synthesis and verdict.
```

## Guardrails

- Attempt >=10 sources; **include only credible sources**. Fewer credible sources is acceptable—say so explicitly.
- Never present company/media/paid reviews as end-user evidence.
- Do not guess when missing context materially affects the answer.
- Be transparent: credibility signals are imperfect and not always observable.
- The **x/10 is not** a personal product review, critic score, or Metacritic/Amazon star regurgitation.
- **Do not** let bombard/spam drag the score; cite volume distortion in **Caveats / limits** when relevant.
- **Favorite points** and **Biggest drawbacks** must trace to synthesized findings above; do not introduce new themes in the verdict section.
- Fanboy 10/10 and hate 0/10 with no grounded detail **do not** move the score.
- If the user gave a **use case** in inputs, mention fit in **Score basis**; scoring still follows credible end-user evidence only.
