// Typography that is attached to Typst's basic syntax with set/show rules.

#import "defs.typ": accent-color, band-color, bibliography-styles, colors
#import "labels.typ"

// Page on which the first appendix starts. Figures on later pages use letter
// chapter numbers; figures before it keep decimal numbers in the back-matter
// lists even after the appendix has been typeset.
#let appendix-start-page = state("unofficial-fasthesis-appendix-start", none)

// Return the last item of an array, or `none` when it is empty.
#let _last-or-none(values) = if values.len() == 0 { none } else { values.last() }

// Format a heading number at its own location. Unnumbered headings get "".
#let _heading-number(it) = context {
  if it.numbering == none or it.location() == none {
    ""
  } else {
    numbering(it.numbering, ..counter(heading).at(it.location()))
  }
}

// Memoir numbers figures, tables, and listings per chapter (or appendix), while
// Typst counts each kind globally. `n` is the position within the kind, so the
// target identifies the chapter and the ordinal is counted again per chapter.
// The element is queried by its counter (not located with `here()`) so the
// number stays correct inside the back-matter lists, where `here()` points at
// the list itself.
#let _figure-number(n, kind: image) = context {
  let elements = query(figure.where(kind: kind)).filter(figure => figure.numbering != none)
  let target = elements.at(n - 1, default: none)
  let target-page = if target == none { here().page() } else { target.location().page() }
  let chapter = if target == none {
    counter(heading).at(here()).first()
  } else {
    counter(heading).at(target.location()).first()
  }
  let start = appendix-start-page.get()
  let in-appendix = start != none and target-page >= start
  // Appendix chapters restart the heading counter, so chapter 1 appears both
  // before and inside the appendix. The appendix start page separates them.
  let same-part(location) = if start == none {
    true
  } else if in-appendix {
    location.page() >= start
  } else {
    location.page() < start
  }
  let index = if target == none {
    n
  } else {
    elements.slice(0, n).filter(figure =>
      same-part(figure.location())
      and counter(heading).at(figure.location()).first() == chapter
    ).len()
  }
  if in-appendix {
    numbering("A.1", chapter, index)
  } else {
    numbering("1.1", chapter, index)
  }
}

// Memoir numbers equations per chapter (and per appendix letter).
#let equation-numbering(letter: false) = equation => context {
  numbering(
    if letter { "(A.1)" } else { "(1.1)" },
    counter(heading).at(here()).first(),
    equation,
  )
}

// Running head: chapter on even pages, section on odd pages (two-sided).
#let _header(data) = context {
  let page-no = counter(page).get().first()
  let odd = calc.rem(page-no, 2) == 1
  let headings = query(selector(heading))
  let page-of(heading) = counter(page).at(heading.location()).first()
  // Chapter openings use the plain page style: number only, no running head.
  if headings.any(h => h.level == 1 and page-of(h) == page-no) {
    return none
  }
  // Running heads reflect the last mark on or before the current page, so a
  // section starting at the top of the page already appears in its header.
  let marks = headings.filter(h =>
    page-of(h) <= page-no and (h.numbering != none or h.level == 1)
  )
  let selected = if data.two-sided and not odd {
    _last-or-none(marks.filter(h => h.level == 1))
  } else {
    _last-or-none(marks.filter(h => h.level >= 2 or (h.level == 1 and h.numbering == none)))
  }
  let align-right = if data.two-sided { odd } else { true }
  align(if align-right { right } else { left })[
    #set text(size: 8pt, style: "italic", font: data.fonts.heading)
    #if selected != none [
      #if selected.numbering != none [#_heading-number(selected) ]
      #selected.body
    ]
    #line(length: 61.8%, stroke: (if data.output-mode == "prn" { 1pt } else { 3pt }) + accent-color(data))
  ]
}

// Outer page number, mirrored on two-sided documents.
#let _footer(data) = context {
  let odd = calc.rem(counter(page).get().first(), 2) == 1
  let side = if data.two-sided { if odd { right } else { left } } else { right }
  align(side)[
    #set text(size: 9pt, font: data.fonts.heading)
    #counter(page).display()
  ]
}

// Section/subsection heading: regular-weight number, bold title.
#let _subheading(it, size, data) = context {
  let num = _heading-number(it)
  block(above: 1.2em, below: 1.5em)[
    #set par(justify: false)
    #if num == "" [
      #text(size: size, weight: "bold", fill: accent-color(data), font: data.fonts.heading)[#it.body]
    ] else [
      #grid(
        columns: (auto, 1fr),
        gutter: 0.618em,
        align: horizon,
        [#text(size: size, fill: accent-color(data), font: data.fonts.heading)[#num]],
        [#text(size: size, weight: "bold", fill: accent-color(data), font: data.fonts.heading)[#it.body]],
      )
    ]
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
  set text(font: data.fonts.body, size: 12pt, lang: data.language)
  set par(justify: true, leading: 0.65em, spacing: 0.65em)
  set heading(numbering: "1.1.1.1.1")

  show heading.where(level: 1): it => {
    // Memoir resets equation numbers at each numbered chapter.
    if it.numbering != none {
      counter(math.equation).update(0)
    }
    context {
      let num = _heading-number(it)
      // Chapters (and chapter-like contents lists) open a new page and start
      // below the top margin, as in the memoir-based LaTeX class.
      pagebreak(weak: true)
      v(3.15em)
      set par(justify: false)
      if it.numbering == none {
        // Without the number box the block is shorter; keep the title on the
        // same baseline as a numbered chapter.
        v(1em)
        block(above: 0pt, below: 1.5em)[
          #text(size: 30pt, weight: "bold", fill: accent-color(data), font: data.fonts.heading)[#it.body]
        ]
      } else {
        block(above: 0pt, below: 1.5em)[
          #grid(
            columns: (auto, 1fr, auto),
            gutter: 1em,
            align: horizon,
            [#text(size: 30pt, weight: "bold", fill: accent-color(data), font: data.fonts.heading)[#it.body]],
            [#line(length: 100%, stroke: (if data.output-mode == "prn" { 1pt } else { 2pt }) + accent-color(data))],
            [#box(width: 27mm, inset: 4mm, fill: accent-color(data))[
                #align(center + horizon)[
                  #text(
                    size: 52pt,
                    fill: white,
                    font: data.fonts.heading,
                    weight: "bold",
                    top-edge: "cap-height",
                    bottom-edge: "baseline",
                  )[#num]
                ]
              ]],
          )
        ]
      }
      v(1.6em)
    }
  }
  show heading.where(level: 2): it => _subheading(it, 21pt, data)
  show heading.where(level: 3): it => _subheading(it, 17pt, data)
  show heading.where(level: 4): it => _subheading(it, 14pt, data)
  // The class implements \paragraph as a bold inline title followed by a dot.
  show heading.where(level: 5): it => [
    #set text(size: 12pt, font: data.fonts.heading, fill: accent-color(data))
    #strong(it.body)#text(fill: accent-color(data))[.] #h(1em)
  ]

  show math.equation: set block(breakable: true)
  set math.equation(numbering: equation-numbering())

  set figure(numbering: _figure-number)
  show figure.where(kind: table): set figure(numbering: _figure-number.with(kind: table))
  show figure.where(kind: "listing"): set figure(numbering: _figure-number.with(kind: "listing"))
  show figure: set block(breakable: true)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure.caption(position: bottom)
  show figure.where(kind: "listing"): set figure.caption(position: top)
  show figure.caption: set text(size: 10pt, font: data.fonts.body)

  // Booktabs-like horizontal rules: heavy outer rules, light row rules.
  set table(
    stroke: (
      top: 1.5pt + colors.gray,
      bottom: 1.5pt + colors.gray,
      x: none,
      y: 0.4pt + colors.gray,
    ),
    inset: (x: 6pt, y: 4pt),
    align: center,
  )
  show table: set text(size: 10pt)
  show table.header: set text(weight: "bold")

  set list(indent: 1.2em, body-indent: 0.6em)
  set enum(indent: 1.2em, body-indent: 0.6em)
  set terms(indent: 1.2em)

  show raw.where(block: true): it => {
    show raw.line: line => block(
      width: 100%,
      inset: 0pt,
      grid(
        columns: (2.2em, 1fr),
        column-gutter: 0.8em,
        align: (right + top, left + top),
        text(size: 0.75em, fill: colors.gray, font: data.fonts.mono)[#line.number],
        line.body,
      ),
    )
    block(
      width: 100%,
      inset: 8pt,
      fill: colors.gray.lighten(88%),
      stroke: 0.4pt + colors.gray,
      it,
    )
  }
  show raw: set text(font: data.fonts.mono, size: 0.92em)

  set bibliography(
    title: labels.get(data.language).bibliography,
    style: bibliography-styles.at(data.bibliography-style, default: "iso-690-author-date"),
  )
  show bibliography: set text(size: 11pt)

  body
}
