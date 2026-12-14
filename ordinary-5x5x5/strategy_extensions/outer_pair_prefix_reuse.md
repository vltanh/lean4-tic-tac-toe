# Outer-pair source and earlier opening continuations

The combined selector supplies **34,867 complete main fifth-move positions**
and **38,503 complete fourth-move positions**, all through O10. It adds
214 fifth positions and 210 physical fourth positions to the previous
[corner union](corner_prefix_reuse.md).

The empty-board game and every entire first-move class remain open. These
counts describe exact later-position domains, not a fraction of all games.

## New complete source

Use cell index `25*x + 5*y + z`, and write `K={4,33,62,91}`. The
[outer-pair package](../initial0_outer_pair/README.md) proves all 114 roots

\[
X_5=\{1,20,104,120,t\},\qquad O_4=K,
\]

where the five X cells are distinct, disjoint from K, and exclude
`0`, `24`, and `124`. It also proves their 114 distinct coordinate-swap
images. Its canonical O5 reply is 0; its controller handles every later
opponent choice, including early and delayed interceptions at 124.

The new source has 6,441 positions: 6,425 direct H7 defenses and 16 complete
H8 books with 1,776 later replies. The packaged gate freshly checks all of
them, then checks 2,962,860 physical X6/X7 histories for the 228 earlier
roots. The published `normal_six` theorem is an explicit premise of that
earlier controller. The source itself closes through O8; the combined
ordinary bound is O10.

The composition independently generates the 109 winning lines and 192
line-preserving cell permutations. All twelve generated permutations
fixing K transport the completed source. Retaining X cells 1 and 120 gives
232 distinct images. Eighteen were already complete, so exactly **214**
are added. Four images lie outside the original 228-root presentation;
all four already belonged to the old union.

Every image records its canonical source, forward and inverse cell maps,
and actual first reply. The source strategy, all subsequent replies and
all reserved support cells use the same permutation. No move is inserted.

## Fourth and third positions

Before O4, require `|X4|=4`, `1∈X4`, and `X4∩{33,62,91}=∅`. The selector
specifies the exact complete subset and returns `source: "unresolved"`
elsewhere. It initially prefers O4=4 on all 35,236 regular roots:

| Regular fourth family | Roots | Reason |
|---|---:|---|
| X already owns 120 | 377 | Every one of the 117 legal X5 children enters a completed fifth source. |
| X leaves 120 free | 34,859 | Every X5 except 120 permits the actual O5=120 win; X5=120 enters a completed source. |
| **Total** | **35,236** | **4,122,612 legal fifth histories.** |

The same eight axial-four predecessors are excluded. Every retained root
has no live X four after the actual O4 move, so the next X move cannot win
before the counter is played.

Transport under all 24 generated permutations preserving O3 gives
**38,503** physical fourth positions. The 3,267 additional selected roots
use O4=120. The entire previous 38,293-position domain remains included;
four formerly transported positions now also have the regular O4=4 choice.

| All fifth histories of the fourth family | Count |
|---|---:|
| Actual O5 wins | 4,420,064 |
| Exact entries into completed fifth sources | 84,787 |
| **Total** | **4,504,851** |

For each nonwinning fifth branch, the actual X move is mapped back to the
canonical fourth position before selecting its fifth continuation. Both
occupied sets, move legality and the current player are checked. A nested
source permutation is composed without changing the round.

The same four third positions remain complete against O2=`{33,62}`, with
O3=91: `{1,37,115}`, `{1,37,121}`, `{1,57,95}` and `{1,57,121}`. Every one
of their 476 legal X4 children enters this fourth-position selector.

## Exact remaining frontier

There are **238,952** main fifth positions outside the 34,867-root union.
The nearest incomplete regular fourth positions now have one missing
child each: **216** roots, all missing X5=0. There are 108 containing
`{1,20,120}` and 108 coordinate-swap partners containing `{1,100,120}`.
The report lists their exact domains; those containment conditions alone
are not sufficient predicates. Other roots have larger gaps.

The larger initially-owned-0 source is separate unfinished work. It is
not a premise of this theorem. The original Python quiet-setup adapter is
also unchanged; its older residual counts describe that specific adapter.

## Reproduce and use

From the repository root:

```sh
python3 -B ordinary-5x5x5/initial0_outer_pair/verify.py
node --max-old-space-size=256 ordinary-5x5x5/strategy_extensions/outer_pair_prefix_reuse.cjs
```

The first command freshly replays the new source and all its physical
prefixes, checking the pinned completed normal-source dependencies. The
second regenerates the cumulative source union, geometry and every
earlier binding. It checks the package and dependency bytes but does not
repeat the large source archive replays.

```js
const {buildOuterPairPrefixReuse} = require("./outer_pair_prefix_reuse.cjs");
const family = buildOuterPairPrefixReuse();
family.fifthSource([1,3,20,104,120]);
family.fourthSource([1,3,20,104]);
family.fifthContinuation([1,3,20,104],120);
family.thirdSource([1,37,121]);
```

The native JavaScript census and an independent Python bit-set census
agree on all counts, actual fifth histories and exact fifth/fourth sets.
Their canonical sorted-key SHA256 values are:

```text
fifth:  368bf998e521ed03c91c37ff8430239468189509d20af9d5aeb2019d2de497df
fourth: 6bec7ea8919fa3ec779234d5a75de976126df20dbd68e88cd5644973da22ef15
```

These are finite external source and composition proofs. Their policies
and census are not yet proved inside Lean. The existing Lean forced-counter
theorem retains its explicit continuation hypothesis.
