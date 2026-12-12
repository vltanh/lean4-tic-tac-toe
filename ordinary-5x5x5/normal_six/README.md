# Complete continuation against the normal O6 set

This package composes the completed defensive families into an ordinary
nonloss strategy from **every nonwinning seven-X position** satisfying

```
X7 contains A = {1,120}
O6 = C = {0,4,33,62,91,124}
```

There are **167,548,993** such positions. O reaches a permanent defensive
certificate or wins by **O10**. Every legal later X move is covered.
The fixed occupied-set assumptions are essential: this does not establish
an earlier opening policy or the empty-board outcome. The proof is an
independently checked certificate composition, not a Lean theorem.

Cells use `25*x + 5*y + z`, with coordinates 0 through 4. The raw domain
contains `C(117,5)=167,549,733` sets; exactly 740 already win for X. There
are no other exclusions. In particular, the 25 auxiliary both-endpoint
positions omitted by the earlier reachable-prefix census are included
here through `both_inner`.

## Disjoint dispatch

Let the counter endpoints be 31 and 93. The following rows partition the
entire nonwinning domain.

| X-owned endpoints | Condition | Complete route | Roots | Bound |
|---|---|---|---:|---|
| Both | Any | `both_inner` |246,905 | O7 |
|93 only | Any | `normal_seventh` |6,913,330 | O8 |
|31 only | Any | `inner_seventh` |6,913,330 | O8 |
| Neither | Quiet, or the unique four has hole 31 | O7=31 counter, then `normal_universal` |153,298,764 | O8 |
| Neither | The unique four has hole 93 | `endpoint93` |444 | O8 |
| Neither | Other four, on a line meeting A | `clean_forced_companions` |146,520 | O10 |
| Neither | Other four, on a line avoiding A | `nonstar_companions` |29,700 | O10 |

The two single-endpoint families include their current-four collisions,
quiet fork guards, and all source-exclusion exceptions. They are used at
their actual occupied sets, independently of how those sets were reached.

## Why the partition is exhaustive

The checker regenerates all 109 ordinary winning lines. Every C-live line
contains at most one fixed X mark from A. It also enumerates the minimum
union of two distinct live four-lines with A included: at least eight X
marks are needed. Thus every seven-X member has at most one current four.

All 186,592 current-four roots are generated from their line, missing
hole, and arbitrary remaining X marks. The checker binds each one to its
selected source domain. The exact route counts for these roots are 56
both-endpoint,4,714 in each single-endpoint pattern,444 hole 31,444 hole 93,
146,520 clean-star and 29,700 nonstar roots.

Winning roots are independently regenerated as well:740 in total,
comprising 720 with neither endpoint and ten in each single-endpoint
pattern. The remaining quiet counts follow from the exact binomial
domain sizes. No search sample or discovery coverage count supplies this
partition.

For a root with neither endpoint owned, the only new route in this
composition is the immediate counter. If X is quiet, or its sole four
has hole 31, O7=31 leaves no live X four. The line
`{0,31,62,93,124}` then threatens an O win at 93. X8 cannot win immediately.
If X8 is elsewhere, O8=93 wins; if X8=93, the actual position belongs to
the complete `normal_universal` family.

For any other four, O7 must occupy its hole h. If its line meets A,
the resulting actual state belongs to one of the 24 clean star frames.
If it avoids A, neither endpoint lies on that line, so it belongs to the
270 nonstar line/hole frames. The respective packages already cover
every later X move and bound their delayed counters by O10.

## Dependencies and checking

The component theorems are explicit proof dependencies:

* `normal_universal` and `normal_companion`, the two complete degree-five
  source families;
* `both_inner`, `normal_seventh`, and `inner_seventh`;
* `endpoint93`, `clean_forced_companions`, and `nonstar_companions`.

This package adds no certificate archive. Its actual response interface
calls those checked source interfaces and verifies that every returned
state has exactly the actual X/O occupied sets. A virtual O win cannot
serve as an actual terminal result.

From the repository root:

```bash
python3 -B ordinary-5x5x5/normal_six/verify.py
```

The default gate rebuilds the exact disjoint domain, binds every
current-four root, and exercises every dispatch branch in actual move
order, including the O10 continuations. The already completed source
theorems remain explicit dependencies.

To rerun every dependency as well, including both complete degree-five
proofs from original masks:

```bash
python3 -B ordinary-5x5x5/normal_six/verify.py --full-sources
```

Full source replay requires a C++20 compiler. Each source gate must finish
successfully. The composition gate bounds memory and restores the prior
resource limit and exact-game solver when it finishes.

## Actual response interface

Add `ordinary-5x5x5` to Python's module path:

```python
from normal_six.strategy import Family, start, advance

family = Family()
o7, node = start(x7, family)
while node["mode"] == "delegated":
    x_move = ...  # The next actual legal X move.
    o_move, node = advance(node, x_move, family)
```

`start` returns the actual legal O7 reply. Every subsequent `advance`
returns the actual O reply and updated state. A `handoff` node contains
the permanent defensive certificate. An `OWIN` node contains an actual
O winning line. The delegated counter code also has a generic full-board
`DRAW` terminal, though this family hands off or wins by O10.
