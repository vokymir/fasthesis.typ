// Typography that is attached to Typst's basic syntax with set/show rules.

#import "defs.typ": colors, bibliography-styles
#import "labels.typ"

#let accent(data) = if data.mode == "prn" { black } else { colors.fas-dark }
#let band(data) = if data.mode == "prn" { black } else { colors.fas }

#let _last-or-none(values) = if values.len() == 0 { none } else { values.last() }

#let _header(data) = context {
  let page-no = counter(page).get().first()
  let odd = calc.rem(page-no, 2) == 1
  let marks = query(selector(heading).before(here())).filter(h => h.numbering != none)
  let selected = if data.two-sided and not odd {
    _last-or-none(marks.filter(h => h.level == 1))
  } else {
    _last-or-none(marks.filter(h => h.level >= 2))
  }
  let align-right = if data.two-sided { odd } else { true }
  align(if align-right { right } else { left })[
    #set text(size: 8pt, style: "italic", font: data.fonts.heading)
    #if selected != none [#selected.body]
    #line(length: 61.8%, stroke: (if data.mode == "prn" { 1pt } else { 3pt }) + accent(data))
  ]
}

#let _footer(data) = context {
  let odd = calc.rem(counter(page).get().first(), 2) == 1
  let side = if data.two-sided { if odd { right } else { left } } else { right }
  align(side)[
    #set text(size: 9pt, font: data.fonts.heading)
    #counter(page).display()
  ]
}

#let _heading-number(it) = context {
  if it.numbering == none or it.location() == none {
    ""
  } else {
    numbering(it.numbering, ..counter(heading).at(it.location()))
  }
}

#let _subheading(it, size, data) = context {
  let num = _heading-number(it)
  block(above: 1.2em, below: 0.5em)[
    #grid(
      columns: (auto, 1fr),
      gutter: 0.5em,
      [#text(size: size, fill: accent(data), font: data.fonts.heading)[#num]],
      [#text(size: size, weight: "bold", fill: accent(data), font: data.fonts.heading)[#it.body]],
    )
  ]
}

// Set and show rules only affect content inside the block that declares them.
// Consequently this must wrap the document body instead of just declaring the
// rules and returning — otherwise every rule below is silently discarded.
#let apply(data, body) = {
  set page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
    numbering: "1",
    header: _header(data),
    footer: _footer(data),
    header-ascent: 25%,
    footer-descent: 25%,
  )
  set text(font: data.fonts.body, size: 12pt, lang: data.lang)
  set par(justify: true, leading: 0.65em, spacing: 0.65em)
  set heading(numbering: "1.1.1.1.1")

  show heading.where(level: 1): it => context {
    let num = _heading-number(it)
    // Chapters (and unnumbered chapter-like matter) always open a new page.
    pagebreak(weak: true)
    block(above: 1.6em, below: 1em)[
      #if it.numbering == none [
        #text(size: 30pt, weight: "bold", fill: accent(data), font: data.fonts.heading)[#it.body]
      ] else [
        #grid(
          columns: (19mm, 1fr),
          gutter: 0.7em,
          [#box(width: 19mm, fill: accent(data), inset: 2pt)[
              #align(center + horizon)[#text(size: 38pt, fill: white, font: data.fonts.heading, weight: "bold")[#num]]
            ]],
          [#text(size: 30pt, weight: "bold", fill: accent(data), font: data.fonts.heading)[#it.body]],
        )
      ]
      #v(3pt)
      #line(length: 100%, stroke: (if data.mode == "prn" { 1pt } else { 2pt }) + accent(data))
    ]
  }
  show heading.where(level: 2): it => _subheading(it, 21pt, data)
  show heading.where(level: 3): it => _subheading(it, 17pt, data)
  show heading.where(level: 4): it => _subheading(it, 14pt, data)
  show heading.where(level: 5): it => context {
    let num = _heading-number(it)
    [#text(size: 11pt, weight: "bold", fill: accent(data), font: data.fonts.heading)[#num #it.body.] #h(0.5em)]
  }

  show math.equation: set block(breakable: true)
  set math.equation(numbering: "(1.1)")

  show figure: set block(breakable: true)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure.caption(position: bottom)
  show figure.caption: set text(size: 10pt, font: data.fonts.body)

  set table(
    stroke: (x: none, y: 0.4pt + colors.gray),
    inset: (x: 6pt, y: 4pt),
    align: center,
  )
  show table: set text(size: 10pt)

  set list(indent: 1.2em, body-indent: 0.6em)
  set enum(indent: 1.2em, body-indent: 0.6em)
  set terms(indent: 1.2em)

  show raw.where(block: true): set block(
    width: 100%,
    inset: 8pt,
    fill: colors.gray.lighten(88%),
    stroke: 0.4pt + colors.gray,
  )
  show raw: set text(font: data.fonts.mono, size: 0.92em)

  set bibliography(
    title: labels.get(data.lang).bibliography,
    style: bibliography-styles.at(data.bibliography-style, default: "iso-690-author-date"),
  )
  show bibliography: set text(size: 11pt)

  body
}
