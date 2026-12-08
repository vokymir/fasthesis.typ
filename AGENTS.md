# AGENTS.md

Project-specific instructions and working state for the `unofficial-fasthesis`
Typst package. `AGENTS_GENERAL.md` still applies.

## Durable requirements

- Mirror the official FASThesis LaTeX class from
  <https://amos.fav.zcu.cz/FASThesis/FASThesis.zip>.
- Stay easy to use for people who know Typst: attach look and feel to ordinary
  Typst syntax through `set` and `show` rules.
- Keep the LaTeX font available when installed, but allow easy font switching
  when the user lacks its licence.
- Produce a valid, publishable Typst template that follows Typst Universe rules.
- Write minimal, idiomatic, defensive Typst with little code and clear names.
- Ask questions instead of guessing when requirements are ambiguous.
- Keep this task list current after every step so the remaining work is visible.

## Current task list

- [x] Read all project Markdown files and inspect the repository state.
- [x] Ask the user which work to perform and whether the LaTeX source may be
      downloaded.
- [x] Download and extract the original FASThesis LaTeX package.
- [x] Compare the LaTeX class with the Typst implementation and list gaps.
- [x] Implement the missing behaviour with the smallest correct changes.
- [x] Link the package locally, compile `template/main.typ`, and fix errors.
- [x] Check the package against Typst publishing requirements.
- [x] Update README/AGENTS.md with any behaviour or usage changes.
- [x] Report final status and remaining risks.
- [x] Install `typst-package-check`, run it, and fix every finding.
      v0.7.0/v0.6.0 panic on Windows; v0.4.6 passes with no diagnostics.
- [x] Re-verify table, figure, heading, and list fidelity against the LaTeX
      class, including long-table page breaks.
- [x] Add bibliography to the template by default (togglable, like listings).
- [x] Add `#unnumbered-chapter()` as an alias for a level-1 unnumbered heading.
- [x] Expand `template/main.typ` to demonstrate short and long tables, large
      images, all list types, multiple listings, equations, appendices, and
      multiple bibliography files.
- [x] Add short descriptive comments for all functions and a `#info()` help
      page with the same information in the source comments.
- [x] Use explicit internal names for modes, work types, strings, and other
      values that were previously abbreviated.
- [x] Centralise language definitions in `src/labels.typ`, including month
      names, so a new language is one dictionary entry plus an optional alias.
- [x] Keep the default build free of errors and warnings with the bundled free
      fonts; missing user-selected fonts still produce Typst font warnings.
- [x] Use idiomatic, compiler-level Typst (`set`/`show`, `context`, `state`).
- [x] Remove duplicated declarations and reuse shared helpers.
- [x] Give figures, tables, and listings independent per-chapter sequences, as
      memoir does, including the appendix restart.
- [x] Accept the two assignment pages as content made in the user's document.
- [x] Centre chapter numbers optically in their yellow boxes using cap-height
      bounds instead of a manual baseline shift.
- [x] Match the colour title-page geometry of the LaTeX class: logo top left,
      title band two thirds down, place/year near the bottom.
- [x] Recompile the expanded template, inspect the PDF, and update docs.

## Implemented fixes (LaTeX class vs. package)

Front matter:

- [x] Declaration, abstracts, and acknowledgement appear only for `ba`/`ma`;
      `sem`, `bpr`, `rig`, `phd`, `hab`, and `oth` omit them.
- [x] Title, half-title, copyright, and assignment pages print no page number;
      Roman numbering restarts at `(i)` on the declaration page.
- [x] Abstract page always shows both abstracts and keywords, using the italic
      fallback text when an abstract or keyword list is missing.
- [x] Declaration uses `V Plzni` as the signature place, with a right-aligned
      75 mm dotted line and the name centred beneath it.
- [x] Front-matter headings use the class section/subsection style (21 pt /
      17 pt, bold, accent colour) and body text uses the body font.
- [x] Colour title page follows the class geometry: department logo at the top
      left (37 mm, 31.6 mm), type label above the band, band ending at two
      thirds of the page height, and place/year 77 mm below the band.

Main matter:

- [x] Equations are numbered per chapter as `(1.1)`, `(A.1)`, … and reset at
      each chapter and at the start of the appendix.
- [x] Numbered section/subsection numbers use the regular heading weight; only
      the title is bold. Unnumbered headings get no empty number column.
- [x] Chapter number boxes centre the cap-height band of the number, so 1–9 and
      A–Z sit optically centred and stay independent of the selected font. The
      former manual 8 pt downward shift and its variable baseline error are
      gone.
- [x] `term` is bold italic, and `important` uses the class bar widths/colours.

Publishing:

- [x] README code fence is terminated.
- [x] Manifest excludes repository-only Markdown and build scripts.
- [x] Template imports the published package name, not a relative source path.
- [x] Thumbnail is a PNG of the initial title page (1191 × 1684 px, 118 KB).

## Verification

- `typst compile --root . template/main.typ` succeeds with Typst 0.15.1 and
  the declared minimum compiler 0.14.0, with no diagnostics in the default
  `font: "free"` configuration.
- An eight-case matrix (all work types, both languages, print mode, one-sided
  output, font presets, custom font dictionaries, missing metadata, and invalid
  option values) compiles without errors. Unknown user-supplied font names
  still produce Typst's own `unknown font family` warning.
- The expanded template is 26 pages and covers unnumbered chapters, nested
  bullet/enumerated/term lists, equations, small and full-width figures, short
  and long tables, three listings, two appendices, two `.bib` files, and the
  generated help page.
- Long tables break across pages and repeat their header row.
- Figure, table, and listing numbers in the body and in the back-matter lists
  agree (`4.1`, `4.2`, `2.1`, `5.2`, …), including figures inside appendices.
  Each kind keeps its own per-chapter sequence; the appendix restarts at
  `A.1` even though its heading counter also starts at 1.
- Equation numbering checked as `(1.1)`, `(1.2)`, `(2.1)`, `(A.1)`.
- Front matter gating checked: non-`ba`/`ma` types contain no declaration,
  abstract, acknowledgement, or assignment pages.
- Assignment pages supplied as `image(..., page: n)` content are placed full
  page without page numbers; passing a path panics with an explanatory message.
- Chapter number boxes measured on the 200 dpi render: number ink is vertically
  centred within 1–3 px and horizontally within ~3 px, for digits and appendix
  letters alike.
- Colour title page measured on the 200 dpi render: band ends at 197.6 mm
  (two thirds of A4), place/year at 273–276 mm, logo top edge at 31.6 mm, all
  matching page 1 of the official `manual.pdf`.
- `typst-package-check` v0.4.6 (`check .`) reports no diagnostics. It is
  installed from the `v0.4.6` git tag with
  `cargo install --git https://github.com/typst/package-check.git --tag v0.4.6 --locked`.
  v0.7.0 and v0.6.0 panic on Windows on backslashes in paths; this is an
  upstream issue.

## Remaining risks

- The default free fonts (Libertinus Serif / New Computer Modern / DejaVu Sans
  Mono) differ in metrics from Cochineal and GT America. Users with a licence
  can opt in with `font: "fas"`.
- A user-selected font that is not installed produces Typst's own font
  warning; the package cannot inspect the system font list.
- Typst has no ISO 690 alphanumeric CSL style, so the alphabetical
  bibliography options map to `iso-690-author-date`.
- The cover sheet in `cover.tex` and PDF/A export remain out of scope.

## Verification commands

```powershell
# Local package link (run once)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File auto\link.ps1

# Compile the starter document
typst compile template/main.typ

# Package validation (installed v0.4.6 on Windows;
# v0.7.0/v0.6.0 panic on backslash paths)
typst-package-check check .
```
