// Front matter pages mirroring the FASThesis LaTeX class.

#import "defs.typ": backgrounds, warning-box, accent-color, band-color
#import "labels.typ"

// Strings for the selected document language.
#let strings(data) = labels.get(data.language)

// Work-type label printed on the title pages.
#let type-text(data) = {
  let t = strings(data)
  if data.work-type == "oth" { data.work-type-spec } else { t.types.at(data.work-type) }
}

// Full author name without academic degrees.
#let author-name(data) = data.author.first + " " + data.author.last

// Author name with the degrees that the LaTeX class prints on the half-title
// and in the citation record.
#let author-full(data) = {
  let a = data.author
  let front = if a.front-degrees != "" { a.front-degrees + " " } else { "" }
  let behind = if a.behind-degrees != "" { ", " + a.behind-degrees } else { "" }
  front + a.first + " " + a.last + behind
}

// Department logo, optionally forced to the black variant.
#let logo(data, black: false) = {
  if data.department == none {
    none
  } else {
    let variant = if black or data.output-mode == "prn" { "black" } else { "cmyk" }
    let code = if data.language == "en" { "en" } else { "cz" }
    image("../assets/" + data.department + "-" + variant + "-" + code + ".svg", height: 25.2mm)
  }
}

// Full-page department background for the colour title page.
#let background(data) = {
  if data.show-background and data.department != none {
    let name = backgrounds.at(data.department, default: none)
    if name != none {
      image("../assets/" + name, width: 210mm, height: 297mm, fit: "cover")
    }
  }
}

// Visible warnings collected while resolving the thesis arguments.
#let warning-block(data) = warning-box(data.warnings, data.language)

// Front-matter footer with parenthesised roman page numbers.
#let roman-footer(data) = context {
  let odd = calc.rem(counter(page).get().first(), 2) == 1
  let side = if data.two-sided { if odd { right } else { left } } else { right }
  align(side)[
    #set text(size: 9pt, font: data.fonts.heading)
    #counter(page).display("(i)")
  ]
}

// Front-matter section title (21 pt, bold, accent colour).
#let section-title(data, body) = block(above: 1.2em, below: 2.4em)[
  #set par(justify: false)
  #text(size: 21pt, weight: "bold", fill: accent-color(data), font: data.fonts.heading)[#body]
]

// Front-matter subsection title used for the keywords line.
#let subsection-title(data, body) = block(above: 1.2em, below: 2.4em)[
  #set par(justify: false)
  #text(size: 17pt, weight: "bold", fill: accent-color(data), font: data.fonts.heading)[#body]
]

// Colour title page with the department background and logo. The geometry
// follows the LaTeX class: the title band ends two thirds down the page, the
// type label sits just above it, the title block is centred in the band, the
// place and year sit 77 mm below the band, and the logo is at the top left.
#let title-page(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: 0mm,
    numbering: none,
    footer: none,
    background: background(data),
  )[
    #set text(font: data.fonts.heading)
    #context {
      let title-matter = block(width: 136mm)[
        #set text(fill: white)
        #text(size: 28pt, weight: "bold")[#data.title] \
        #v(18pt)
        #text(size: 21pt)[#author-name(data)]
      ]
      let title-height = measure(title-matter).height
      // The class draws a band of 2.6 times the title box height. A parbox is
      // centred on its reference line, so that height is half the visible box.
      let band-height = 1.3 * title-height
      let band-top = 0.666 * 297mm - band-height
      place(top + left, dy: band-top)[
        #box(width: 210mm, height: band-height, fill: band-color(data))
      ]
      place(top + left, dx: 37mm, dy: band-top + (band-height - title-height) / 2)[#title-matter]
      let type-label = text(size: 25pt, weight: "bold", fill: band-color(data))[#type-text(data)]
      place(
        top + left,
        dx: 37mm,
        dy: band-top - 1.8 * 14.4pt - measure(type-label).height / 2,
      )[#type-label]
      place(top + left, dx: 37mm, dy: 0.666 * 297mm + 77mm)[
        #text(size: 12pt, weight: "bold", fill: band-color(data))[#upper(t.place) #data.date.year]
      ]
      place(top + left, dx: 37mm, dy: 31.6mm)[#logo(data)]
    }
  ]
}

// Black-and-white half-title page. It repeats the title-page geometry without
// the colour band and adds the supervisor block below the title.
#let bastard-title(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: 0mm,
    numbering: none,
    footer: none,
  )[
    #set text(font: data.fonts.heading)
    #context {
      if data.warnings.len() > 0 {
        place(top + left, dx: 37mm, dy: 20mm)[#block(width: 136mm)[#warning-block(data)]]
      }
      let title-matter = block(width: 136mm)[
        #text(size: 28pt, weight: "bold")[#data.title] \
        #v(18pt)
        #text(size: 21pt)[#author-full(data)]
      ]
      let title-height = measure(title-matter).height
      let band-height = 1.3 * title-height
      let band-top = 0.666 * 297mm - band-height
      place(top + left, dx: 37mm, dy: band-top + (band-height - title-height) / 2)[#title-matter]
      let type-label = text(size: 25pt, weight: "bold")[#type-text(data)]
      place(
        top + left,
        dx: 37mm,
        dy: band-top - 1.8 * 14.4pt - measure(type-label).height / 2,
      )[#type-label]
      if data.work-type not in ("sem", "hab", "oth") {
        let supervisor-block = block(width: 136mm)[
          #set par(justify: false)
          #text(size: 14pt, weight: "bold")[#data.supervisor-label] \
          #v(0.14em)
          #text(size: 14pt)[#data.supervisor]
        ]
        place(
          top + left,
          dx: 37mm,
          dy: 0.666 * 297mm + 33mm - measure(supervisor-block).height / 2,
        )[#supervisor-block]
      }
      place(top + left, dx: 37mm, dy: 0.666 * 297mm + 77mm)[
        #text(size: 12pt, weight: "bold")[#upper(t.place) #data.date.year]
      ]
      place(top + left, dx: 37mm, dy: 31.6mm)[#logo(data, black: true)]
    }
  ]
}

// Citation record printed on the copyright page. The supervisor is part of
// the same paragraph, exactly as in the LaTeX class.
#let citation-record(data) = {
  let t = strings(data)
  let typ = type-text(data)
  let dept = if data.department != none { t.departments.at(data.department) } else { "" }
  let supervisor = if data.work-type not in ("sem", "hab", "oth") {
    let dot = if not str(data.supervisor).ends-with(".") { "." } else { "" }
    " " + data.supervisor-label + " " + data.supervisor + dot
  } else { "" }
  [#upper(data.author.last), #data.author.first. #emph[#data.title]. #t.place, #data.date.year. #typ. #t.university, #t.faculty, #dept.#supervisor]
}

// Copyright and citation page.
#let copyright-page(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
    numbering: none,
    footer: none,
  )[
    #if not data.show-bastard [#warning-block(data)]
    // The class starts the notice at half the text height.
    #v(0.5 * (297mm - 33mm - 40mm) + 2mm)
    #if data.language == "cs" [
      © #author-name(data), #data.date.year \
    ] else [
      © #data.date.year #author-name(data) \
    ]
    #v(16pt)
    #t.copyright-disclaimer
    #v(35pt)
    #text(weight: "bold")[#t.citation-label] \
    #citation-record(data)
  ]
}

// Placeholder or supplied assignment page. The page must be passed as content
// (for example `image("zadani.pdf", page: 1)`) because Typst resolves a path
// inside this package against the package directory, not the user's project.
#let assignment-page(data, front: true) = {
  let t = strings(data)
  let src = if front { data.assignment-front } else { data.assignment-back }
  let fallback = if front { t.assignment-front } else { t.assignment-back }
  if src != none and type(src) in (str, path) {
    panic("assignment-front/assignment-back must be content created in your document, e.g. image(\"zadani.pdf\", page: 1)")
  }
  if src != none {
    page(
      paper: "a4",
      margin: 0mm,
      numbering: none,
      footer: none,
    )[
      #show image: set image(width: 100%, height: 100%, fit: "contain")
      #src
    ]
  } else {
    page(
      paper: "a4",
      margin: (x: 37mm, top: 33mm, bottom: 40mm),
      numbering: none,
      footer: none,
    )[
      #set par(justify: false)
      #v(0.5 * (297mm - 33mm - 40mm))
      #text(size: 12pt)[#fallback]
    ]
  }
}

// Author declaration with gendered Czech wording and signature line.
#let declaration-page(data) = {
  let t = strings(data)
  let typ = t.type-acc.at(data.work-type)
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
    numbering: "(i)",
    footer: roman-footer(data),
    footer-descent: 25%,
  )[
    #section-title(data, t.at("declaration-label"))
    #if data.language == "cs" [
      #t.at("declaration-a") #t.determiner.at(data.work-type) #typ #t.wrote.at(data.sex) #t.at("declaration-b")
    ] else [
      #t.at("declaration-a") #t.determiner.at(data.work-type) #typ #t.at("declaration-b")
    ]
    #v(0.6em)
    #t.at("declaration-c")
    #if data.aux-declaration != none [
      #v(0.6em)
      #data.aux-declaration
    ]
    #v(2em)
    #t.at("signature-place")#if data.language == "en" [,] #t.at("signature-prefix") #data.date.day#if data.language == "cs" [.] #data.date.month #data.date.year
    #v(7.3em)
    #align(right)[
      #box(width: 75mm)[
        #line(length: 100%, stroke: (thickness: 0.5pt, dash: "dotted"))
        #align(center)[#author-name(data)]
      ]
    ]
    #if data.trademark [
      // The class leaves 92 mm below the signature (55 mm when an extra
      // declaration paragraph is present). Clamp the gap so the statement
      // always stays on the declaration page.
      #context {
        let remaining = 297mm - 40mm - here().position().y - measure(block(width: 136mm)[#t.trademark]).height
        let wanted = if data.aux-declaration != none { 55mm } else { 92mm }
        let gap = if remaining < 0pt { 0pt } else if remaining < wanted { remaining } else { wanted }
        v(gap)
      }
      #t.trademark
    ]
  ]
}

// Primary and secondary abstracts followed by keywords.
#let abstract-page(data) = {
  let t = strings(data)
  let primary = if data.abstract-primary != none {
    data.abstract-primary
  } else {
    text(style: "italic")[#t.at("abstract-missing")]
  }
  let secondary = if data.abstract-secondary != none {
    data.abstract-secondary
  } else {
    text(style: "italic")[#t.at("abstract-missing-secondary")]
  }
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
    numbering: "(i)",
    footer: roman-footer(data),
    footer-descent: 25%,
  )[
    #section-title(data, t.at("abstract-primary"))
    #primary
    #v(3.5em)
    #section-title(data, data.at("abstract-secondary-label"))
    #secondary
    #v(3.5em)
    #subsection-title(data, t.keywords)
    #if data.keywords.len() > 0 {
      data.keywords.join(" • ")
    } else {
      text(style: "italic")[#t.at("keywords-missing")]
    }
  ]
}

// Optional acknowledgement page.
#let acknowledgement-page(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
    numbering: "(i)",
    footer: roman-footer(data),
    footer-descent: 25%,
  )[
    #section-title(data, t.acknowledgement)
    #data.acknowledgement
    #v(3em)
  ]
}

// Extra user-supplied front matter.
#let aux-page(data) = {
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
    numbering: "(i)",
    footer: roman-footer(data),
    footer-descent: 25%,
  )[#data.aux-frontmatter]
}

// Warning page used when no other front-matter page would show the warnings.
#let warning-only-page(data) = {
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
    numbering: none,
    footer: none,
  )[#warning-block(data)]
}

// Generate the complete front matter in the order required by the work type.
// Mirrors \frontpages: sem/oth get no declaration/abstract/acknowledgement;
// bpr/rig/phd/hab get declaration/abstract/acknowledgement but no assignment;
// ba/ma get both assignment pages and declaration/abstract/acknowledgement.
#let generate(data) = {
  let has-declaration = data.work-type not in ("sem", "oth")
  let has-assignment = data.work-type in ("ba", "ma")

  set text(font: data.fonts.body, size: 12pt, lang: data.language)
  set par(justify: true, leading: 0.65em, spacing: 0.65em)

  if data.warnings.len() > 0 and not data.show-bastard and not data.show-copyright {
    warning-only-page(data)
  }

  title-page(data)
  if data.show-bastard { bastard-title(data) }
  if data.show-copyright { copyright-page(data) }
  if has-assignment {
    assignment-page(data, front: true)
    assignment-page(data, front: false)
  }
  if has-declaration {
    // The class resets the page counter here, so the declaration is page (i).
    counter(page).update(1)
    declaration-page(data)
    abstract-page(data)
    if data.acknowledgement != none { acknowledgement-page(data) }
  }
  if data.aux-frontmatter != none { aux-page(data) }
}
