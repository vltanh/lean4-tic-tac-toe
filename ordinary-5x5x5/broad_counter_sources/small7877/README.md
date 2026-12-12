# Complete small-interception source

This source supplies a permanent pure defense by **O8** from each of 7,877
specified X7 positions, against O6=`{4,20,33,43,62,104}`. O chooses an actual
legal O7 before seeing X8. A pure defense prevents any later X win, even when
play continues past a virtual O winning line.

This is a completed later-position source. The broader opening controller,
the take31 source, and the empty-board game remain separate obligations.
The existing opening inventory remains **45,827 fourths and 303 thirds**.

## Exact domain

Let `F={0,1,91}` and `B={4,20,33,43,62,104}`. All X sets are disjoint from
their stated O set. The source is the disjoint union below.

| X7 family | Count |
| --- | ---: |
| Contains `F+{41,83}`, with any two remaining cells outside `B` | 6,441 |
| Contains `F+{41}` and has a current four or quiet fork against the virtual O7 set `B+{83}` | 724 |
| Contains `F+{83}` and has a current four or quiet fork against the virtual O7 set `B+{41}` | 712 |
| Total | 7,877 |

A current four has one empty winning cell. A quiet fork is a legal X move
that would create at least two distinct winning cells. The verifier
regenerates all 109 lines and the complete source domain; it does not infer
domain completeness from stored coverage counts.

## Complete replies

| Part of the source | Size | Guarantee |
| --- | ---: | --- |
| Direct X7 positions | 7,239 | Actual O7 with a flat pure certificate |
| Remaining X7 positions | 638 | Fixed actual O7, then a complete X8/O8 response book |
| Ordered book entries | 70,818 | All 111 legal X8 moves at each remaining parent |
| Distinct actual X8/O7 boards | 47,147 | Legal O8 and a flat pure certificate |

The 638 deferred parents comprise 631 current fours and seven quiet forks.
Their replies produce 45 groups, with 47,088 quiet children and 59
single-four children. Every child reaches a pure defense at O8; no further
book or ordinary-win placeholder is used. The O8 bound concerns the
establishment of a permanent defense, not the end of the ordinary game.

## Independent replay

Run from the repository root with Python assertions enabled:

```sh
python3 -B -u ordinary-5x5x5/broad_counter_sources/small7877/verify_combined.py \
  --root ordinary-5x5x5/broad_counter_sources/small7877/complete
```

The gate checks all **54,386 assigned certificates** on their exact occupied
boards. It solves the local games with fresh bounded memo tables and builds
fresh crossing matchings. It then executes all 70,818 parent/child bindings,
checks the exported full books, and continues four complete sample plays
through the full-board draw boundary. The general pure-response theorem,
rather than those samples, supplies the guarantee for all future play.

No discovery solver, saved matching, or saved local-game answer is a proof
premise. The candidate labels in the frozen H7 input and assembly manifest
are retained as provenance. Only the separate `complete/verified.json`
receipt supplies the completion claim, and it pins the executable code,
certificate data, and shared public primitives. This source has no prior
completed-source theorem premise.

The manifest records the recovery commit from which its candidate data was
assembled. Those discovery paths are provenance, not runtime dependencies.
The complete replay uses only this package and its pinned public primitives.
The proof is an independent Python certificate replay; this package does
not add a concrete Lean source theorem.

## Runtime

With `ordinary-5x5x5` on `sys.path`, import
`broad_counter_sources.small7877.combined_source`.

```python
family = combined_source.Family()
state = family.start(x7)
state = family.advance(state, x8)
```

The initial state contains the actual O7 reply. Its mode is either `pure`
or `book`; a book has exactly one remaining response. Subsequent pure play
remains executable until the full-board draw. The ordinary caller may stop
at a win on its actual O set. The default constructor requires the complete
receipt and rejects stale proof inputs.

`combined_contract.Family().reply(x7)` and `step(policy,xp)` expose the same
source through the broad-controller interface, including full 111-response
books with actual post-O7 ownership.
