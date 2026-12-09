# A permanent ordinary-game defense from three rounds

**O can avoid losing from the position X = {1,57,67}, O = {33,62,91},
with X to move.** Against every legal sequence of X moves, the prescribed
O replies either win or establish a permanent full-board defense by the
seventh O move.
All 109 winning lines and all subsequent X choices are included.

Cell IDs are `25*x+5*y+z`, with coordinates from 0 through 4. One legal
history reaching the position is:

| Player | First move | Second move | Third move |
|---|---:|---:|---:|
| X | 1 | 57 | 67 |
| O | 62 | 33 | 91 |

This closes an unrestricted continuation from a particular three-round
position. **The empty-board outcome remains open:** O has not yet been
shown to force this position, or another established defense, against
arbitrary opening play. The independent local defenses are established
at rounds six or seven, consistent with the [six-round lower bound](SLICES.md).

## The fourth and fifth moves

O's three marks lie on the body diagonal `4,33,62,91,120`.
The response depends on X's fourth move.

| X's fourth move | O's fourth move | Continuation |
|---|---:|---|
| Any cell `a` except 4 and 120 | 4 | X must take 120 next or O wins there. After the block, use the first response family. |
| 120 | 4 | X's fifth move can be any legal `a`; the same first family applies. |
| 4 | 0 | If X next takes 120, O plays 124 and uses the exceptional book. Otherwise O plays 120 and uses the reflected family. |

X cannot win on its fifth move: its initial three marks have at most two
points on any winning line, and only two further marks have been added.
The checker also tests the actual winning-line predicate for every
fourth- and fifth-move continuation.

### The first family: 117 positions

For each cell `a` outside `{1,4,33,57,62,67,91,120}`, consider

```
X5 = {1,57,67,120,a}
O4 = {4,33,62,91}
```

The book specifies a legal fifth O move. It then supplies a response
to each of the 115 legal sixth X moves. A response either establishes
a permanent defense immediately or leaves a position with a certified
response to all 113 legal seventh X moves.

The same five-mark X set arises whether `a` preceded 120 or followed it.
That is why this family covers both the ordinary forced block and the
early fourth-move block at 120.

### The reflected family: 116 positions

Let `s(p)=124-p`, central reflection of the cube. It preserves the
winning-line family and fixes O's three-mark set.

In the remaining branch X4=4, O first takes 0. If X5 is not 120, O takes
120. Reflecting the resulting position gives

```
X5' = {57,67,120,123,a}
O5' = {4,33,62,91,124}
```

Here `a=s(X5)` ranges over exactly 116 cells. It cannot be 124 because
the unreflected cell 0 already belongs to O. Every one of these positions
has a complete sixth- and, where needed, seventh-move response book.
Reflecting its moves back supplies the real defense.

Taking 0 before 120 is useful: it removes the difficult case in which
X takes 0 first. The exceptional reply X5=120 is handled separately:

```
X5 = {1,4,57,67,120}
O5 = {0,33,62,91,124}
```

From this position all 115 sixth X moves have a permanent defense
following O's sixth reply.

These branches cover all 119 legal fourth X moves and all 117 legal
fifth X moves after each prescribed reply: **13,923 continuations**.

## What a terminal certificate proves

A terminal certificate selects a coordinate axis and five disjoint
local supports, one in each perpendicular coordinate plane. For each
live planar line, its intersection with the chosen support is a target
in a finite Maker–Breaker game. Exact minimax checks that the defender
can prevent every such target, with the attacker moving first.

Every surviving line crossing the planes receives two distinct empty
cells. Bipartite matching checks that all these pairs are disjoint and
avoid the five local supports. Answering within the appropriate local
game or pair prevents every future X line. This is the
[five-slice composition argument](SLICES.md).

The response book checks every intervening X move, a legal O reply,
and the absence of an earlier X win. An O-win leaf must contain an
actual completed O line. No restriction on X's move selection is used.

## Verification and data format

From the case directory, run with Python 3.10 or later:

```sh
python3 -B three_round/verify.py
```

The verifier uses only the Python standard library. It reconstructs
the geometry, checks every opening branch and response, solves the
local games, and reconstructs each transverse matching. It does not
load the discovery program, a search catalog, or a SAT solver.

The certificate is ordinary JSON compressed with gzip. It stores
three roots: the original family, the reflected family, and the
exceptional position. Response nodes group X choices sharing the
same O reply and successor. Repeated positions and support masks are
stored once. Successors have smaller node indices; the verifier also
checks their exact occupied-cell sets and complete legal-move domains.
Caching a local game never skips the occupancy or matching check for
a new full-board position.

The new theorem is supported by this independent exhaustive checker
and the composition argument above; it is **not yet formalized in Lean**.
The earlier Lean developments remain separate.

The complete compressed replay checks **1,472 distinct response positions**
and **164,395 terminal replies**, with maximum round seven. The uncompressed
books also passed a separate replay, including all 13,923 predecessor
continuations. The archive contains 9,680 distinct support partitions and
occupies 432,065 bytes.

[Verifier](three_round/verify.py) · [Certificate](three_round/strategy.json.gz) ·
[Certificate packer](three_round/pack.py)
