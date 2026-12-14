# Adaptive five H7 kernel proof candidate

This package prepares an independent Lean proof for exactly five H7 positions. It is ready for a fresh generation, compilation and axiom-audit gate. No Lean compilation or concrete theorem acceptance is claimed by the preparation artifacts.

## The exact theorem

The proposed entry theorem is `FiveCube.AdaptiveFiveH7.family_before_O7`. For every admitted index/board pair and every ordinary-game horizon, it rules out an X win immediately before O7=32. The corresponding `family_after_O7` theorem starts after that reply.

| H7 index | H8 index | Forced O8 |
|---:|---:|---:|
|123213|115177|24|
|124583|116507|104|
|124905|116821|24|
|125507|117409|104|
|219932|208089|24|

The v92 position124905 uses the canonical O8=24 branch only. Its symmetry does not add a second admitted branch.

Every root has111 legal X8 moves. The110 off-hole moves receive O8=34 and produce an actual O win. Forced X8=34 receives the listed O8; every109 legal X9 move then receives the exact frozen O9 and one of101 support rows. All545 selectors are copied and checked exactly.

## Proof composition

The generator emits explicit local-defense terms using the accepted pynauty canonicalizer and local-family renderer. The kernel checks each local reply, disjoint component embedding and target cover with `decide +kernel`. It then checks545 actual-board pure leaves, totaling14,665 component uses and11,940 crossing pairs.

For each root, `LocalFamilies.with_moves` and `BitboardDefense.moves_book` combine109 proved leaves into an adaptive local book. That derived book satisfies the existing `one_endpoint_nonloss_of_book` theorem. The explicit safe-X-at-O8 check is retained; it covers the exceptional X move which the book cannot test because O occupies that cell. The existing counter theorem supplies the off-hole O win, and `reply_nonloss` adds the legal O7=32 response.

All23 public foundations and30 inherited inputs match the accepted public commit `fd47cbeec25f5da128af810bcade5753e4b17ed9`. They are unchanged. Existing Lean results are preserved; the generated module has its own namespace. Candidate search results and runtime source receipts are provenance, not Lean hypotheses.

## Size and execution limits

The independent structural audit reproduces all555 X8 timings,545 leaf embeddings and frozen selectors. Its planar components reduce to81 labeled families with at most16 cells. A separate search without graph-isomorphism merging produced a complete5,762-node defense DAG,84,658 memoized game states and14,166 local reply bindings. An independent validator checks every DAG edge, reply, disjoint footprint and target cover. Its rendered local proof bodies total3,915,541 bytes across52 chunks.

That preflight is evidence of a concrete bounded proof construction. It is **not** the exact pynauty DAG or a compiled Lean result. The fresh generator must measure its own graph and meet the frozen limits.

The accepted generation caps remain10,000 local proof nodes,128 generated source files,16MiB of generated sources,4MiB per source,600 seconds and768MiB address space. Local files contain112 proof nodes each;18 leaf files contain at most32 embeddings each. Including Positions, Books, Strategy and the axiom audit, the generated count is `ceil(local_proofs/112)+22`, at most112. Successful evidence has at most119 members within the existing160-file transport cap.

The compiler keeps its existing3600-second phase cap,8GiB per-process address-space cap,4GiB process-group RSS watchdog and single-worker settings. Generated olean files are bounded by512MiB total. The four phases are toolchain, generate, build and axioms. The total runner budget remains5400 seconds with a5460-second outer timeout. No actual runtime-fit claim is made here.

## Preparation checks and replay

The exact port contains49 literal groups and87 replacements from the accepted ten-root Lean generator/runner. It preserves23 proof-search and process-lifecycle units. The independent56-input audit freshly reconstructs all545 embeddings and the separate preflight DAG, checks the23 foundations, replays the code port and reproduces all three fixed Lean modules.

Replay APIs:

- `auditAdaptiveFiveLeanInputs(u, git, rawInputs)`, with `rawInputs = materialize(input_references.inputs)`.
- `testAdaptiveFiveLeanInputs(u, git, auditCode, rawInputs, first, last)`, half-open ranges0..21.
- `checkAdaptiveFiveLeanCompatibility(u, git, rawInputs)`, using compatibility_references.inputs.
- `analyzeAdaptiveFiveLeanInputs(u, seed)` and `auditAdaptiveFivePreflightDAG(u, dag, initialFamilies)`.

All21 producer controls passed on the frozen production. One test-fixture setup was corrected before that case executed; the repair and complete fresh21-case rerun are retained. No production or auditor change was needed. All eight production files and56 audit inputs remained exact afterward.

The independent receiver is prepared separately. Its read-only compatibility review checks emitted fields, the complete dynamic source inventory,545 leaf types, all fixed source bytes, eight required audit declarations, process cleanup and the preserved budgets.

## Required fresh gate

The new workflow is `.github/workflows/adaptive_five_h7_lean001.yml`. It authenticates all36 proof inputs, copies them into a fresh isolated workspace, syntax-checks the Python, generates explicit proofs, builds the concrete Strategy module and audits its transitive axioms. Only `propext`, `Classical.choice` and `Quot.sound` are permitted. All generated source files and the static helper are exported with authenticated original bytes; oleans are recorded and reproducible but not exported.

Actual intake must bind literal numeric run/job/attempt IDs, the exact head and workflow before the one-shot original read. A partial archive, interrupted export, failed phase, unexpected axiom or unsuccessful observed job remains diagnostic-only.

This is a local five-position theorem package. It does not complete the H7 frame, an H6 router, an H5 family, the opening or the whole ordinary game.
