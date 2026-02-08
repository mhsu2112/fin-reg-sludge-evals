# Key Papers and References

A reading list for the theoretical and methodological foundations of this project.

## Core Papers

### On Policy Sludge and AI Statutory Research

- **Ho et al., "STARA: Cleaning Up Policy Sludge"** (Stanford RegLab / ICAIL 2025)
  - https://law.stanford.edu/wp-content/uploads/2025/08/hai-reglab-policy-brief-cleaning-up-policy-sludge-stara.pdf
  - Key finding: Domain-informed pipeline (structural preprocessing + LLM classification) achieved 2.7x better extraction than off-the-shelf models on statutory survey tasks.
  - Relevance: Architecture template for how to wrap LLMs with regulatory domain knowledge.

### On LLM Non-Determinism and Consistency

- **Purushothama et al., "Not ready for the bench: LLM legal interpretation is unstable and uncalibrated to human judgments"** (NLLP 2025)
  - https://aclanthology.org/2025.nllp-1.22/
  - Extended version: https://arxiv.org/abs/2510.25356
  - Key finding: 99.6% of item-model combinations produced inconsistent judgments across prompt variants. Invites "prompt shopping."
  - Relevance: Motivates Eval 1 (consistency testing) and demonstrates methodology.

- **Baldwin et al., "Non-Determinism of 'Deterministic' LLM Settings"** (2025)
  - https://arxiv.org/abs/2408.04667
  - Key finding: Instability persists even at temperature=0 due to floating-point non-determinism in GPU operations.
  - Relevance: Sets expectations — some variance is irreducible, so evals should measure it rather than assume it away.

- **NAACL 2025, "Evaluation of LLMs Should Not Ignore Non-Determinism"**
  - https://aclanthology.org/2025.naacl-long.211.pdf
  - Key finding: Greedy decoding may solve a task, but sampling reveals 89% error rates on the same task.

### On Specialized vs. Generalist Models for Regulation

- **Ashton-Lelliott & Wardrop, "Transforming AI from Generalist Tools to Specialised Teammates"** (Cambridge JBS / RegGenome, 2025)
  - https://www.jbs.cam.ac.uk/2025/study-specialised-ai-models-big-advantage-in-precision-tasks/
  - Key argument: Specialized small models outperform generalist LLMs on accuracy, stability, and human review time in HITL regulatory workflows.
  - Relevance: Frames the experimental question — does plugin-augmented general LLM approach the performance of purpose-built tools?

### On Legal Reasoning Benchmarks

- **LEXam: Benchmarking Legal Reasoning on 340 Law Exams** (May 2025)
  - https://arxiv.org/abs/2505.12864
  - Relevance: Benchmark methodology for legal reasoning tasks including statutory interpretation.

- **LegalBench** (Stanford, ongoing)
  - https://hazyresearch.stanford.edu/legalbench/
  - Relevance: 162 legal reasoning tasks. Template for collaborative benchmark construction.

### On LLMs in Financial Regulation

- **ESMA, "Leveraging Large Language Models in Finance"** (June 2025)
  - https://www.esma.europa.eu/sites/default/files/2025-06/LLMs_in_finance_-_ILB_ESMA_Turing_Report.pdf
  - Relevance: European perspective on responsible LLM adoption in financial services.

- **Reg-LLaMA** (FinNLP / COLING 2025)
  - https://aclanthology.org/2025.finnlp-1.43.pdf
  - Key finding: Domain-specific fine-tuning improves financial regulation task performance.

### On Neuro-Symbolic Approaches

- **"Towards Trustworthy Legal AI through LLM Agents and Formal Reasoning"** (Nov 2025)
  - https://arxiv.org/abs/2511.21033
  - Key idea: Embed LLMs in a logic-based control loop; use SMT solvers to verify soundness and detect conflicts.
  - Relevance: Potential architectural approach for high-confidence conflict detection.

---

## Reading Notes

Add your notes on each paper here or in individual files in this directory.
