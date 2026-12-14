# Fresh 138-row exceptional candidate union

The new direct row for H5_90_X6_91 / X7 = 83 is appended as global row 138 and exceptional91 frame token 103. It chooses O7 = 41 with axis 0 and masks [335340,22048788,20546394,29260017,6774649].

Coverage is exactly 448 of 449 distinct selected boards and 451 of 452 literal callbacks. H5_90_X6_91 has 112 of 113 callbacks covered. Its sole remaining target is X7 = 93, colex index 3484, actual X = [0,1,60,90,91,93,120], O6 = [4,20,30,31,33,62]. UNKNOWN does not mean impossible.

All six outputs of the old 137-row derivation were reproduced byte-for-byte, including every original admission gain, first witness and all 380 archived scheduling events. The new row was independently checked with both the optimized planar solver and a literal recurrence: five games, 9,125 optimized nodes and 483,648 literal calls. Four games were already present; the union has 279 distinct games, 690 row-slices and 709,850 distinct-game replay nodes.

The new row matches 64 raw boards and adds four previously uncovered raw boards. Only one is in the selected four-book domain. Complete coverage evidence includes all 6,554 selectors, all 452 interfaces, the four new raw boards and the exact remaining bitset.

The three complete candidate books, their selected policies and the frozen three-book producer are unchanged. This package is candidate-only. It does not establish a completed fourth book, an admitted ordinary source, a complete H5 router, a Lean instance or an opening result.

## Reproduce

Authenticate all raw strings with the pins in references.json. Populate refs from raw_references. Set refs.old_refs to the raw-string map named by the frozen old_references_blob, and refs.old_outputs to the six strings named by old_output_pins.

Evaluate verify_union.js as a function and call makeUnion138Verifier(u,git,refs). Call frame(0), frame(1), and localBatch over [0,278) in batches of at most 200. Then call verify(frameResults,localResults). Its canonical JSON must equal verification.json. The verifier reruns the old derivation, checks the exact extension, recomputes all new-row raw matchings and both fresh local proofs, and checks every literal book and the complete local-game corpus.

No original job-log endpoint was read, and no refs, PRs or producer files were changed. All evidence came from immutable inputs and fresh V8 calculations.
