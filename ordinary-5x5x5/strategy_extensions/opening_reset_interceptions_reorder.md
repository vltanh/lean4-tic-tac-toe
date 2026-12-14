# Reversing two forced blocks

This extension closes **456 of the 856 labelled X9=31 interceptions**
after a distinct second block in `threat_closure_replay`. O plays **93
on move 9** and reaches a permanent Maker–Breaker defense. The other
**400** positions, whose second four lies on a line through 1 or 120,
remain outside this theorem.

All these later interceptions are covered by the concurrent
[clean post-block controller](../clean_forced_companions/README.md). The
reversed-block argument is a smaller source reuse proof for the stated
456 cases, rather than a claim of new coverage beyond that controller.

The argument uses the completed companion theorem in
[`nonstar_companions`](../nonstar_companions/README.md). It adds no
support archive or response table. The default gate checks the exact
source hypotheses for all 456 positions and replays two literal source
certificates; `--full-source` freshly checks every one of the 456
source uses.

## Exact position and exchange

Write

```
B = {1,120}
C = {0,4,33,62,91,124}.
```

Choose one of the 20 early-reset roots. Its first four is on line L1,
with hole h, and

```
X5 = B ∪ (L1−{h}).
```

After O6=0 and O7=124, suppose the three new X marks make a second four
on L2, with a different hole k≠31. O8=k blocks it. Consider X9=31.

The established reset geometry says L2 meets X5 exactly once. This
extension assumes **L2 is disjoint from B**. Therefore the meeting
point u is one of the three extra marks on L1. Write e,f for the other
two:

```
X9 = B ∪ (L2−{k}) ∪ {31,e,f}
O8 = C ∪ {h,k}.
```

L2 avoids B, C, 31 and 93. The following exact position is consequently
one of the completed companion sources:

```
virtual X8 = B ∪ {31} ∪ (L2−{k}) ∪ {e}
virtual O7 = C ∪ {93}.
```

Its unique four has hole k, so the companion defense first plays k.
Now feed f to that permanent defense. The old line L1 has become an
unblocked four with hole h, so its next reply is forced to h.

Both virtual blocks are already actual O marks, in the reverse order.
Actual **O9=93** makes both X and O sets exactly equal to the virtual
permanent state. This is ordinary move-order equality: no virtual O
win replaces an actual reply, and no extra pass is assumed.

## Exhaustive geometric partition

The module regenerates all 109 winning lines and uses the existing
early-reset roots. Among the 856 second-block obligations:

| Second line L2 | Labelled positions | Result |
|---|---:|---|
| Disjoint from B | 456 | The companion source and reversed blocks apply |
| Contains 1 or 120 | 400 | Explicitly rejected by this extension |

The gate checks the entire nonstar source domain, both unique forced
holes, legal omitted and restored marks, and final occupied-set equality.
It does not enumerate later histories. Any order of the three second-line
marks reaches the same X8/O8 position; the adapter fixtures exercise all
six orders for two different first-line anchors.

## Interface and replay

`opening_reset_interceptions_reorder.advance` extends the earlier
interception controller. It handles `second_block` followed by X31 using
this theorem and delegates the earlier proved routes to the frozen
ghost-erasure extension. A second star line raises
`SetupInterception`; it is not silently treated as a draw.

From the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_reorder.py
python3 -B ordinary-5x5x5/strategy_extensions/opening_reset_interceptions_reorder.py --full-source
```

The default replay checks two original planar-mask certificates, 12
actual ordered routes, and 214 subsequent legal X/O responses. The
optional source replay loads the published companion archive and
rechecks all 456 relevant certificates and forced replies. It does not
rerun the larger companion archive's entire 29,700-position theorem.

This is a conditional Python certificate argument. It is not a Lean
theorem, a closure of all 20 early-reset roots, or an empty-board solution.

