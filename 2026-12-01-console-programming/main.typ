#import "@preview/touying:0.8.0": *
#import themes.simple: *

#set quote(block: true)
#let glyph(x) = [「#x」]

#show footnote.entry: it => {
  set text(size: 0.8em)
  it
}

#set text(
  font: ("TeX Gyre Heros", "Harano Aji Gothic"),
)

#show: simple-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Let's Console Prgramming],
    subtitle: [An Introduction to SMT Solving],
    author: [Alice],
    date: datetime.today(),
    institution: [University],
  ),
)

#title-slide[
  = Let's Console Prgramming

  Console is very Easy!

  れいはる/rei78

  #datetime.today().display()
]

= プログラムには入出力がある
