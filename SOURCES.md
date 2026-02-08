# Regulatory Sources for Policy Sludge Analysis

This document catalogs freely available federal financial regulatory materials suitable for sludge detection research. Sources are organized by type, with notes on format, coverage, and suitability for eval construction.

Last updated: 2026-02-06

---

## 1. Primary Statutes and Regulations

### Electronic Code of Federal Regulations (eCFR)
- **URL**: https://www.ecfr.gov/
- **Key titles**:
  - Title 12 — Banks and Banking (OCC, Fed, FDIC, CFPB rules)
  - Title 17 — Commodity and Securities Exchanges (SEC, CFTC rules)
- **Format**: HTML, XML bulk download available
- **Notes**: Machine-readable, updated daily. The XML bulk data (https://www.ecfr.gov/developer-resources) is particularly useful for programmatic analysis. Includes amendment history via Federal Register citations.

### United States Code (USC)
- **URL**: https://uscode.house.gov/
- **Key titles**:
  - Title 12 — Banks and Banking
  - Title 15 — Commerce and Trade (includes securities law provisions)
- **Format**: HTML, XML, PDF
- **Notes**: The Office of Law Revision Counsel provides bulk XML downloads. Be aware of the distinction between positive law titles (enacted as statute) and non-positive law titles (prima facie evidence).

### Key Statutes (full text via Congress.gov or USC)
- Dodd-Frank Wall Street Reform and Consumer Protection Act (Pub.L. 111-203)
- Bank Secrecy Act / Anti-Money Laundering (31 USC 5311 et seq.)
- Truth in Lending Act / Regulation Z (15 USC 1601 et seq.)
- Equal Credit Opportunity Act / Regulation B (15 USC 1691 et seq.)
- Fair Credit Reporting Act (15 USC 1681 et seq.)
- Community Reinvestment Act (12 USC 2901 et seq.)
- Gramm-Leach-Bliley Act (Pub.L. 106-102)

---

## 2. Agency Guidance and Bulletins

### Office of the Comptroller of the Currency (OCC)
- **Bulletins**: https://www.occ.gov/news-issuances/bulletins/index-bulletin-issuances.html
- **Advisory Letters**: https://www.occ.gov/news-issuances/advisory-letters/index-advisory-letter-issuances.html
- **Comptroller's Handbook**: https://www.occ.gov/publications-and-resources/publications/comptrollers-handbook/index-comptrollers-handbook.html
- **Notes**: The Handbook is the primary supervisory reference for national bank examiners. Individual booklets cover specific topics (e.g., "Loan Portfolio Management," "Bank Supervision Process"). Bulletins occasionally supersede or modify handbook guidance — tracking this relationship is a prime sludge detection target.

### Federal Reserve Board
- **SR Letters** (Supervision and Regulation): https://www.federalreserve.gov/supervisionreg/srletters/srletters.htm
- **CA Letters** (Consumer Affairs): https://www.federalreserve.gov/supervisionreg/caletters/caletters.htm
- **Regulatory Guides**: https://www.federalreserve.gov/supervisionreg/regscg.htm
- **Notes**: SR letters are the primary vehicle for communicating supervisory expectations to state member banks and BHCs. Some are decades old and may conflict with more recent rulemaking. The Fed's site includes a "superseded" flag on some letters but coverage is incomplete.

### Consumer Financial Protection Bureau (CFPB)
- **Bulletins**: https://www.consumerfinance.gov/compliance/supervisory-guidance/
- **Advisory Opinions**: https://www.consumerfinance.gov/compliance/advisory-opinions/
- **Interpretive Rules**: https://www.consumerfinance.gov/rules-policy/
- **Exam Procedures**: https://www.consumerfinance.gov/compliance/supervision-examinations/
- **Notes**: CFPB guidance sometimes overlaps with OCC and Fed guidance on the same consumer protection topics — these overlaps are a rich source of potential conflicts and redundancies. The CFPB also issues "No-Action Letter" templates and compliance guides.

### Federal Deposit Insurance Corporation (FDIC)
- **Financial Institution Letters (FILs)**: https://www.fdic.gov/resources/financial-institution-letters/
- **Risk Management Manual**: https://www.fdic.gov/regulations/safety/manual/
- **Consumer Compliance Exam Manual**: https://www.fdic.gov/resources/supervision-and-examinations/consumer-compliance-examination-manual/
- **Notes**: FILs serve a similar function to OCC Bulletins and Fed SR Letters. The FDIC's exam manual sometimes tracks the FFIEC manual but with FDIC-specific additions.

### Federal Financial Institutions Examination Council (FFIEC)
- **Interagency Guidance**: https://www.ffiec.gov/guidance.htm
- **IT Examination Handbook**: https://ithandbook.ffiec.gov/
- **BSA/AML Examination Manual**: https://bsaaml.ffiec.gov/manual
- **Notes**: FFIEC produces interagency guidance that is theoretically adopted uniformly by OCC, Fed, FDIC, and NCUA. In practice, individual agencies sometimes issue supplementary or divergent guidance — another sludge vector.

### Securities and Exchange Commission (SEC)
- **Staff Guidance**: https://www.sec.gov/regulation/staff-guidance
- **No-Action Letters**: https://www.sec.gov/regulation/staff-interpretations/no-action-letters
- **Concept Releases and Policy Statements**: searchable via SEC EDGAR
- **Notes**: Relevant primarily for securities-adjacent banking regulation (e.g., Volcker Rule implementation, broker-dealer requirements for bank affiliates).

---

## 3. Interagency and Cross-Cutting Materials

### Joint Agency Rulemaking
- Volcker Rule (12 CFR Part 44/248/351; 17 CFR Parts 255/75) — jointly administered by OCC, Fed, FDIC, SEC, CFTC
- Community Reinvestment Act modernization (2024 final rule, subsequently litigated)
- Third-Party Risk Management (OCC 2023-17, Fed SR 23-4, FDIC FIL-29-2024)

### Congressional Research Service (CRS) Reports
- **URL**: https://crsreports.congress.gov/
- **Notes**: CRS reports provide authoritative plain-English summaries of regulatory frameworks. Useful as a cross-check and for identifying known areas of regulatory overlap. Search for topics like "banking regulation," "financial supervision," "Dodd-Frank implementation."

### Government Accountability Office (GAO) Reports
- **URL**: https://www.gao.gov/
- **Notes**: GAO periodically audits regulatory overlap and duplication. Their "Duplication and Cost Savings" annual reports (https://www.gao.gov/duplication-cost-savings) sometimes flag specific financial regulatory redundancies — these are pre-made gold standard cases.

---

## 4. Research and Benchmarks

### Stanford RegLab — STARA
- **Project page**: https://reglab.stanford.edu/
- **Policy brief**: https://law.stanford.edu/wp-content/uploads/2025/08/hai-reglab-policy-brief-cleaning-up-policy-sludge-stara.pdf
- **Notes**: STARA's methodology for statutory survey is directly relevant. Their San Francisco collaboration demonstrates the end-to-end workflow.

### LegalBench
- **URL**: https://hazyresearch.stanford.edu/legalbench/
- **Notes**: 162 tasks for evaluating legal reasoning in LLMs. Not financial-regulation-specific, but useful as a methodological template and for baseline comparison.

### LEXam
- **Paper**: https://arxiv.org/abs/2505.12864
- **Notes**: 340 law exam benchmark. Includes statutory interpretation tasks that test structural comprehension.

---

## 5. Bulk Data and Machine-Readable Sources

### Federal Register API
- **URL**: https://www.federalregister.gov/developers/api/v1
- **Notes**: Programmatic access to proposed rules, final rules, and notices. Useful for tracking amendment history and identifying when guidance supersedes prior guidance.

### Regulations.gov API
- **URL**: https://www.regulations.gov/developers
- **Notes**: Access to rulemaking dockets, comments, and supporting documents.

### eCFR API
- **URL**: https://www.ecfr.gov/developer-resources
- **Notes**: XML bulk data with structural markup. This is probably the single most useful machine-readable source for statutory/regulatory text.

### CFPB Open Data
- **URL**: https://www.consumerfinance.gov/data-research/
- **Notes**: Includes complaint data, HMDA data, and regulatory text in various formats.

---

## 6. Suggested Starting Corpus (Focused Slice)

For initial eval development, start narrow. A recommended first slice:

**Topic: Third-Party Risk Management**

This topic has recent, well-documented multi-agency guidance with known overlaps:

1. **OCC Bulletin 2023-17**: Third-Party Relationships — Risk Management Guidance
2. **Fed SR 23-4**: Interagency Guidance on Third-Party Relationships — Risk Management
3. **FDIC FIL-29-2024**: Third-Party Risk Management
4. **FFIEC IT Handbook**: Outsourcing Technology Services (booklet)
5. **12 CFR Part 30** (OCC Safety and Soundness Standards, Appendix D — heightened standards)
6. **Older superseded guidance**: OCC 2013-29 (now rescinded), Fed SR 13-19 (supplemented)

This slice gives you: interagency overlap (OCC/Fed/FDIC all issued parallel guidance), temporal layering (old guidance partially superseded), and cross-reference chains (bulletins reference CFR provisions and each other).

**Topic: BSA/AML Compliance**

Another rich area for sludge:

1. **FFIEC BSA/AML Examination Manual** (jointly maintained)
2. **FinCEN Advisories and Rulings** (https://www.fincen.gov/resources/advisoriesrulings)
3. **OCC Comptroller's Handbook: BSA/AML** booklet
4. **31 CFR Chapter X** (FinCEN regulations)
5. **Fed SR 01-3**: Suspicious Activity and BSA Compliance
6. **FDIC FILs** on BSA topics

This slice tests cross-agency consistency on a shared mandate where implementation details diverge.
