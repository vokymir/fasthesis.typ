#import "@preview/unofficial-fasthesis:0.1.0": thesis, appendix, unnumbered-chapter, important, term, filename, command, info

// One show rule sets up the whole thesis: page geometry, fonts, headings,
// figures, tables, lists, appendix numbering and the back-matter lists.
// Ordinary Typst syntax below is picked up automatically.
#show: thesis.with(
  title: "Ukázková bakalářská práce: průvodce šablonou FASThesis",
  author: (
    first: "Jan",
    last: "Novák",
    front-degrees: "Bc.",
    behind-degrees: "",
  ),
  department: "kiv",
  work-type: "bc",
  language: "cs",
  sex: "he",
  mode: "pdf",
  supervisor: "doc. Ing. Karel Jestřáb, Ph.D.",
  date: datetime(day: 31, month: 12, year: 2026),
  abstract: [
    Tato práce slouží jako ukázka šablony. Vysvětluje, jak se běžná syntaxe
    Typstu napojuje na pravidla Fakulty aplikovaných věd a jaké prvky jsou
    v šabloně přednastavené.
  ],
  abstract-secondary: [
    This document showcases the template. It explains how ordinary Typst
    syntax is wired to the faculty's typographic rules and which elements
    are pre-styled.
  ],
  keywords: ("Typst", "šablona", "FAS", "kvalifikační práce"),
  acknowledgement: [
    Děkuji vedoucímu práce za cenné připomínky a podněty.
  ],
  // The bibliography is typeset where #bibliography() is called below.
  // Toggle it like the back-matter lists.
  // The three back-matter lists are generated automatically; set any of
  // these to false to place the list yourself with #list-of-figures(), etc.
  table-of-contents: true,
  list-of-figures: true,
  list-of-tables: true,
  list-of-listings: true,
)

// An unnumbered chapter, as used for a foreword in the LaTeX template.
#unnumbered-chapter[Předmluva]

Tato ukázková práce prochází všemi hlavními prvky šablony. Začíná se na
stránce 1 arabským číslováním; přední část používá římské číslice v závorkách.
Kapitoly se otevírají na nové stránce a mají číslovaný box, podobně jako
původní třída FASThesis.

= Úvod

Šablona se přizpůsobuje běžné syntaxi Typstu. Nadpis první úrovně (`=`) je
kapitola, druhé úrovně (`==`) je sekce, třetí úrovně (`===`) je podsekce
a tak dále. Číslování i vzhled odvozuje šablona sama.

== Cíle a rozsah práce

- Seznamte se s typografickými pravidly Fakulty aplikovaných věd.
- Naučte se používat šablonu v systému Typst.
  - Vyzkoušejte vnořený seznam.
  - Ověřte, že se vnoření správně odsadí.
- Ověřte, že výsledek odpovídá požadavkům na kvalifikační práce.

1. Nejprve si připravte metadata práce.
2. Poté napište text běžnou syntaxí.
3. Nakonec zkontrolujte výstup.

/ Klíčový pojem : výraz, který je v textu definován.
/ Šablona : soubor pravidel, který určuje vzhled dokumentu.

= Použití šablony

== Minimální kostra dokumentu

Stačí importovat balíček a obalit dokument funkcí `thesis`. Všechny ostatní
prvky se píší běžnou syntaxí Typstu.

#figure(
  kind: "listing",
  supplement: "Výpis",
  caption: [Minimální použití šablony],
)[
```typst
#import "@preview/unofficial-fasthesis:0.1.0": thesis

#show: thesis.with(
  title: "Má práce",
  author: "Jan Novák",
  department: "kiv",
  work-type: "bc",
)

= Úvod

Text práce.
```
] <lst-minimal>

== Volby a nápověda

Nejčastější volby jsou `department`, `work-type`, `language`, `mode`, `font`
a `bibliography`. Úplný přehled vypíše funkce #command[info]:

#info()

= Sazba textu

== Odstavce a zvýraznění

Text může obsahovat *tučné*, #emph[kurzívu], inline kód `typst compile`
a sémantické prvky jako #term[termín], #filename[main.typ] nebo
#command[typst compile]. Důležité sdělení lze zvýraznit:

#important[
  Před odevzdáním zkontrolujte aktuální požadavky fakulty na sazbu práce.
]

=== Použité technologie

Šablona je napsaná v Typstu a nevyžaduje žádné externí balíčky kromě
písem, která máte nainstalovaná (nebo která zadáte v argumentu `font`).

==== Poznámka k terminologii

Názvy produktů a technologií mohou být ochrannými známkami příslušných
vlastníků. Šablona toto neřeší za autora práce.

===== Detailní poznámka

I pátá úroveň nadpisů má své místo, přestože se do obsahu standardně
nezahrnuje.

== Matematika

Rovnice mohou být vložené v textu, například $a^2 + b^2 = c^2$, nebo
vykreslené jako samostatný blok. Číslování odpovídá kapitole:

$ a^2 + b^2 = c^2 $ <eq-pythagoras>

Rovnici lze odkazovat stejně jako obrázek: @eq-pythagoras. Soustava rovnic
se sází pomocí zarovnání:

$ x + y &= 10 \
  x - y &= 4 $

= Obrázky a tabulky

== Obrázky

Obrázky mají popisek pod obrázkem. Menší obrázek se vejde vedle textu,
velký obrázek může využít celou šířku sazby.

#figure(
  image("figure-placeholder.svg", width: 65%),
  caption: [Ukázkový obrázek. Popisek je pod obrázkem.],
) <fig-example>

#figure(
  image("large-figure.svg", width: 100%),
  caption: [Velký obrázek přes celou šířku sazby.],
) <fig-large>

Odkazy na obrázky vypadají takto: @fig-example a @fig-large.

== Krátká tabulka

Tabulky mají popisek nad tabulkou a jemné vodorovné linky.

#figure(
  table(
    columns: (auto, auto),
    [*Parametr*], [*Hodnota*],
    [Jazyk], [„cs“],
    [Strany], [A4],
    [Font], [Libertinus Serif],
  ),
  caption: [Ukázková krátká tabulka.],
) <tab-example>

== Dlouhá tabulka

Dlouhá tabulka se automaticky rozdělí mezi stránky a zopakuje hlavičku.
Výsledek je vidět na @tab-long.

#let long-table-rows = range(1, 31).map(row => (
  [#row],
  [#(row * 10)],
  [Ukázkový řádek č. #row, který dokumentuje zalamování tabulky.],
))

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header([*Č.*], [*Hodnota*], [*Popis*]),
    ..long-table-rows.flatten(),
  ),
  caption: [Dlouhá tabulka s opakovanou hlavičkou.],
) <tab-long>

= Výpisy

Kód je možné vložit jako běžný blok a popsat ho figurou s vlastním druhem
`listing`. Takový výpis se pak objeví v seznamu výpisů.

#figure(
  kind: "listing",
  supplement: "Výpis",
  caption: [Příkaz pro překlad dokumentu],
)[
```sh
typst compile template/main.typ
```
] <lst-compile>

#figure(
  kind: "listing",
  supplement: "Výpis",
  caption: [Nastavení písma v Typstu],
)[
```typst
#set text(font: "Libertinus Serif", size: 12pt)
#set par(justify: true)
```
] <lst-font>

Výpisy lze citovat stejně jako obrázek nebo tabulku: @lst-minimal,
@lst-compile a @lst-font.

= Odkazy a bibliografie

Citace se zapisují běžnou syntaxí Typstu. Šablona nastaví styl podle volby
`bibliography-style`; výchozí hodnota odpovídá autor-datum. Příkladem je
@knuth1984 nebo @lamport1994.

= Závěr

Šablona pokrývá titulní strany, prohlášení, abstrakt, obsah, seznamy,
typografii textu, přílohy a základní prvky sazby. Další podrobnosti jsou
v souboru `README.md`.

#appendix[
  = První příloha

  Přílohy používají písmenné číslování kapitol (A, B, …), stejně jako
  původní třída FASThesis. Číslování rovnic se v příloze resetuje:

  $ E = m c^2 $ <eq-appendix>

  == Doplňující údaje

  Text v příloze je sazený stejně jako text v hlavní části práce.

  = Druhá příloha

  Další příloha pro ukázku pokračování písmenného číslování.
]

// The bibliography belongs to the back matter. The figure/table/listing lists
// are appended by the template immediately after it. Set the toggle to false
// if the bibliography is not wanted; paths are relative to this file.
#let show-bibliography = true

#if show-bibliography [
  #bibliography(("references.bib", "references-more.bib"))
]
