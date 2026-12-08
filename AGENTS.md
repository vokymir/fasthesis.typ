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
- [ ] Install `typst-package-check`, run it, and fix every finding.
- [ ] Re-verify table, figure, heading, and list fidelity against the LaTeX
      class, including long-table page breaks.
- [ ] Add bibliography to the template by default (togglable, like listings).
- [ ] Add #unnumbered-chapter() which is for example "Předmluva". Just an alias
  for #heading(...)
- [ ] Expand `template/main.typ` to demonstrate short and long tables, large
      images, all list types, multiple listings, equations, and appendices,
      multiple bibliographics etc - it could be exactly the same (or almost) as
      the original `manual.tex`.
- [ ] Add short but descriptive comments for all functions. Add a functions
  #info() which prints help to the PDF - but it has the same info in it comment.
  It should print all types of works (bc, ing, paper, ...) and how to use it,
  what is available (and a little bit of typst explanation in it also).
- [ ] Internally, use explicit naming of variables - for example modes nobggfx
  is just what? :) The input variables should be the same as in latex template,
  but the developer (me) wants to understand it.
- [ ] It should be possible to EASILY add new language - so the definitions
  mustn't be sprinkled throughout things, but centrally on one place and someone
  should be able to just add say `es = ( months = (...), default = (...))` and
  so on.
- [ ] There mustn't be any error nor warning in the typst template. Use
  defensive programming.
- [ ] Use compiler-level typst - the idiomatic and intended use.
- [ ] Don't re-declare things.
- [ ] Recompile the expanded template, inspect the PDF, and update docs.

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

Main matter:

- [x] Equations are numbered per chapter as `(1.1)`, `(A.1)`, … and reset at
      each chapter and at the start of the appendix.
- [x] Numbered section/subsection numbers use the regular heading weight; only
      the title is bold. Unnumbered headings get no empty number column.
- [x] `term` is bold italic, and `important` uses the class bar widths/colours.

Publishing:

- [x] README code fence is terminated.
- [x] Manifest excludes repository-only Markdown and build scripts.
- [x] Template imports the published package name, not a relative source path.
- [x] Thumbnail is a PNG of the initial title page (1191 × 1684 px, 102 KB).

## Verification

- `typst compile --root . template/main.typ` succeeds with Typst 0.15.1 and
  the declared minimum compiler 0.14.0. The only diagnostics are expected
  `unknown font family` warnings for the commercial fonts.
- A ten-case matrix (all work types, both languages, print mode, one-sided
  output, custom fonts, missing metadata, and invalid option values) compiles
  without errors.
- Equation numbering checked as `(1.1)`, `(1.2)`, `(2.1)`, `(A.1)`.
- Front matter gating checked: non-`ba`/`ma` types contain no declaration,
  abstract, acknowledgement, or assignment pages.
- `typst-package-check` is not installed, so the manifest was checked manually
  against the Typst Universe manifest, category, discipline, and template rules.

## Remaining risks

- Cochineal and GT America are commercial; without them Typst falls back to
  New Computer Modern / Inter / Arial / DejaVu, which changes metrics.
- Typst has no ISO 690 alphanumeric CSL style, so the alphabetical
  bibliography options map to `iso-690-author-date`.
- The cover sheet in `cover.tex` and PDF/A export remain out of scope.

## Verification commands

```powershell
# Local package link (run once)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File auto\link.ps1

# Compile the starter document
typst compile template/main.typ

# Optional package validation, if available
typst-package-check check --manifest-path typst.toml
```
