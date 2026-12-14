// =============================================================================
// personal-mdpi.typ — 个人精修非对称期刊风排版引擎（纯黑极简定稿版）
// 内置两套中英和谐字体预设：
//   - preset: "wenkai" (默认) -> Palatino + 霞鶩文楷（温润书卷，日常主力）
//   - preset: "serif"  (备选) -> Palatino + 思源宋体（顶刊出版，正式场合）
// 日常修改页眉、页脚、配色、字体请直接在正文文件最顶部的 `config` 里改。
// =============================================================================

#let _default-colors = (
  primary:     rgb("#000000"), // 主色（标题、粗线、表头文字、左侧强调条）
  accent:      rgb("#000000"), // 强调色（眉题标签、TL;DR 标题）
  ink:         rgb("#111111"), // 正文墨色
  muted:       rgb("#555555"), // 次要信息（页眉、页脚、图注、Metadata）
  tint:        rgb("#F5F5F5"), // 极浅灰底（Callout / TL;DR / 代码块）
  tint-strong: rgb("#EAEAEA"), // 表头淡灰底
  highlight:   rgb("#F2F2F2"), // 表格重点行微灰底
  rule:        rgb("#CCCCCC"), // 细分隔线
)

#let _font-presets = (
  wenkai: (
    font-en:         "Palatino",
    font-zh-heading: "霞鶩文楷",
    font-zh-body:    "霞鶩文楷",
    font-size:       10.0pt,
    cjk-scale:       0.98em,
  ),
  serif: (
    font-en:         "Palatino",
    font-zh-heading: "Noto Serif CJK SC",
    font-zh-body:    "Noto Serif CJK SC",
    font-size:       10.0pt,
    cjk-scale:       0.95em,
  ),
)

#let _color-state = state("personal-mdpi-colors", _default-colors)

// 重点提示框（纯黑左竖条 + 极浅灰底）
#let callout(title: none, body) = context {
  let c = _color-state.get()
  block(
    width: 100%,
    fill: c.tint,
    stroke: (left: 2.2pt + c.primary),
    inset: (x: 11pt, y: 8.5pt),
    breakable: false,
    above: 0.7em,
    below: 0.8em,
  )[
    #if title != none [
      #text(weight: "bold", fill: c.primary, size: 9.5pt)[#title]
      #v(2pt)
    ]
    #set text(size: 9.4pt)
    #body
  ]
}

// 统计数据三线表（去竖线、自动关闭两端对齐防拉宽、支持重点行微灰高亮）
#let stat-table(
  columns: auto,
  align: auto,
  headers: (),
  rows: (),
  highlight-rows: (),
  caption: none,
) = context {
  let c = _color-state.get()
  let total-rows = rows.len()
  let tbl = {
    set par(justify: false, leading: 0.55em)
    table(
      columns: columns,
      align: align,
      stroke: (_, y) => (
        top: if y == 0 { 1.2pt + c.primary } else if y == 1 { 0.75pt + c.primary } else { 0.35pt + c.rule },
        bottom: if y == total-rows { 1.2pt + c.primary } else { none },
      ),
      fill: (_, y) => if y == 0 {
        c.tint-strong
      } else if (y - 1) in highlight-rows {
        c.highlight
      } else {
        none
      },
      inset: (x: 7pt, y: 6pt),
      table.header(..headers.map(h => text(weight: "bold", fill: c.primary, size: 9pt)[#h])),
      ..rows.flatten(),
    )
  }
  if caption != none {
    figure(tbl, caption: caption)
  } else {
    tbl
  }
}

// 第 2 页及以后跨左侧留白的通栏容器（适合双栏数据图与宽表）
#let wide(body) = pad(left: -4.3cm, body)

#let personal-mdpi(
  // --- 字体预设："wenkai"（默认，霞鹜文楷） | "serif"（正式出版，思源宋体） ---
  preset: "wenkai",
  // --- 页眉与页脚（由正文文件最顶部传入） ---
  header-left: none,
  header-right: none,
  footer-left: none,
  footer-right: auto, // auto = 自动显示 "1 / N"，也可填自定义内容或 none 隐藏
  show-header-rule: true,
  show-footer-rule: true,
  // --- 可选单字体微调（填 auto 时自动跟随 preset） ---
  font-en: auto,
  font-zh-body: auto,
  font-zh-heading: auto,
  font-math: "New Computer Modern Math",
  font-code: "Source Code Pro",
  font-size: auto,
  cjk-scale: auto,
  // --- 配色配置（默认纯黑极简，后续决定颜色时直接覆盖即可） ---
  colors: (:),
  // --- 文档元信息 ---
  category: "TECHNICAL NOTE",
  title: [Untitled Report],
  subtitle: none,
  author: "mmmlikestomato",
  affiliation: none,
  date: datetime.today().display("[year]-[month]-[day]"),
  keywords: (),
  tldr: none,
  abstract: none,
  body,
) = {
  let c = if type(colors) == dictionary { _default-colors + colors } else { _default-colors }
  _color-state.update(c)

  let fp = if preset in _font-presets { _font-presets.at(preset) } else { _font-presets.wenkai }
  let en = if font-en == auto { fp.font-en } else { font-en }
  let zh-body = if font-zh-body == auto { fp.font-zh-body } else { font-zh-body }
  let zh-head = if font-zh-heading == auto { fp.font-zh-heading } else { font-zh-heading }
  let fsize = if font-size == auto { fp.font-size } else { font-size }
  let cscale = if cjk-scale == auto { fp.cjk-scale } else { cjk-scale }

  // 严格隔离中西文字体（clreq 推荐）
  let body-fonts = ((name: en, covers: "latin-in-cjk"), zh-body)
  let heading-fonts = ((name: en, covers: "latin-in-cjk"), zh-head)
  let ui-fonts = ((name: en, covers: "latin-in-cjk"), zh-head)

  set document(title: title, author: author)
  set page(
    paper: "a4",
    margin: (top: 2.0cm, bottom: 1.85cm, left: 6.1cm, right: 1.8cm),
    header: context {
      if header-left != none or header-right != none {
        set text(font: ui-fonts, size: 8.2pt, fill: c.muted)
        pad(left: -4.3cm)[
          #grid(
            columns: (1fr, auto),
            [#if header-left != none [#header-left]],
            [#if header-right != none [#header-right]],
          )
          #if show-header-rule [
            #v(-4pt)
            #line(length: 100%, stroke: 0.45pt + c.rule)
          ]
        ]
      }
    },
    footer: context {
      let right-content = if footer-right == auto {
        counter(page).display("1 / 1", both: true)
      } else {
        footer-right
      }
      if footer-left != none or right-content != none {
        set text(font: ui-fonts, size: 8.2pt, fill: c.muted)
        pad(left: -4.3cm)[
          #if show-footer-rule [
            #line(length: 100%, stroke: 0.45pt + c.rule)
            #v(-4pt)
          ]
          #grid(
            columns: (1fr, auto),
            [#if footer-left != none [#footer-left]],
            [#if right-content != none [#right-content]],
          )
        ]
      }
    },
  )

  set text(
    font: body-fonts,
    size: fsize,
    fill: c.ink,
    lang: "zh",
    region: "cn",
    cjk-latin-spacing: auto,
  )
  set par(leading: 0.82em, spacing: 0.85em, justify: true)

  // 汉字光学微缩，保证中英视觉高度与页面灰度和谐一致
  show regex("[\u{4e00}-\u{9fff}]+"): set text(size: cscale)

  show math.equation: set text(font: font-math)
  set math.equation(numbering: "(1)")

  show raw.where(block: false): it => box(
    fill: c.tint,
    inset: (x: 3pt, y: 1pt),
    outset: (y: 1pt),
    radius: 2pt,
    text(font: (font-code, zh-head), size: 8.6pt, fill: c.primary, it),
  )
  show raw.where(block: true): it => block(
    width: 100%,
    fill: c.tint,
    stroke: 0.45pt + c.rule,
    inset: 9pt,
    radius: 2pt,
    text(font: (font-code, zh-head), size: 8.5pt, it),
  )

  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    v(0.75em)
    set text(font: heading-fonts, size: 12pt, weight: "bold", fill: c.primary)
    block(below: 0.45em, sticky: true)[#it]
  }
  show heading.where(level: 2): it => {
    v(0.55em)
    set text(font: heading-fonts, size: 10.4pt, weight: "bold", fill: c.ink)
    block(below: 0.35em, sticky: true)[#it]
  }

  show figure.caption: it => {
    set text(font: ui-fonts, size: 8.5pt, fill: c.muted)
    v(3pt)
    it
  }

  // 全宽顶部标题区
  pad(left: -4.3cm)[
    #if category != none [
      #text(font: ui-fonts, size: 8.3pt, weight: "bold", fill: c.accent, tracking: 0.1em)[#category]
      #v(2pt)
    ]
    #text(font: heading-fonts, size: 18pt, weight: "bold", fill: c.primary)[#title]
    #if subtitle != none [
      #v(2pt)
      #text(font: ui-fonts, size: 9.6pt, fill: c.muted)[#subtitle]
    ]
    #v(5pt)
    #line(length: 100%, stroke: 1.4pt + c.primary)
  ]
  v(0.45em)

  // 首页左侧栏（Metadata + Keywords + TL;DR）
  context {
    let y0 = here().position().y - 2.0cm
    place(
      top + left,
      dx: -4.3cm,
      dy: y0,
      block(width: 3.75cm)[
        #set text(font: ui-fonts, size: 8.2pt, fill: c.muted)
        #set par(leading: 0.62em, spacing: 0.55em, justify: false)
        #text(weight: "bold", fill: c.primary, size: 8pt, tracking: 0.06em)[METADATA]
        #v(-2pt)
        #line(length: 100%, stroke: 0.5pt + c.primary)
        *Author*: #author \
        #if affiliation != none [*Affiliation*: #affiliation \ ]
        *Date*: #date

        #if keywords.len() > 0 [
          #v(0.5em)
          #text(weight: "bold", fill: c.primary, size: 8pt, tracking: 0.06em)[KEYWORDS]
          #v(-2pt)
          #line(length: 100%, stroke: 0.5pt + c.primary)
          #keywords.join(" · ")
        ]

        #if tldr != none [
          #v(0.6em)
          #block(
            width: 100%,
            fill: c.tint,
            stroke: (left: 2pt + c.primary),
            inset: (x: 7pt, y: 7pt),
          )[
            #text(weight: "bold", fill: c.primary, size: 8pt)[核心速览 · TL;DR]
            #v(2.5pt)
            #text(font: body-fonts, size: 8.2pt, fill: c.ink)[#tldr]
          ]
        ]
      ],
    )
  }

  if abstract != none {
    block(width: 100%, below: 0.75em)[
      #text(font: heading-fonts, weight: "bold", fill: c.primary)[Abstract / 摘要：]#abstract
    ]
    line(length: 100%, stroke: 0.45pt + c.rule)
    v(0.25em)
  }

  body
}
