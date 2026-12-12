# Read-only second30 publication plan

This directory contains a dependency inventory and relocation analysis. It
does not authorize a canonical copy, seal a public base, run a proof gate,
or change Git state. The intended new prefix is
`ordinary-5x5x5/recovered_second_1_30/`.

Preparation must wait for the actual completed `root_opening30` and
`root_second94` receipts and an explicit new immutable public HEAD from
the root agent. The existing public checkout is inspected only to detect
relocation problems; its current files are not a sealed authority here.

## Replay graph

All **38 gates use file invocation**. Thirty gates are independent source
or premise-adapter checks, followed by five child controllers, the normal
prefix, second30, and second94. The exact commands, receipt locations,
complete fields, and dependency edges are in `gates.py` and the generated
plan.

| Layer | Gates | Required predecessor |
|---|---:|---|
| Normal double/guards, four early33 sources, five early91 sources, five collision sources, ordinary union, thirteen early0 sources | 30 | Existing completed public primitives |
| Normal, early33, early91, collision, early0 controllers | 5 | Their exact child receipts |
| Normal prefix | 1 | Normal, early33, early91 controllers |
| Complete second30 | 1 | Normal prefix, collision, early0 controllers |
| Complete second94 transport | 1 | Complete second30 |

Thirty-seven gates support `--report PATH`. The early33 controller is the
sole default-output-only gate and needs the established install-and-compare
CI procedure. No geometry-only, smoke, or fixture-only run may count as a
complete gate.

## Relocation rules and risks

- Move the selected `exploration/recovered_second_frontier001/b30/`
  closure beneath the new canonical prefix, keeping relative subtree
  depths and all data bytes.
- Retarget `exploration.recovered_second_frontier001.b30.*` imports to
  `recovered_second_1_30.*`. The one shared research helper,
  `adversarial.large_sources`, must instead use the completed public
  `recovered_second_1_123.adversarial.large_sources` counterpart. Its
  named public source theorems remain explicit premises; their large
  source archives are not replayed by this work.
- Twelve current Python inputs need exact import/path substitutions.
  Three runtime module-file assertions also need their lookup anchor
  moved from repository root to `ordinary-5x5x5`; changing only the import
  strings would make those assertions fail.
- Freeze every present and absent initializer before any canonical
  import or gate. Both the new package root and
  `ordinary-5x5x5/__init__.py` remain absent. Existing child package
  initializers are copied exactly.
- Native cold checkers include `bulk_verify/check.cpp` through the
  existing public include root. No candidate engine or discovery helper
  belongs in the asserted proof closure.
- Omit every research completion receipt. Regenerate each canonical
  receipt at its final path and compare semantic fields with the research
  result. Loaded-module path lists receive the explicit path mapping;
  loaded-module counts, board counts, forced exclusions, finite depths,
  binding digests, and fullplay results must agree.
- Inspect any pinned JSON that embeds repository path keys before
  sealing. If such keys move, independently regenerate and authenticate
  precisely that metadata change. The prior second123 geometry migration
  is a precedent for a narrow correction, not permission to rewrite all
  JSON or ignore semantic receipt differences.
- Preserve opaque source-policy payloads and format labels. No earlier
  `prior124` source or candidate repair release is copied merely because
  it exists; only the final top-level proof closure selects files.

The first snapshot rehashed all currently completed receipt inputs,
compiled every proposed relocated Python input in memory, and found all
91 existing public premise counterparts byte-identical in the staged
checkout. It selected 154 currently known nonreceipt inputs and recorded
the pending source/parent receipts explicitly. The final authenticated
closure may grow when those receipts arrive.

## Regenerate a new analysis snapshot

Run from the research repository root; use a new output name:

```sh
python3 -B exploration/recovery_checkpoint/second30_canonical/analyze.py \
  --public-root /workspace/scratch/039dbd639a90/lean4-publication \
  --output exploration/recovery_checkpoint/second30_canonical/plan_draft002.json
```

The analyzer writes only the specified new report in this helper
directory. A future preparer should follow the reviewed second123 helper:
authenticate completed top receipts and the immutable public base, derive
the exact whitelist, seal initializer state and counted relocations,
exclude old receipts, then use locked dependency-aware fresh replay with
incremental recovery records. No public mutation has been performed by
this plan.
