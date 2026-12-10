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

- [x] Read all root `.md` files and inspect repository state.
- [x] Download/extract official FASThesis LaTeX source (`fasthesis.cls`, manuals).
- [x] Compare LaTeX class/manual against Typst implementation (ground truth).
- [x] Fix compile blocker in working tree: declaration trademark gap used
      `calc.max/min` in a context that produced `cannot join length with content`;
      replaced with explicit length clamp (`src/frontmatter.typ`).
- [x] Fix front-matter gating to match LaTeX `\frontpages`: assignment pages only
      for `ba`/`ma`; declaration/abstract/acknowledgement for all except `sem`
      and `oth` (so `bpr`/`rig`/`phd`/`hab` included). (`src/frontmatter.typ`)
- [x] Add code-listing line numbers in block raw show rule (LaTeX `listings` uses
      `numbers=left`, gray small number style). (`src/styles.typ`)
- [x] Add `zcu` font preset alias (same as `fas`) and keep custom font
      name/array/dict support for user-supplied fonts. (`src/defs.typ`, README)
- [x] Confirm language extensibility is centralized in `src/labels.typ` (one
      dictionary + optional alias) and documented.
- [x] Compile template with Typst (`typst compile --root . template/main.typ`).
- [ ] Install/run `typst-package-check` (template checker). Blocked on this
      machine: no `cargo`/rustup, no prebuilt v0.4.6 Windows asset found via
      GitHub API; v0.7.0/v0.6.0 known to panic on Windows paths.
- [ ] Table "continues on next page / continued from previous page" notice.
      LaTeX longtable uses endfoot/endhead text. Typst 0.15 `table.footer`
      cannot express "only on non-final broken pages" cleanly (repeat shows on
      last page; non-repeat shows only last). Needs a safe Typst pattern/manual
      workaround; not faked.
- [x] Update README/AGENTS with decisions and current status.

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
