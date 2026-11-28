// slide.typ — 内容页 / 章节页 / 结束页
//
// 内容页版式对照 PPT：1in 藏青标题带（白色标题）+ 标题下金色短线 +
// 可选灰蓝副标题 + 正文区 + 页脚（浅蓝细线 · 左下 logo · 右侧页码）。
// 章节页与结束页沿用同一套视觉语言：藏青底、金色编号、浅色 logo。

#import "theme.typ": palette, fonts, type-scale, layout
#import "utils/deco.typ": deco-rings

// 内容页
#let slide(title: [], subtitle: none, body) = {
  pagebreak(weak: true)
  block(width: 100%, height: 100%)[
    // 藏青标题带
    #place(top + left, rect(width: 100%, height: layout.band-h, fill: palette.navy))

    // 白色标题（垂直居中于标题带）
    #place(top + left, dx: layout.margin-x, block(
      width: layout.content-w,
      height: layout.band-h,
      align(horizon + left, text(
        font: fonts.title,
        size: type-scale.slide-title,
        weight: "bold",
        fill: palette.white,
        title,
      )),
    ))

    // 标题下金色短线
    #place(top + left, dx: layout.margin-x, dy: layout.title-line-y, rect(
      width: layout.title-line-w,
      height: 0.115cm,
      fill: palette.gold,
    ))

    // 副标题
    #if subtitle != none [
      #place(top + left, dx: layout.margin-x, dy: layout.subtitle-y, block(
        width: layout.content-w,
        text(font: fonts.title, size: type-scale.slide-subtitle, fill: palette.gray, subtitle),
      ))
    ]

    // 正文
    #place(top + left, dx: layout.margin-x, dy: if subtitle == none {
      layout.body-y-no-subtitle
    } else {
      layout.body-y
    }, block(width: layout.content-w, body))

    // 页脚细线
    #place(top + left, dx: layout.margin-x, dy: layout.footer-line-y, line(
      length: layout.content-w,
      stroke: (paint: palette.mist, thickness: 0.9pt),
    ))

    // 页脚 logo
    #place(top + left, dx: layout.margin-x, dy: layout.footer-logo-y, image(
      "assets/czlab-logo.png",
      height: 0.55cm,
    ))

    // 页码
    #context place(top + right, dx: -layout.margin-x, dy: layout.page-number-y, text(
      font: fonts.title,
      size: type-scale.page-number,
      weight: "bold",
      fill: palette.navy,
      counter(page).display("01"),
    ))
  ]
}

// 章节过渡页
#let section-slide(number: "01", title: [], subtitle: none) = {
  pagebreak(weak: true)
  block(width: 100%, height: 100%)[
    // 藏青底
    #place(top + left, rect(width: 100%, height: layout.height, fill: palette.navy))

    // 右上装饰圆环
    #deco-rings()

    // 编号
    #place(top + left, dx: layout.margin-x, dy: 4.55cm, text(
      font: fonts.title,
      size: type-scale.section-number,
      weight: "bold",
      fill: palette.gold,
      number,
    ))

    // 标题
    #place(top + left, dx: layout.margin-x, dy: 7.5cm, block(
      width: 26cm,
      text(
        font: fonts.title,
        size: type-scale.section-title,
        weight: "bold",
        fill: palette.white,
        title,
      ),
    ))

    // 金线
    #place(top + left, dx: layout.margin-x, dy: 9.45cm, rect(
      width: 2.1cm,
      height: 0.13cm,
      fill: palette.gold,
    ))

    // 副标题
    #if subtitle != none [
      #place(top + left, dx: layout.margin-x, dy: 10.15cm, block(
        width: 26cm,
        text(font: fonts.title, size: 16pt, fill: palette.on-dark, subtitle),
      ))
    ]

    // 左下浅色 logo
    #place(top + left, dx: layout.margin-x, dy: 17.55cm, image(
      "assets/czlab-logo-light.png",
      height: 0.95cm,
    ))
  ]
}

// 结束页
#let closing-slide(main: [感谢聆听], message: none) = {
  pagebreak(weak: true)
  block(width: 100%, height: 100%)[
    // 藏青底
    #place(top + left, rect(width: 100%, height: layout.height, fill: palette.navy))

    // 右上装饰圆环（结束页只用大片细环）
    #deco-rings(gold: false)

    // 居中内容
    #place(center + horizon, block(align(center)[
      #text(
        font: fonts.title,
        size: type-scale.closing-title,
        weight: "bold",
        fill: palette.white,
        main,
      )
      #v(0.55cm)
      #box(width: 1.7cm, height: 0.12cm, fill: palette.gold)
      #if message != none [
        #v(0.65cm)
        #text(font: fonts.body, size: 16pt, fill: palette.on-dark, message)
      ]
    ]))

    // 底部浅色 logo
    #place(bottom + center, dy: -1.1cm, image(
      "assets/czlab-logo-light.png",
      height: 0.85cm,
    ))
  ]
}
