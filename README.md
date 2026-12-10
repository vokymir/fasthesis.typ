# unofficial-fasthesis

A Typst package that mirrors the [FASThesis](https://amos.fav.zcu.cz/FASThesis/)
LaTeX class used by the Faculty of Applied Sciences (FAS) of the University of
West Bohemia (UWB). It typesets Czech and English qualification theses with the
official page geometry, colours, headings, and front matter, while attaching
its styles to ordinary Typst syntax through `set` and `show` rules.

This is an **unofficial** package: it is neither maintained nor endorsed by
FAS/UWB. Always check the current faculty requirements before submitting.

## Quick start

```typst
#import "@preview/unofficial-fasthesis:0.1.0": thesis

#show: thesis.with(
  title: "My thesis title",
  author: (
    first: "Jan",
    last: "Novák",
    front-degrees: "Bc.",
    behind-degrees: "",
  ),
  department: "kiv",
  work-type: "bc",
  language: "cs",
  supervisor: "doc. Ing. Karel Jestřáb, Ph.D.",
  date: datetime(day: 31, month: 12, year: 2026),
  abstract: [Czech abstract...],
  abstract-secondary: [English abstract...],
  keywords: ("keyword one", "keyword two"),
)

= Introduction

Write your thesis using normal Typst syntax: `=`, `==`, lists, figures,
tables, equations, citations, and so on. The template styles them for you.
```

The `template/` directory contains a complete starter document. Run it with:

```sh
typst compile template/main.typ
```

## Show-rule approach

`#show: thesis.with(...)` applies a single show rule to the whole document.
Inside it the package:

- sets A4 page geometry (37 mm left/right, 33 mm top, 40 mm bottom), 12 pt
  body text, 1.1 line spacing, justified paragraphs, and Czech or English
  hyphenation;
- styles headings (levels 1–5), figures, tables, code blocks, lists, and
  equations with the FAS visual identity;
- generates the front matter pages in the order required by the work type;
- switches front matter to roman page numbers `(i)`, `(ii)`, … and restarts
  Arabic numbering at `1` for the main matter;
- generates the table of contents before the body and the lists of figures,
  tables and listings after the bibliography.

You can still override any Typst setting *after* the show rule, e.g.
`#set text(size: 11pt)` or `#set heading(numbering: "1.1")`.

## Arguments

All arguments are named and optional. The only positional argument is the
document body, which is supplied automatically by `#show:`.

| Argument | Type | Default | Meaning |
| --- | --- | --- | --- |
| `title` | str or content | `[Název práce]` / `[Thesis title]` | Thesis title |
| `author` | dictionary or str | `[Autor]` | `first`, `last`, `front-degrees`, `behind-degrees`; a plain string is split into first and last name |
| `department` | str | *none* (warning) | One of `kfy`, `kgm`, `kiv`, `kky`, `kma`, `kme` |
| `work-type` | str | `"ba"` | Work type; LaTeX aliases are accepted (see below) |
| `language` | str | `"cs"` | `"cs"`/`"czech"` or `"en"`/`"english"` |
| `sex` | str | `"he"` | `"he"`/`"she"` (only affects Czech declaration wording) |
| `mode` | str | `"pdf"` | `"pdf"` (colour + background), `"prn"` (black only), `"nobggfx"` (colour, no background) |
| `two-sided` | bool | `true` | Mirror running heads/footers for even and odd pages |
| `bibliography-style` | str | `"iso690alph"` | `iso690alph`, `iso690auyr`, `iso690numb`, `ftalph` (Typst has no alphanumeric ISO 690 CSL style, so the alphabetical options use author-date) |
| `font` | str, array, or dictionary | see *Fonts* | Override body, heading, or monospace font |
| `supervisor` | str | `neuveden.` / `not specified.` | Supervisor name |
| `date` | datetime | today | Date used on title pages and declaration |
| `abstract` | content | none | Abstract in the thesis language |
| `abstract-secondary` | content | none | Abstract in the other language |
| `abstract-secondary-label` | str | `Abstract` / `Abstrakt` | Custom heading for the secondary abstract |
| `keywords` | array or comma-separated str | `()` | Keywords rendered as `a • b • c` |
| `acknowledgement` | content | none | Acknowledgement text |
| `aux-declaration` | content | none | Extra paragraph in the author declaration (e.g. AI-use statement) |
| `aux-frontmatter` | content | none | Extra front matter page inserted after the standard ones |
| `work-type-spec` | str | type label | Custom type text, required for `work-type: "oth"` |
| `show-bastard` | bool | `true` | Show the black-and-white half-title page |
| `show-copyright` | bool | `true` | Show the copyright/citation page |
| `trademark` | bool | `true` | Append the trademark disclaimer to the declaration |
| `assignment-front`, `assignment-back` | content | none | Assignment pages, e.g. `image("zadani.pdf", page: 1)` (only for `ba`/`ma`) |
| `show-background` | bool | `true` | Use the department background on the colour title page |
| `table-of-contents` | bool | `true` | Generate the contents page before the body |
| `list-of-figures` | bool | `true` | Generate the list of figures after the bibliography |
| `list-of-tables` | bool | `true` | Generate the list of tables after the bibliography |
| `list-of-listings` | bool | `true` | Generate the list of listings after the bibliography |
| `toc-depth` | int | `3` | Heading levels included in the table of contents |

Unknown or missing values never abort compilation. They fall back to a safe
default and produce a visible *Template warnings* box in the document.

### Work types

| Value | Meaning | Aliases |
| --- | --- | --- |
| `sem` | Seminar work | — |
| `ba` | Bachelor's thesis | `bc` |
| `bpr` | Bachelor's project | — |
| `ma` | Master's thesis | `mgr`, `ing` |
| `rig` | Doctoral dissertation thesis proposal | `ddt` |
| `phd` | Doctoral dissertation | — |
| `hab` | Habilitation thesis | — |
| `oth` | Other (set `work-type-spec`) | — |

Only `ba` and `ma` include the two assignment pages. `sem` and `oth` omit the
declaration, abstract, and acknowledgement; all other types include them. This
mirrors the LaTeX `\frontpages` logic.

### Departments

| Code | Czech name | English name |
| --- | --- | --- |
| `kfy` | Katedra fyziky | Department of Physics |
| `kgm` | Katedra geomatiky | Department of Geomatics |
| `kiv` | Katedra informatiky a výpočetní techniky | Department of Computer Science and Engineering |
| `kky` | Katedra kybernetiky | Department of Cybernetics |
| `kma` | Katedra matematiky | Department of Mathematics |
| `kme` | Katedra mechaniky | Department of Mechanics |

There is intentionally no default department. Set `department:` explicitly to
avoid a warning and to get the correct logo and background.

## Structure, headings and back matter

Typst heading levels mirror the LaTeX sectioning commands:

| Typst | LaTeX | Result |
| --- | --- | --- |
| `=` | `\chapter` | Big numbered box, full-width rule, new page |
| `==` | `\section` | Numbered section |
| `===` | `\subsection` | Numbered subsection |
| `====` | `\subsubsection` | Numbered sub-subsection |
| `=====` | `\paragraph` | Small inline heading |

For an unnumbered chapter-like page, use the helper:

```typst
#unnumbered-chapter[Foreword]
```

It is an alias for `heading(level: 1, numbering: none, outlined: true)`, so it
still appears in the contents but has no chapter number.

Start the appendix by wrapping its chapters in `#appendix[...]`. This opens a
new page, resets the heading counter and switches chapter numbers to `A`, `B`,
…, just like the LaTeX `\appendix` command:

```typst
#import "@preview/unofficial-fasthesis:0.1.0": thesis, appendix

#show: thesis.with(/* ... */)

= Main chapter

#appendix[
  = First appendix
  == Details
]
```

Put `#bibliography(...)` at the end of the body. The starter template keeps it
behind a `show-bibliography` toggle and passes an array of two `.bib` files,
which Typst combines into one list. The contents page is placed before the body
and the lists of figures, tables and listings after the bibliography. To place
a list yourself, disable it in `thesis.with(...)` and call the corresponding
public function:

```typst
#import "@preview/unofficial-fasthesis:0.1.0": *

#contents()          // table of contents
#list-of-figures()
#list-of-tables()
#list-of-listings()
```

A listing is an ordinary figure with a custom kind, which makes it show up in
the list of listings:

````typst
#figure(
  kind: "listing",
  supplement: "Listing",
  caption: [Example source code],
)[
  ```typst
  #let x = 1
  ```
]
````

The package also exposes small semantic helpers from the original class:
`#important[...]` for a highlighted note with coloured side bars, `#term[...]`,
`#filename[...]` and `#command[...]` for inline text.

## Built-in help

`#info()` prints a help page with the accepted work types, main options,
available functions, and a short Typst syntax refresher. Call it inside the
document body, for example in a dedicated help chapter. The same information
is kept in the source comments, so it is available without a PDF viewer.

```typst
= Help

#info()
```

The help follows the document language. Pass `language: "en"` explicitly if
you call it before `thesis.with(...)` has selected a language.

## Fonts

The original class uses the commercial **Cochineal** and **GT America** families,
which cannot be redistributed in a Typst package. The default is therefore a
free preset that compiles on a fresh Typst installation without font warnings:

- **Body:** `Libertinus Serif`, `New Computer Modern`
- **Headings:** `New Computer Modern`, `Libertinus Serif`
- **Monospace:** `DejaVu Sans Mono`

If you have a licence for the FAS typefaces and have installed them, switch to
the matching preset:

```typst
#show: thesis.with(
  font: "fas", // or "zcu" (alias)
  // ...
)
```

`font: "fas"` / `"zcu"` lists Cochineal, GT America, and GT America Mono first
and keeps free fallbacks, so a missing family does not abort compilation. You
can also pass your own font name/path-installed family (string, array, or dict)
to replace any of the three groups individually:

```typst
#show: thesis.with(
  font: (
    body: "Libertinus Serif",
    heading: "Inter",
    mono: "DejaVu Sans Mono",
  ),
  // ...
)
```

A single string or array sets all three groups to the same font(s).

## What is mirrored

- The LaTeX class options that affect the document, with their aliases (work
  type, language, department, print mode, fonts, and bibliography style).
- Czech/English wording for every auto-generated string (university, faculty,
  departments, type labels, supervisor, declaration, abstract, keywords,
  acknowledgement, lists, and the citation record).
- Colour and print modes, including black-only logos in print mode.
- Title page, half-title page, copyright/citation page, assignment placeholders,
  declaration with gendered Czech wording, abstracts, keywords, and
  acknowledgement.
- Typography: heading sizes and colours, numbered chapter boxes, golden-ratio
  running-head rule, outer page numbers, booktabs-style tables, figure captions
  above tables and below images, and styled raw/code blocks.
- Page numbering: roman in parentheses for front matter, Arabic from `1` for
  the main matter.
- Chapter/section hierarchy, contents, appendix with lettered chapters, and
  the back-matter lists of figures, tables and listings.
- Long tables that break across pages and repeat their header row.
- The `important` callout and inline semantic helpers from the LaTeX manual.
- A generated help page (`#info()`) covering work types, options, functions,
  and basic Typst syntax.

## Out of scope

- The separate physical **hard-cover sheet** from `cover.tex` (476 × 341 mm
  with spine) is not generated. Prepare cover sheets separately.
- Assignment pages must be supplied by you as content via `assignment-front`
  and `assignment-back`; no PDFs are bundled with the package. Use
  `image("zadani.pdf", page: 1)` and `image("zadani.pdf", page: 2)` so the
  paths resolve in your own document rather than in the package directory.
- PDF/A-2b output is not enforced; use Typst's own PDF export settings if your
  faculty requires archiving metadata.

## Local testing

The package entrypoint is `src/lib.typ`; implementation lives in `src/defs.typ`,
`src/labels.typ`, `src/styles.typ`, `src/frontmatter.typ`, `src/lists.typ`, and
`src/helpers.typ`.

Documents use the public package name, so Typst must be able to resolve
`@preview/unofficial-fasthesis:0.1.0`. The scripts in `auto/` create a link
from that name to this repository inside Typst's local package directory.
Because it is a live link (junction/symlink), edits in `src/` are picked up
immediately — you only need to link once.

### 1. Link the repository (once)

**Windows — no bash and no admin rights needed:**

- double-click `auto\link.cmd`, or
- from PowerShell:
  ```powershell
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File auto\link.ps1
  ```

**Linux, macOS, Git Bash, MSYS2, Cygwin:**

```sh
bash auto/link.sh
```

Both scripts autodetect the destination:

| OS | Package directory |
| --- | --- |
| Windows | `%APPDATA%\typst\packages` (the "Package path" printed by `typst info`) |
| macOS | `~/Library/Application Support/typst/packages` |
| Linux | `${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages` |

Override it by passing a path as the first argument, or with the
`TYPST_PACKAGE_PATH` environment variable:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File auto\link.ps1 C:\custom\path
```

```sh
bash auto/link.sh /custom/path
# or: TYPST_PACKAGE_PATH=/custom/path bash auto/link.sh
```

> **Important:** the override only changes where the link is *created*. Typst
> independently chooses its package directory at compile time, so it will not
> see a custom root unless `TYPST_PACKAGE_PATH` is set for the compilation too.
> Unless you need a custom root, run the script with no argument: it uses the
> "Package path" printed by `typst info`, which is where Typst already looks.
> With a custom root, compile like this:
>
> ```powershell
> $env:TYPST_PACKAGE_PATH = 'C:\custom\path'; typst compile template/main.typ
> ```
>
> ```sh
> TYPST_PACKAGE_PATH=/custom/path typst compile template/main.typ
> ```

### 2. Import it locally

Use exactly the same import as in a published document — no path changes are
needed for local testing:

```typst
#import "@preview/unofficial-fasthesis:0.1.0": thesis

#show: thesis.with(
  title: "My thesis",
  author: "Jan Novák",
  department: "kiv",
)
```

If you do not want to link the package at all, put your test document in the
repository root and import the source directly with a relative path. Typst
forbids relative paths that escape the project root, so from a document in
`template/` you must use the linked `@preview/...` form (or pass `--root .` to
the compiler). The published `template/main.typ` always uses `@preview/...` —
typst-package-check rejects relative imports from a template into its own
package.

### 3. Compile

```sh
typst compile template/main.typ
```

If `typst` is not on your PATH, call the binary by its full path, e.g.:

```powershell
& 'C:\path\to\typst.exe' template/main.typ
```

### 4. Remove the link

When you are done, delete the link (this does **not** touch the repository):

```powershell
cmd /c rmdir "%APPDATA%\typst\packages\preview\unofficial-fasthesis\0.1.0"
```

```sh
rm -rf "${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages/preview/unofficial-fasthesis/0.1.0"
```

## License

MIT — see [LICENSE](LICENSE). Faculty logos and backgrounds remain the property
of the University of West Bohemia and are included for template use only.
