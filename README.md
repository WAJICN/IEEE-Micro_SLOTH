# IEEE Micro Top Picks — SLOTH (3-Page Submission)

LaTeX template for the **3-page summary & long-term impact document** submitted to **IEEE Micro: Top Picks from the 2026 Computer Architecture Conferences** (July/August 2027 issue).

## Why `IEEEtran` (`10pt,conference`) Instead of the MICRO 2026 Template?

- **MICRO 2026** uses ACM `acmart` (`sigconf`), whose default body font is **9 pt**.
- **IEEE Micro Top Picks** explicitly requires a **3-page, two-column document using 10-point type** (including all references), and *IEEE Micro* is an IEEE Computer Society publication.
- This repository bundles the official CTAN **`IEEEtran.cls` (v1.8b)** and **`IEEEtran.bst` (v1.14)** configured with `\documentclass[10pt,conference]{IEEEtran}` (10-pt Times Roman, two-column, US Letter, standard IEEE margins, compact header, and `\thanks{...}` footnote support via `\IEEEoverridecommandlockouts`).
- If you prefer the IEEE Computer Society sans-serif heading style (`compsoc`) with slightly wider margins, change the first line in `main.tex` to `\documentclass[10pt,compsoc,conference]{IEEEtran}`.

## Submission Checklist (per IEEE Micro Top Picks CfP)

- [ ] **Exact length:** Strictly **≤ 3 pages** (including all figures, tables, and references).
- [ ] **Format:** Two-column, **10-point** type (do not shrink fonts or hack margins).
- [ ] **Pages 1–2:** Concise summary of the original MICRO 2026 paper (`sections/summary.tex`).
- [ ] **Page 3:** Argument for long-term impact on research and/or industry (`sections/impact.tex`), starting cleanly at the top of Page 3 via `\clearpage`.
- [ ] **Authors & Page-1 Footnote:** Include author names (not double-blind) and a footnote on Page 1 with the original conference paper title, full conference name, and publication date.
- [ ] **References:** Citations from the original conference paper can be referenced as `[C1]`, `[C2]`, etc. using `\ccite{1}` without re-listing; only *new* references need to be listed in `references.bib` (within the 3-page limit).
- [ ] **Accompanying file:** Upload both this 3-page PDF and the final version of the original MICRO 2026 conference paper.

## Structure

```text
.
├── main.tex              # Main entry point (IEEEtran 10pt conference)
├── sections/
│   ├── summary.tex       # Pages 1--2: Original paper summary
│   └── impact.tex        # Page 3: Long-term impact (+ optional Test of Time citation)
├── figures/              # Put figures here (PDF/PNG)
├── references.bib        # New references only (optional)
├── IEEEtran.cls          # Official IEEEtran v1.8b (bundled for local + Overleaf)
├── IEEEtran.bst          # Official IEEEtran BibTeX style v1.14
└── Makefile              # Local build helper
```

## Build

Locally (TeX Live / `latexmk`):

```bash
latexmk -pdf main.tex   # Compile main.pdf
latexmk -c main.tex     # Remove auxiliary files
# Or if GNU make is installed:
make                    # Compile main.pdf
make pages              # Check page count and paper size
make clean              # Remove auxiliary files
```

Or import directly into **Overleaf** (compiles out of the box with `pdfLaTeX` since `IEEEtran.cls` and `IEEEtran.bst` are included).
