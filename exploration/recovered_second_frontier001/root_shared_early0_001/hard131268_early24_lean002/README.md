# Concrete hard24 Lean proof: bounded startup retry

This additive package keeps the exact reviewed generator, axiom auditor,105 proposal rows and330 selected leaf bindings from hard131268_early24_lean001. Its target remains FiveCube.Hard131268Early24.nonloss_before_O6 for the singleton X6={0,1,20,60,100,120}, O5={4,31,33,62,91}, with O6=24 and113 legal first X replies. It does not assert an empty-board theorem.

## Concrete startup failure and changes

Both prior jobs failed before generation in the command lake env lean --version. The second run also failed with an explicit64MiB Lean stack setting, at about41.7MiB resident use under a512MiB per-process address-space cap. The captured negative SIGABRT return code belongs to the launched Lake process; the official Lake Process.wait path returns128+signal for a signaled child. These records establish a startup/resource failure, not a failed LocalBook premise. They do not identify the precise allocation or thread that exhausted address space.

The runner now probes Lean directly with lean -j1 -s65536 --version. Lean/Lake phases have an explicit8GiB per-process address-space allowance, while the process-group resident watchdog remains4GiB. Generator limits remain768MiB and600 seconds. The existing parent time limits,2MiB phase logs, complete source evidence bounds and child termination protocol remain unchanged. Every phase receives and records LEAN_NUM_THREADS=1, LEAN_STACK_SIZE_KB=65536 and LEAN_MAIN_USE_THREAD=1. Virtual size is additionally sampled as a diagnostic; it is not mislabeled as a group limit. The audit explicitly receives -j1 and -s65536. Lake's spawned compiler defaults may still follow their bound package configuration or hardware concurrency; this package does not claim a global one-thread cap.

## Proof and evidence boundary

All34 static inputs are pinned. The29 existing foundation/config/renderer inputs and four copied proof/data files are byte-identical; runner.py is the only changed proof input. The generator emits explicit local-defense terms and decide +kernel checks. A successful result requires the actual concrete Strategy module build, all330 leaf bindings and both complete109-child books, followed by the unchanged transitive axiom auditor for all five required declarations. The only allowed axioms are propext, Classical.choice and Quot.sound. All generated proof sources are exported in full; compiled object hashes/sizes are recorded and the binaries remain reproducible.

The narrow13-hunk runner,3-hunk workflow and7-hunk consumer ports are replayable from changes_from_lean001.json. The blind receiver retains the original bounded decoder and adds exact new resource/command checks. Its68 synthetic tests include full compressed positive and partial pipelines plus six new resource-boundary negatives. Those fixtures intentionally are not Lean proofs and claim no execution. A new external source binding must be frozen before reading this package's original output.

Once a successful original is authenticated, the generated Lean sources and audit can be integrated into the public PR with an explicit build/audit target. That integration remains conditional on a real compiled result.
