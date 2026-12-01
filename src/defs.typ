// Shared values and small defensive helpers for the FASThesis template.

#let colors = (
  fas: cmyk(6%, 27%, 100%, 12%),
  fas-dark: cmyk(5%, 28%, 100%, 24%),
  gray: cmyk(7%, 4%, 6%, 19%),
  blue: cmyk(96%, 69%, 0%, 0%),
  red: cmyk(0%, 100%, 100%, 0%),
)

#let backgrounds = (
  kfy: "background-kfy.png",
  kgm: "background-kgm.jpg",
  kiv: "background-kiv.svg",
  kky: "background-kky.jpg",
  kma: "background-kma.png",
  kme: "background-kme.jpg",
)

#let departments = ("kfy", "kgm", "kiv", "kky", "kma", "kme")

// LaTeX aliases are kept so existing FASThesis option values keep working.
#let work-types = (
  sem: "sem",
  bc: "ba",
  ba: "ba",
  bpr: "bpr",
  mgr: "ma",
  ing: "ma",
  ma: "ma",
  rig: "rig",
  ddt: "rig",
  phd: "phd",
  hab: "hab",
  oth: "oth",
)

#let languages = (cs: "cs", czech: "cs", en: "en", english: "en")
#let modes = (pdf: "pdf", prn: "prn", nobggfx: "nobggfx")
#let sexes = (he: "he", she: "she", male: "he", female: "she")
#let bibliography-styles = (
  iso690alph: "alphanumeric",
  iso690auyr: "iso-690-author-date",
  iso690numb: "iso-690-numeric",
  ftalph: "alphanumeric",
)

#let default-fonts = (
  body: ("Cochineal", "New Computer Modern", "Libertinus Serif"),
  heading: ("GTAmerica", "Inter", "Arial"),
  mono: ("GT America Mono", "DejaVu Sans Mono"),
)

// Return a normalized value plus a warning when the input was not recognized.
#let normalize(value, table, fallback, name, warnings) = {
  let key = if value == none { "" } else if type(value) == str { value } else { str(value) }
  if key == "" {
    warnings.push("`" + name + "` was not set; using `" + fallback + "`.")
    fallback
  } else if key in table {
    table.at(key)
  } else {
    warnings.push("Unknown `" + name + "` value `" + key + "`; using `" + fallback + "`.")
    fallback
  }
}

#let font-list(fonts) = {
  if fonts == none {
    default-fonts
  } else if type(fonts) == str or type(fonts) == array {
    (body: fonts, heading: fonts, mono: fonts)
  } else {
    let merged = ()
    for (key, value) in default-fonts.pairs() {
      merged.insert(key, if key in fonts { fonts.at(key) } else { value })
    }
    merged
  }
}

#let author-parts(author, lang) = {
  let fallback = if lang == "cs" { ("Autor", "Příjmení") } else { ("Author", "Surname") }
  if author == none {
    (first: fallback.at(0), last: fallback.at(1), front-degrees: "", behind-degrees: "")
  } else if type(author) == str {
    let words = author.trim().split(regex("\\s+"))
    let (first, last) = if words.len() > 1 {
      (words.slice(0, -1).join(" "), words.last())
    } else {
      (words.at(0), fallback.at(1))
    }
    (first: first, last: last, front-degrees: "", behind-degrees: "")
  } else {
    (
      first: str(author.at("first", default: fallback.at(0))),
      last: str(author.at("last", default: fallback.at(1))),
      front-degrees: str(author.at("front-degrees", default: "")),
      behind-degrees: str(author.at("behind-degrees", default: "")),
    )
  }
}

#let date-parts(date, lang) = {
  let cs-months = (
    "ledna", "února", "března", "dubna", "května", "června",
    "července", "srpna", "září", "října", "listopadu", "prosince",
  )
  let en-months = (
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December",
  )
  let months = if lang == "cs" { cs-months } else { en-months }
  let source = if type(date) == datetime { date } else { datetime.today() }
  let month = calc.clamp(source.month() - 1, 0, 11)
  (
    year: source.year(),
    day: source.day(),
    month: months.at(month),
  )
}

// A compact, visible warning box rendered at the top of the document.
#let warning-box(messages) = {
  if messages.len() == 0 {
    none
  } else {
    block(
      width: 100%,
      fill: colors.gray.lighten(94%),
      inset: 8pt,
      stroke: 0.5pt + colors.gray,
      above: 0pt,
      below: 1em,
    )[
      #set text(size: 9pt, fill: rgb("#664d03"))
      *Template warnings* \
      #for message in messages [
        • #message \
      ]
    ]
  }
}
