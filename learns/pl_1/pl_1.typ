#import "@preview/touying:0.7.4": *
#import "@local/paper-theme:0.1.0": *

#set quote(block: true)
#set heading(numbering: "1.")

#show: paper-theme.with(
  aspect-ratio: "16-9",
)

#slide-title(title: [`+`ってただのOOPじゃないですか], author: "内山")

// = 注意?

// - 基本的に出てくるコードの言語は擬似コードです
// - 割と都合のいい言語です
// - 深夜に作っています

= そもそもですが, `+`は関数

```rust
1 + 2
```

#pause

中身はこんな感じになります

#pause

```rust
add(1, 2)
```
#pause

= 余談: `+`って例外的な構文なんですよ

多くの言語では*中置記法*が採用されている
#pause
-> `1 + 1`

しかし通常の関数は*前置記法*
#pause
-> `print("Hello")`

#pause
*Lisp* \
```clojure
(+ 1 2)
(= 1 1)
(format "Hello")
```

= そもそも`+`, `add()`とは

そもそもですが, `add(x, y)`は引数の値を足して結果を返す関数

#pause

しかし, 足す値の型ごとに実装は*異なる*

#pause

== `int`と`float`の加算の実装は異なる

ハードウェア的には全く異なる操作を行う

#pause

ので, 当然生成/実行するコードも変わる

#pause

愚直に実装するならは`i_add(x, y)`と`f_add(x, y)`が必要

#pause

int用とfloat用, さらには新しくaddを使いたい型が増えるたびにaddぽい関数を増やしていくことになる(e.g. `str_add(x, y)`)

#pause

* => ならば抽象化してしまえ*

= `add()`はポリモーフィックな関数

`add()`とは詳細な実装を定義せずに, 引数を加算して値を返してくださいという*契約*のみを示す

#pause

== ポフィモーフィック?

#pause

多態性。異なる操作を抽象化して1つの名前で呼び出せる仕組み

#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node

// クラスの箱(名前欄+メンバー欄)
#let cls(name, members, stereo: none) = table(
  columns: 1,
  stroke: 0.6pt,
  inset: 6pt,
  align: (center, left),
  [#if stereo != none [«#stereo»\ ] *#name*],
  members.join(linebreak()),
)
#let impl = (
  none,
  (
    inherit: "solid",
    fill: rgb("#f0ede6"), // スライドの背景色に合わせる
    stroke: (thickness: 1pt, dash: none), // 三角の枠は実線
    sharpness: 30deg,
    draw: m => fletcher.cetz.draw.line(
      (180deg + m.sharpness, m.size),
      (0, 0),
      (180deg - m.sharpness, m.size),
      close: true,
    ),
  ),
)

#diagram(
  node-inset: 0pt,
  spacing: (2em, 4em),
  node((1, 0), cls("Add", (`add(x, y): num`,), stereo: "抽象関数"), name: <add>),
  node((0, 1), cls("int", (`add(x, y): int`,)), name: <int>),
  node((2, 1), cls("float", (`add(x, y): float`,)), name: <float>),

  // 実装(realization): 破線+白抜き三角
  edge(<int>, <add>, marks: impl, dash: "dashed"),
  edge(<float>, <add>, marks: impl, dash: "dashed"),
)

#focus-slide[
  `+`という宙に浮いている\
  各型はそれらを接地(実装)している

  どのように実装するかは実装次第
]

#focus-slide[
  `+`というプリミティブな操作も\
  ポリモーフィズムによって実現されている
]

= `+`の実装, 見たことありますか?

例として... \
Rustでは`add()`は`std::ops::Add` Traitとして定義されている#footnote[https://doc.rust-lang.org/std/ops/trait.Add.html]

```rust
pub trait Add<Rhs = Self> {
    type Output;

    // Required method
    fn add(self, rhs: Rhs) -> Self::Output;
}
```

#pagebreak()

#grid(
  columns: (1fr, 1.5fr),
  gutter: 1em,
  [
    #figure(
      image("i32_add.png"),
    )
    #figure(
      image("f64_add.png"),
    )
  ],
  [
    rustのi32(int相当の型)には`add()`が, f64(float相当)には`add()`が,\
    それぞれ実装されている
  ],
)
