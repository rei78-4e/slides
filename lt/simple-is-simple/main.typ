#import "@preview/touying:0.8.0": *
#import "@preview/theorion:0.6.1": *
#import cosmos.clouds: *
#import themes.simple: *

#set quote(block: true)
#show: show-theorion
#let glyph(x) = [「#x」]
#set text(lang: "ja")

#show footnote.entry: it => {
  set text(size: 0.8em)
  it
}

#show raw: set text(
  font: "Monaspace Radon SemiWide",
  weight: "bold",
  size: 1em,
)

#show raw.where(block: true): block.with(
  fill: luma(240),   // 灰色。数値が小さいほど濃い
  inset: 10pt,
  radius: 4pt,
  width: 100%,
)

// インラインのコードにも薄く付けたい場合
#show raw.where(block: false): box.with(
  fill: luma(200), inset: (x: 10pt), outset: (y: 8pt), radius: 3pt,
)

#set text(
  font: ("TeX Gyre Heros", "Harano Aji Gothic"),
)

#show: simple-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [シンプルなものはシンプルなものしか表現できない],
    subtitle: [An Introduction to SMT Solving],
    author: [Alice],
    date: datetime.today(),
    institution: [University],
  ),
)


#let (fact-counter, fact-box, fact, show-fact) = make-frame(
  "fact", "Fact",
  inherited-levels: 0,
)
#show: show-fact
#let statement(body) = align(center + horizon)[
  #text(size: 2em, weight: "bold")[#body]
]

#show terms: it => grid(
  columns: (auto, 1fr),   // 1列目は一番長い用語に合わせた幅
  column-gutter: 1em,
  row-gutter: 0.8em,
  ..it.children.map(i => (strong(i.term), i.description)).flatten()
)

// ---------------------------------------------------

#title-slide[
  = シンプルなものはシンプルなものしか表現できない

  #datetime.today().display()
]

= ! "Everything is a file."

Linux(とかUNIX)は

#statement()[Everything is a file.]


と言われる...

= a file?

/ devices: `/dev/sda`
/ Kernel-info: `/proc/cpuinfo`, `/proc/<PID>`
/ Brightness: `/sys/class/backlight/`
/ stdin-out: `/dev/sdin`, `/dev/stdout`

#pause

-> 全て`open`, `read`, `write`のファイル操作のSys Call

#pause

-> `fd`の操作として様々な制御を行う

#focus-slide[
  無茶では...?
]

= S式とM式
