# Complete continuations at holes 11 and 51

Both ordinary post-O5 reset roots have a complete nonlosing continuation.
Every corner interception reaches a permanent defense at O7; the other
positions enter the published clean continuation and finish its finite
controller by O10. This is a checked computational proof, not a Lean theorem
or an empty-board solution.

At the canonical root,

```
X5 = {1,6,16,21,120}
O5 = {4,11,33,62,91}.
```

The four on `{1,6,11,16,21}` has already been blocked at 11. Every surviving
line contains at most one fixed X mark, so the next two X moves are safe.

## Two small source families

Play O6=31 if X6=0. Otherwise play O6=0.

| Situation before O7 | Complete source |
|---|---|
| X6=0 | Fixed X6 `{0,1,6,16,21,120}`, O6 `{4,11,31,33,62,91}`; all 113 X7 choices. |
| X6 or X7 is 124, with X6 not 0 | Fixed X marks `{1,6,16,21,120,124}`, O6 `{0,4,11,33,62,91}`; all 113 choices of the other X mark. |
| Neither case | Play O7=124 and adopt `clean_forced_companions` at the exact actual position. |

In the second row, playing 124 first or second gives exactly the same
occupied sets. One source therefore covers both arrival orders.

The first source uses 35 slice allocations and one component core for the
remaining X7=7 case, where O7=124. The second uses 45 slice allocations and
one core for the other X mark 106, where O7=104. Thus the entire additional
input is 80 slice allocations and two literal cores, in a 5,714-byte JSON
file. There are no missing or excluded source positions.

Each slice allocation defends five disjoint local games, then assigns two
distinct free cells to every remaining crossing line. A component core
works by the same argument: its literal target games are disjoint and
checked by exact minimax; fresh matching supplies pairs for every live line
not already protected by those games. The saved discovery pair choices are
unnecessary. This removes 24 pair groups from the two original component
certificates without weakening their proof.

Exchanging x and y preserves all 109 winning lines and O4. It sends this
root to hole 51, with X5 `{1,26,76,101,120}` and O5 `{4,33,51,62,91}`. Every
returned actual move and component target is transported through that
same checked involution.

## A symbolic partition replaces a pair enumeration

Let `a=0`, `b=124`, and
`D=BOARD minus X5 minus ({0,4,33,62,91,124}+{h})`. There are 113 cells in D.
The initial free set is the disjoint union `D + {a,b}`.

Per root, the complete history partition is:

* 113 histories beginning with X6=a, covered by the first source;
* 226 histories with b played first or second after O6=a, covered by the
  second source's 113 positions;
* `113*112` histories with both new X marks in D. Their O7 set is exactly
  `{0,4,33,62,91,124,h}`, so each unordered pair enters the clean source.

The checker validates these set identities and the two arrival orders.
It also checks that every unblocked line other than the original four's
line meets the fixed X5 at most once. Consequently the entire clean pair
domain follows from the incidence lemma; the gate does not enumerate its
6,328 unordered pairs per root.

Across both coordinate orientations this proves all 25,990 ordered X6/X7
histories. There are 452 distinct direct O7 positions and 12,656 distinct
clean source positions. The source books themselves contain only 226
canonical one-variable positions.

## Independent gate and controller

```
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_h11.py
```

The gate reconstructs both complete 113-position sources from literal
input, solves all local games and supplies fresh remaining-line matchings.
It checks 678 direct arrival bindings, 226 clean-route witnesses, the
universal incidence argument, eight materialized actual policies and 888
genuine subsequent replies. Four additional literal source fixtures test
230 calls through the actual clean-source API, including both arrival
orders of its exceptional companion, a counter continuation and an actual
O win. No discovery solver, saved coverage, saved matching or large source
archive is loaded.

The complete `clean_forced_companions` theorem, including its documented
dependencies, is a prior proof input. This gate checks the complete new
binding and the new interception data; it does not rerun that source's
large independent gate.

The thin wrapper exports `start(h=11)` and `advance(state, xp, family=None)`.
`source_handoff` is already a checked permanent leaf. Its policy can be
expanded with `controller().materialize(state)`, or continued directly with
`advance`; expansion never plays the O7 move again. `OWIN` and `DRAW` are
terminal. The reusable implementation and data schema are documented in
`threat_closure_corner_family.md`.
