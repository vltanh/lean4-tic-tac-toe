# Ordinary defense from X2 = {1,121}, O2 = {31,62}

**Theorem.** From `X2={1,121}, O2={31,62}`, with X to move, O can win or
establish a permanent full-board defense by **O10**, against every later
legal X move. The full default command below replays every constituent proof
and verifies the opening composition.

The game need not finish by O10. This is a continuation from the specified
two-round position, and leaves the empty-board perfect-play outcome open.
It uses independently replayed Python/C++ certificates and is not yet
formalized in Lean. Cells use `25*x+5*y+z`, with coordinates from 0 to 4.

## Complete replay

From the repository root:

```sh
python3 -B ordinary-5x5x5/two_round_121/verify.py
```

The command freshly replays all five constituent defenses, including their
own dependencies, then checks their ordinary opening composition. It needs
Python's standard library and a C++20 compiler. Assertions must remain
enabled. `--compiler` selects the compiler and `--report PATH` writes the
fresh report.

`--routing-only` deliberately omits the constituent certificate replays.
Its output says `ROUTING ONLY` and its report sets `complete` to false.
That option verifies the finite opening reduction and does **not** establish
the complete continuation on its own.

## The revised third and fourth replies

Let `rho` exchange coordinate ranks 0 and 4 and fix 1,2,3. Applying rho
to all three coordinates gives an involution preserving all 109 lines,
fixing O2 and exchanging the two X2 marks. The checker regenerates these
facts independently.

O's third reply depends only on X's new cell:

| X3 | O3 |
|---|---:|
| 0 | 4 |
| 124 | 120 |
| 120 | 124 |
| Every other legal cell | 0 |

For X3=124, play O4=0 unless X4 took 0; then play O4=4. For X3=0, use
the rho image of that rule. For X3=120, play O4=0 unless X4 took 0; then
play O4=4 and use rho to enter the completed early-4 subcase of the
early-124 controller. In every other case, play O4=120 if X4 took 124,
and O4=124 otherwise.

These replies are always legal and yield exactly three destinations:

| Destination after O4 | Occupied sets, after normalization when needed | Ordered X3/X4 histories | Constituent bound |
|---|---|---:|---:|
| Normal | `X4` contains `{1,121}`; `O4={0,31,62,124}` | 14,042 | O10 |
| Early 124 | `X4={1,121,124,a}`; `O4={0,31,62,120}` | 355 | O8 |
| Opposite corners | `X4={0,1,121,124}`; `O4={4,31,62,120}` | 2 | O7 |

The total is **121** third X choices and **14,399** ordered third/fourth
histories. The normal destination contains exactly all **7,021** possible
X4 sets in its displayed domain, each reached twice. Every one of the
**118** canonical early-124 roots occurs three times; its early-4 root
occurs once more through the reflected X3=120/X4=0 branch.

The earlier problematic position with X already at both 120 and 124 and
O3=`{0,31,62}` is unreachable under this controller: whichever of those
two cells X plays third, O immediately occupies the other. No defense of
that old position is assumed.

## Completing the normal destination

Before O5, the normal family contains exactly **273,819** distinct X5 sets
with `{1,121}` fixed. The only line through both fixed X marks already
meets O4, so X5 cannot have won before O's reply.

If X has not taken 93, **O5=93 wins** on `{0,31,62,93,124}`. Otherwise let
`A={1,93,121}`. Every O4-live line contains at most one point of A.

If X also owns 33, invoke the complete
[early-33 defense](../early33_121/README.md). This is exactly its family of
**117** post-X5 roots, with no extra reachability assumption.

If 33 is free, play **O5=33**. There are **6,786** possible X5 sets before
this reply. Their legal X6 continuations yield exactly all **260,130**
sets containing A and disjoint from `O5={0,31,33,62,124}`. Every live line
still has at most four X marks, so X6 cannot have won. Partition by 91:

| X6 condition | Exact roots | Complete constituent | Bound |
|---|---:|---|---:|
| 91 free | 253,460 | [Six-round continuation](../six_121/README.md) | O10 |
| 91 occupied by X | 6,670 | [Early-91 continuation](../early91_121/README.md) | O8 |

These defenses handle immediate X fours before making their next scheduled
move. The composition does not assume that a counterthreat can replace a
necessary block.

## Exact census and proof boundaries

Starting from the 7,021 distinct normal X4 sets, the independent native
census checks all **821,457** X5 histories. Of these, **800,748** allow the
actual O5 win, **351** enter the 117 early-33 roots, and **20,358** enter the
6,786 sets with O5=33. Each distinct X5 set is counted three times here,
once for each choice of its final extra mark; this census starts at
occupied X4 sets rather than counting their two earlier move orders again.

From those 6,786 distinct sets, the census checks all **780,390** X6
histories: **760,380** enter the six-round family and **20,010** enter the
early-91 family. Each distinct X6 destination occurs three times.

[routing.cpp](routing.cpp) regenerates the geometry, enumerates these
ordinary histories, and checks the exact set domains and legal replies.
[verify.py](verify.py) binds those domains to the public constituent
parameters and runs each full default replay. The early-124 constituent
uses its explicit `after_four` interface, so no earlier O move order is
silently substituted.

[strategy.py](strategy.py) exposes `start()` and `advance(node,xp)`.
It returns actual O moves and continuation states. An outer rho wrapper
keeps the constituent controller in its canonical orientation and transports
its moves and final certificates back to the actual board. A `handoff`
node contains a checked permanent-defense certificate; an `OWIN` node has
an actual completed O line.

The round-ten bound comes from the [geometric triangle argument](../strategy_extensions/threat_closure_geometry.md)
for the six-round constituent's forced-block chains. All other routes reach their permanent defense by
round eight or earlier. No first-player restriction, greedy-move assumption,
or maximum-potential assumption is used after the stated two-round root.
