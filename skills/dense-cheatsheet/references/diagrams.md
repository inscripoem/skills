# Diagrams for a single column

Choose the representation by the question the reader needs to answer. Read the source figure and its surrounding text before simplifying it. Follow the user's language and any exam restrictions. Keep the figure adjacent to the rule it replaces and a worked result. Remove redundant prose once all necessary conditions are visible.

| Reader needs to know | Use | Preserve |
|---|---|---|
| Which rule applies? | Decision fork or small flowchart | Test, labels on every branch, distinct outcomes |
| What happens next? | Process or data flow | Order, input, operation, output, feedback path |
| Who sends or verifies what? | Sequence diagram | Participants, direction, message contents, verification point |
| Which paths contribute? | Probability tree | Conditional weights, sample space after each step, path sum |
| What connects to what? | Topology or dependency graph | Boundary, endpoints, edge meanings and direction |
| When can a state change? | State diagram | Initial state, triggers, guards, terminal states |
| How do quantities vary? | Plot, timeline or interval diagram | Scale, units, open endpoints, ordering and exceptions |
| Which values differ? | Aligned table | Shared units and a common comparison axis |

## Native helpers

These functions are defined in the project copy of sheet.typ. Add only those used to the import in main.typ. Insert each call as its own paragraph inside a column. Text, math and arrows inherit the surrounding type size. No diagram package or service is needed.

```typst
#import "sheet.typ": sheet, side, topic, worked, fork, flow, exchange

#let front = side(
  [Protocols], [Decisions · Messages · Checks],
  [
    #topic("A", [Check a response])
    #fork([Does the response match the current challenge?],
      [Yes], [Verify the tag], [No], [Reject])
    #fork([Is the tag valid for both roles and the nonce?],
      [Yes], [Accept once], [No], [Reject])
  ],
  [
    #topic("B", [Read downwards])
    #exchange([Verifier A], [Claimant B],
      ("->", [Fresh nonce $N_A$]),
      ("<-", [MAC over B, A and $N_A$]),
    )
    A checks the tag and retires the nonce after acceptance.
  ],
  [
    #topic("C", [Verify a chain])
    #flow([Trust anchor], [Issuer], [Leaf])
    Check each signature with the parent public key.
  ],
)
#sheet(front)
```

- **fork** takes a question and two label/result pairs. Keep sibling branches comparable. Pair a second decision with the precise branch that reaches it. With more than two cases, draw the actual branches or use a decision table.
- **flow** takes two or three steps. For a longer process use two short rows with explicit step numbers. Use a custom drawing when order alone cannot express the dependency.
- **exchange** takes two participants followed by direction/message pairs in chronological order. The dot marks the sender and the arrow points to the recipient. Use a separate lifeline for a third principal in a custom diagram. Never merge distinct principals to fit this helper.

## Custom vectors and source figures

For loops, graphs, multi-party exchanges and geometric relationships, draw with Typst shapes or supply a local, editable SVG. In the latter case, save the diagram beside the sources in figures/ and embed it with:

```typst
#block(width: 100%, breakable: false)[
  #image("figures/path.svg", width: 100%, alt: "A sends the request through B to C")
]
```

Use a tight viewBox, local resources and explicit arrowheads. Keep labels short. At the default column width of about 183 pt, a 366-unit viewBox renders 14-unit labels at about 7 pt. Recalculate as label units × displayed width / viewBox width. A fixed SVG scales with its displayed width, independently of the fitted body size. Use high contrast, line styles, symbols and direct labels that survive grayscale printing. For uploaded figures preserve the meaningful axes, labels, legend and units. Use a local export for Mermaid sources when a renderer is available. Raw Mermaid is not Typst. Never send private course materials to an online renderer.

## Proof before delivery

Trace every path against the source. Recalculate branch weights and check that each probability fork sums to one. Read exchanges from both endpoints. Verify line crossings, feedback, arrowheads and subscripts at the intended print scale in color and grayscale. Treat missing symbols, clipped labels, ambiguous arrows and accidental wraps as defects even when the height metric passes. Shorten labels, split the figure or move a topic before shrinking it. Rebuild from the delivered sources, including any linked SVGs. Do not claim a paper test based on a screen preview.
