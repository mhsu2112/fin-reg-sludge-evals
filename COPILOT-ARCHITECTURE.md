# Co-Pilot Architecture: From Eval Harness to Drafting Tool

This document maps the transition from the retrospective sludge detection eval framework to a prospective drafting co-pilot. It identifies the additional components needed, how the eval work feeds into each, and the sequence for building them.

---

## System Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                     DRAFTER'S INTERFACE                         │
│  (Word plugin, web editor, or legislative drafting system)      │
│                                                                 │
│  ┌──────────┐    ┌──────────────┐    ┌───────────────────────┐ │
│  │ Draft    │───▶│ Co-Pilot     │───▶│ Alerts & Suggestions  │ │
│  │ Editor   │    │ Sidebar      │    │ (tiered by confidence) │ │
│  └──────────┘    └──────┬───────┘    └───────────────────────┘ │
│                         │                                       │
└─────────────────────────┼───────────────────────────────────────┘
                          │
                   ┌──────▼───────┐
                   │  ORCHESTRATOR │
                   │  (incremental │
                   │   analysis)   │
                   └──────┬───────┘
                          │
              ┌───────────┼───────────┐
              │           │           │
        ┌─────▼────┐ ┌───▼────┐ ┌───▼──────────┐
        │ RETRIEVAL│ │ CONFLICT│ │ RESOLUTION   │
        │ LAYER    │ │ ANALYSIS│ │ SUGGESTION   │
        │          │ │ (LLM +  │ │ (few-shot    │
        │ (embed + │ │ optional│ │  from pattern│
        │  struct  │ │ formal  │ │  library)    │
        │  filter) │ │ verify) │ │              │
        └─────┬────┘ └───┬────┘ └───┬──────────┘
              │           │          │
        ┌─────▼───────────▼──────────▼──────────┐
        │     REGULATORY KNOWLEDGE BASE          │
        │                                        │
        │  ┌────────────┐  ┌──────────────────┐ │
        │  │ Structured │  │ Relationship     │ │
        │  │ Provision  │  │ Graph            │ │
        │  │ Index      │  │ (defines,        │ │
        │  │            │  │  supersedes,     │ │
        │  │            │  │  implements,     │ │
        │  │            │  │  overlaps-with)  │ │
        │  └────────────┘  └──────────────────┘ │
        │                                        │
        │  ┌──────────────────────────────────┐ │
        │  │ Ingestion Pipeline               │ │
        │  │ (Fed Register API, eCFR XML,     │ │
        │  │  agency bulletin feeds)          │ │
        │  └──────────────────────────────────┘ │
        └────────────────────────────────────────┘
```

---

## Component Details

### Component 1: Regulatory Knowledge Base

**What it replaces**: The flat `corpus/` directory of downloaded files.

**What it adds**:

1. **Structured provision index**: Each provision stored with metadata — citation, issuing agency, effective date, amendment history, defined terms used, cross-references made, entity types governed, topic tags. The eCFR XML bulk data provides much of this structure for CFR provisions; agency guidance requires custom parsing.

2. **Relationship graph**: Edges between provisions encoding:
   - `defines(A, B)` — provision A defines a term used in provision B
   - `supersedes(A, B)` — provision A replaces provision B
   - `implements(A, B)` — rule A implements statutory provision B
   - `cross-references(A, B)` — provision A explicitly cites provision B
   - `overlaps-with(A, B)` — provisions A and B address the same regulated activity (inferred, not explicit)
   - `issued-by(A, agency)` — provenance
   - `applies-to(A, entity-type)` — scope

3. **Ingestion pipeline**: Automated or semi-automated process to ingest new provisions as they are published. Priority sources:
   - Federal Register API (daily; proposed and final rules)
   - eCFR XML updates (daily; codified regulations)
   - Agency bulletin RSS feeds or web scraping (weekly; guidance documents)

**Eval dependency**: The structural comprehension eval (Eval 2) directly tests the system's ability to navigate the relationship graph. Low scores on Eval 2 indicate the knowledge base's structural metadata is insufficient or the LLM cannot use it correctly.

**Technology options**:
- Graph database (Neo4j, Amazon Neptune) for the relationship layer
- Vector store (Pinecone, Weaviate, pgvector) for semantic retrieval
- Document store (Elasticsearch) for full-text and metadata search
- Hybrid: combine all three — graph for structural queries, vectors for semantic similarity, full-text for precision retrieval

---

### Component 2: Retrieval Layer

**What it replaces**: Manual selection of provisions to compare in the eval framework.

**What it adds**: Given a draft provision, automatically surface the most relevant existing provisions that might conflict, overlap, or be affected.

**Design considerations**:

1. **Semantic retrieval** alone is insufficient. Two provisions can use very different language but create a conflict (e.g., one says "annually" and another says "periodically" — these are semantically similar but the conflict is in the specificity, not the language). Conversely, provisions using identical language may apply to completely different entity types and not conflict at all.

2. **Structural filters** narrow the retrieval space before semantic matching:
   - Same or overlapping regulated entity types
   - Same or related topic area
   - Same or adjacent statutory authority
   - Temporal relevance (exclude formally superseded provisions)

3. **Embedding model choice**: General-purpose embeddings (e.g., OpenAI ada-002, Cohere embed) may not cluster regulatory text well. Options:
   - Fine-tune on regulatory text pairs (expensive but most accurate)
   - Use a legal-domain embedding model if available
   - Augment embeddings with metadata (concatenate topic tags, agency, entity type into the embedded text)

4. **Retrieval volume**: For each draft provision, retrieve top-K candidates (K = 10-20). The conflict analysis layer then evaluates each candidate pair. Retrieving too few risks missing real conflicts; too many creates analysis latency.

**Eval dependency**: The conflict detection eval (Eval 3) tests whether, given the right pair of provisions, the system can identify the conflict. But it assumes correct retrieval. A separate retrieval eval should measure recall@K: of the known relevant provisions for a draft, how many appear in the top K retrievals?

---

### Component 3: Conflict Analysis (LLM + Optional Formal Verification)

**What it replaces**: The conflict detection eval's manual prompt-and-score cycle.

**What it adds**: Automated, continuous analysis of each retrieved provision against the draft, producing structured conflict assessments.

**Two-tier architecture**:

**Tier 1 — LLM analysis**: For each (draft, existing-provision) pair, run the conflict detection prompt. This is essentially Eval 3 operationalized. The prompt should:
- Present both provisions with full context (definitions, cross-references resolved)
- Ask for a structured output: conflict detected (yes/no/uncertain), conflict type, severity, explanation, affected entities
- Elicit confidence to enable tiered alerting

**Tier 2 — Formal verification (optional, for high-stakes drafting)**: For detected conflicts, translate both provisions into a formal representation and use an SMT solver (Z3) to check logical consistency. This addresses the non-determinism concern: the LLM may flip-flop on whether a conflict exists, but the formal verification is deterministic. Trade-off: formal encoding is labor-intensive and doesn't scale to all provisions, so reserve it for high-priority conflicts.

**Eval dependency**: Consistency eval (Eval 1) determines how much to trust the LLM tier without formal verification. If CVAR > 0.90, the LLM tier may be sufficient for most cases. If CVAR < 0.80, formal verification becomes more important for high-stakes drafting.

---

### Component 4: Resolution Suggestion

**What it replaces**: The drafter's own knowledge of how to fix conflicts.

**What it adds**: For each detected conflict, suggest specific edits to the draft that would resolve it, drawn from the resolution pattern library.

**Design**:

1. Classify the conflict type (direct contradiction, implicit tension, scope misalignment, redundancy, definitional divergence)
2. Map to appropriate resolution pattern(s) from the `resolution-patterns/` catalog
3. Generate specific suggested language using few-shot examples from the pattern library
4. Present options — not a single "correct" fix, because the appropriate resolution depends on policy intent that only the drafter knows

**Quality metric**: Score resolution suggestions on pattern appropriateness, language quality, completeness, and practicality (see `resolution-patterns/README.md`).

---

### Component 5: Orchestrator (Incremental Analysis)

**What it replaces**: Batch eval runs.

**What it adds**: Event-driven analysis that responds to changes in the draft text in near-real time.

**Design**:

1. **Change detection**: Monitor the draft document for edits. On each substantive edit (not typos — use a debounce or semantic-change threshold), trigger a retrieval+analysis cycle scoped to the changed text.

2. **Caching**: If a provision was already analyzed against an unchanged portion of the draft, don't re-analyze. Only invalidate cache entries when the draft text they were compared against changes.

3. **Prioritization**: If the drafter is typing quickly, queue analysis of the most recently changed text and deprioritize older pending analyses that may be superseded by further edits.

4. **Latency budget**: Target < 5 seconds from edit to initial retrieval results; < 15 seconds from edit to conflict analysis results. Formal verification (if used) runs asynchronously and updates the display when complete.

**Eval dependency**: The latency fields in the session log template let you benchmark how fast the analysis pipeline runs, establishing whether the latency budget is achievable.

---

### Component 6: Interface and Alert Tiering

**What it replaces**: The session log's manual scoring.

**What it adds**: A visual interface presenting conflicts and suggestions to the drafter.

**Alert tiers** (derived from calibration eval data):

| Tier | Confidence Range | Display | Drafter Action |
|------|-----------------|---------|----------------|
| Warning | > 85% confidence | Red flag, inline annotation | Must address before finalizing |
| Suggestion | 50-85% confidence | Yellow flag, sidebar note | Recommended to review |
| Informational | 25-50% confidence | Gray note, available on hover | May be relevant |
| Suppressed | < 25% confidence | Not displayed | Logged for audit but not shown |

**Threshold calibration**: These ranges should be set using calibration eval (Eval 5) data. If the model's 85% confidence bin has only 70% actual accuracy, lower the Warning threshold or add formal verification as a gate.

**Interface options**:
- **Word/Google Docs plugin**: Inline annotations and a sidebar panel. Most natural for drafters who work in Word.
- **Web-based editor**: Purpose-built interface with the co-pilot integrated. More control over UX but requires drafters to adopt a new tool.
- **API-only**: Expose the analysis pipeline as an API that legislative drafting systems can integrate. Most flexible but requires downstream integration work.

---

## Build Sequence

### Phase 1: Eval Maturation (current)
- Complete gold-standard test cases across all five eval types
- Reach target scores (CVAR > 0.90, conflict detection recall > 0.80, precision > 0.70)
- Establish calibration curves for confidence thresholds
- Deliverable: validated eval suite with documented performance baselines

### Phase 2: Knowledge Base Construction
- Parse eCFR XML for Title 12 into structured provision index
- Manually annotate relationship graph for the starter corpus (TPRM, BSA/AML slices)
- Build ingestion pipeline for Federal Register API
- Deliverable: queryable knowledge base covering initial topic slices

### Phase 3: Retrieval + Analysis Pipeline
- Implement retrieval layer with structural filters + semantic search
- Operationalize conflict detection prompts from Eval 3
- Benchmark retrieval recall@K against gold-standard retrievals in `drafts/`
- Benchmark end-to-end conflict detection against draft test cases
- Deliverable: working pipeline that takes draft text in and produces structured conflict reports

### Phase 4: Resolution Suggestion
- Encode resolution pattern library as few-shot examples
- Implement resolution suggestion generation
- Test against draft cases with known resolutions
- Deliverable: pipeline extended with actionable resolution suggestions

### Phase 5: Interface and Integration
- Build drafter-facing interface (start with simplest viable option — likely a web interface)
- Implement incremental analysis / orchestrator
- User testing with regulatory drafters
- Calibrate alert tiers based on real-world feedback
- Deliverable: usable co-pilot for pilot testing with a partner agency

### Phase 6: Expansion and Hardening
- Extend knowledge base beyond initial topic slices
- Add formal verification tier for high-stakes provisions
- Implement feedback loop (drafter accepts/rejects alerts → improves future analysis)
- Publish eval methodology and benchmarks for community use

---

## Relationship to Eval Framework

Every co-pilot component has a corresponding eval:

| Component | Governing Eval | Key Metric | Minimum Threshold |
|-----------|---------------|------------|-------------------|
| Retrieval | Retrieval recall@K (new) | Recall@20 for known-relevant provisions | > 0.85 |
| Conflict analysis | Eval 3 (conflict detection) | Precision > 0.70, Recall > 0.80 | Both |
| Consistency of analysis | Eval 1 (consistency) | CVAR > 0.90 | Required |
| Structural reasoning | Eval 2 (structural) | Resolution accuracy > 0.85 | Required |
| Temporal reasoning | Eval 4 (temporal) | Staleness detection accuracy > 0.85 | Required |
| Alert tiering | Eval 5 (calibration) | ECE < 0.10 | Required |
| Resolution suggestion | (new — resolution quality eval) | Pattern appropriateness + language quality | TBD |

If any governing eval falls below its threshold, the corresponding co-pilot component should be treated as unreliable and either disabled, gated behind formal verification, or flagged to the drafter as experimental.
