// The #info() help page. All wording lives in labels.typ next to the other
// translated strings, so a new language is added in one place.

#import "defs.typ"
#import "labels.typ"
#import "lists.typ"

// A compact table used by the help sections below.
#let _table(widths, rows) = table(
  columns: widths,
  stroke: (top: 1pt + defs.colors.gray, bottom: 1pt + defs.colors.gray, x: none, y: 0.3pt + defs.colors.gray),
  inset: (x: 4pt, y: 3pt),
  align: (left, left, left),
  ..rows.map(row => row.map(cell => cell)).flatten(),
)

// A small section title inside the help block.
#let _section(title) = block(above: 1.1em, below: 0.4em)[
  #text(size: 13pt, weight: "bold")[#title]
]

// Print the built-in help. `language: auto` follows the document language.
#let info(language: auto) = context {
  let resolved = if language == auto { lists.get-language() } else { labels.resolve(language) }
  let resolved = if resolved == none { "cs" } else { resolved }
  let strings = labels.get(resolved)
  let help = strings.help

  // Collect the LaTeX aliases for each canonical work type.
  let aliases(code) = {
    let names = ()
    for (alias, canonical) in defs.work-types.pairs() {
      if canonical == code and alias != code {
        names.push(alias)
      }
    }
    names.join(", ")
  }

  set text(size: 10pt)
  block(
    width: 100%,
    stroke: 0.5pt + defs.colors.gray,
    inset: 12pt,
    breakable: true,
  )[
    #text(size: 20pt, weight: "bold", fill: defs.colors.fas-dark)[#help.title]
    #v(0.4em)
    #help.intro

    #_section(help.usage-title)
    #raw(help.usage, block: true, lang: "typst")

    #_section(help.work-types-title)
    #help.work-types-note
    #v(0.4em)
    #_table(
      (auto, 1fr, auto),
      defs.work-type-list.map(code => (
        raw(code),
        strings.types.at(code),
        aliases(code),
      )),
    )

    #_section(help.options-title)
    #_table(
      (auto, 1fr),
      help.options.map(option => (raw(option.at(0)), option.at(1))),
    )

    #_section(help.functions-title)
    #_table(
      (auto, 1fr),
      help.functions.map(function => (raw(function.at(0)), function.at(1))),
    )

    #_section(help.typst-title)
    #_table(
      (auto, 1fr),
      help.typst.map(example => (raw(example.at(0)), example.at(1))),
    )

    #_section(help.notes-title)
    #list(..help.notes.map(note => [#note]))
  ]
}
