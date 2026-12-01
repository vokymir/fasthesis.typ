// Front matter pages mirroring the FASThesis LaTeX class.

#import "defs.typ": colors, backgrounds, warning-box
#import "labels.typ"

#let accent(data) = if data.mode == "prn" { black } else { colors.fas-dark }
#let band-color(data) = if data.mode == "prn" { black } else { colors.fas }

#let strings(data) = labels.get(data.lang)

#let type-text(data) = {
  let t = strings(data)
  if data.work-type == "oth" { data.work-type-spec } else { t.types.at(data.work-type) }
}

#let author-name(data) = data.author.first + " " + data.author.last

#let logo(data, black: false) = {
  if data.department == none {
    none
  } else {
    let variant = if black or data.mode == "prn" { "black" } else { "cmyk" }
    let code = if data.lang == "en" { "en" } else { "cz" }
    image("../assets/" + data.department + "-" + variant + "-" + code + ".svg", height: 25.2mm)
  }
}

#let background(data) = {
  if data.show-background and data.department != none {
    let name = backgrounds.at(data.department, default: none)
    if name != none {
      image("../assets/" + name, width: 210mm, height: 297mm, fit: "cover")
    }
  }
}

#let warning-block(data) = warning-box(data.warnings)

#let title-page(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: 0mm,
    background: background(data),
  )[
    #set text(font: data.fonts.heading)
    #pad(x: 25mm, top: 23mm)[
      #text(size: 25pt, weight: "bold", fill: band-color(data))[#type-text(data)]
    ]
    #block(
      width: 210mm,
      fill: band-color(data),
      inset: (x: 25mm, y: 10mm),
    )[
      #set text(fill: white)
      #text(size: 28pt, weight: "bold")[#data.title] \
      #v(0.35em)
      #text(size: 21pt)[#author-name(data)]
    ]
    #place(bottom + left, dx: 25mm, dy: -22mm)[
      #text(size: 12pt, fill: band-color(data))[#upper(t.place) #data.date.year]
    ]
    #place(bottom + right, dx: -25mm, dy: -17mm)[#logo(data)]
  ]
}

#let bastard-title(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
  )[
    #warning-block(data)
    #set text(font: data.fonts.heading)
    #block[
      #text(size: 25pt, weight: "bold")[#type-text(data)] \
      #v(0.4em)
      #text(size: 28pt, weight: "bold")[#data.title] \
      #v(0.6em)
      #text(size: 16pt)[
        #if data.author.front-degrees != "" [#data.author.front-degrees ]
        #author-name(data)
        #if data.author.behind-degrees != "" [, #data.author.behind-degrees]
      ]
      #if data.work-type not in ("sem", "hab", "oth") [
        #v(1em)
        #text(size: 14pt)[*#data.supervisor-label:* #data.supervisor]
      ]
      #v(1.5em)
      #text(size: 12pt)[#upper(t.place) #data.date.year]
    ]
    #place(bottom + right)[#logo(data, black: true)]
  ]
}

#let citation-record(data) = {
  let t = strings(data)
  let typ = type-text(data)
  let dept = if data.department != none { t.departments.at(data.department) } else { "" }
  [#upper(data.author.last), #data.author.first. *#data.title*. #t.place, #data.date.year. #typ. #t.university, #t.faculty, #dept.]
}

#let copyright-page(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
  )[
    #if not data.show-bastard [#warning-block(data)]
    #v(0.48 * 297mm)
    #set text(size: 11pt)
    #if data.lang == "cs" [
      © #author-name(data), #data.date.year \
    ] else [
      © #data.date.year #author-name(data) \
    ]
    #v(0.6em)
    #t.copyright-disclaimer
    #v(1.2em)
    #text(weight: "bold")[#t.citation-label]
    #citation-record(data)
    #if data.work-type not in ("sem", "hab", "oth") [
      #v(0.5em)
      #data.supervisor-label: #data.supervisor
    ]
  ]
}

#let assignment-page(data, front: true) = {
  let t = strings(data)
  let src = if front { data.assignment-front } else { data.assignment-back }
  let fallback = if front { t.assignment-front } else { t.assignment-back }
  page(
    paper: "a4",
    margin: 0mm,
  )[
    #if src != none {
      image(src, width: 210mm, height: 297mm, fit: "contain", page: if front { 1 } else { 2 })
    } else {
      box(width: 100%, height: 100%)[
        #place(top + left, dx: 25mm, dy: 148mm)[
          #text(size: 11pt)[#fallback]
        ]
      ]
    }
  ]
}

#let declaration-page(data) = {
  let t = strings(data)
  let typ = t.type-acc.at(data.work-type)
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
  )[
    #heading(level: 2, numbering: none, outlined: false)[#t.at("declaration-label")]
    #if data.lang == "cs" [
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
    #align(right)[
      #t.place #t.at("signature-prefix") #data.date.day. #data.date.month #data.date.year \
      #v(1.5em)
      #line(length: 75mm) \
      #align(center)[#author-name(data)]
    ]
    #if data.trademark [
      #v(60mm)
      #text(size: 9pt)[#t.trademark]
    ]
  ]
}

#let abstract-page(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
  )[
    #if data.abstract-primary != none [
      #heading(level: 2, numbering: none, outlined: false)[#t.at("abstract-primary")]
      #data.abstract-primary
      #v(2.5em)
    ]
    #if data.abstract-secondary != none [
      #heading(level: 2, numbering: none, outlined: false)[#data.at("abstract-secondary-label")]
      #data.abstract-secondary
      #v(2.5em)
    ]
    #heading(level: 3, numbering: none, outlined: false)[#t.keywords]
    #if data.keywords.len() > 0 {
      data.keywords.join(" • ")
    } else {
      t.at("keywords-missing")
    }
  ]
}

#let acknowledgement-page(data) = {
  let t = strings(data)
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
  )[
    #heading(level: 2, numbering: none, outlined: false)[#t.acknowledgement]
    #data.acknowledgement
    #v(3em)
  ]
}

#let aux-page(data) = {
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
  )[#data.aux-frontmatter]
}

#let warning-only-page(data) = {
  page(
    paper: "a4",
    margin: (x: 37mm, top: 33mm, bottom: 40mm),
  )[#warning-block(data)]
}

#let generate(data) = {
  let has-declaration = data.work-type not in ("sem", "oth")
  let has-assignment = data.work-type in ("ba", "ma")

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
    declaration-page(data)
    abstract-page(data)
    if data.acknowledgement != none { acknowledgement-page(data) }
  }
  if data.aux-frontmatter != none { aux-page(data) }
}
