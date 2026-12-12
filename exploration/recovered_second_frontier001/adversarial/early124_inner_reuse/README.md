# Exact early124 main-frame reuse

This adapter covers the ordinary position with seven X marks containing
`{1,91,123,124}` against O's six marks `{0,4,31,62,93,120}`. Its completeness
uses the published `inner_seventh`, `both_inner`, and `normal_companion`
Python/C++ certificate theorems as explicit premises. It is not a concrete
Lean source theorem or a claim about an earlier opening.

For coordinates `25*x+5*y+z`, let `r=(4,1,2,3,0)` and
`M(x,y,z)=(4-r[x],4-r[y],r[z])`. This involution preserves all 109 winning
lines and maps the old O6 set exactly to the actual O6 set. It sends the old
fixed base `{1,31,120}` to `{1,91,124}`, fixes 123, and sends 93 to 33.

The 246,905 positions split into 240,464 with 33 free, covered by
`inner_seventh`, and 6,441 with 33 owned by X, covered by `both_inner`.
All 48 current fours occur in the first branch; its old `start` returns
the unique hole exactly. There are no X wins, double fours, or quiet forks.
All 5,328 next-move bindings after these forced blocks split into 48
collision guards and 5,280 exact h/33 exchanges. The fixed fourth X mark
also rules out the old inner source's quiet and double-four exceptions.

`Family.reply(x7, required=None)` (also `start`) returns the legal actual
O7 and an ordinary policy. A `dispatch` policy preserves the exact opaque
legacy `normal` or `commuted` state until O8. `Family.step` then returns a
freshly checked actual permanent certificate. Pure continuations use the
unchanged public response theorem. Actual O wins end the ordinary game;
DRAW is accepted only with 63 X marks, 62 O marks, and no free cell.

The default Family requires this adapter's completed receipt and all
transitive input pins. The verifier alone uses `_PremiseBoundFamily`.
It exhausts every domain inclusion, all forced-child geometry, all 48
actual forced O7 calls, and four continued ordinary plays. It does not
replay the legacy large source archives. The existing
`inner_counter_extension_replay.json` binds only the companion premise;
it is not misrepresented as a receipt for `inner_seventh` or `both_inner`.

Run from the repository root:

```sh
python3 -B -u exploration/recovered_second_frontier001/adversarial/early124_inner_reuse/verify.py --report exploration/recovered_second_frontier001/adversarial/early124_inner_reuse/verified.json
```

`--geometry-only` produces an explicitly conditional report which cannot
satisfy the default constructor. This package has no discovery imports,
new response archive, or search assumptions.
