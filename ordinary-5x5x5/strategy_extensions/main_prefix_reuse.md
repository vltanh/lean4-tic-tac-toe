# Earlier opening closure by exact source reuse

**35,000 fourth-move positions now have complete ordinary continuations
through O10.** The proof combines 34,642 complete fifth-move roots, exact
winning-line symmetries, and O's existing counter on a body diagonal.
Every source is already published; this adds a finite composition proof
and a reproducible source selector.

The empty-board game and complete first-move classes remain open. These
counts describe stated occupied-set domains, not a fraction of the game.

## Starting positions and result

Cells are indexed by `25*x + 5*y + z`. Write

\[
A=\{1,120\},\qquad K=\{4,33,62,91\},\qquad O_3=\{33,62,91\}.
\]

Before O4, require four X marks including 1, disjoint from O3, with 4 free.
The exact 35,000-root domain is defined below. Play **O4=4**. Every later
legal X move leads to an O win or a permanent defensive certificate by O10.

The fifth-move sources start before O5, with O4=K, five X marks containing
A, and no X/O overlap. The combined certified set E5 has:

| Fifth-move class | Complete roots |
|---|---:|
| Quiet, both 0 and 124 free | 27,456 |
| Quiet, 0 owned and 124 free | 254 |
| Quiet, 124 owned and 0 free | 6,783 |
| Both 0 and 124 owned | 117 |
| A current four requiring a forced block | 32 |
| **Total E5** | **34,642** |

There are 273,819 roots in this main fifth-move domain. The other 239,177
are outside this source union; no loss is inferred for them.

## 1. Exact union of completed sources

First take the 20,393 disjoint roots consisting of:

- All 32 completed forced-fifth roots.
- All 117 completed both-corner roots.
- All 6,783 completed initially-owned-124 quiet roots.
- The [13,461 complete quiet predecessors](quiet_fifth_predecessors.md).

Next transport these source domains under the twelve checked symmetries
that preserve K. Retain images containing A. This adds exactly 28 roots:
sixteen with both setup corners free and twelve with only 0 owned.

The source-domain enlargement below uses the full published premises.
Taking only the first unblocked diagonal would omit already-proved
interception branches.

### Full generic-four source

The [generic-four proof](../generic_four/README.md) covers every

\[
X_5=\{1,57,120\}\cup T,\quad |T|=2,\quad X_5\cap K=\varnothing.
\]

All 6,903 such sets are covered. Its controller chooses the first unblocked
body diagonal and plays 0,24, or 104. The three complete constituent domains
have 6,441,446, and 16 roots, respectively.

The twelve K-preserving images require 120 and one of these pairs:

| | | |
|---|---|---|
| `{1,57}` | `{19,63}` | `{1,37}` |
| `{19,37}` | `{63,79}` | `{57,79}` |
| `{3,67}` | `{9,61}` | `{3,87}` |
| `{9,87}` | `{29,61}` | `{29,67}` |

Intersecting their union with the actual A-containing domain gives 14,602
roots. Exactly 13,885 are new after the preceding 20,421-root union.

### Second two-round normal source

The normal destination of the
[second two-round theorem](../two_round_121/README.md) covers all 6,903 sets

\[
X_5\supseteq\{1,93,121\},\quad |X_5|=5,\quad
O_4'=\{0,31,62,124\}.
\]

It includes the 117 roots owning 33: the controller invokes the complete
early-33 defense there. For every other root it plays 33 and uses the
complete six-round or early-91 source.

Twelve checked motions send O4' to K. Their distinct fixed X images are

\[
\{8,16,120\},\quad\{28,76,120\},\quad\{34,94,120\}.
\]

With actual A included, these give 351 roots, of which 336 are new.
Consequently the exact union is

\[
20393+28+13885+336=\boxed{34642}.
\]

The source entry does not assume a particular earlier history. For the
second source, remove 93 from its five-X input to form a valid four-X
`normal_x5` state, then feed X5=93 into the public controller.
Its occupied-set guards give precisely the required entry.

## 2. Symmetry and constructive source selection

The finite check constructs the 192 distinct motions obtained from
coordinate permutations, coordinate reversals, and a common rank
permutation r commuting with reversal:

\[
r(4-i)=4-r(i).
\]

It checks that every motion is a bijection and preserves every one of the
109 winning lines. Exactly twelve of these motions preserve K. The proof
does not require a classification of every possible hypergraph
automorphism.

Each stored orientation gives a rank permutation, three selected axes,
and three reversal bits. For source coordinates c, its output coordinate
i is either `r(c[axes[i]])` or its complement in 4. Every X and O
cell, reply, and later policy is transported through the same permutation.

The exported `buildMainPrefixReuse().fifthSource(x5)` returns a source
entry, the exact source X5, and its orientation. It returns
`source: "unresolved"` outside the proved union. The first reply is
also recorded for generic-four entries. This is a selector for the
published strategies, not a replacement for their later response books:
apply the inverse orientation to incoming X moves and the orientation to
the source's O replies.

The 28 extra baseline witnesses and the precise source identities are
included in the JSON report. Some use a different O5 from the original
quiet-setup controller. They therefore must not be counted as repairs of
that unchanged Python controller's physical O5=0 branches.

## 3. Moving the proof back to O4

### X already owns 120

For a four-X set R containing A, inspect every legal next move p. The
root is complete when

\[
R\cup\{p\}\in E5\quad\text{for all }p\notin R\cup K.
\]

There are 117 such choices for each root. Exactly **366** four-X roots pass.
The executable checks all 42,822 child bindings.

### Cell 120 is free

Take any Y in E5 and remove 120, leaving four-X set R. Require R to have
no live four against K. After O4=4, X5 cannot already win.

If X5=120, use the source for Y. If X5 is any of the other 116 legal moves,
O5=120 wins on `{4,33,62,91,120}`. No source policy is needed in those
terminal branches.

Exactly eight removals fail the no-four guard: four-cell subsets containing 1
of either `{1,6,11,16,21}` or `{1,26,51,76,101}`. Thus this construction
supplies **34,642−8=34,634** roots with 120 free.

The two cases are disjoint:

\[
34634+366=\boxed{35000}.
\]

Their 4,095,000 legal X4/X5 histories comprise:

| Outcome of the fifth move | Histories |
|---|---:|
| Actual O5=120 win | 4,017,544 |
| Entry into a complete fifth-move source | 77,456 |
| **Total** | **4,095,000** |

The check explicitly binds 77,456 source entries. The terminal histories
are counted using the proved no-four guard and the literal winning line;
it does not claim to enumerate millions of later games.

## 4. Thirty-two delayed source adoptions

A separate exact reuse closes 32 of the 740 delayed states that the original
O5=0 Python adapter leaves open: eight corner-star and 24 nonstar states.
These new continuations finish by O9.

At such a state, actual X6 has a unique four with hole h, O5 is K+{0}, and
124 has not yet been played. Delete a suitable X mark p to obtain a
five-mark set S in the complete
[first-diagonal source](../first_diagonal/README.md), using x/y exchange
when its additional fixed marker is 37 rather than 57.

The virtual history has X5=S, the same O5=0, and X6=p. Its resulting six-X
set is exactly the actual one. The source must play O6=h: X has a unique
current four, and O cannot win on that turn. Indeed the only four-hole of
O5 is 120, which X already owns. The actual and virtual occupied sets
therefore coincide after the forced reply. The complete source handles
every later move, including X7=124.

The executable reconstructs all 740 pending states and records all 32
explicit source witnesses. It verifies the source exclusions, fixed marks,
unique hole, common O5, and absence of an immediate O6 win.

**The original Python adapter is unchanged and still reports 740 unresolved
delayed states.** The residual **708** applies to the enlarged logical
source family after this new adoption rule. No runtime bridge to the
first-diagonal controller is silently assumed.

## Kernel-checked counter implication

[PrefixCounter.lean](../FiveCube/PrefixCounter.lean) formalizes the reusable
ordinary-game implication used by the counter step. `forced_reply_iff`
reduces X's winning predicate to the single reply that occupies O's free
winning cell, provided no legal X move wins immediately.
`main_prefix_nonloss` specializes the implication to K and cell120.

The fifth-position defense is an explicit hypothesis. The file contains
no added axioms or `sorry`s, and does not claim a Lean proof of the external
source policies or the 35,000-root membership census. The full Lean4.36.0
build passed after importing it into the case library.

## Native audit of the source entries

The independent [Python audit](main_prefix_reuse_audit.py) passed in
242.107 seconds, with 166,620 KiB peak RSS. It invokes the existing
quiet-setup controller on all **1,548,015** next-move entries of the
13,461-root predecessor family and checks the actual occupied sets.

For the 32 new delayed adoptions, it checks all 3,584 non124 X7 source
entries, all 3,552 critical X8 choices, 24 literal guards, and 24,198 later
X9 replies. The 27,528 terminal bindings contain 15,536 distinct freshly
checked actual defensive certificates. Its 97 executable/data/manifest
premises are pinned separately from editable documentation. The report
explicitly sets `full_source_replay:false`; it does not re-prove the
entire large source archives.

```sh
python3 -B ordinary-5x5x5/strategy_extensions/main_prefix_reuse_audit.py
```

## 5. Small remaining predecessor obligations

Eleven A-containing fourth roots have exactly one fifth-move child outside
E5. They remain open in this selector:

| Extra X4 pair beyond A | Missing X5 move |
|---|---:|
| `{9,20}` or `{19,20}` |104|
| `{29,100}` or `{79,100}` |24|
| `{20,24}`, `{20,100}`, `{24,104}`, or `{100,104}` |0|
| `{121,122}`, `{121,123}`, or `{122,123}` |0|

These are concrete targets for additional source proofs. The much larger
remaining domains still need strategies as well; closing this table alone
would not solve the opening.

## Independent replay and boundary

Run from the repository root:

```sh
node ordinary-5x5x5/strategy_extensions/main_prefix_reuse.cjs
```

The only imported module is the adjacent predecessor census. No external
JavaScript packages or saved discovery coverage are used. The gate
regenerates geometry, exact source domains, symmetries, overlaps, all
fourth-root source bindings, and delayed witnesses.

The complete gate passed both the JavaScript execution runtime and native
Node after the published repository was restored. The two executions gave
the same report. Separately written censuses agreed on the source union,
the backward count, all history counts, and the 32 delayed entries.

The immutable source premise is commit
[`5e059e206c88d0704a7e49c170f5e3fb8a80d98e`](https://github.com/vltanh/lean 4-tic-tac-toe/tree/5e059e206c88d0704a7e49c170f5e3fb8a80d98e).
[main_prefix_reuse.json](main_prefix_reuse.json) records the report,
source-entry Git blobs, witness lists, and verification limits.

The large Python/C++ source archives are previously completed premises.
They were not replayed again by this logical gate. The complete repository `verify.sh` now runs the JavaScript census and
both new Python gates. It requires Node.js as well as the pinned Lean
toolchain, Python 3.10+, and a C++20 compiler. Individual Python/C++ source
verifiers retain their existing separate commands. The Lean development, including the new counter lemma, also passed
`LEAN_NUM_THREADS=1 lake build` under the pinned Lean 4.36.0 release.
These new source compositions are not Lean kernel theorems and do not
settle the empty-board game.
