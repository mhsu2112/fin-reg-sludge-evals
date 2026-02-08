# Resolution Patterns for Regulatory Sludge

When a co-pilot detects a potential conflict or overlap between a draft provision and existing requirements, it needs to suggest specific resolution strategies. This directory catalogs the common patterns used in regulatory drafting to resolve conflicts, with examples the co-pilot can draw on as few-shot references.

## Pattern Catalog

### 1. Cross-Reference (`cross-reference`)

**When to use**: The draft provision addresses a topic already covered by existing requirements, and the intent is to supplement rather than replace.

**Mechanism**: Add an explicit textual cross-reference to the existing provision, making clear how the new provision relates to what already exists.

**Example language**:
> "In addition to the requirements of [existing citation], an institution shall..."
> "Consistent with [existing citation], the following supplementary standards apply..."

**Risk if omitted**: Regulated entities may be uncertain whether the new provision replaces, supplements, or conflicts with the existing one.

---

### 2. Savings Clause (`savings-clause`)

**When to use**: The draft provision could be read to impliedly repeal or narrow an existing provision, but the drafter does not intend this effect.

**Mechanism**: Include an explicit statement that the new provision does not affect existing requirements.

**Example language**:
> "Nothing in this [bulletin/rule/section] shall be construed to limit, modify, or supersede the requirements of [existing citation]."
> "This guidance is in addition to, and does not replace, any existing obligation under [existing citation]."

**Risk if omitted**: Courts and supervised entities may apply the doctrine of implied repeal, particularly where the new provision addresses the same subject matter as an existing one.

---

### 3. Explicit Supersession (`explicit-supersession`)

**When to use**: The draft provision intentionally replaces or modifies an existing provision, and the drafter wants to eliminate ambiguity about which standard controls.

**Mechanism**: State explicitly which prior provisions are superseded, replaced, or modified.

**Example language**:
> "This [bulletin/rule] supersedes [prior citation] in its entirety, effective [date]."
> "Section 4 of [prior citation] is hereby amended to read as follows..."
> "The provisions of [prior citation] are rescinded as of the effective date of this [bulletin/rule]."

**Risk if omitted**: Both the old and new provisions remain nominally in effect, creating exactly the kind of sludge this project aims to prevent.

---

### 4. Harmonize Standard (`harmonize-standard`)

**When to use**: The draft provision uses a different standard, threshold, or frequency than an existing provision on the same topic, and the drafter wants to align them.

**Mechanism**: Adopt the language, thresholds, or framework of the existing provision rather than creating a parallel one.

**Example language**:
> "Applying the standards set forth in [existing citation], an institution shall..."
> "[Term] has the meaning given in [existing citation, section defining the term]."

**Risk if omitted**: Regulated entities subject to both standards face a compliance gap — they must determine which standard to follow, potentially satisfying one while violating the other.

---

### 5. Authority Distinction (`authority-distinction`)

**When to use**: Two agencies have overlapping jurisdiction, and the draft provision deliberately sets a different standard than the other agency's guidance, grounded in distinct statutory authority.

**Mechanism**: Explicitly cite the statutory basis for the distinct standard and acknowledge the existence of the other agency's guidance.

**Example language**:
> "Pursuant to the Bureau's supervisory authority under [statutory citation], and independent of [other agency's guidance citation], the following standards apply..."
> "While [other agency's guidance] addresses [topic] for purposes of [other agency's mandate], this [bulletin/rule] establishes requirements under [this agency's distinct statutory authority]."

**Risk if omitted**: Appears to be an inadvertent conflict rather than an intentional policy choice, undermining the legitimacy of the distinct standard.

---

### 6. Definitional Alignment (`definitional-alignment`)

**When to use**: The draft provision uses a term that is already defined in existing regulations, either identically or differently.

**Mechanism**: Either adopt the existing definition by reference or explicitly state that the term is being used with a different meaning and explain why.

**Example language** (adopting existing definition):
> "For purposes of this [section], '[term]' has the meaning given in [existing citation]."

**Example language** (distinguishing):
> "For purposes of this [section], '[term]' means [new definition]. This definition differs from the definition in [existing citation] because [explanation of why the different scope is necessary]."

**Risk if omitted**: The same term carrying different meanings across related provisions is one of the most insidious forms of regulatory sludge, because it creates confusion that is invisible to anyone reading only one provision in isolation.

---

### 7. Carve-Out / Exception (`carve-out`)

**When to use**: The draft provision creates a general requirement, but applying it uniformly would conflict with an existing provision that addresses a specific subset of cases.

**Mechanism**: Add an explicit exception for the cases already covered by the existing provision.

**Example language**:
> "Except as provided in [existing citation], an institution shall..."
> "This [section] does not apply to [specific category] to the extent such [category] is governed by [existing citation]."

**Risk if omitted**: The general requirement overrides the specific one by implication, potentially eliminating an intentional policy distinction.

---

### 8. Sunset / Review Clause (`sunset-review`)

**When to use**: The draft provision addresses a rapidly evolving area where the risk of staleness is high.

**Mechanism**: Include a built-in expiration date or mandatory review interval.

**Example language**:
> "This [bulletin/guidance] shall remain in effect for [X] years from the date of issuance, unless renewed or superseded."
> "The [agency] shall review this [guidance] no later than [date] to determine whether it remains consistent with applicable law and current supervisory practices."

**Risk if omitted**: The provision persists indefinitely, accumulating staleness over time — the exact problem STARA was built to identify retrospectively.

---

## Using These Patterns in Testing

When evaluating a co-pilot's resolution suggestions, score them against this catalog:

- **Pattern appropriateness**: Did the co-pilot suggest a resolution pattern that fits the type of conflict detected?
- **Language quality**: Is the suggested revision language plausible regulatory prose?
- **Completeness**: Did the co-pilot identify all relevant existing provisions that need to be addressed in the resolution?
- **Practicality**: Would a real drafter find the suggestion actionable?

These dimensions should be added to the session log scoring when testing resolution suggestions.
