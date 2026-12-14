// Three equal A4 columns. All content is native Typst markup.
#let navy = rgb("122c43")
#let ink = rgb("111e29")
#let teal = rgb("00665f")
#let rust = rgb("993e22")
#let colors = (teal, rgb("214f82"), rgb("603c7a"), teal, rust)
#let margin = 5.6mm
#let gap = 2.6mm
#let width = 210mm - 2 * margin
#let col-width = (width - 2 * gap) / 3
#let col-height = 297mm - 2 * margin - 18pt
#let cjk = sys.inputs.at("cjk", default: "")
#let families = ("Libertinus Serif",) + (if cjk == "" { () } else { (cjk,) }) + ("New Computer Modern Math",)

#let topic(id, title, hint: []) = {
  let match = id.match(regex("[0-9]+"))
  let color = if match == none { teal } else { colors.at(calc.rem(int(match.text) + 4, 5)) }
  block(width: 100%, fill: color.lighten(89%), above: .49em, below: .46em, inset: (right: .38em))[
    #set text(weight: "bold", fill: color)
    #box(fill: color, inset: (x: .36em, y: .36em), text(size: .95em, fill: white, id))#h(.4em)#text(size: 1.03em, title)#h(1fr)#text(size: .82em, hint)
  ]
}

#let worked(body) = block(width: 100%, fill: rgb("fff2dc"),
  inset: (x: .38em, y: .39em), spacing: .44em, body)

#let styled(body, size) = {
  set text(size: size, top-edge: "cap-height", bottom-edge: "baseline", hyphenate: false)
  set par(leading: .38em, spacing: .46em)
  set block(spacing: .46em)
  show strong: set text(fill: teal)
  show table: set text(size: .94em)
  set table(
    stroke: none, inset: (x: .24em, y: .265em),
    fill: (_, y) => if y == 0 { navy } else if calc.odd(y) { rgb("edf2f5") } else { rgb("f9fafb") },
  )
  show table.cell.where(y: 0): set text(fill: white, weight: "bold")
  show table.cell.where(x: 0): set text(weight: "bold")
  block(width: col-width, breakable: false, body)
}

#let fit(body, number, minimum, maximum) = context {
  let height(size) = measure(styled(body, size)).height
  let low = minimum
  let high = maximum
  assert(height(low) <= col-height, message: "Column " + str(number) + " exceeds the minimum size limit. Shorten it or move a topic.")
  for _ in range(12) {
    let mid = (low + high) / 2
    if height(mid) > col-height { high = mid } else { low = mid }
  }
  metadata((column: number, body: low, fill: calc.round(100 * height(low) / col-height, digits: 1)))
  styled(body, low)
}

#let side(title, index, left, middle, right) = (
  title: title, index: index, columns: (left, middle, right),
)

#let sheet(minimum: 6.8pt, maximum: 11pt, ..args) = {
  let pages = args.pos()
  assert(pages.len() in (1, 2), message: "Supply one or two sides.")
  assert(minimum > 0pt and minimum <= maximum, message: "Invalid font size range.")
  set page(paper: "a4", margin: margin)
  set text(font: families, overhang: false, fill: ink, lang: "en")
  for (i, item) in pages.enumerate() {
    if i > 0 { pagebreak() }
    let banner = [
      #set text(weight: "bold", fill: navy)
      #text(size: 9pt, ("A   ", "B   ").at(i))#text(size: 9pt, item.title)#h(1fr)#text(size: 7.4pt, item.index)
    ]
    context {
      assert(measure(block(width: width, banner)).height <= 15pt, message: "Shorten the page header.")
    }
    block(width: 100%, height: 16pt, spacing: 0pt, banner)
    grid(columns: (col-width,) * 3, column-gutter: gap,
      ..item.columns.enumerate().map(pair => fit(pair.last(), 3*i + pair.first() + 1, minimum, maximum)))
  }
  context {
    assert(counter(page).final().first() == pages.len(), message: "Unexpected extra page.")
  }
}

// Keep labels at the current column size and let the grid wrap them.
#let node(body, dark: false) = block(
  width: 100%, inset: (x: .26em, y: .35em), radius: .22em,
  fill: if dark { navy } else { rgb("e4f1ef") },
  align(center, text(fill: if dark { white } else { ink }, weight: "bold", body)),
)

#let fork(question, left-label, left-result, right-label, right-result) = block(
  width: 100%, breakable: false,
  grid(columns: (1fr, 1fr), column-gutter: .52em, row-gutter: .22em,
    align: center + horizon,
    grid.cell(colspan: 2, node(question, dark: true)),
    [↙ #left-label], [#right-label ↘],
    node(left-result), node(right-result),
  ),
)

#let flow(..steps) = {
  let items = steps.pos()
  assert(items.len() in (2, 3), message: "Use two or three steps per row.")
  let cells = ()
  for (i, item) in items.enumerate() {
    if i > 0 { cells.push([→]) }
    cells.push(node(item, dark: i == 0))
  }
  block(width: 100%, breakable: false,
    grid(columns: (1fr, 1.4em) * (items.len() - 1) + (1fr,),
      align: center + horizon, ..cells))
}

// Each message is a (direction, label) pair. Time runs down the page.
#let exchange(sender, peer, ..messages) = {
  let rows = ()
  for (i, msg) in messages.pos().enumerate() {
    let (direction, label) = msg
    assert(direction in ("->", "<-"), message: "Expected -> or <-.")
    let forward = direction == "->"
    rows.push(grid.cell(colspan: 2, block(width: 100%, inset: .3em,
      fill: if calc.even(i) { rgb("edf2f5") } else { rgb("f8fafa") },
      grid(columns: (1.5em, 1fr, 1.5em), align: center + horizon,
        if forward { [●] } else { [←] }, label,
        if forward { [→] } else { [●] }))))
  }
  block(width: 100%, breakable: false, grid(columns: (1fr, 1fr),
    column-gutter: .4em, node(sender, dark: true), node(peer), ..rows))
}
