// Public API for the unofficial-fasthesis package.
//
// Import it with:
//   #import "@preview/unofficial-fasthesis:0.1.0": thesis
// and wrap your document with:
//   #show: thesis.with(title: [...], author: (...), department: "kiv")

#import "defs.typ"
#import "labels.typ"
#import "frontmatter.typ"
#import "styles.typ"
#import "lists.typ"
#import "helpers.typ"
#import "info.typ" as help


// Set up the whole qualification thesis. Ordinary Typst syntax in `body` is
// styled by the package; see README.md for the full argument reference.
// Pass assignment pages as content made in your document, for example
// `assignment-front: image("zadani.pdf", page: 1)`.
#let thesis(
  title: none,
  author: none,
  department: none,
  work-type: "ba",
  language: "cs",
  sex: "he",
  mode: "pdf",
  two-sided: true,
  bibliography-style: "iso690alph",
  font: none,
  supervisor: none,
  date: none,
  abstract: none,
  abstract-secondary: none,
  abstract-secondary-label: none,
  keywords: (),
  acknowledgement: none,
  aux-declaration: none,
  aux-frontmatter: none,
  work-type-spec: none,
  show-bastard: true,
  show-copyright: true,
  trademark: true,
  assignment-front: none,
  assignment-back: none,
  show-background: true,
  table-of-contents: true,
  list-of-figures: true,
  list-of-tables: true,
  list-of-listings: true,
  toc-depth: 3,
  body,
) = {
  let warnings = ()

  // Language: resolve accepted aliases and keep a complete string table.
  let resolved-language = labels.resolve(language)
  if resolved-language == none {
    warnings.push("Unknown `language` value `" + str(language) + "`; using `cs`.")
    resolved-language = "cs"
  }
  let strings = labels.get(resolved-language)

  // Work type: accept the LaTeX aliases and map them to one canonical code.
  let resolved-work-type = if str(work-type) in defs.work-types {
    defs.work-types.at(str(work-type))
  } else {
    warnings.push("Unknown `work-type` value `" + str(work-type) + "`; using `ba`.")
    "ba"
  }

  // Department: intentionally no default, warn when missing.
  let resolved-department = department
  if resolved-department == none {
    warnings.push("`department` is not set; department logo and background are omitted.")
  } else if resolved-department not in defs.departments {
    warnings.push("Unknown `department` value `" + str(resolved-department) + "`; logo and background are omitted.")
    resolved-department = none
  }

  // Output mode: `pdf` (colour), `prn` (black only), `nobggfx` (no background).
  let resolved-mode = if str(mode) in defs.modes {
    defs.modes.at(str(mode))
  } else {
    warnings.push("Unknown `mode` value `" + str(mode) + "`; using `pdf`.")
    "pdf"
  }

  // Sex only affects the Czech declaration wording.
  let author-sex = if str(sex) in defs.sexes {
    defs.sexes.at(str(sex))
  } else {
    warnings.push("Unknown `sex` value `" + str(sex) + "`; using `he`.")
    "he"
  }

  // Bibliography style: keep the LaTeX option name, map it to a CSL style.
  let resolved-bibliography-style = if str(bibliography-style) in defs.bibliography-styles {
    str(bibliography-style)
  } else {
    warnings.push("Unknown `bibliography-style` value `" + str(bibliography-style) + "`; using `iso690alph`.")
    "iso690alph"
  }

  // A bibliography is not inserted automatically: paths passed to a package
  // function resolve relative to the package, not to the user's document.
  // Put #bibliography(...) in the body where it belongs.

  let fonts = defs.font-list(font)
  let doc-title = if title == none { strings.at("missing-title") } else { title }
  let author-data = defs.author-parts(author, resolved-language)
  let supervisor-name = if supervisor == none { strings.at("supervisor-default") } else { supervisor }
  let supervisor-label = if resolved-work-type == "bpr" {
    strings.at("supervisor-project")
  } else {
    strings.supervisor
  }
  let work-type-label = if work-type-spec == none {
    strings.types.at(resolved-work-type)
  } else {
    work-type-spec
  }
  let date-data = defs.date-parts(date, resolved-language)

  // Keywords accept a comma-separated string or an array.
  let keyword-list = if type(keywords) == str {
    keywords.split(",").map(keyword => keyword.trim()).filter(keyword => keyword != "")
  } else {
    keywords
  }

  // The secondary abstract label defaults to the other language's label.
  let secondary-label = if abstract-secondary-label == none {
    strings.at("abstract-secondary")
  } else {
    abstract-secondary-label
  }

  let data = (
    language: resolved-language,
    department: resolved-department,
    work-type: resolved-work-type,
    sex: author-sex,
    output-mode: resolved-mode,
    two-sided: two-sided,
    show-background: show-background and resolved-mode != "prn" and resolved-mode != "nobggfx",
    fonts: fonts,
    bibliography-style: resolved-bibliography-style,
    title: doc-title,
    author: author-data,
    supervisor: supervisor-name,
    supervisor-label: supervisor-label,
    date: date-data,
    abstract-primary: abstract,
    abstract-secondary: abstract-secondary,
    abstract-secondary-label: secondary-label,
    keywords: keyword-list,
    acknowledgement: acknowledgement,
    aux-declaration: aux-declaration,
    aux-frontmatter: aux-frontmatter,
    work-type-spec: work-type-label,
    show-bastard: show-bastard,
    show-copyright: show-copyright,
    trademark: trademark,
    assignment-front: assignment-front,
    assignment-back: assignment-back,
    warnings: warnings,
  )

  // PDF metadata
  set document(
    title: doc-title,
    author: author-data.first + " " + author-data.last,
    keywords: if keyword-list.len() > 0 { keyword-list.join(", ") } else { "" },
  )

  // Front matter uses lowercase roman numerals in parentheses.
  set page(numbering: "(i)")
  frontmatter.generate(data)

  // Main matter restarts at 1 with Arabic numerals. Styles must wrap the body:
  // set/show rules declared in a helper only affect content inside that helper.
  set page(numbering: "1")
  lists.set-language(resolved-language)
  helpers.set-mode(resolved-mode)
  helpers.set-mono-font(fonts.mono)
  styles.apply(data)[
    #counter(page).update(1)
    // Front matter headings are unnumbered but still step the heading counter.
    #counter(heading).update(0)
    #if table-of-contents [ #lists.contents(depth: toc-depth) ]
    #body
    // The class puts the three lists in the back matter, after the bibliography.
    #if list-of-figures [ #lists.figures() ]
    #if list-of-tables [ #lists.tables() ]
    #if list-of-listings [ #lists.listings() ]
  ]
}

// Mirrors the LaTeX \appendix command: chapter numbers become A, B, C, …
// and the heading styles already attached by thesis keep applying.
#let appendix(body) = {
  set heading(numbering: "A.1.1.1.1")
  set math.equation(numbering: styles.equation-numbering(letter: true))
  counter(heading).update(0)
  counter(math.equation).update(0)
  pagebreak(weak: true)
  context styles.appendix-start-page.update(here().page())
  body
}

// Alias for an unnumbered first-level heading, e.g. a foreword. It is listed
// in the contents but has no chapter number.
#let unnumbered-chapter(body, outlined: true) = heading(
  level: 1,
  numbering: none,
  outlined: outlined,
  body,
)

// Print a short help page in the document. The same information is kept in
// the source comments and in README.md.
#let info(language: auto) = help.info(language: language)

// Re-export the lists so they can also be placed manually at a custom spot.
#let contents = lists.contents
#let list-of-figures = lists.figures
#let list-of-tables = lists.tables
#let list-of-listings = lists.listings

// Re-export the semantic helpers.
#let important = helpers.important
#let term = helpers.term
#let filename = helpers.filename
#let command = helpers.command

// Re-export useful constants for advanced users.
#let colors = defs.colors
#let departments = defs.departments
#let work-types = defs.work-types
