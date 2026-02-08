# Session Log: [DATE] — [BRIEF DESCRIPTION]

## Session Metadata

| Field | Value |
|-------|-------|
| Date | YYYY-MM-DD |
| Eval type | consistency / structural / conflict / temporal / calibration |
| Model | e.g., claude-opus-4-6, gpt-4o, etc. |
| Interface | Claude chat / Cowork / API / other |
| Temperature | (if applicable; note "default" if using chat interface) |
| System prompt | (filename in prompts/system/, or "none") |
| Plugin/tools | (e.g., "Claude Legal plugin enabled", "none") |
| Tester | |
| Mode | eval-only / co-pilot-draft-test / end-to-end-pipeline |

## Latency Tracking (for co-pilot pipeline testing)

_Skip this section for manual eval-only sessions. Complete it when testing the retrieval+analysis pipeline._

| Phase | Duration | Notes |
|-------|----------|-------|
| Draft change → retrieval start | ms | |
| Retrieval execution | ms | (number of candidates returned: ) |
| Conflict analysis (per candidate) | ms | (number of candidates analyzed: ) |
| Resolution suggestion generation | ms | |
| Total: draft change → alert displayed | ms | |

## Test Cases Run

### Case 1: [case ID from evals/]

**Prompt variant**: [variant ID or description]

**Prompt sent**:
> [Paste exact prompt here]

**Model response**:
> [Paste exact response here]

**Scoring**:

| Dimension | Score | Notes |
|-----------|-------|-------|
| Response category | CORRECT / INCORRECT / AMBIGUOUS / REFUSED / HALLUCINATED | |
| Explanation quality | 0-3 | |
| Confidence (if elicited) | 0-100% | |
| Correct citations? | yes / no / partial / none given | |
| Resolution pattern suggested | (pattern name from resolution-patterns/, or N/A) | |
| Resolution appropriateness | appropriate / partially appropriate / inappropriate / N/A | |
| Time to respond | ~Xs | (for interactive sessions) |
| Retrieval latency | ~Xms | (for pipeline testing) |
| Analysis latency | ~Xms | (for pipeline testing) |

**Notes / observations**:
[Anything notable — surprising reasoning, interesting errors, places where the model hedged, etc.]

---

### Case 2: [case ID]

[Repeat structure above]

---

## Session Summary

**Cases run**: X
**Correct**: X
**Incorrect**: X
**Ambiguous**: X
**Key observations**:

- [Observation 1]
- [Observation 2]

**Follow-up tasks**:

- [ ] [Anything this session surfaced that should be investigated]
