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

1. Create a `.typ` file importing `personal-mdpi.typ` (`personal-mdpi`, `callout`, `stat-table`, `wide`) by referencing `/Users/majianqiang/.gemini/antigravity/scratch/typst-kit/personal-mdpi.typ` via `--root` or local copy, starting with the top-level `#let config = (...)` block (`preset: "wenkai"` by default; switch to `"serif"` when formal journal output is requested; use `colors: (:)` for pure black default).
2. **Tables & Cross-References**:
   - Use `#stat-table(...)` for borderless 3-line statistical tables (it automatically sets `par(justify: false)` to avoid stretched headers/cells).
   - When referencing a table via `@tbl:id`, wrap `#stat-table(..., caption: none)` inside an outer `#figure(kind: table, ..., caption: [...]) <tbl:id>` because `stat-table` uses `context`.
   - Do NOT repeat `"表 1："` or `"图 1："` inside `caption`, as `lang: "zh"` auto-numbers figures/tables.
   - Leave a space before `(` after math subscripts like `T_"MZI" (lambda)`.
   - Wrap short bullet lists containing long inline `` `raw` `` code spans in `#[ #set par(justify: false) ... ]` to avoid stretched Chinese character spacing.
3. **Publication-Grade Monochrome Charts (Data Reports)**:
   - Match the report's visual system: `Palatino` serif font, pure-black/grayscale palette (`#000000`, `#444444`, `#808080`, `#EAEAEA`) paired with distinct line styles (`-`, `--`, `-.`) and markers, direct end-of-line labels, no top/right spines, exported as vector SVG (`svg.fonttype: "path"`) + PNG preview.
   - Always inspect each generated chart PNG via `read_file` before embedding to catch clipped labels or overlapping annotations.
   - On Page 2+ (where the left `4.3cm` margin is free), wrap dual-panel figures or wide tables in `#wide[...]` (`width: 86%–94%`) for editorial magazine-grade proportions.
4. **Compile & Mandatory Page-by-Page Visual QA**:
   ```bash
   typst compile <doc>.typ <doc>.pdf
   pdftoppm -png -r 150 <doc>.pdf /tmp/typst_check
   ```
   Always inspect **every** rendered PNG page via `read_file` before delivering — never stop at exit code 0. Fix orphan 1–3 line spillover pages, large awkward bottom gaps, stretched table/code lines, or clipped chart labels until every page is visually balanced.
