# Every normal fifth root with cell 124 free

Suppose X has five marks, including `{1,120}`, O has exactly
`{0,33,62,91}`, and cell 124 is free. **All 266,916 such positions have an
ordinary nonlosing continuation**, reaching an actual O win or a permanent
defense by **O10**. Cell indices are `25*x+5*y+z`.

There are `choose(118,3)=266,916` roots. This completes the 24 forced fifth
replies excluded from the earlier [general normal theorem](general_normal_prefix.md).
The 6,903 fifth roots already owning 124 remain outside this statement.
This O4=0 frame is distinct from the main O4=4 fifth-root census; their
counts must not be added. No new complete fourth root, third root, or
empty-board outcome is asserted here.

## The first block can be moved earlier

Write `C={1,120}`, `A={0,33,62,91}`, and `D=A+{124}`. No winning line
contains both marks of C, so five X marks containing C cannot already win.
Every current four must use one fixed mark and all three variable marks.
Regenerating the 109 lines gives exactly 25 such roots with 124 free.
One has hole 124; the other 24 need a different immediate reply.

For the 266,892 roots where O5=124 is safe, use the completed general
normal strategy directly. For each of the other roots, play its unique
forced hole h at O5. Once that carrier is blocked, every remaining line
contains at most one of the five fixed X marks. Thus X6 cannot win or
create another four.

If X6 does not take 124, consider the same six X marks against virtual
O5=D. The original four still forces the general normal source to play
O6=h. Play actual **O6=124** instead. Both sides' occupied sets now agree
exactly with the source's post-O6 position, and its complete ordinary
policy applies. This covers all **2,736** such sixth-move bindings.

## The 24 interceptions at X6=124

Twenty roots reuse the completed [clean forced-fifth strategy](../forced_fifth_clean/README.md).
That strategy starts with O4=`{4,33,62,91}`, blocks h at O5, and answers
X6=124 with O6=0. Our O4 already owns 0: actual **O6=4** gives exactly the
same post-O6 occupied sets and the same continuing policy. All **2,260**
next-X bindings are checked through the real source interface. Its O10
bound is unchanged.

The four corner holes have separate small books:

| Forced O5 hole | Actual X6 set after taking 124 | O6 | Bound |
| --- | --- | ---: | ---: |
| 20 | `{1,45,70,95,120,124}` | 4 | O7 |
| 100 | `{1,105,110,115,120,124}` | 4 | O7 |
| 24 | `{1,48,72,96,120,124}` | 100 | O8 |
| 104 | `{1,108,112,116,120,124}` | 20 | O8 |

For holes 20 and 100, [113 original certificates](../normal_fifth_guards/h20/README.md)
and the checked coordinate swap cover every actual X7 move directly.
For holes 24 and 104, [two 111-position books](../normal_fifth_guards/h24/README.md)
complete a real O counter. In the canonical h24 frame, O6=100 gives three
marks on `{24,43,62,81,100}`. O takes an available inner endpoint at O7;
X must take the other at X8 or allow an immediate O win. Every actual
X7/X8 history is checked, including those where X already took an
endpoint. No virtual winning position is reported as an actual win.

## What the finite gate checks

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/normal_fifth_complete.py \
  --report ordinary-5x5x5/strategy_extensions/normal_fifth_complete_replay.json
```

The default gate freshly replays all **335 new original certificates** in
separate processes, using the exact local-game recurrence and fresh
actual-position matchings. It then checks every one of the 266,916 actual
O5 replies, all 2,760 forced-root O6 replies, all 2,260 clean O7 exchanges,
and all 452 corner O7 and 25,086 corner O8 calls. Each clean exchange is
also continued to a literal terminal handoff.

The already completed `general_normal_prefix` and `forced_fifth_clean`
theorems are explicit premises. Their original data, checking code, and
transitive source files are bound by hashes. Their large coverage archives
are not re-enumerated by this composition gate. A selected permanent
certificate still receives the original fresh local-game and matching
checks at its actual occupied sets.

Assertions must remain enabled. `--geometry-only` reports an explicitly
partial result. The exact verifier's memoization and address-space limit
are restored after use. The public controller imports no discovery code.

## Actual continuing controller

```python
from normal_fifth_complete import Family

family = Family()
state = family.start(x5)          # makes the actual O5 reply
state = family.advance(state, next_actual_x_move)
```

Every state exposes `kind`, `reply`, `x`, and `o`. A `permanent` result
contains a continuing defense; subsequent `advance` calls follow it until
an actual `OWIN` or full-board `DRAW`. An adopted source retains its exact
pending policy. The O10 bound concerns the time at which a permanent
defense or actual O win is reached, not the total length of a drawn game.

This is an external computer-assisted proof. It does not turn the concrete
books or the ordinary adapter into a Lean theorem.
