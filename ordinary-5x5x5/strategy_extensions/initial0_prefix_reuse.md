# Initially-owned-zero source and earlier opening continuations

The combined selector supplies **41,821 complete main fifth-move positions**,
**45,124 complete fourth-move positions**, and **sixteen complete third-move
positions**, all through O10. It adds 6,738 fifth positions and 6,183 physical
fourth positions to the previous [square-source union](initial0_square_reuse.md).
Twelve of the third positions are new.

The ordinary empty-board game and every entire first-move class remain open.
These are exact later-position domains, not a fraction of all games. A round
bound means O has an actual win or a permanent defensive certificate; play
may continue after the certificate is established.

## The complete initially-owned-zero source

Use cell index `25*x+5*y+z` and `K={4,33,62,91}`. The
[initially-owned-zero controller](../initial0_prefix/README.md) covers all
6,783 roots with `|X5|=5`, `{0,1,120} ⊆ X5`, `X5` disjoint from K, 124 free,
and no live four. O5 has not yet been played.

The controller selects physical O5=24 or 104 on 6,779 roots. Its four small
exceptions use the completed corner and startup controllers. Its finite
setup gate checks every one of 780,045 actual X5/X6 histories. Forced blocks
are played at their actual turn, with exact occupied-set equalities when a
later response is adopted from an earlier source.

The new canonical source has X7 containing `{19,24,120,124}` and
O6=`{0,4,33,62,91,100}`. Of its 246,905 raw positions, exactly three are
already X wins; every actual prefix caller avoids them. All 246,902
nonwinning positions are complete: 246,371 direct H7 defenses and 531
exact deferred parents. Eleven use literal H8 books and 520 use the nine
complete shared tables. The public gate freshly checks all 8,651 main and
3,965 shared allocations, all 55,944 shared-table positions, and the four
complete H9 books. Every direct position gets a fresh matching;
Hall reductions are checked against it. Every deferred actual reply is bound to the checked source.

The source reaches permanent defense by O9. The complete earlier controller
retains the O10 bound of its explicitly pinned `initial0_normal`,
`corner_prefix`, and small-source premises. Its default gate replays all new
source data and the ordinary composition; it does not repeat the much larger
published premise archives. No lost discovery archive is used.

## Symmetry and fifth positions

The census independently generates all 109 lines and 192 line-preserving
cell permutations. All twelve generated permutations fixing K transport
the new source, retaining only images containing fixed X cells 1 and 120.
The 6,783 canonical roots give 7,241 such images. Of these, 503 were already
complete, leaving exactly 6,738 additions. The construction independently
retains all 216 fifth roots and 438 fourth roots added by the concurrent
residual and square contributions, without importing their policies.

Each image records its canonical X5, forward and inverse cell maps, and
actual O5 reply. Every subsequent source reply and defensive support uses
the same permutation, with no inserted turn.

The full union contains 41,821 of the 273,819 main fifth roots. Every main
root containing any additional cell in `{0,20,37,57,100,124}` is complete.
All main roots where X owns 0 or 124, and all 32 current-four roots, are
therefore covered. Among the 260,104 quiet roots with both setup corners
free, 28,106 are complete.

## Fourth and third positions

Before O4, require `|X4|=4`, `1∈X4`, and X4 disjoint from O3=`{33,62,91}`.
The exact selector returns `source: "unresolved"` outside its completed set.
It prefers O4=4 on the following 42,525 regular roots:

| Regular fourth family | Roots | Continuation |
|---|---:|---|
| X already owns 120 | 712 | All 117 legal X5 children enter complete fifth sources. |
| X leaves 120 free | 41,813 | X5=120 enters a complete source; every other X5 allows the actual O5=120 win. |
| **Total** | **42,525** | **4,975,425 legal fifth histories.** |

The same eight unsafe axial-four predecessors are excluded. Every retained
root has no live X four after the selected O4 move, so X cannot win before
the counter response.

All 24 generated permutations fixing O3 give **45,124** physical fourth
roots. The 2,599 additional selected roots use O4=120. The entire previous
38,941-root domain is retained.

| All fifth histories of the transported fourth family | Count |
|---|---:|
| Actual O5 wins | 5,147,152 |
| Exact entries into completed fifth sources | 132,356 |
| **Total** | **5,279,508** |

For every source entry, the actual X5 is mapped back to the canonical
fourth position before its fifth continuation is selected. Both occupied
sets, legality, and the current turn are checked. Nested source maps do
not change the round.

Against O2=`{33,62}`, play O3=91 on these sixteen third roots:

| Fixed X marks | Possible third X cell |
|---|---|
| `{0,1}` | 45, 95, 105, 115, 121, 123 |
| `{1,20}` | 45, 95 |
| `{1,37}` | 115, 121 |
| `{1,57}` | 95, 121 |
| `{1,100}` | 105, 115 |
| `{1,124}` | 121, 123 |

All **1,904** legal X4 children enter the completed fourth selector. The
four previous third roots remain included.

## Exact remaining frontier

The main fifth complement has **231,998** roots. Each is quiet, leaves both
setup corners free, and avoids all six additional cells listed above.
There are no incomplete regular fourth roots with only one or two missing
fifth children. This source union alone omits the separately completed
endpoint fourth roots `{1,4,20,120}` and `{1,4,100,120}`. The
[combined opening union](opening_prefix_union.md) includes those results,
giving 45,126 fourth roots and eighteen third roots. Earlier side branches
and complete first-move classes remain open.

The original O5=0 Python adapter remains unchanged. Its historical residual
of 246,643 early and 740 delayed interceptions describes that particular
controller. The enlarged source union can choose different O5 replies; it
does not silently install a bridge in that older adapter.

## Reproduce and use

From the repository root:

```sh
python3 -B ordinary-5x5x5/initial0_prefix/verify.py
node --max-old-space-size=256 ordinary-5x5x5/strategy_extensions/initial0_prefix_reuse.cjs
```

The first command freshly replays the new source and complete prefix,
checking every pinned published premise. The second regenerates the
cumulative source union, geometry and all earlier bindings. It checks
package and premise bytes without repeating the source archive replay.

```js
const {buildInitial0PrefixReuse} = require("./initial0_prefix_reuse.cjs");
const family = buildInitial0PrefixReuse();
family.fifthSource([0,1,2,3,120]);
family.fourthSource([0,1,2,3]);
family.fifthContinuation([0,1,2,3],120);
family.thirdSource([0,1,45]);
```

Native JavaScript and an independent Python bit-set census agree on all
counts, actual fifth histories, and exact fifth/fourth sets. A further
independent geometry audit checks all sixteen third roots and their 1,904
children. Canonical sorted-key SHA256 values are:

```text
fifth:  fdb64936f6b39fbdda4df16cffc217cbed4555d1d0017e6a19b1f28a619a45bf
fourth: c22118dc62d087a9d7cf3d6d2dc72b64f7edd39d0e26b49281c6831dfa185110
```

These are finite external Python/C++/JavaScript proofs. The policies and
census are not yet proved in Lean. The existing Lean forced-counter theorem
retains its explicit continuation hypothesis.
