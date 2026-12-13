# Blind hard24 Lean recovery

This package authenticates original bounded evidence from the frozen hard131268_early24_lean002 producer. It does not execute Lean or treat the numeric candidate archive as a theorem. A positive result requires the exact producer identity, all four successful compiler/audit phases, all five required declarations, the full 34-input closure, and every generated proof source. The resulting claim is restricted to the singleton H6 position; it is not an empty-board theorem.

## APIs

Load common.js with codec.js and helper.js, and load make_sha256.js. Call decodeHard24LeanLog(originalLog, u, makeSHA), then checkHard24LeanRecovery(transport, u, refs, observed). refs has exactly authority, bindings and source_binding as raw text. observed has numeric run_id, job_id, run_attempt, exact head_sha/workflow_path, job_status and job_conclusion. The externally frozen binding uses HARD131268-EARLY24-LEAN-SOURCE-BINDING-V1 and source_outputs_read:false. Original logs must be obtained once by the root after this receiver and its tests are frozen.

## Bounds and acceptance

The decoder enforces a 16 MiB original log, 256 KiB manifest header, 160 files, 4 MiB per file, 32 MiB total logical bytes, 72 MiB envelope, 8 MiB compressed envelope and 12 MiB application framing. Exact chunk order, canonical base64, compressed SHA, pre-inflate ISIZE, envelope SHA and all text member hashes are checked. Torn or absent envelopes cannot establish completion.

The consumer binds all 330 leaf types, independently renders the exact fixed positions and two endpoint move tables, checks the contiguous generated module graph, and checks compiler/object metadata. The pinned axiom auditor permits only propext, Classical.choice and Quot.sound. An independently derived incidence census requires 7,279 crossing pairs and 8,929 component uses. These receiver checks support provenance and scope; proof validity comes from the original Lean build and axiom audit, not the parser. Generated .lean sources are preserved in full. Compiled .olean binaries are reproducible and their exact hashes/sizes are recorded rather than exported.

## Synthetic tests

Run runHard24LeanSyntheticTests(u, makeSHA, decoder, consumer, makeFixture, makePacket, syntheticGzip, refs, auditRaw). The provided synthetic binding is deliberately fictitious. The suite has 68 cases, including a full 32-file compressed positive, a failed partial full pipeline, binding/closure/phase/scope failures, all-declaration and source mutations, compiler-roster checks, framing failures and pre-inflate caps. Synthetic proof bodies intentionally contain an unresolved synthetic_term identifier. They are not Lean proofs and were never compiled. Positive metadata tests exercise the receiver contract only; their results do not establish any actual game theorem. Mutation cases label direct metadata checks separately from full transport checks.

No original producer outputs were read when this package and its tests were frozen.

## Lean002 resource boundary

The consumer additionally binds explicit per-phase thread environment and virtual-size observations. Lean/Lake phases have an8GiB per-process address-space cap; the Python generator retains768MiB. All phases retain the4GiB process-group resident watchdog and original time/log limits. The version probe is direct lean -j1 -s65536 --version; the audit uses explicit -j1/-s65536 after lake env lean. Observed virtual size is diagnostic, not an asserted group limit. Six additional negatives reject old small limits, absent/changed environment, absent/impossible virtual observations and resident watchdog overflow. The bounded decoder, geometric target data and proof scope are unchanged.
