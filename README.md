# AI Coding Skills

English | [简体中文](./README.zh.md)

A collection of reusable skills for AI coding agents.

## Skills

### init-opensource

**One-line install:**
```bash
npx skills add https://github.com/inscripoem/skills --skill init-opensource
```

**What it does:**
Transforms a personal project into a publishable open-source repository by automating the generation of all necessary files:

- Initialize Git repository + `.gitignore` (auto-detects tech stack)
- Generate `LICENSE` (9 options, MIT recommended by default)
- Generate `CODE_OF_CONDUCT.md` (Contributor Covenant v2.1)
- Generate `CONTRIBUTING.md` (comprehensive guide with table of contents)
- Generate GitHub Issue / PR templates (bug report, feature request, config, PR template)
- Generate `README.md` with badges, installation, quick start, and cross-references
- Multi-language support (English + Chinese + custom languages) with independent Issue/PR template language choice

The user selects which steps to run and which languages to support upfront. Templates are bundled and sourced from authoritative open-source projects.

### dense-cheatsheet

Turn notes into a one- or two-sided A4 cheat sheet with three columns per side.

[![Front and back of the A4 counting and probability sheet, shown side by side](docs/images/preview.webp)](skills/dense-cheatsheet/examples/preview.pdf)

**One-line install:**
```bash
npx skills add https://github.com/inscripoem/skills --skill dense-cheatsheet
```

**What it does:**
The agent groups related formulas, comparisons and worked examples, then builds the sheet from editable Typst files.

- Draws decisions, process steps and two-party exchanges with [native Typst helpers](skills/dense-cheatsheet/references/diagrams.md)
- Fits each column independently and flags columns that exceed the minimum font size limit
- Exports a print-ready PDF, a PNG for each side and per-column font sizes and fill percentages
- Reuses Typst when available and guides setup on Windows, macOS and Linux when needed

[![A decision fork for choosing a counting rule and a probability tree for two draws](docs/images/detail.webp)](docs/images/detail.webp)

[Full PDF](skills/dense-cheatsheet/examples/preview.pdf) · [Example source](skills/dense-cheatsheet/assets/main.typ) · [Layout template](skills/dense-cheatsheet/assets/sheet.typ)

The multi-column layout and tables in this independent Typst template were inspired by [CloudyPage by Penny-Z](https://github.com/Penny-Z/CloudyPage).
