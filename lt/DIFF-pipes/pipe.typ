#import "@preview/touying:0.8.0": *
#import "@preview/theorion:0.6.1": *
#import cosmos.clouds: *
#import themes.simple: *
#import "@preview/iridis:0.2.0": iridis-show
#import "@preview/diagraph:0.3.8": *

#let rem = 25pt

#set text(lang: "ja")
#set quote(block: true)
#let glyph(x) = [「#x」]

#show footnote.entry: it => {
  set text(size: 0.8em)
  it
}

// raw code style

#show raw: set text(
  //font: "Monaspace Radon SemiWide",
  font: "Monaspace Krypton",
  weight: "bold",
  size: 1em,
)
#show raw.where(block: true): set text(size: 0.8em)
#show raw.where(block: true): block.with(
  fill: luma(240),
  inset: 10pt,
  radius: 4pt,
  width: 100%,
  above: 1em,
  below: 1em,
)
#show raw.where(block: false): box.with(
  fill: luma(240),
  inset: (x: 10pt),
  outset: (y: 10pt),
  radius: 3pt,
)
#show raw: it => if it.lang == "ocaml" { it } else { iridis-show(it) }

#let (fact-counter, fact-box, fact, show-fact) = make-frame(
  "fact",
  "Fact",
  inherited-levels: 0,
)

#let statement(body) = align(center + horizon)[
  #text(size: 2 * rem, weight: "bold")[#body]
]

#show terms: it => grid(
  columns: (auto, 1fr),
  column-gutter: 1em,
  row-gutter: 0.8em,
  ..it.children.map(i => (strong(i.term), i.description)).flatten()
)

// page of heading 1
#let my-section-slide(config: (:), level: 1, numbered: true, body) = touying-slide-wrapper(self => {
  touying-slide(self: self, config: config, align(center + horizon, text(
    size: 3 * rem,
    weight: "bold",
    utils.display-current-heading(level: level, numbered: numbered),
  )))
})

#show: simple-theme.with(
  aspect-ratio: "16-9",
  header: self => {
    show linebreak: [ ]
    utils.display-current-heading(
      setting: utils.fit-to-width.with(grow: false, 100%),
      depth: self.slide-level,
    )
  },
  config-common(
    new-section-slide-fn: my-section-slide,
    new-subsection-slide-fn: my-section-slide.with(level: 2),
  ),
  subslide-preamble: block(below: 1.5em, text(1.2 * rem, weight: "bold", {
    show linebreak: [ ]
    utils.display-current-heading(level: 2)
  })),
//  config-info(
//    title: [`|>`と`->>`は違うから!],
//    author: [reiharu],
//    date: datetime.today(),
//    institution: [University],
//  ),
)

#show: show-theorion
#show: show-fact

// 本文の設定。size を変えても見出しの大きさは変わらない
#set text(
  font: (
    "Yusei Magic",
    "Zilla Slab Highlight",
    "Noto Sans CJK JP",
    "TeX Gyre Heros",
    "Harano Aji Gothic",
  ),
  size: 1.1 * rem,
)
#show strong: it => text(size: 1.3em, fill: rgb("#8839ef"), it.body)
#show emph: it => text(size: 1.1em, fill: rgb("#ea76cb").lighten(25%), it.body)

#show math.equation: set text(font: ("Yusei Magic", "New Computer Modern Math"))

// ---------------------------------------------------

#title-slide[
  #text(size: 2 * rem, weight: "bold")[`|>`と`->>`は違うから!]

  reiharu
]

= Pipe

#statement[Pipe演算子]

#pause

#align(center)[
  `|>`, #pause `|`, #pause `->>`
]

#pagebreak()

OCamlのPipe

```ocaml
let even_sq_nums = [1; 2; 3; 4; 5]
  |> List.filter (fun x -> x mod 2 = 0) (* [2; 4] *)
  |> List.map (fun x -> x * x) in       (* [4; 16]*)
  ...
```

#pause

Clojureのpipe(threading macro)

```clojure
(let [even-sq-nums
     (->> [1 2 3 4 5]
     (filter even?)  ;; 2 4
     (map #(* % %)))] ... ) ;; 4 16
```

= $ "pipeline" != "pipe" $

(おまけ) shの`|`はpipeじゃない -> pipeline

#pause

```sh
rg -i "error" app.log | wc -l
```

#pause

#[
  #show raw.where(block: false): it => text(
    font: "Monaspace Krypton",
    weight: "bold",
    it.text,
  )

  #raw-render(
    ```dot
    digraph {
      newrank = true
      ranksep = 0.4; nodesep = 0.15
      edge [fontsize = 16]
      subgraph cluster_user {
        style = "filled,rounded"; color = "#f2f2f2"; margin = 12
        node [shape = ellipse, margin = "0.2,0.05"]
        bar [shape = plaintext, width = 0.1]
        { rank = same; p1; bar; p2 }
        p1 -> bar -> p2 [style = invis, minlen = 1]
      }
      subgraph cluster_kernel {
        style = "filled,rounded"; color = "#dcdcdc"; margin = 12
        labelloc = "b"
        node [shape = box, style = "rounded,filled", fillcolor = white,
              margin = 0.05, width = 1.2]
        { rank = same; file; pipe; tty }
        file -> pipe -> tty [style = invis]
      }
      p1 -> file [dir = back, label = "read()"]
      p1 -> pipe [label = "fd 1"]
      p2 -> pipe [dir = back, label = "fd 0"]
      p2 -> tty [label = "fd 1"]
      // 上下の位置をそろえる見えない辺
      p1 -> file [style = invis, weight = 100]
      bar -> pipe [style = invis, weight = 100]
      p2 -> tty [style = invis, weight = 100]
    }
    ```,
    labels: (
      p1: [`rg -i "error"`],
      bar: [`|`],
      p2: [`wc -l`],
      file: [`app.log`],
      pipe: [パイプ],
      tty: [端末],
    ),
    clusters: (cluster_user: [ユーザ空間], cluster_kernel: [カーネル]),
    math-mode: "text",
    height: 60%,
    stretch: false,
  )
]

= で, \ `|>`と`->>`の何が違う?

#pause

#statement[関数かマクロ]

- OCamlの`|>`は左辺の値を右辺の関数に_適用_する*関数*

#pause

- Clojureの`->>`は左辺の式を右辺の関数呼び出しの\ 最後の引数に_展開_する*マクロ*

= pipe関数

== カリー化

複数の引数を持つ関数に対して, 引数を1つづつ受け取れるように変換する操作.

#pause

```ocaml
let add x y = x + y in
let inc = add 1 in
inc 2;; (* 3 *)
```

#pause

`add`に`1`を適用する -> カリー化 -> を`inc`に束縛

#pause

`inc`に`2`を適用する -> `3`

== `|>`はそれを利用する\ 関数

`List.filter`は`cond`, `list`の順に引数を取る

```ocaml
[1; 2; 3; 4; 5] (* 改行は特に意味なし *)
|> List.filter (fun x -> x mod 2 = 0) (* ここに[1; 2; 3; 4; 5] *)
```


```ocaml
[2; 4] |> List.map (fun x -> x * x) (* ここに[2; 4] *)
```

= pipeマクロ

Clojureの`->>`はマクロ

```clojure
(->> [1 2 3 4 5]
                ;;↓ここにListが欲しい
     (filter even? )  ;; 2 4
                ;;↓ここにListが欲しい
     (map #(* % %) )) ;; 4 16
```

#pause

👆が👇になる

```clojure
(map #(* % %) (filter even? [1 2 3 4 5]))
```

実体は関数の入れ子呼び出し

== 操作する値がどの位置の引数になるか

操作する値 = マクロで展開したい値

#pause

#[
/ `(map 処理 値)`: _最後の引数_が操作する値
/ `(replace 値 regex)`: _最初の引数_が操作する値
]

関数によってマクロで展開したい値の位置が異なる

#pause

#[
/ `->>`: 次の関数の_最後の引数_に渡すように置換する
/ `->`: 次の関数の_最初の引数_に渡すように置換する
]

= 動くレイヤーが違う

- pipe関数: _意味論_的に関数適用として動く
#pause
- pipeマクロ: _構文論_的にコード変換としてとして動く

#statement[動作や意味が異なる！]

= :wq

/ font(body): Yusei Magic
/ font(mono): Monaspace Krypton
/ tool: Typst
/ plugins: touying, theorion, iridis
/ edit: reiharu
/ compiled: #datetime.today().display()
