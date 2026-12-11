# LaTeX Thesis Template

A LaTeX template for doctoral and master's theses based on the `book` documentclass. It uses BibLaTeX with Biber, includes TikZ examples, supports multiple languages, and comes with a draft mode featuring a watermark and timestamp.

## Features

- **Book documentclass** with front matter, main matter, appendix, and back matter
- **Draft and final version** with one switch (see [below](#draft-vs-final-version)):
  * draft: wide margin for handwritten notes, watermark with the build time on every page, index entries shown in the margin
  * final: two-sided layout without draft marks
- **PDF/A-2b output**, the archival format many universities require for submission
- **Palatino** for text and matching maths (`newpxtext`, `newpxmath`)
- **BibLaTeX with Biber** backend (authoryear citation style)
- **Multi-language support** via babel (English, German, French); the date in the statement follows the statement's language
- **Glossary, acronyms and index** (`glossaries`, `imakeidx`), listed in the table of contents together with the lists of figures and tables and the bibliography
- **Cross-references** with `cleveref`: `\cref{fig:cat}` gives "Fig. 2.1"
- **Tables** with `booktabs`, externalized table definitions, and numbers aligned on the decimal point (`siunitx`)
- **Figures** with examples for float placement (`[htbp]`, `[H]`, a float page with `[p]`) and TikZ (source in `figures/`, included as a pre-built PDF)
- **Hyperref** for clickable cross-references and PDF metadata
- **Compile scripts** for Windows and Linux/macOS that need no Perl

## Prerequisites

- A LaTeX distribution such as [TeX Live](https://tug.org/texlive/) or [MiKTeX](https://miktex.org/)
- `biber` (ships with these distributions)
- `makeindex` and `makeglossaries-lite` (ships with these distributions). `imakeidx` runs `makeindex` during the pdfLaTeX run, which the default settings of both distributions allow.

## How to Build

The document requires multiple compilation passes for cross-references, bibliography, index, and glossary. Scripts for that are included in this repository.

**Windows:**

```bat
compile.bat
```

**Linux / macOS:**

```bash
bash compile.sh
```

This runs the full pipeline: `pdflatex` &rarr; `biber` &rarr; `makeglossaries-lite` &rarr; `pdflatex` (twice). Output: `thesis.pdf`, a PDF/A-2b file.

## File Structure

| File / Directory | Purpose |
|---|---|
| `thesis.tex` | Main document and preamble (all package configuration) |
| `titlepage.tex` | Custom title page |
| `statement.tex` | Declaration of authorship |
| `introduction.tex`, `analysis.tex`, `conclusion.tex` | Content chapters |
| `tikz.tex`, `table.tex` | Example chapters for TikZ figures and tables |
| `acronyms.tex` | Acronym definitions (`\newacronym{}`) |
| `glossary.tex` | Glossary entries (`\newglossaryentry{}`) |
| `example-literature.bib` | Bibliography database |
| `figures/` | TikZ source files |
| `img/` | Raster images |
| `tables/` | Externalized table definitions |

## Draft vs. Final Version

One switch at the top of `thesis.tex` selects the version:

```latex
\thesisdrafttrue    % draft
\thesisdraftfalse   % final version for submission
```

| | Draft | Final version |
|---|---|---|
| Layout | one-sided | two-sided, chapters start on a right page |
| Margins | left 2.5 cm, right 6 cm for handwritten notes | inner 3 cm, outer 2.5 cm |
| Watermark | "DRAFT" and build time on every page | none |
| Title page date | "DRAFT VERSION" and date | date |
| Index entries | shown in the margin | not shown |

The final margins are placeholders: check them against the rules of your university.

## License

[MIT](LICENSE) &mdash; Rüdiger Voigt, 2019-2026
