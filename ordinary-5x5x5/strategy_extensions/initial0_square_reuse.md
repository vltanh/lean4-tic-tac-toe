# Square-source reuse closes the remaining single-child gaps

The complete [square-source controller](initial0_square_source.md) adds
**210 distinct main fifth roots** to the previous union. Their ordinary
predecessors and exact board symmetries add **426 fourth roots**. The
combined selector therefore proves nonloss through O10 from **35,083 fifth
positions and 38,941 fourth positions**. Four third positions remain complete.
The empty-board game and all complete first-move classes remain unresolved.

## Source theorem and exact domains

Cells use index `25*x+5*y+z`. Put `K={4,33,62,91}` and
`O3={33,62,91}`. The main fifth domain consists of all five-element X sets
containing `{1,120}` and avoiding K. The fourth domain consists of all
four-element X sets containing 1 and avoiding O3.

The new controller covers the following two physical families against O4=K:

| Fixed X5 marks | Extra excluded marks | Actual O5 |
|---|---|---:|
| `{0,1,20,120}` | 24,100,124 | 24 |
| `{0,1,100,120}` | 20,104,124 | 104 |

Add one distinct cell outside the fixed marks, K, and the listed exclusions.
There are 114 roots in each row. Of these 228 complete fifth roots, eighteen
were already selected by the previous union, leaving **210 new roots**.

Their shared canonical source fixes X marks `{19,20,24,120,124}` against
O6=`{0,4,33,62,91,100}`. Its 6,441 two-variable positions are completely
covered by 282 literal allocations: 6,439 direct O7 defenses and two forced
O7 blocks with complete O8 books. The largest local game has eighteen cells.
A three-carrier incidence proof controls earlier forced blocks and permits
exact exchange with the already completed normal source. The ordinary
fifth-root bound is O10; the square source itself closes by O8.

## Moving the result earlier

For each new fifth root, delete X120 to obtain a candidate fourth root.
Playing O4=4 threatens the actual O line `{4,33,62,91,120}`. If X5 is not
120, O wins at 120; if X5 is 120, the completed fifth policy applies.
The live-line bound checked at the parent prevents an earlier X5 win.

A fourth root already containing 120 is complete whenever every legal X5
child has a complete selected policy. Every newly complete such parent
contains a new fifth child, so only affected parents require new checks.
The census then transports these ordinary policies through all line
symmetries preserving O3, retaining targets with X1=1.

The 210 previously nearest fourth-position gaps each had exactly one
missing child, X5=0. Every one of those children belongs to the new source.
**All 210 former single-child gaps are now closed.** The complete recomputed
union includes additional counter parents and their symmetry images.

The 426 new physical roots comprise 202 counter parents, 212 all-child
parents containing 120, and twelve transported all-child parents containing
4. The 212 include the former 210 single-child gaps and the two parents
`{0,1,20,120}` and `{0,1,100,120}`. Eight of the 210 new counter parents
already had another physical defense and are counted only once.

Every newly added fourth root is checked against all 117 legal fifth moves:

| New actual fifth-move histories | Count |
|---|---:|
| Actual O5 counter wins | 23,432 |
| Exact entries into complete fifth sources | 26,410 |
| Total | **49,842** |

Every source entry checks the actual occupied sets and the inverse board
map. A virtual winning line never supplies an actual win.

## Complete union and remaining scope

| Quantity | Previous selector | Square-source selector |
|---|---:|---:|
| Complete main fifth roots | 34,873 | **35,083** |
| Unresolved main fifth roots | 238,946 | **238,736** |
| Complete fourth roots | 38,515 | **38,941** |
| Complete third roots | 4 | **4** |
| Regular fourth roots with one missing child | 210 | **0** |
| Regular fourth roots with two missing children | 0 | **0** |

The four completed third roots, with O2=`{33,62}`, remain
`{1,37,115}`, `{1,37,121}`, `{1,57,95}`, and `{1,57,121}`.
They play O3=91 and enter the complete fourth union.

The two third roots `{1,20,120}` and `{1,100,120}` now each have exactly
one missing fourth child: X4=4. The census checks all their legal children
and records these two remaining obligations. Their missing fourth roots
are related by exchanging x and y, so one valid complete defense would
close both third roots. No such defense is assumed here.

The absence of one- or two-child gaps applies to this regular main-prefix
frontier. It does not say that every earlier opening is far from closure,
or that the larger initial-zero family has been completed. The latter
still needs the unrestricted fixed-four-X outer source, including its
remaining quiet and current-four positions. All six of its quiet forks
now have a separate [complete small defense](initial0_outer_six_forks.md).

## Reproduce and use the selector

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/initial0_square_source.py
node --max-old-space-size=256 ordinary-5x5x5/strategy_extensions/initial0_square_reuse.cjs
```

The Python gate freshly checks all new local games, every source matching,
both later books, and the actual physical controller. The published
[replay report](initial0_square_source_replay.json) records its proof inputs
and explicit normal-source dependency. The report is evidence of that run;
its success flags are not accepted in place of a fresh source proof.

The JavaScript composition pins the source and prior selector bytes,
regenerates all 109 lines and 192 board automorphisms, builds the exact
source union, and checks every new predecessor history. It does not replay
the large prior source archives. The top-level `verify.sh` runs those
source theorems before this composition.

`buildSquarePrefixReuse()` returns `fifthSource(points)`,
`fourthSource(points)`, and the complete fourth-root list. A selected entry
identifies its source, source root, and exact coordinate map; an uncovered
position returns the explicit `unresolved` label. The
[JSON census](initial0_square_reuse.json) records all additions and source
hashes. These executable certificate proofs are not yet Lean theorems.
