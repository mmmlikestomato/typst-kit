# typst-kit (`personal-mdpi`)

A minimalist, pure-black monochrome **Typst** template for bilingual (Chinese + English) technical briefs, research notes, math formulas, and statistical tables — inspired by the asymmetric European journal layout of `splendid-mdpi`.

## Highlights

- **Pure-Black Monochrome Editorial Design**: Asymmetric left `1/3` metadata + TL;DR sidebar and right `2/3` body column on A4 paper.
- **Top-Level User Config**: Headers, footers, page numbers, divider rules, font presets, colors, and metadata all live at the very top of `my_report.typ` for effortless editing.
- **Harmonized CJK–Latin Typography (`clreq`)**: Uses Typst `covers: "latin-in-cjk"`, `lang: "zh"`, `region: "cn"`, `cjk-latin-spacing: auto`, and optical CJK size scaling (`cjk-scale`) to eliminate visual dissonance.
- **Two Built-In Font Presets** (1-word switch via `preset:`):
  - **`"wenkai"` (Default)**: `Palatino` + `霞鶩文楷` (`LXGW WenKai`) — warm, readable humanist feel for daily notes and deep reading.
  - **`"serif"` (Formal)**: `Palatino` + `Noto Serif CJK SC` (思源宋体) — classic archival journal feel for formal submissions.
- **Built-In Components**: `#callout(title: [...])[...]` highlight block, `#stat-table(...)` borderless 3-line statistical table (auto-unjustified to prevent stretched headers/numbers), and `#wide[...]` full-width container for Page 2+ dual-panel figures & wide tables.
- **Agent-Ready**: Includes `SKILL.md` for seamless Antigravity / AI Agent PDF generation.

---

## Visual Previews

### Default Preset — `preset: "wenkai"` (`Palatino` + `霞鶩文楷`)
![Wenkai Preset Preview](./assets/preview_wenkai.png)

### Formal Preset — `preset: "serif"` (`Palatino` + `Noto Serif CJK SC`)
![Serif Preset Preview](./assets/preview_serif.png)

---

## Quick Start (macOS)

### 1. Install Typst and open-source CJK fonts
```bash
brew install typst
brew install --cask font-lxgw-wenkai font-noto-serif-cjk-sc
```

### 2. Compile
```bash
typst compile my_report.typ my_report.pdf
```

### 3. Switch between presets
Edit line 10 of `my_report.typ`:
```typst
preset: "wenkai", // or "serif"
```

## Files
- `personal-mdpi.typ` — Core pure-black Typst template engine
- `my_report.typ` — Ready-to-edit starter document with top-level `config`
- `my_report.pdf` / `v2_serif_journal.pdf` / `v3_wenkai_humanist.pdf` — Sample outputs
- `SKILL.md` — Antigravity global skill definition
