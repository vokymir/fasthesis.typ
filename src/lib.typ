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

  // Language
  let lang = if language in ("cs", "czech") {
    "cs"
  } else if language in ("en", "english") {
    "en"
  } else {
    warnings.push("Unknown `language` value `" + str(language) + "`; using `cs`.")
    "cs"
  }
  let t = labels.get(lang)

  // Work type (accept all LaTeX aliases)
  let typ = if str(work-type) in defs.work-types {
    defs.work-types.at(str(work-type))
  } else {
    warnings.push("Unknown `work-type` value `" + str(work-type) + "`; using `ba`.")
    "ba"
  }

  // Department: intentionally no default, warn when missing.
  let dept = department
  if dept == none {
    warnings.push("`department` is not set; department logo and background are omitted.")
  } else if dept not in defs.departments {
    warnings.push("Unknown `department` value `" + str(dept) + "`; logo and background are omitted.")
    dept = none
  }

  // Finalisation mode
  let render-mode = if str(mode) in defs.modes {
    defs.modes.at(str(mode))
  } else {
    warnings.push("Unknown `mode` value `" + str(mode) + "`; using `pdf`.")
    "pdf"
  }

  // Sex (only affects Czech declaration wording)
  let author-sex = if str(sex) in defs.sexes {
    defs.sexes.at(str(sex))
  } else {
    warnings.push("Unknown `sex` value `" + str(sex) + "`; using `he`.")
    "he"
  }

  // Bibliography style
  let bib-style = if str(bibliography-style) in defs.bibliography-styles {
    str(bibliography-style)
  } else {
    warnings.push("Unknown `bibliography-style` value `" + str(bibliography-style) + "`; using `iso690alph`.")
    "iso690alph"
  }

  // Fonts
  let fonts = defs.font-list(font)

  // Title and author
  let doc-title = if title == none { t.at("missing-title") } else { title }
  let author-data = defs.author-parts(author, lang)
  let supervisor-name = if supervisor == none { t.at("supervisor-default") } else { supervisor }
  let supervisor-label = if typ == "bpr" { t.at("supervisor-project") } else { t.supervisor }
  let spec = if work-type-spec == none { t.types.at(typ) } else { work-type-spec }

  // Date
  let date-data = defs.date-parts(date, lang)

  // Keywords (accept a string with commas or an array)
  let keyword-list = if type(keywords) == str {
    keywords.split(",").map(k => k.trim()).filter(k => k != "")
  } else {
    keywords
  }

  // Abstract secondary label defaults to the opposite language label.
  let secondary-label = if abstract-secondary-label == none {
    t.at("abstract-secondary")
  } else {
    abstract-secondary-label
  }

  let data = (
    lang: lang,
    department: dept,
    work-type: typ,
    sex: author-sex,
    mode: render-mode,
    two-sided: two-sided,
    show-background: show-background and render-mode != "prn" and render-mode != "nobggfx",
    fonts: fonts,
    bibliography-style: bib-style,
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
    work-type-spec: spec,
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
  lists.set-language(lang)
  helpers.set-mode(render-mode)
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
  body
}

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
