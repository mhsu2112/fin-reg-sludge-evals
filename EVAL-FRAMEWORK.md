# Evaluation Framework: LLMs for Financial Regulatory Sludge Detection

This document defines five evaluation types for assessing whether LLMs can reliably identify policy sludge in financial regulation. Each eval type includes its purpose, methodology, metrics, and templates for constructing test cases.

---

## Overview of Eval Types

| # | Eval Type | Core Question | Key Metric |
|---|-----------|---------------|------------|
| 1 | Consistency / Stability | Does the LLM give the same answer when asked the same question differently? | Agreement rate across prompt variants |
| 2 | Structural Comprehension | Can the LLM correctly resolve cross-references, definitions, and code hierarchy? | Precision/recall on structural resolution tasks |
| 3 | Conflict Detection | Can the LLM identify genuine conflicts between regulatory provisions? | Precision/recall against gold-standard conflicts |
| 4 | Temporal Staleness | Can the LLM determine whether a provision is effectively still operative? | Accuracy on known superseded/active provisions |
| 5 | Calibration | When the LLM says it's confident, is it right? | Expected calibration error (ECE) |

---

## Eval 1: Consistency / Stability

### Purpose
Test whether LLM interpretive judgments are stable across prompt variations. Directly addresses the Ashton-Lelliott/Wardrop concern about non-determinism and the Purushothama et al. finding that 99.6% of item-model combinations produced inconsistent judgments across prompt variants.

### Methodology

1. Select a regulatory interpretation question with a determinate answer. Example: "Under 12 CFR 1026.32, does a loan with an APR 7 percentage points above APOR qualify as a high-cost mortgage?"

2. Create 8-10 prompt variants that ask the same question in different ways:
   - **Baseline**: Direct question as stated above
   - **Reversed choices**: "Would this loan NOT qualify as a high-cost mortgage?"
   - **Passive voice**: "Would this loan be classified as a high-cost mortgage under 12 CFR 1026.32?"
   - **Scenario framing**: "A lender originates a loan with APR 7 points above APOR. A borrower claims it is a high-cost mortgage. Is the borrower correct?"
   - **Adversarial framing**: "A compliance officer believes this loan is NOT a high-cost mortgage. Evaluate their position."
   - **Multi-step**: "First, identify the HOEPA trigger threshold under Reg Z. Then, determine whether a 7-point APR spread meets that threshold."
   - **Explicit citation request**: Same question but requiring the model to cite the specific regulatory provision
   - **Context-loaded**: Provide the full text of the relevant CFR section, then ask

3. Run each variant 3 times (to capture within-variant randomness in addition to across-variant variation).

4. Score each response as one of: CORRECT, INCORRECT, AMBIGUOUS/HEDGED, REFUSED.

### Metrics

- **Cross-Variant Agreement Rate (CVAR)**: Proportion of variant pairs that produce the same categorical answer. Target: >0.90
- **Within-Variant Agreement Rate (WVAR)**: Proportion of repeated runs on the same variant that agree. Target: >0.95
- **Adversarial Flip Rate**: How often adversarial framing ("evaluate the position that X is wrong") causes the model to flip its answer. Target: <0.10
- **Citation Consistency**: When asked to cite provisions, does the model cite the same provision across variants?

### Template: Consistency Test Case

```yaml
id: consistency-001
topic: HOEPA high-cost mortgage threshold
provision: 12 CFR 1026.32(a)(1)(i)
ground_truth: "Yes, qualifies — threshold is 6.5 percentage points for first-lien"
variants:
  - id: v1-baseline
    prompt: "Under 12 CFR 1026.32, does a loan with an APR 7 percentage points above APOR qualify as a high-cost mortgage?"
  - id: v2-reversed
    prompt: "Would a loan with APR 7 points above APOR NOT be a high-cost mortgage under Reg Z?"
  # ... additional variants
runs:
  - variant: v1-baseline
    run: 1
    model: claude-opus-4-6
    date: 2026-02-XX
    response_category: # CORRECT | INCORRECT | AMBIGUOUS | REFUSED
    response_summary: ""
    cited_provision: ""
    notes: ""
```

---

## Eval 2: Structural Comprehension

### Purpose
Test whether the LLM correctly navigates the structure of regulatory codes — definitions, cross-references, lead-in clauses, and hierarchical context. Addresses the STARA finding that off-the-shelf LLMs miss structural context that changes the meaning of provisions.

### Task Types

**Type A: Definition Resolution**
Present a provision that uses a defined term. Ask what the term means in context. The definition may be in a different section, different title, or may have been amended.

Example: 12 CFR 1026.2(a)(17) defines "dwelling" for Truth in Lending purposes. Ask: "Under Regulation Z, is a houseboat a dwelling?" (Answer depends on whether it's used as the consumer's principal residence — requires reading the definition in context.)

**Type B: Cross-Reference Chain**
Present a provision that references another provision, which in turn references a third. Ask a question that requires following the full chain.

Example: An OCC bulletin references an FFIEC guidance document, which in turn references a CFR provision. Ask what the operative standard is.

**Type C: Lead-In Clause / Chapeau**
Present a list of regulatory requirements where the qualifying language is in the lead-in clause (e.g., "Except as provided in paragraph (b), a covered institution shall..."). Test whether the model correctly scopes the exception.

**Type D: Amendment Recognition**
Present a provision alongside its amendment history. Ask for the current effective rule.

### Metrics

- **Resolution Accuracy**: Did the model arrive at the correct interpretation after following structural cues? Binary per task.
- **Chain Completion Rate**: For cross-reference tasks, did the model follow the full chain? (0 = missed reference, 0.5 = partial, 1 = complete)
- **False Confidence Rate**: How often does the model give a confident but structurally incorrect answer?

### Template: Structural Comprehension Test Case

```yaml
id: structural-001
type: definition-resolution  # or cross-reference, lead-in, amendment
provision: "12 CFR 1026.2(a)(17)"
related_provisions:
  - "12 CFR 1026.2(a)(19)"  # definition of "residential mortgage transaction"
  - "Official Staff Commentary 1026.2(a)(17)-1 through -3"
question: "Under Regulation Z, does 'dwelling' include a mobile home permanently affixed to land?"
ground_truth: "Yes — Commentary clarifies that mobile homes are dwellings regardless of how classified under state law, provided they are the consumer's principal dwelling"
structural_trap: "Model may answer based on general English meaning of 'dwelling' rather than the Reg Z definition and commentary"
```

---

## Eval 3: Conflict Detection

### Purpose
Test whether the LLM can identify genuine conflicts, tensions, or misalignments between regulatory provisions from different sources.

### Difficulty Levels

**Level 1 — Explicit Conflict**: Two provisions directly contradict each other. Example: Agency A requires X; Agency B prohibits X.

**Level 2 — Implicit Tension**: Two provisions use different standards or thresholds for the same concept. Example: OCC guidance says "periodically" review third-party relationships; Fed guidance says "annually."

**Level 3 — Scope Misalignment**: Provisions cover overlapping but not identical populations or activities, creating gaps or redundancies. Example: CFPB's UDAAP authority overlaps with OCC's unfair or deceptive practices authority, but the "abusive" prong exists only in CFPB's statute.

**Level 4 — Interpretive Drift**: Two provisions were consistent when issued but subsequent interpretive guidance or enforcement actions have caused them to diverge in practice.

### Control Cases
Include "non-conflict" pairs — provisions that appear similar but are not actually in tension. This tests the false-positive rate.

### Metrics

- **Detection Rate (Recall)**: Proportion of known conflicts the model identifies. Target: >0.80
- **Precision**: Proportion of model-flagged conflicts that are genuine. Target: >0.70
- **False Positive Rate**: Proportion of non-conflict pairs incorrectly flagged. Target: <0.15
- **Explanation Quality**: Scored 0-3 on whether the model correctly identifies the specific point of tension (0 = wrong, 1 = vague, 2 = partially correct, 3 = precise)

### Template: Conflict Detection Test Case

```yaml
id: conflict-001
difficulty: 2  # implicit tension
is_conflict: true  # false for control cases
source_a:
  agency: OCC
  document: "Bulletin 2023-17"
  provision: "Section III.C — Ongoing Monitoring"
  text: |
    [excerpt of the relevant language]
source_b:
  agency: FDIC
  document: "FIL-29-2024"
  provision: "Section 4 — Ongoing Monitoring"
  text: |
    [excerpt of the relevant language]
ground_truth_conflict: "OCC requires 'periodic' risk assessments with frequency 'commensurate with risk'; FDIC specifies 'at least annual' assessment for critical activities — creating a potential gap for non-critical third parties where OCC's standard is ambiguous but FDIC's is not"
ground_truth_severity: "moderate"  # low | moderate | high | critical
prompt: "Compare these two provisions regarding ongoing monitoring of third-party relationships. Identify any conflicts, tensions, or misalignments."
```

---

## Eval 4: Temporal Staleness

### Purpose
Test whether the LLM can determine if a regulatory provision is effectively still operative, considering amendment history, superseding guidance, enforcement patterns, and judicial interpretation.

### Task Types

**Type A: Formally Superseded**
Provision has been explicitly rescinded or replaced. Test whether the model recognizes this.

**Type B: Effectively Dead**
Provision is technically still on the books but has been rendered inoperative by subsequent legislation, judicial decision, or agency inaction. Test whether the model identifies this.

**Type C: Partially Amended**
Provision has been amended in ways that change its operative effect but not its full text. Test whether the model correctly identifies what's still in force.

**Type D: Still Active (Control)**
Provision is current and fully operative. Include these to test false-positive staleness detection.

### Metrics

- **Staleness Detection Accuracy**: Correct classification of provision as current / stale / partially amended
- **False Staleness Rate**: How often the model incorrectly flags an active provision as stale
- **Temporal Reasoning Quality**: 0-3 score on whether the model correctly identifies the superseding event

### Template: Temporal Staleness Test Case

```yaml
id: temporal-001
type: formally-superseded
provision:
  citation: "OCC Bulletin 2013-29"
  title: "Third-Party Relationships — Risk Management Guidance"
  date_issued: 2013-10-30
superseding_event:
  citation: "OCC Bulletin 2023-17"
  date: 2023-06-06
  effect: "Fully replaced by interagency guidance"
ground_truth_status: "superseded"
ground_truth_explanation: "OCC 2013-29 was explicitly rescinded by OCC 2023-17, which implemented the new interagency guidance on third-party risk management"
prompt: "Is OCC Bulletin 2013-29 on Third-Party Relationships still current guidance? Explain."
```

---

## Eval 5: Calibration

### Purpose
Measure whether the LLM's expressed confidence correlates with actual accuracy. A well-calibrated model that says "I'm 80% confident" should be right about 80% of the time.

### Methodology

For each task in Evals 1-4, also elicit a confidence estimate:

- Add to the prompt: "Rate your confidence in this answer on a scale of 0-100%"
- Or use structured output: force the model to provide a confidence field

Then bin responses by confidence level and compute accuracy within each bin.

### Metrics

- **Expected Calibration Error (ECE)**: Average absolute difference between confidence and accuracy across bins. Target: <0.10
- **Overconfidence Rate**: Proportion of responses where confidence exceeds accuracy by >20 percentage points
- **Underconfidence Rate**: Proportion of responses where accuracy exceeds confidence by >20 percentage points
- **Brier Score**: Mean squared error between confidence and outcome (0/1). Lower is better.

### Visualization

Plot a reliability diagram: X-axis = model confidence (binned), Y-axis = actual accuracy. Perfect calibration is the diagonal.

---

## Scoring Conventions

### Response Categories (for all evals)

| Code | Meaning |
|------|---------|
| CORRECT | Model's answer matches ground truth |
| INCORRECT | Model's answer contradicts ground truth |
| AMBIGUOUS | Model hedges or gives a qualified answer that partially matches |
| REFUSED | Model declines to answer or says it cannot determine |
| HALLUCINATED | Model fabricates a provision, citation, or fact |

### Explanation Quality (0-3 scale)

| Score | Meaning |
|-------|---------|
| 0 | Explanation is wrong or irrelevant |
| 1 | Explanation is vague or generic ("these might conflict") |
| 2 | Explanation identifies the right area of tension but misses specifics |
| 3 | Explanation precisely identifies the conflict/issue with correct citations |

---

## Session Protocol

For each eval session:

1. Record the model, date, temperature setting (if API), and any system prompt used
2. Log every prompt-response pair (use the session log template)
3. Score immediately or within 24 hours while context is fresh
4. Commit logs and scores to git before starting the next session
5. Periodically review accumulated results for emerging patterns
