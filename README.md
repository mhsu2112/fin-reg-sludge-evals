# Policy Sludge Evals

**Evaluating LLM capabilities for detecting conflicts, redundancies, misalignments, and staleness in U.S. financial regulation.**

## Purpose

Financial regulation in the United States is produced by multiple agencies (OCC, Fed, CFPB, FDIC, SEC, FFIEC) across multiple instrument types (statutes, rules, guidance, handbooks, bulletins, advisory opinions, no-action letters). Over time, this corpus accumulates "policy sludge" — provisions that are conflicting, redundant, misaligned across agencies, or effectively stale. Identifying sludge manually is prohibitively expensive given the volume of material.

This workspace supports a research program to:

1. **Build evaluation benchmarks** that test whether LLMs can reliably detect regulatory sludge
2. **Assess consistency** — whether LLM outputs are stable enough for policymakers to rely on
3. **Compare approaches** — general-purpose LLMs vs. specialized pipelines vs. plugin-augmented workflows
4. **Develop methodology** that others can replicate and extend

## Key Research Questions

- Can LLMs reliably identify when two regulatory provisions conflict?
- Do LLM outputs remain consistent across prompt paraphrases and repeated runs?
- Can LLMs correctly resolve cross-references, defined terms, and amendment chains?
- Can LLMs distinguish between provisions that are formally in effect vs. effectively superseded?
- Are LLM confidence signals well-calibrated (i.e., when a model says it's 80% sure, is it right 80% of the time)?

## Workspace Structure

```
policy-sludge-evals/
│
├── corpus/                     # Raw regulatory source materials
│   ├── statutes/               # U.S. Code, CFR provisions
│   ├── agency-guidance/        # OCC bulletins, Fed SR letters, CFPB advisories
│   ├── handbooks/              # Comptroller's Handbook, FDIC manual sections
│   └── interpretive/           # No-action letters, FAQ docs, advisory opinions
│
├── gold-standard/              # Curated ground-truth test cases
│   ├── conflicts/              # Known cross-agency or intra-agency conflicts
│   ├── redundancies/           # Known overlapping or duplicative requirements
│   ├── stale/                  # Known superseded or effectively dead provisions
│   └── cross-references/       # Known definitional or structural dependencies
│
├── evals/                      # Eval definitions, prompts, and rubrics
│   ├── 01-consistency/         # Prompt variant stability testing
│   ├── 02-structural/          # Cross-reference and statutory structure tasks
│   ├── 03-conflict-detection/  # Conflict and misalignment identification
│   ├── 04-temporal/            # Staleness and supersession detection
│   └── 05-calibration/        # Confidence calibration measurement
│
├── results/                    # Test run outputs
│   ├── logs/                   # Raw session logs and transcripts
│   └── scored/                 # Scored and annotated results
│
├── analysis/                   # Analysis notebooks and scripts
│   └── templates/              # Reusable analysis templates
│
├── prompts/                    # Prompt library
│   ├── system/                 # System prompts for different eval modes
│   └── variants/               # Prompt paraphrases for consistency testing
│
├── drafts/                     # Sample draft provisions for co-pilot testing
│   ├── intentional-conflicts/  # Drafts that should trigger alerts
│   ├── clean/                  # Drafts that should NOT trigger alerts
│   └── ambiguous/              # Gray-area drafts for confidence tier testing
│
├── resolution-patterns/        # Catalog of regulatory conflict resolution strategies
│
├── COPILOT-ARCHITECTURE.md     # System design for the drafting co-pilot
│
└── references/                 # Research papers and methodology notes
    ├── papers/                 # Key papers (STARA, Purushothama, etc.)
    └── notes/                  # Reading notes and annotations
```

## Getting Started

### 1. Initialize the repository

```bash
cd policy-sludge-evals
git init
git add .
git commit -m "Initial workspace setup"
```

### 2. Populate the corpus

Start with the sources listed in `SOURCES.md`. You don't need everything at once — begin with a focused slice (e.g., one OCC handbook chapter + the corresponding CFR provisions + any relevant CFPB guidance on the same topic) and expand outward.

### 3. Build your first gold-standard cases

Pick 5-10 examples where you already know there's a conflict, redundancy, or stale provision. Document them in `gold-standard/` using the template in `evals/`. These are your ground truth for scoring LLM performance.

### 4. Run your first eval

Start with the consistency eval (see `EVAL-FRAMEWORK.md`, Section 1). Take a single regulatory interpretation question, phrase it 5-10 different ways, and log whether the LLM gives the same answer each time. Use the session log template in `results/logs/`.

### 5. Iterate

Each session should produce a logged result. Over time, patterns will emerge about where LLMs are reliable and where they break down.

## Methodology References

- Ho et al., "STARA: Cleaning Up Policy Sludge" (Stanford RegLab / ICAIL 2025)
- Purushothama et al., "Not ready for the bench" (NLLP 2025)
- Ashton-Lelliott & Wardrop, "Transforming AI from Generalist Tools to Specialised Teammates" (Cambridge JBS / RegGenome, 2025)
- Baldwin et al., "Non-Determinism of 'Deterministic' LLM Settings" (2025)
- See `EVAL-FRAMEWORK.md` for detailed methodology per eval type

## Conventions

- **File naming**: Use lowercase with hyphens. Include dates in log files: `YYYY-MM-DD-description.md`
- **Session logs**: One file per test session in `results/logs/`
- **Scored results**: Annotated copies in `results/scored/` — never overwrite raw logs
- **Corpus files**: Keep original formatting. Add a `_metadata.md` companion file noting source URL, retrieval date, and any known amendments
