# A union of existing opening theorems

This package combines already completed source theorems at their exact
occupied positions. It adds **562 fourth roots** to the previous 45,126:

| Completed source | New fourth roots | Actual O4 |
|---|---:|---|
| `endpoint_four` | 249 | Transport of 3 when canonical X4 owns 0; otherwise transport of 0 |
| `two_round_121` at `normal_x5` | 313 | The unique transported `NORMAL_O4` cell outside actual O3 |
| `generic_four` and `opposite_121` | 0 | Their valid images are already in the union |

The resulting **45,688 fourth roots** have four X marks, contain cell 1,
and have O3=`{33,62,91}` with O to move. They support **269 complete third
roots** against O2=`{33,62}`: play O3=91, then use the chosen fourth source
for every one of the 119 legal X4 replies. The finite gate checks all
**32,011** such bindings.

The inherited ordinary bound is O10: by then O has either won or obtained
a permanent defensive certificate. This is not a new source-certificate
proof, a new complete second-move class, or a solution from the empty board.
The source-to-ordinary-game bridge is not formalized in Lean.

## Source positions and move order

The first-pair sources are the published conditional theorems:

- [generic_four](../generic_four/README.md): X4 contains `{1,57}`, cell 4
  is free, and O3=`{33,62,91}`. Its 7,021 roots use O4=4.
- [endpoint_four](../endpoint_four/README.md): X4 contains `{1,4,57}`,
  with the same O3. Its 119 roots use O4=3 for the unique X0-owned root,
  and O4=0 otherwise.

Their original two-round context is X2=`{1,57}`, O2=`{33,62}`. Here we use
the stated post-X4 theorems directly. The 24 O3-stabilizing motions in the
checked 192-motion family preserve all 109 winning lines. A source's earlier move order
is not imposed on an actual position that has the same X4 and O3 sets.

The second-pair source has original X2=`{1,121}`, O2=`{31,62}`. Its
[normal destination](../two_round_121/README.md) covers every post-O4 state
with four X marks containing `{1,121}` and O4=`{0,31,62,124}`: exactly
7,021 X4 sets. The published `normal_x5` callback explicitly accepts that
entire domain.

For each checked motion `m` whose image of this O4 contains actual O3,
play the unique missing cell `m(O4) − O3`. Then pull the actual X4 back
through `m⁻¹` and seed the **exact `normal_x5` state**. We do not call
`start()` with a fictitious earlier history. The source O marks may have
arrived in a different order, but no player could already have completed
five marks before O4, and the post-O4 position is identical. The fixed
pair has at most one mark on every O4-live line, so X5 cannot win first.

Every new entry checks the legal physical O4, the inverse-mapped X4/O4,
all 117 legal X5 choices, and the resulting exact occupied-set equality.
This gives **65,754 new X5 bindings**. For the second-pair entries the gate
actually calls the published callback on all **36,621** X5 choices.

## Prior complete domain and compact data

The prior premise is the completed
[initial0 prefix union](initial0_prefix_reuse.md), plus the two completed
[endpoint20 roots](endpoint20_prefix.md). The JSON stores a compact
colex bit index of the prior 41,821 complete fifth roots. Its decoded set
must match the exact SHA-256 in the published prior report. This index
names a previously proved domain; it is not accepted as a new strategy
certificate or a newly checked coverage bitmap.

From that exact fifth set, the checker independently reconstructs:

- 41,813 fourth roots using the actual O5=120 counterthreat;
- 712 fourth roots whose 117 legal fifth children are all in the premise;
- their 45,124 O3-stabilizer images, followed by the two endpoint20 roots.

The eight deleted fourth roots with an immediate live four are explicitly
excluded by the quietness check. All transformations are full checked
125-cell bijections; their inverses are used for source inputs and their
forward maps for actual O replies and certificates.

`source_pins` binds the source statements, controllers, proof inputs,
manifests, and shared checking code by size and SHA-256. The new default
gate verifies these bytes but does **not** rerun the old source archives.
Those completed source theorems remain explicit premises.

## Replay and interfaces

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/opening_known_sources.py
```

`--report PATH` writes the fresh finite-binding receipt. The command uses
a 512 MiB address-space ceiling and restores the previous resource limit.
It imports no discovery program and runs no native search.

With `strategy_extensions` on the Python import path:

```python
from opening_known_sources import Family, advance

family = Family()
q4, state = family.fourth_entry({1, 2, 30, 90})
q5, state = advance(state, 4, family)
```

`fourth_entry` returns an actual O4 and an exact published source-entry
record. `third_entry` returns actual O3=91 and an `await_fourth` state;
`advance` then resolves the actual X4 into its source entry.

**This module is not a complete default game player for the whole union.**
The executable continuation is supplied for `two_round_121.normal_x5` by
calling its existing Python strategy and transporting each actual result.
For other entries, `advance` raises `MissingSourcePolicy`: the completed
theorem must be connected to its named continuing policy. In particular,
the older `generic_four` and `endpoint_four` packages publish complete
verification programs but do not provide a `strategy.py` callback of this
interface. The finite gate tests this failure explicitly; it does not
substitute a placeholder policy.

The JSON includes every new source witness and all 269 third roots.
The exact fourth-set digest is
`b7658f588896c90b44207879914c450c4281203922953b0423f66686a1e757db`;
the third-set digest is
`28974b09205e6826dd9e38d29cdee6664967db9874a6e3ba8c9e4661d8b10518`.
