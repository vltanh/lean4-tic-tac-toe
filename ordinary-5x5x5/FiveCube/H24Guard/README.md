# Lean proof of both h24 and h104 corner guards

The canonical starting position is

```
X6 = {1,48,72,96,120,124}
O5 = {0,24,33,62,91}.
```

`FiveCube.H24Guard.nonloss_before_O6` proves ordinary nonloss from this
position, before the legal reply O6=100. Exchanging x and y gives
`FiveCube.H24Guard.xy_nonloss_before_O6` at

```
X6 = {1,108,112,116,120,124}
O5 = {0,33,62,91,104},
O6 = 20.
```

Both theorems exclude an X win at every finite horizon. Every required
source book and finite premise is proved in Lean; no external source-policy
or certificate-correctness hypothesis remains.

## Actual ordinary play

After canonical O6=100, O owns three points of
`{24,43,62,81,100}`. O7=43 unless X7=43, when O7=81.
If X takes an endpoint first, play enters its complete source book.
Otherwise X must answer at 81: O can win at 81 after every other reply,
and the checked two-move safety condition excludes an earlier X win.

When X takes 81 on its next move, its two marks enter the 81-source book
in the opposite order. Their occupied sets are equal, so the source's
response is an actual legal O8 move. This ordinary move-order argument is
proved by [`CounterDefense`](../CounterDefense.md).

The two endpoint sources each cover **111** legal X8 replies. Their
**222** component certificates use **401** proved local games, on at most
**13** cells each, with **6,020** component uses. Every disjoint support,
target inclusion, legal reply, and complete source table is checked with
`decide +kernel`. The resulting local books give permanent defense.

These were previously externally verified by the
[h24 response books](../../normal_fifth_guards/h24/README.md). This package
formalizes the complete two-source counter and its second orientation.
Together with the [h20/h100 proof](../H20Guard/README.md), all four small
normal-fifth corner guards are now formalized. This adds no earlier
opening count and does not settle the empty-board game.

## Build and audit

From `ordinary-5x5x5`, using the pinned Lean 4.36.0 toolchain:

```sh
lake build FiveCube
lake env lean scripts/AuditCounterGuard.lean
```

CI runs the build and audit. The audit checks every declaration in the
counter interface and h24 guard modules, allowing only `propext`,
`Classical.choice`, and `Quot.sound`. No generated theorem uses `sorry`,
`native_decide`, an external success flag, or a checksum premise.
Generated response modules form a dependency chain to limit simultaneous
compilation.

The complete source build passed in 252.855 seconds. Its audit checked
**4,279 declarations**. The measured maximum individual-process resident
size was **1,179,712 KiB**, under a sampled 2 GiB stop threshold.
[`validation.json`](validation.json) records the commands, measurements,
and exact source hashes; it is a verification receipt, not a theorem premise.

## Reproduction

Regeneration requires Python and `pynauty==2.8.8.1`. Compiling the committed
Lean files requires neither. From the repository root, choose a new empty
output directory inside the repository:

```sh
python3 -B ordinary-5x5x5/FiveCube/generate_h24_guard.py \
  --output exploration/h24_lean_regenerated
```

The generator reconstructs every actual matching from the two original
books and emits explicit Lean proof terms. Isomorphic local games share
a proof; all relabeled supports are checked again by the kernel.
`generation.json` records all 20 generated Lean files and the input hashes.
Lean checks every emitted proof term.
