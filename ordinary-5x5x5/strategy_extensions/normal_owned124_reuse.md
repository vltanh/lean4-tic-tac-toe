# Seven normal fifth roots with 124 already owned

Let `C={1,120,124}` and let O's four marks be
`A={0,33,62,91}`. The two adapters here give complete ordinary defenses
for the following seven X5 positions. Their uniform bound is **O10**:
by then O has actually won or has a permanent continuing defense.

| X5 beyond C | O5 | Continuing source |
| --- | ---: | --- |
| Any two of `{121,122,123}` | The remaining row hole | Completed forced-row or uniform-exception controller |
| `{19,100}` | 4 | Completed alternate outer source, with an early-interception branch |
| `{19,24}` | 4 | Completed initial-zero outer source, with an early-interception branch |
| `{20,79}` | 4 | Coordinate swap of the `{19,100}` policy |
| `{79,104}` | 4 | Coordinate swap of the `{19,24}` policy |

These positions belong to the 6,903-root family excluded from the
[free-124 fifth theorem](normal_fifth_complete.md). They do not complete
that family. Their fourth-move predecessors already occur in the
earlier 45,807-root published inventory, so this addition makes no earlier
opening-count claim.

## Three forced row replies

For the first three roots, X owns four cells of
`{120,121,122,123,124}`. Let h be the missing cell. O must play O5=h.
The new [forced-row adapter](normal_owned124_forced.py) then uses an exact
move-order exchange.

If X6 is not 4, take the completed row controller whose O4 marks are
`{4,33,62,91}`. That controller blocks h at O5 and plays O6=0. Here 0
was already occupied at O4: actual **O6=4** gives the identical post-O6
occupied sets. The source's pending policy is retained unchanged.

If X6=4, let a,b be the two members of `{121,122,123}` already owned
at X5. The completed uniform-exception controller starts virtually with
`X5={1,4,120,124,a}`, plays O5=20, and answers X6=b with O6=h.
Actual **O6=20** again reaches precisely those occupied sets. This
uses the full [uniform-exception theorem](uniform_endpoint_exception.md).

The finite geometry check also shows these are exactly the three roots
in the 6,903-root family that already have a four-in-a-row threat before
O5. Blocking h leaves every live line with at most one of the five X
marks, so the exchanged setup moves cannot miss an intervening X win.

## Four quiet outer replies

For X5=`C+{19,100}`, play O5=4 and normally O6=24. This enters the
completed [alternate outer source](../alternate_corner_prefix/README.md).
For X5=`C+{19,24}`, play O5=4 and normally O6=100, entering the
completed [initial-zero outer source](../initial0_prefix/README.md).

If X6 takes the intended O6 cell, both cases instead reach
`X6={1,19,24,100,120,124}`. Actual **O6=31** enters the completed
[early-124 corner source](../corner_prefix/README.md), with
`O6={0,4,31,33,62,91}`.

Swapping the first two coordinates sends 19 to 79, 100 to 20, and
24 to 104. It fixes A and C and preserves all 109 winning lines. The
[outer adapter](normal_owned124_outer.py) transports the entire continuing
policy, including its concrete certificates, through this involution.
After O5, every live line has at most two X marks, which also establishes
safety through the two subsequent X moves before a source reply.

## Verification and continuing APIs

From the repository root, with assertions enabled:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/normal_owned124_forced.py \
  --report ordinary-5x5x5/strategy_extensions/normal_owned124_forced_replay.json
python3 -B ordinary-5x5x5/strategy_extensions/normal_owned124_outer.py \
  --report ordinary-5x5x5/strategy_extensions/normal_owned124_outer_replay.json
```

The forced-row gate checks every **345 actual O6 replies**, every
**38,985 actual O7 replies**, and a complete terminal trace from each
O6 branch. It checks all 342 row exchanges and all three uniform-source
exchanges. Every permanent defense encountered is checked at its actual
occupied sets, and selected defenses receive a further actual X/O turn.

The outer gate checks every **460 actual O6 replies**, all **51,980
next-X source bindings**, and a complete terminal trace from each O6
branch. There are 228 entries into each outer source and four entries
into the early source. The complete old source theorems are explicit
premises: checking a source-domain index does not freshly re-enumerate
that source's large certificate archive. The gate pins its data and
checking code before and after use. It checks selected continuing
certificates using their original exact local games and fresh matchings.

Both gates independently regenerate the cube's winning lines and run
under a 512 MiB address-space limit. Neither imports discovery code.
Use either module through the same interface:

```python
family = Family()
state = family.start(x5)                 # makes the actual O5 reply
state = family.advance(state, x_move)    # makes the next actual O reply
```

A state records `kind`, `reply`, `x`, and `o`. A `permanent` result
contains an executable policy that can keep responding through the rest
of the game. The O10 bound concerns establishment of that defense, not
the length of a drawn game. These are external computer-assisted
composition proofs; they are not new Lean theorems and do not establish
the outcome from the empty board.
