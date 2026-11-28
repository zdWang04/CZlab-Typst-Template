// utils/deco.typ — 装饰元素
//
// 藏青底页面（章节页、结束页）右上角的同心圆环：
// 大片浅藏青细环制造层次，小号金环呼应 PPT 封面的金色弧线。

#import "../theme.typ": palette

// 右上装饰圆环
// - gold: 是否叠加金色小环
#let deco-rings(gold: true) = {
  place(top + right, dx: 3.2cm, dy: -5.8cm, circle(
    radius: 10.5cm,
    stroke: (paint: palette.navy-tint, thickness: 0.9pt),
  ))
  if gold {
    place(top + right, dx: 2.4cm, dy: -2.6cm, circle(
      radius: 4.6cm,
      stroke: (paint: palette.gold, thickness: 0.6pt),
    ))
  }
}
