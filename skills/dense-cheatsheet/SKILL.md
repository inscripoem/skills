---
name: dense-cheatsheet
description: Turn lecture slides, revision outlines, study notes or formulas into a dense printable A4 cheat sheet (速查表、小抄、cheatsheet), one or two sides, with three balanced columns, worked examples, tables and editable sources. Use for constrained reference sheets and fitting revisions, not long reports.
---

# Dense A4 cheat sheets

Resolve paths relative to this SKILL.md. Before rendering, follow [runtime setup](references/setup.md). Reuse Typst or install only the matching engine when missing. Check fonts for the requested language. The launchers do not download software.

## Select and organize the material

- Read the actual exam instructions and revision priorities when available. Distinguish one physical sheet from one printed side. Respect limits on sides, language, size and allowed material. If unspecified, use one A4 sheet printed on both sides and state that assumption. Use the requested language, otherwise the language of the assessment.
- Map each topic to a lookup action. Allocate space by marks and task difficulty. Keep related formulas, exceptions and numerical examples together. Start a beginner section with the clue in the question, define the symbols, show the first operation and end with a checked result or an answer sentence. State conditions that change the answer.
- Prefer contrasts in tables, short worked examples and precise definitions. Drop preambles, repeated headings, decoration and process notes. Recompute numerical examples. Keep optional study guidance outside the print area. Do not copy the example subject into a new course.

## Author in native Typst

Create a fresh project directory. Copy [sheet.typ](assets/sheet.typ) and [main.typ](assets/main.typ) into it as siblings. The [full-page preview](examples/preview.pdf) shows the example. Replace its topics, index and document title for the actual assignment. Keep the template in the project so the result also works outside the agent. The only build dependency is Typst.

A minimal single-sided main.typ looks like this:

```typst
#import "sheet.typ": sheet, side, topic, worked

#let front = side(
  [Probability], [01 Counting · 02 Selection · 03 Repetition],
  [
    #topic("01", [Fill positions], hint: [order])
    *Order matters.* Multiply the remaining choices.
    #worked[Three medals among five people give $5 times 4 times 3 = 60$.]
  ],
  [
    #topic("02", [Choose a group])
    #table(columns: (auto, 1fr), [Task], [Result], [Select three], [$binom(5,3) = 10$])
  ],
  [
    #topic("03", [Allow repetition])
    With $n$ choices per step, $r$ steps have $n^r$ possible sequences.
  ],
)
#sheet(front)
```

- For duplex, define back with another side call and finish with one `#sheet(front, back)`. Keep topic IDs unique. Each side takes a title, an index and three content blocks in reading order. Write normal Typst markup with blank lines between paragraphs. Use inline math, native tables with a header row, and worked blocks for solved examples.
- Split at topic boundaries first. Keep each heading, worked problem and table together. Prefer short hints to wrapped header bars. Keep long formulas breakable or split the calculation into intermediate steps.
- The default is portrait A4 with 5.6 mm margins and 2.6 mm gutters. Each column fits independently between 6.8 and 11 pt. Tables use 94% of that size. Set the range explicitly when needed, e.g. `#sheet(front, back, minimum: 7pt, maximum: 9pt)`. Change layout parameters only in the project copy.
- For a PDF without the helper scripts, run `typst compile main.typ sheet.pdf` in the project. Use the launchers below to generate inspection images and measurements as well.

## Render and inspect

Replace SKILL and PROJECT with absolute paths. The project output subdirectory is reserved for regenerated artifacts. Use a fresh project for each revision or save earlier output first.

- Linux or macOS: `sh "SKILL/scripts/build.sh" "PROJECT"`
- Windows PowerShell: `& "SKILL\scripts\build.cmd" "PROJECT"`

Check exit status. A failed build can leave earlier files in output. Read output/metrics.json for body size in points and vertical fill percent per column. The template stops if a column exceeds the limit, the header wraps too far or pagination changes. Rebalance content before reducing type. Aim for at least 7 pt body text and 97% vertical fill when enough material exists. Fill sparse columns with useful exceptions or worked steps supported by the source. Do not pad thin material.

Inspect each newly rendered output/page-1.png and, for duplex, output/page-2.png. Check tiny exponents, clipped formulas, missing glyphs, table wrapping, column edges and last lines. Vertical fill cannot detect horizontal overflow. Split long unbreakable strings and rerender. Check coverage against the original outline and count PDF pages. Return output/sheet.pdf and editable sources, report actual sizes and any limitations. Print A4 portrait at actual size, one page per side, long-edge duplex if applicable.

## Design reference

The multi-column layout and compact tables were inspired by [CloudyPage by Penny-Z](https://github.com/Penny-Z/CloudyPage). This skill uses an independently written Typst template and contains no CloudyPage source code.
