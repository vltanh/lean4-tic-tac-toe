# One block closes the endpoint-31 source

With cell index `25*x+5*y+z`, suppose O is about to play its sixth move,

\[
X_6=\{1,4,31,91,120,a\},\qquad O_5=\{0,33,62,93,124\},
\]

where a is any of the 115 legal additional X cells. **Every such position
has a complete ordinary nonlosing continuation, with permanent defense
established by O7.**

## The geometric shortcut

Among the live winning carriers, only

\[
R=\{1,31,61,91,121\}
\]

contains more than one fixed X mark. It contains exactly three. O plays
61 unless a=61, in which case O plays 121. These are also precisely the
forced replies when a is 121 or 61, respectively.

The reply blocks R. Every other surviving carrier contains at most one
of the five fixed X marks, so after O6 it contains at most two actual X
marks. Whatever X plays next, every live carrier still contains at most
three. O7 therefore has a quiet turn in which to establish the permanent
defense. No counter delay or virtual mark is needed in this source.

## Two complete books

The move-order duplicates can be removed before checking the sources:

| O6 case | Fixed X marks at X7 | O marks before O7 | Free X variables | Distinct positions |
|---|---|---|---:|---:|
| O6=61 | `{1,4,31,91,120}` | `{0,33,61,62,93,124}` | Two | 6,441 |
| a=61, O6=121 | `{1,4,31,61,91,120}` | `{0,33,62,93,121,124}` | One | 113 |

The first count is `choose(114,2)`. Its 12,882 ordered histories reach
each occupied set twice. The second has 113 actual next-X moves. Thus
the 6,554 source positions account for all **12,995** actual X6/X7
histories of the 115 original roots.

The literal input contains **885 normal allocations and 39 exceptional
allocations**, in **48,157 bytes**. An allocation names the actual O7
reply, a coordinate slicing axis, and five planar support masks. It
contains no saved matching or local-game outcome. For every actual
position the reader checks the planar games and constructs disjoint
crossing pairs. The resulting components protect every live winning
line and supply a continuing ordinary policy.

The input was found by reusing existing planar supports, including x/y
images. Discovery code and optimization outcomes are not proof premises.

## Replay and policy

```sh
python3 -B ordinary-5x5x5/strategy_extensions/bypass31_source.py
```

The fresh gate passed in 30.908 seconds. It checks all 6,554 source
positions, all 115 O6 choices and all 12,995 actual O7 handoffs. It
independently solves 537 distinct local games, each on at most fourteen
cells. Three actual traces continue the permanent policies to O wins;
returned-policy mutation checks ensure that callers cannot alter another
policy instance.

```python
source = bypass31_source.Family()
state = source.respond(x6)       # Actual O6=61 or 121.
state = source.advance(state, x7)  # Permanent defense after actual O7.
```

Constructing `Family` freshly checks the complete books. Subsequent
`advance` calls continue the actual ordinary game. This is an external
Python certificate with explicitly checked local games and matchings;
it is not a Lean game-outcome theorem or an empty-board solution.
