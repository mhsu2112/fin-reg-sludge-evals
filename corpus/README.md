# Corpus: Regulatory Source Materials

Store raw regulatory materials here, organized by type.

## Conventions

- Keep original formatting and text as-is (don't edit the source material)
- For each document, create a companion `_metadata.md` file with:
  - Source URL
  - Date retrieved
  - Official citation
  - Date issued / last amended
  - Issuing agency
  - Known amendments or superseding documents
  - Any notes on scope or applicability

Example:
```
corpus/
  agency-guidance/
    occ-bulletin-2023-17.txt
    occ-bulletin-2023-17_metadata.md
```

## File Formats

- Prefer plain text (.txt) or markdown (.md) for portability
- If you download PDFs, consider extracting text and storing both the PDF and the .txt extraction
- For very long documents (full handbooks), break into chapter-level files

## Subdirectories

- `statutes/` — U.S. Code provisions, CFR parts and sections
- `agency-guidance/` — bulletins, SR letters, FILs, advisory letters
- `handbooks/` — Comptroller's Handbook booklets, FDIC manual chapters, FFIEC handbooks
- `interpretive/` — no-action letters, advisory opinions, FAQ documents, staff commentary
