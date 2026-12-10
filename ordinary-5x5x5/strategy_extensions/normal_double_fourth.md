# Two complete fourth roots from the normal fifth theorem

With O3=`{33,62,91}`, each of

* `X4={1,41,83,120}`;
* `X4={1,43,81,120}`

has a complete ordinary nonlosing policy after **O4=0**. Every
continuation reaches an actual O win or a permanent defense by **O9**.
The cell convention is `25*x+5*y+z`.

These are two new entries beyond the previous 45,807-root fourth
inventory. Its union with these roots has **45,809 fourth roots and
284 third roots**. The finite backward check finds no new complete third
root. All earlier policies remain available unchanged; the empty-board
game and all first-move classes remain unresolved.

## All 117 fifth replies are covered

After O4=0, O owns `A={0,33,62,91}`. Each root has 117 legal X5 moves.
If X5 does not take 124, its occupied set contains `{1,120}` and leaves
124 free. It therefore enters the completed
[266,916-root fifth theorem](normal_fifth_complete.md), using its quiet normal branch and its O9 bound.
Every live line has at most one of the four fixed X marks. Thus all
these fifth replies are quiet: O5=124 is safe, and the
[general normal theorem](general_normal_prefix.md) supplies O9 directly.
This accounts for 116 fifth replies per root.

The only missing fifth reply was **X5=124**. The new
[two-root source](../normal_owned124_double/README.md) supplies exactly
those cases, with the stronger bound O7. In the canonical orientation,
X5 is `{1,41,83,120,124}`. Play O5=20.

* If X6 is not 104, play O6=104. A complete 6,441-position H7 source
  covers every possible next X move. It uses 448 original slice
  allocations, each checked with exact local games and fresh crossing
  matchings.
* If X6=104, play O6=4. A separate complete 113-response H7 book supplies
  a permanent defense for every X7 move.

Swapping the first two coordinates gives the other root. The source
gate checks the transport of every support-cell basis element and all
actual sixth/seventh histories in both orientations. Every leaf is an
actual permanent defense; no unresolved branch or virtual O win is
used. The setup geometry excludes an X win before those replies.

## Composition gate

Run from the repository root with assertions enabled:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/normal_double_fourth.py \
  --report ordinary-5x5x5/strategy_extensions/normal_double_fourth_replay.json
```

The default gate freshly runs the complete new source proof, including
all **6,441** original normal-source positions, all **113** collision
leaves, all **25,990** actual seventh replies, and 230 continuing replies
after a permanent handoff. The normal source also receives 6,441
Hall-criterion comparisons against independent fresh matchings.

The fourth-root gate then checks all **234 actual O5 replies** and all
**26,910 actual O6 replies**. The fifth replies split into 232 entries
into the old free-124 policy and two entries into the new owned-124
policy. It continues one complete trace from each fifth entry to an
actual terminal handoff and checks a further move of each selected
permanent defense. Every boundary uses the real occupied sets.

The large free-124 theorem remains an explicit completed premise. Its
original data, code, and prior replay are pinned; this composition gate
does not freshly enumerate that entire archive. The old opening
inventory is also an explicit completed premise. Its exact union with
the two new roots and the complete backward third-root census are
reconstructed. Both gates use a 512 MiB address-space limit and restore
their local-game caches and verifier state.

## Executable policy

```python
from normal_double_fourth import Family

family = Family()
state = family.start({1, 41, 83, 120})  # makes O4=0
state = family.advance(state, x_move)
```

Each returned state exposes `kind`, `reply`, `x`, and `o`. A `permanent`
result includes the continuing defense; further calls keep playing it.
The O9 bound is the time to establish that defense, not the total length
of a drawn game. This new controller supplies its own continuing policy
for both roots. It does not replace the callback-based interfaces of
every older inventory entry.

These are external computer-assisted proofs. The earlier four small
corner guards have separate Lean proofs, but the full free-124 source,
this new source, and this fourth-root composition are not claimed as
Lean theorems.
