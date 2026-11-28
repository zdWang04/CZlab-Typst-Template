# CZlab 汇报模板（Typst 版）

按 `CZlab_editable_lab_template.pptx` 的视觉规范重写的 Typst 模板库：
深藏青 `#113152` + 雅金 `#CB9748`，16:9，内容页「藏青标题带 + 金色短线 + 页脚细线 + 页码 + 左下 logo」。

## 目录结构

```
czlabtemplate/
├── czlab.typ        入口：czlab-deck（页面/字体/列表/表格/代码块全局样式）
├── theme.typ        设计令牌：配色、字体、字号、版式几何（改这里即可换主题）
├── cover.typ        封面页 cover-slide
├── slide.typ        内容页 slide / 章节页 section-slide / 结束页 closing-slide
├── components.typ   组件：two-col / card / stat / stats / note / tag / agenda
├── utils/deco.typ   装饰元素：deco-rings（藏青底页面的同心圆环）
└── assets/          czlab-logo.png（白底用）、czlab-logo-light.png（藏青底用）
```

## 快速开始

```typst
#import "czlabtemplate/czlab.typ": *

#show: czlab-deck.with(
  title: [汇报标题],
  subtitle: [副标题或核心研究问题],
  presenter: [张 三　|　李 四 教授课题组],
  date: [2026 年 11 月 28 日],
)

#cover-slide()

#slide(title: [研究背景], subtitle: [为什么需要它？])[
  - 第一条要点
  - 第二条要点
]

#section-slide(number: "02", title: [研究方法], subtitle: [Methodology])

#closing-slide(main: [感谢聆听], message: [欢迎批评指正])
```

编译：`make main`（等价于 `typst compile main.typ`）。

## API

| 函数 | 说明 |
| --- | --- |
| `czlab-deck(body, title:, subtitle:, presenter:, date:)` | 文档级设置：页面尺寸、字体、列表符号、表格、代码块、图注、公式编号 |
| `cover-slide(title:, subtitle:, presenter:, date:)` | 封面；参数缺省时自动取 `czlab-deck` 中的信息，也可单独覆盖 |
| `slide(title:, subtitle:, body)` | 内容页；`subtitle` 省略时正文起点上移 |
| `section-slide(number:, title:, subtitle:)` | 藏青底章节过渡页，金色大编号 |
| `closing-slide(main:, message:)` | 藏青底结束页 |
| `two-col(left, right, ratio:, gutter:)` | 双栏 |
| `card(title:, body)` | 浅底卡片，标题前带金色短块 |
| `stats(((value:, unit:, label:), …))` | 一行数据指标 |
| `note(body, title:)` | 左侧金色竖线的提示框 |
| `tag(label)` | 关键字标签 |
| `agenda(((num:, title:, desc:), …))` | 两列编号提纲 |

## 字体

| 用途 | 字体 |
| --- | --- |
| 标题 | Times New Roman + 黑体（SimHei） |
| 正文 | Times New Roman + 宋体（SimSun） |
| 注释/标签 | Calibri + 微软雅黑（Microsoft YaHei） |
| 代码 | DejaVu Sans Mono |

字体在 `theme.typ` 的 `fonts` 中集中定义；换字体只改这一处。
未安装的字体 Typst 会自动回退，建议本机装有 Times New Roman、黑体、宋体、微软雅黑、Calibri。

## 几个约定

- **页码**：显示的是物理页码（封面 = 01），与 PPT「02」在第二页的写法一致；不需要页码时删掉 `slide.typ` 里那段 `place(top + right, …)`。
- **标题长度**：标题带固定 2.54 cm，标题建议不超过约 30 个汉字；超过会换行并压到金线上。
- **章节页 / 结束页**是藏青底，务必用完再回到 `slide(...)`，否则后一页会沿用深色背景。
- **公式 / 表格 / 图**：`czlab-deck` 已设好公式编号 `(1)`、表头底色与三线表描边、图注自动编号（中文环境下为「图 1」「表 1」）。

## 自定义

- **配色**：`theme.typ` → `palette`（`navy` / `gold` / `mist` / `gray` / `ink` …）。
- **版式**：`theme.typ` → `layout`（边距、标题带高度、正文起点、页脚位置等，单位 cm）。
- **字号**：`theme.typ` → `type-scale`。
- **Logo**：替换 `assets/` 下两张图（深色版用于白底，浅色版用于藏青底），或改 `cover.typ` / `slide.typ` 中的 `image(...)` 路径。
