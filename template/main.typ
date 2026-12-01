#import "@preview/unofficial-fasthesis:0.1.0": thesis, appendix, important, term, filename, command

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
  // The three back-matter lists are generated automatically; set any of
  // these to false to place the list yourself with #list-of-figures(), etc.
  table-of-contents: true,
  list-of-figures: true,
  list-of-tables: true,
  list-of-listings: true,
)

// An unnumbered chapter, as used for a foreword in the LaTeX template.
#heading(level: 1, numbering: none, outlined: false)[Předmluva]

Tato ukázková práce prochází všemi hlavními prvky šablony. Začíná se na
stránce 1 Arabic číslováním; přední matter používá římské číslice v závorkách.
Kapitoly se otevírají na nové stránce a mají číslovaný box, podobně jako
původní třída FASThesis.

= Úvod

Šablona se přizpůsobuje běžné syntaxi Typstu. Nadpis první úrovně (`=`) je
kapitola, druhé úrovně (`==`) je sekce, třetí úrovně (`===`) je podsekce
a tak dále. Číslování i vzhled odvozuje šablona sama.

== Cíle a rozsah práce

- Seznamte se s typografickými pravidly Fakulty aplikovaných věd.
- Naučte se používat šablonu v systému Typst.
- Ověřte, že výsledek odpovídá požadavkům na kvalifikační práce.

1. Nejprve si připravte metadata práce.
2. Poté napište text běžnou syntaxí.
3. Nakonec zkontrolujte výstup.

/ Klíčový pojem : výraz, který je v textu definován.

Text může obsahovat *tučné*, #emph[kurzívu], inline kód `typst compile`
a sémantické prvky jako #term[termín], #filename[main.typ] nebo
#command[typst]. Důležité sdělení lze zvýraznit:

#important[
  Před odevzdáním zkontrolujte aktuální požadavky fakulty na sazbu práce.
]

=== Použité technologie

Šablona je napsaná v Typstu a nevyžaduje žádné externí balíčky kromě
písem, která máte nainstalovaná (nebo které zadáte v argumentu `font`).

==== Poznámka k terminologii

Názvy produktů a technologií mohou být ochrannými známkami příslušných
vlastníků. Šablona toto neřeší za autora práce.

===== Detailní poznámka

I pátá úroveň nadpisů má své místo, přestože se do obsahu standardně
nezahrnuje.

== Matematika

Rovnice jsou číslovány a vykreslovány jako bloky, které mohou přesáhnout
stránku. Například Pythagorova věta $a^2 + b^2 = c^2$ nebo soustava:

$ x + y &= 10 \
  x - y &= 4 $

== Obrázky a tabulky

Obrázky mají popisek pod obrázkem, tabulky nad tabulkou. Obojí lze
označit a dále v textu citovat, například @fig-example a @tab-example.

#figure(
  image("figure-placeholder.svg", width: 65%),
  caption: [Ukázkový obrázek. Popisek je pod obrázkem.],
) <fig-example>

#figure(
  table(
    columns: (auto, auto),
    [*Parametr*], [*Hodnota*],
    [Jazyk], [„cs“],
    [Strany], [A4],
  ),
  caption: [Ukázková tabulka s jemnými vodorovnými linkami.],
) <tab-example>

== Zdrojový kód a výpisy

Kód je možné vložit jako běžný blok a popsat ho figure s vlastním
druhem `listing`. Takový výpis se pak objeví v seznamu výpisů.

#figure(
  kind: "listing",
  supplement: "Výpis",
  caption: [ Minimální použití šablony ],
)[
```typst
#import "@preview/unofficial-fasthesis:0.1.0": thesis

#show: thesis.with(
  title: "Má práce",
  author: "Jan Novák",
  department: "kiv",
)
```
] <lst-example>

Výpis lze citovat stejně jako obrázek nebo tabulku: @lst-example.

= Závěr

Šablona pokrývá titulní strany, prohlášení, abstrakt, obsah, seznamy,
typografii textu, přílohy a základní prvky sazby. Další podrobnosti jsou
v souboru `README.md`.

#appendix[
  = První příloha

  Přílohy používají písmenné číslování kapitol (A, B, …), stejně jako
  původní třída FASThesis.

  == Doplňující údaje

  Text v příloze je sazený stejně jako text v hlavní části práce.

  = Druhá příloha

  Další příloha pro ukázku pokračování písmenného číslování.
]

// Bibliography belongs to the back matter. The figure/table/listing lists
// are appended by the template immediately after it.
#bibliography("references.bib")
