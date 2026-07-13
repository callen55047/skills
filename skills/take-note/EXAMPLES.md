# Take Note — Examples

Three worked examples showing the full workflow.

---

## Example 1: Daily log report

**User input:**
> "Today I worked on fixing bugs in the authentication system. I managed to resolve three critical issues which was great. Had some trouble with the OAuth integration but figured it out. Learned about JWT token refresh patterns."

**Process:**
1. Classify: **daily** (log report)
2. Context review: search for prior notes mentioning auth, OAuth — none found
3. Organize into 4 categories:
   - Tasks: "fixing bugs in the authentication system"
   - Accomplishments: "resolved three critical issues"
   - Challenges: "trouble with the OAuth integration but figured it out"
   - Learning: "JWT token refresh patterns"
4. No gap analysis (log report)
5. Write: `2026/07/daily_07_07_2026.md`

---

## Example 2: Meeting note with prior context

**User input:**
> "Had a meeting with the platform team about the API redesign. Sarah and James were there. We decided to go with REST over GraphQL for the public API. Main concern was that our clients are already integrated with REST. Need to update the API docs and set up the new endpoints. Also talked about rate limiting but didn't reach a conclusion."

**Process:**
1. Classify: **meeting** (event note)
2. Context review:
   - Found `meeting_10_03_2026_api_redesign.md`: rate limiting was already flagged as unresolved
   - Found `decision_05_03_2026_graphql_eval.md`: client migration concerns were raised there too
   - Add a `[↩ from 03/10]` carry-forward on rate limiting; note in Decision Rationale that client migration is a recurring theme
3. Organize into 5 sections: Meeting Details, Agenda, Discussion, Decisions, Action Items
4. Gap analysis — missing:
   - Action items have no owners or deadlines
   - Rate limiting unresolved *again* (open for 4 weeks — ask if it needs its own session)
   - No follow-up meeting scheduled
5. Insert `[?]` questions inline in Action Items and after the rate limiting discussion
6. Write: `2026/07/meeting_07_07_2026_api_redesign.md`

**Excerpt of output:**

```markdown
## 5. Action Items

- Migrate the auth service to the new token format
  > **[?]** Who owns this and what is the target completion date?
- Update the API documentation for v2 endpoints
  > **[?]** Who owns this and what is the target completion date?

> **[↩ from 03/10]** Rate limiting was left unresolved in the March 10 meeting — now four weeks open. Does this need its own dedicated session?

> **[?]** Is a follow-up meeting needed? If so, when?
```

---

## Example 3: Incident note

**User input:**
> "The auth service went down at 2pm. Users couldn't log in for about 45 minutes. Turned out the token cache hit its memory limit and started rejecting requests. We restarted the service and bumped the cache size."

**Process:**
1. Classify: **incident** (event note)
2. Context review: no directly related prior incident notes found
3. Organize into 7 sections: Summary, Timeline, Root Cause, Impact, Mitigation, Follow-ups, Lessons Learned
4. Gap analysis — missing:
   - No severity classification
   - How many users were affected?
   - How was the incident detected?
   - No preventive measures beyond the immediate fix
   - No owners for follow-up actions
5. Insert `[?]` questions inline in each affected section
6. Write: `2026/07/incident_07_07_2026_auth_outage.md`

**Excerpt of output:**

```markdown
## 1. Summary

The auth service became unavailable at approximately 2:00 PM, preventing users from logging in for ~45 minutes. The token cache reached its memory limit and began rejecting requests.

> **[?]** What is the severity classification for this incident (P1/P2/P3 or equivalent)?

## 4. Impact

> **[?]** How many users were affected? Were any specific regions or customer segments disproportionately impacted?

## 5. Mitigation & Resolution

Service was restored by restarting the auth service and increasing the cache size limit.

> **[?]** How was the incident first detected — monitoring alert, user report, or internal observation?

## 6. Follow-up Actions & Preventive Measures

- Increase cache memory limit (done)
  > **[?]** Who is responsible for monitoring cache utilization going forward, and is there an alert threshold configured?
- Investigate whether a cache eviction policy would prevent future exhaustion
  > **[?]** Who owns this investigation and by when?
```
