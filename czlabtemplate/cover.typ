// cover.typ — 封面页
//
// 设计对照 PPT 封面：顶部细藏青条 + 左上金色小斜线 + 大号藏青标题 +
// 灰蓝副标题 + 金色短线 + 汇报人 + 日期 + 底部藏青长条（浅色 logo 嵌入其中）。

#import "theme.typ": palette, fonts, type-scale, layout, deck-config

#let cover-slide(
  title: none,
  subtitle: none,
  presenter: none,
  date: none,
) = context {
  let cfg = deck-config.get()
  let title = if title != none { title } else { cfg.at("title", default: []) }
  let subtitle = if subtitle != none { subtitle } else { cfg.at("subtitle", default: none) }
  let presenter = if presenter != none { presenter } else { cfg.at("presenter", default: none) }
  let date = if date != none { date } else { cfg.at("date", default: none) }

  block(width: 100%, height: 100%)[
    // 顶部细藏青条
    #place(top + left, rect(width: 100%, height: layout.cover-top-bar, fill: palette.navy))

    // 左上金色小斜线
    #place(top + left, dx: 1.9cm, dy: 1.68cm, line(
      start: (0cm, 0.171cm),
      end: (0.103cm, 0cm),
      stroke: (paint: palette.gold, thickness: 1.7pt),
    ))

    // 标题
    #place(top + left, dx: layout.margin-x, dy: layout.cover-title-y, block(
      width: 30.7cm,
      text(
        font: fonts.title,
        size: type-scale.cover-title,
        weight: "bold",
        fill: palette.navy,
        title,
      ),
    ))

    // 副标题
    #if subtitle != none [
      #place(top + left, dx: layout.margin-x, dy: layout.cover-subtitle-y, block(
        width: 28cm,
        text(font: fonts.title, size: type-scale.cover-subtitle, fill: palette.gray, subtitle),
      ))
    ]

    // 金色短线
    #place(top + left, dx: layout.margin-x, dy: layout.cover-rule-y, rect(
      width: 2.34cm,
      height: 0.14cm,
      fill: palette.gold,
    ))

    // 汇报人
    #if presenter != none [
      #place(top + left, dx: layout.margin-x, dy: layout.cover-meta-y, text(
        font: fonts.sans,
        size: type-scale.cover-presenter,
        weight: "bold",
        fill: palette.ink,
        presenter,
      ))
    ]

    // 日期
    #if date != none [
      #place(top + left, dx: layout.margin-x, dy: layout.cover-date-y, text(
        font: fonts.sans,
        size: type-scale.cover-date,
        fill: palette.gray,
        date,
      ))
    ]

    // 底部藏青长条
    #place(top + left, dy: layout.cover-band-y, rect(
      width: 100%,
      height: layout.cover-band-h,
      fill: palette.navy,
    ))

    // 长条中的浅色 logo
    #place(top + left, dx: layout.margin-x, dy: 18.42cm, image(
      "assets/czlab-logo-light.png",
      height: 0.5cm,
    ))
  ]
}
