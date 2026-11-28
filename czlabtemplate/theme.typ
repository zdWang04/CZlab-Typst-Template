// theme.typ — CZlab 汇报模板 · 设计令牌
//
// 视觉基因来自 CZlab 可编辑 PPT 模板：
//   主色    深藏青 #113152   （封面装饰条、标题带、标题文字）
//   强调色  雅金   #CB9748   （标题短线、列表符号、编号）
//   辅助色  浅蓝   #E2EBF4   （页脚细线、表格头）
//   次级色  灰蓝   #697684   （副标题、注释）
//   墨色    #2B3744          （封面汇报人）
//   版式    16:9（13.333in × 7.5in），
//           内容页 = 1in 藏青标题带 + 标题下金色短线 + 页脚细线 + 编号 + 左下 logo

#let palette = (
  navy: rgb("#113152"),
  navy-deep: rgb("#0C2539"),
  navy-tint: rgb("#1C4066"),
  gold: rgb("#CB9748"),
  gold-soft: rgb("#E8CDA2"),
  ink: rgb("#2B3744"),
  gray: rgb("#697684"),
  mist: rgb("#E2EBF4"),
  wash: rgb("#F4F8FB"),
  white: rgb("#FFFFFF"),
  on-dark: rgb("#A9B8C9"),
)

// 字体：标题用衬线体 + 黑体（与 PPT 提示「Times New Roman / 黑体」一致），
// 正文用衬线体 + 宋体，注释与标签用无衬线体。
#let fonts = (
  title: ("Times New Roman", "SimHei"),
  body: ("Times New Roman", "SimSun"),
  sans: ("Calibri", "Microsoft YaHei"),
  mono: ("DejaVu Sans Mono", "Microsoft YaHei"),
)

// 字号层级
#let type-scale = (
  cover-title: 32pt,
  cover-subtitle: 18pt,
  cover-presenter: 14pt,
  cover-date: 11pt,
  slide-title: 26pt,
  slide-subtitle: 19pt,
  body: 17pt,
  small: 13pt,
  caption: 10.5pt,
  page-number: 14pt,
  section-number: 56pt,
  section-title: 36pt,
  closing-title: 42pt,
)

// 版式几何（cm），数值由 PPT 模板的 EMU 坐标换算而来
#let layout = (
  width: 33.867cm,           // 13.333in
  height: 19.05cm,           // 7.5in
  margin-x: 1.575cm,         // 0.62in 左右版心边距
  content-w: 30.717cm,       // 33.867 − 2 × 1.575
  cover-top-bar: 0.279cm,    // 封面顶部细藏青条（0.11in）
  band-h: 2.54cm,            // 内容页标题带（1in）
  title-line-y: 2.045cm,     // 标题下金色短线（0.805in）
  title-line-w: 1.83cm,      // 0.72in
  subtitle-y: 3.35cm,        // 副标题（1.32in）
  body-y: 4.95cm,            // 有副标题时正文起点
  body-y-no-subtitle: 3.95cm,
  footer-line-y: 17.983cm,   // 页脚细线（7.08in）
  footer-logo-y: 18.12cm,
  page-number-y: 18.14cm,
  cover-title-y: 5.59cm,     // 封面标题（2.2in）
  cover-subtitle-y: 7.92cm,  // 3.12in
  cover-rule-y: 10.21cm,     // 4.02in
  cover-meta-y: 11.18cm,     // 4.4in
  cover-date-y: 12.22cm,     // 4.81in
  cover-band-y: 18.29cm,     // 7.2in
  cover-band-h: 0.762cm,     // 0.3in
)

// 全局配置：由 `czlab-deck` 写入，封面等组件在渲染时读取
#let deck-config = state("czlab-deck-config", (:))
