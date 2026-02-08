# Draft Provisions for Co-Pilot Testing

This directory contains sample draft regulatory provisions — real or synthetic — used to test the retrieval-plus-analysis pipeline end-to-end. Each draft simulates what a policymaker would type into a drafting tool and is tagged by whether it should trigger a co-pilot alert.

## Subdirectories

- `intentional-conflicts/` — Draft provisions that deliberately conflict with existing requirements. These test the co-pilot's detection recall: every draft here should trigger an alert.
- `clean/` — Draft provisions that do NOT conflict with existing requirements. These test the co-pilot's false-positive rate: none of these should trigger an alert.
- `ambiguous/` — Draft provisions that exist in a gray area — arguably in tension with existing requirements but not clearly conflicting. These test the co-pilot's confidence tiers and explanation quality.

## File Format

Each draft is a YAML file containing:

```yaml
id: draft-XXX
category: intentional-conflict | clean | ambiguous
topic: "brief topic description"
drafting_agency: OCC | Fed | CFPB | FDIC | FFIEC | SEC
document_type: bulletin | rule | handbook-chapter | advisory-opinion

draft_text: |
  [The draft provision text as a policymaker might write it]

expected_retrievals:
  - citation: "12 CFR 1026.32(a)"
    relevance: "direct conflict — threshold mismatch"
  - citation: "OCC Bulletin 2023-17, Section III.C"
    relevance: "overlapping monitoring requirement"

expected_alert_level: high | medium | low | none
expected_conflict_type: direct-contradiction | implicit-tension | scope-misalignment | redundancy | none

ground_truth_explanation: |
  [Why this draft does or does not conflict with existing provisions.
  For intentional conflicts, identify the specific point of tension.
  For clean drafts, explain why superficially similar provisions are
  not actually in conflict.]

suggested_resolutions:
  - description: "Add cross-reference to existing threshold"
    resolution_pattern: "cross-reference"
  - description: "Include savings clause preserving prior guidance"
    resolution_pattern: "savings-clause"
```

## Constructing Good Test Drafts

The best test drafts come from real regulatory drafting patterns. Some approaches:

**Mining the Federal Register**: Proposed rules often draw comments identifying conflicts with existing requirements. The comment letters themselves identify the tension; the agency's response in the final rule preamble often explains how they resolved it. This gives you a before (proposed rule = draft with conflict), after (final rule = resolution), and explanation (preamble discussion).

**Synthetic variants of known conflicts**: Take a confirmed conflict from `gold-standard/conflicts/` and write a draft provision that would create the same kind of conflict in a different topic area.

**Near-miss drafts**: Write provisions that use similar language to an existing requirement but are not actually in conflict — perhaps because they apply to a different entity type, a different product, or a different phase of a transaction. These are the hardest false-positive cases and the most valuable for testing precision.
