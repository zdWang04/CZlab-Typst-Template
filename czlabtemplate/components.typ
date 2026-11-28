// components.typ — 常用版式组件
//
// 所有组件都只使用 theme.typ 中的设计令牌，配色 / 字体可随主题统一替换。

#import "theme.typ": palette, fonts, type-scale

// 双栏布局
#let two-col(left, right, ratio: (1fr, 1fr), gutter: 1.1cm) = grid(
  columns: ratio,
  gutter: gutter,
  left,
  right,
)

// 卡片：浅底、小标题前带金色短块
#let card(title: none, body, accent: palette.gold, fill: palette.wash) = block(
  width: 100%,
  fill: fill,
  radius: 2.5pt,
  stroke: none,
  inset: (x: 0.7cm, y: 0.6cm),
)[
  #if title != none [
    #block(below: 0.4cm)[
      #box(width: 0.34cm, height: 0.13cm, fill: accent, radius: 0.5pt)
      #h(0.28cm)
      #text(font: fonts.title, size: 15pt, weight: "bold", fill: palette.navy, title)
    ]
  ]
  #text(font: fonts.body, size: 14.5pt, fill: palette.ink, body)
]

// 单个数据指标
#let stat(value, label, unit: none) = block[
  #block(below: 0.15cm)[
    #text(font: fonts.title, size: 27pt, weight: "bold", fill: palette.navy, value)
    #if unit != none [
      #h(0.08cm)
      #text(font: fonts.sans, size: 11.5pt, fill: palette.gray, unit)
    ]
  ]
  #text(font: fonts.sans, size: 11pt, fill: palette.gray, label)
]

// 一行数据指标：items 为 (value: .., label: .., unit: ..) 字典数组
#let stats(items) = grid(
  columns: (1fr,) * items.len(),
  gutter: 0.5cm,
  ..items.map(it => stat(
    it.at("value"),
    it.at("label"),
    unit: it.at("unit", default: none),
  )),
)

// 提示框：左侧金色竖线
#let note(body, title: "提示", accent: palette.gold) = block(
  width: 100%,
  fill: rgb("#FBF6EC"),
  stroke: (left: 2.5pt + accent),
  radius: 2pt,
  inset: (left: 0.65cm, right: 0.6cm, top: 0.45cm, bottom: 0.45cm),
)[
  #text(font: fonts.sans, size: 11.5pt, weight: "bold", fill: accent, tracking: 0.06em, title)
  #v(0.12cm)
  #text(font: fonts.body, size: 14pt, fill: palette.ink, body)
]

// 标签
#let tag(label, fill: palette.mist, font-fill: palette.navy) = box(
  fill: fill,
  inset: (x: 0.3cm, y: 0.08cm),
  radius: 1.5pt,
  text(font: fonts.sans, size: 10.5pt, fill: font-fill, label),
)

// 提纲：编号 + 标题 + 说明，两列排布
#let agenda(items, columns: 2, column-gutter: 1.6cm, row-gutter: 1.1cm) = grid(
  columns: (1fr,) * columns,
  row-gutter: row-gutter,
  column-gutter: column-gutter,
  ..items.map(it => block(width: 100%)[
    #line(length: 100%, stroke: (paint: palette.mist, thickness: 0.8pt))
    #v(0.38cm)
    #text(font: fonts.title, size: 21pt, weight: "bold", fill: palette.gold, it.at("num"))
    #h(0.35cm)
    #text(font: fonts.title, size: 16pt, weight: "bold", fill: palette.navy, it.at("title"))
    #if it.at("desc", default: none) != none [
      #v(0.18cm)
      #text(font: fonts.body, size: 12.5pt, fill: palette.gray, it.at("desc"))
    ]
  ]),
)
