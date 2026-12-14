# Complete take31 post-block book in Lean

This package proves a permanent ordinary-game defense for one specified
position and its required O6 block. It does not settle the empty-board game,
the larger take31 source, or an earlier opening class.

Cells use `25*x + 5*y + z`, with coordinates from 0 through 4.

| State | Occupied cells |
|---|---|
| X6 | `{0,1,61,91,104,121}` |
| O5, before the block | `{4,20,33,43,62}` |
| Required reply O6 | `31` |
| O6, after the block | `{4,20,31,33,43,62}` |

X already owns four cells of `{1,31,61,91,121}`, so O must block at 31.
After that reply, all **113 legal X7 moves** have an explicit O7 response
with a permanent component defense. The theorem applies to every finite
ordinary-game horizon, including the mandatory-reply and full-board cases.

## Lean theorems

`FiveCube.Take31Postblock.Strategy` exports:

- `complete_book`: a `SixCube.LocalBook HasLine` at the stated X6/O6 sets;
- `nonloss_after_O6`: X has no forced win after the block, for every fuel;
- `nonloss_before_O6`: O can make the legal block at 31 and retain that
  guarantee, again for every fuel.

`Positions.lean` checks the complete response domain. The eight `Leaves`
modules check each actual X7/O7 position, all disjoint component supports,
and coverage of every surviving cube line. The `Local` modules supply
**3,498 explicit local-game proofs**, with at most 18 cells in a local game.
There are 3,156 component uses across the 113 responses.

The proof uses `decide +kernel` for its finite checks. Local play is supplied
by explicit Lean proof terms, not by a native decision procedure or an
external source-policy premise. `scripts/AuditTake31Postblock.lean` audits
every declaration in the new namespace and the common counter namespace;
only `propext`, `Classical.choice`, and `Quot.sound` are permitted axioms.

## Check and reproduce

From `ordinary-5x5x5`:

```sh
lake build FiveCube.Take31Postblock.Strategy
lake env lean -j1 scripts/AuditTake31Postblock.lean
```

`source.json` is the complete numerical response book. The generator chooses
local strategies, explicit crossing pairs, and graph isomorphisms. Those
choices become Lean terms and finite coverage checks, so the generator and
its Python dependencies are not trusted by the theorem.

To regenerate into a fresh directory, with `pynauty` installed:

```sh
take31_output=$(mktemp -d)
cp FiveCube/Take31Postblock/source.json "$take31_output/source.json"
python3 FiveCube/generate_take31_postblock.py --output "$take31_output"
```

`generation.json` records the exact inputs and generated Lean file hashes.
`validation.json` records the completed build and axiom audit. CI builds the
whole `FiveCube` library and reruns the new audit.

This kernel proof covers the 113-state source used by the ordinary
same-before portion of a larger post-block controller. The other forced
source families, their composition, and the remaining opening reductions
are separate obligations. The established inventory of 45,827 fourth
positions and 301 third positions is unchanged.
