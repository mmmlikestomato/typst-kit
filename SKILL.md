---
name: typst-studio
description: >-
  Generate publication-grade bilingual (Chinese + English) PDF documents with
  math formulas and statistical tables using the user's finalized pure-black
  `personal-mdpi` Typst template (`wenkai` default preset: Palatino + 霞鶩文楷;
  `serif` formal preset: Palatino + Noto Serif CJK SC). Use when the user asks
  to format notes, research briefs, reports, or paper summaries into
  high-aesthetic PDFs via Typst. Triggers include "用Typst排版",
  "做成高颜值PDF", "帮我排版成PDF", "用我的模板出PDF", "切换思源宋体版".
---

# Personal Typst Studio Skill (`personal-mdpi` Finalized)

Produce clean, pure-black monochrome bilingual A4 PDFs using the user's
finalized template at `/Users/majianqiang/.gemini/antigravity/scratch/typst-kit/personal-mdpi.typ`.

## User's Finalized Typography Preferences
- **Layout**: `personal-mdpi` only (asymmetric left 1/3 metadata/TL;DR sidebar + right 2/3 main body, A4).
- **Color**: Pure black monochrome (`#000000` primary, `#111111` ink, `#555555` muted, `#F5F5F5` tint, `#CCCCCC` rule) unless the user requests a color change.
- **Two Retained Font Presets** (both enforce `covers: "latin-in-cjk"`, `lang: "zh"`, `region: "cn"`, and CJK optical scaling):
  - **`preset: "wenkai"` (DEFAULT — use this first!)**: `Palatino` + `霞鶩文楷` (`cjk-scale: 0.98em`) — warm, humanist, effortless for daily reading and notes.
  - **`preset: "serif"` (FORMAL ALTERNATIVE)**: `Palatino` + `Noto Serif CJK SC` (`cjk-scale: 0.95em`) — formal archival academic journal feel for submissions.
- **File Structure Rule (IMPORTANT)**: Always place a clearly commented `#let config = (...)` block at the **VERY TOP** of every `.typ` file (header left/right, footer left/right, rule toggles, `preset`, `colors`, title/subtitle/author/date/keywords/tldr/abstract) so the user can edit metadata and headers/footers directly without touching template internals.

## Standard Workflow

1. Create a `.typ` file importing `personal-mdpi.typ` (referencing `/Users/majianqiang/.gemini/antigravity/scratch/typst-kit/personal-mdpi.typ` via `--root` or local copy), starting with the top-level `#let config = (...)` block (`preset: "wenkai"` by default; switch to `"serif"` when formal journal output is requested).
2. Use `#callout(title: [...])[...]` for key takeaways and `#stat-table(...)` for borderless 3-line statistical tables (do NOT repeat `"表 1："` inside `caption`, as Typst auto-numbers Chinese tables; leave a space before `(` after math subscripts like `T_"MZI" (lambda)`).
3. Compile and visually verify:
   ```bash
   typst compile <doc>.typ <doc>.pdf
   pdftoppm -png -r 140 <doc>.pdf /tmp/typst_check
   ```
   Always inspect the rendered PNG page(s) via `read_file` to guarantee zero warnings, clean CJK-Latin balance, and no orphan 1–2 line overflow pages before handing back the PDF.
