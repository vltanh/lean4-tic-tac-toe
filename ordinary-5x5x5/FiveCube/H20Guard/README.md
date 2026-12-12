# Lean proof of both h20 and h100 corner guards

The complete ordinary nonloss theorem starts at

```
X6 = {1,45,70,95,120,124}
O5 = {0,20,33,62,91}.
```

O6=4 has a permanent defense against every one of the 113 legal X7 moves.
The theorem `FiveCube.H20Guard.nonloss_before_O6` excludes an ordinary X
win at every finite horizon from this position. It has no remaining
source-policy or certificate-correctness hypothesis.

The checked exchange of the first two coordinates also proves
`FiveCube.H20Guard.xy_nonloss_before_O6` at

```
X6 = {1,105,110,115,120,124}
O5 = {0,33,62,91,100}.
```

Both positions were previously established by the external
[h20 response book](../../normal_fifth_guards/h20/README.md). This package
formalizes that entire source family and its second physical orientation.
It adds no earlier opening count and does not prove the empty-board game.

## What Lean checks

The generated local modules contain **924** proved finite defensive
games, on at most **17** cells each. Each proof either separates a protected
pair and smaller components, supplies disjoint pairs for all targets,
or gives a legal reply to every local X move.
All child games are already proved. The shared `LocalFamilies` theorems
compose these games; their finite premises are checked by `decide +kernel`.

The eight leaf modules use those games **3,165** times across the 113
actual board positions. For each position, Lean checks all component
supports for disjointness and availability, and every unblocked one of
the **109** winning lines for a protected target. The `Positions` and
`Strategy` modules check the complete 113-entry response table, compose
its child proofs, and connect the result to ordinary play through
[`BitboardDefense`](../BitboardDefense.md).

The first O reply is explicitly proved legal. The ordinary theorem checks
X wins immediately after X moves and respects mandatory O replies and a
full board. A local book is a permanent defensive guarantee, so the proof
does not rely on checking only a finite selection of later play paths.

## Build and audit

From `ordinary-5x5x5`, using the pinned Lean 4.36.0 toolchain:

```sh
lake build FiveCube
lake env lean scripts/AuditGuard.lean
```

CI runs both commands. The dependency audit checks every declaration in
the new bitboard interface and guard modules and rejects any axiom other
than `propext`, `Classical.choice`, or `Quot.sound`. No generated theorem
uses `sorry`, an external success flag, a checksum premise, or
`native_decide`.

The recorded build passed, and the audit checked **6,889 declarations**.
Generated modules form a dependency chain so Lake compiles their proofs
in sequence. The local validation sampled a maximum individual-process
resident size of **1,214,452 KiB**, with a 2 GiB stop threshold.
[`validation.json`](validation.json) records the commands, measurements,
and source hashes. These are verification receipts, not theorem premises.

## Reproduction

From the repository root, choose a new empty output directory inside the
repository. Regeneration requires Python and `pynauty==2.8.8.1`; compiling
the committed Lean proofs does not require either dependency.

```sh
python3 -B ordinary-5x5x5/FiveCube/generate_h20_guard.py \
  --output exploration/h20_lean_regenerated
```

The generator reads the published original book, reconstructs each
actual matching, and emits explicit proof terms using the repository's
existing local-proof renderer. Isomorphic local games share one proof;
every relabeled support is checked again by Lean. `generation.json` records the input hashes
and output files. Generation alone is not a proof: the Lean build checks
the resulting terms. Neither Python nor its search recurrence is trusted
by the Lean theorem.
