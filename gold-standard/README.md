# Gold Standard Test Cases

This directory contains curated ground-truth examples of regulatory sludge — cases where a human expert has confirmed the existence (or absence) of a conflict, redundancy, stale provision, or structural dependency.

## How to Add Cases

Each case should be a YAML file following the templates in `evals/`. At minimum, include:

1. A unique ID
2. The specific provisions involved (with citations)
3. The ground truth (what the correct answer is and why)
4. A difficulty rating

## Sourcing Gold Standard Cases

Good places to find confirmed regulatory conflicts and redundancies:

- **GAO Duplication and Cost Savings reports** — GAO periodically flags specific financial regulatory overlaps. See https://www.gao.gov/duplication-cost-savings
- **CRS reports** comparing agency mandates on the same topic
- **Agency rescission notices** — when an agency rescinds old guidance, the rescission notice typically explains what it replaces, giving you a confirmed staleness case
- **Enforcement actions** where the question of which agency standard applies was at issue
- **Industry comment letters** on proposed rules, which frequently identify conflicts with existing guidance
- **Your own domain expertise** — if you know of specific conflicts from professional experience, document them here

## Subdirectories

- `conflicts/` — provisions that are in genuine tension with each other
- `redundancies/` — provisions that substantially overlap or duplicate requirements
- `stale/` — provisions that have been superseded, rescinded, or rendered effectively inoperative
- `cross-references/` — provisions whose meaning depends on structural elements in other sections

## Naming Convention

`[type]-[sequential number]-[brief description].yaml`

Examples:
- `conflict-001-tprm-monitoring-frequency.yaml`
- `stale-001-occ-2013-29-superseded.yaml`
- `redundancy-001-bsa-dual-reporting.yaml`
