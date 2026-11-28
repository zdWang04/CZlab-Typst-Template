// czlab.typ — CZlab 汇报模板入口
//
// 用法：
//   #import "czlabtemplate/czlab.typ": *
//   #show: czlab-deck.with(
//     title: [汇报标题],
//     subtitle: [副标题],
//     presenter: [汇报人 | 导师],
//     date: [2026 年 11 月 28 日],
//   )
//   #cover-slide()
//   #slide(title: [...], subtitle: [...])[正文]
//   #section-slide(number: "01", title: [...])
//   #closing-slide(main: [感谢聆听])

#import "theme.typ": palette, fonts, type-scale, layout, deck-config
#import "cover.typ": cover-slide
#import "slide.typ": slide, section-slide, closing-slide
#import "components.typ": two-col, card, stat, stats, note, tag, agenda

#let czlab-deck(
  body,
  title: [],
  subtitle: none,
  presenter: none,
  date: none,
) = {
  // 记录文档级信息，供封面等组件读取
  deck-config.update(_ => (
    title: title,
    subtitle: subtitle,
    presenter: presenter,
    date: date,
  ))

    // 页面：16:9（与 PPT 一致，13.333in × 7.5in），无边距
    set page(
      width: layout.width,
      height: layout.height,
      margin: 0pt,
      numbering: none,
    )

    // 全局字体与段落
    set text(
      font: fonts.body,
      size: type-scale.body,
      fill: palette.ink,
      lang: "zh",
      region: "cn",
    )
    set par(justify: false, leading: 0.78em, spacing: 1em)

    // 列表：金色小方块作为一级符号
    set list(
      marker: box(width: 0.42em, height: 0.42em, fill: palette.gold, radius: 0.5pt),
      indent: 0.55em,
      body-indent: 0.5em,
      spacing: 0.62em,
    )
    set enum(numbering: "1.", spacing: 0.62em)

    // 公式编号
    set math.equation(numbering: "(1)")

    // 图注
    set figure.caption(position: bottom, separator: none)
    show figure.caption: it => block(
      above: 0.3cm,
      align(center, text(font: fonts.sans, size: type-scale.caption, fill: palette.gray, it)),
    )

    // 表格：藏青描边 + 浅蓝表头
    set table(
      stroke: (x, y) => (
        top: if y == 0 { 1.1pt + palette.navy } else { 0.45pt + palette.mist },
        bottom: if y == 0 { 0.8pt + palette.navy } else { 0.45pt + palette.mist },
        left: none,
        right: none,
      ),
      fill: (x, y) => if y == 0 { palette.mist } else { none },
      inset: (x: 0.36cm, y: 0.26cm),
      align: (x, y) => if y == 0 { center } else { left },
    )
    show table.cell.where(y: 0): it => {
      set text(font: fonts.title, weight: "bold", fill: palette.navy)
      it
    }

    // 标题层级（正文中如需使用 = 号标题）
    show heading: it => block(
      above: 1.05em,
      below: 0.5em,
      text(font: fonts.title, weight: "bold", fill: palette.navy, it.body),
    )

    // 代码块：浅底、圆角、无边框
    show raw: set text(font: fonts.mono, size: 12pt, fill: palette.navy)
    show raw.where(block: true): it => block(
      width: 100%,
      fill: palette.wash,
      radius: 2.5pt,
      inset: 0.45cm,
      above: 0.35cm,
      below: 0.35cm,
      it,
    )

  body
}
