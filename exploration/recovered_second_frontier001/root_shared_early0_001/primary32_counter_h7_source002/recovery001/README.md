# Blind additive primary-source recovery

These modules are frozen before any original source002 output is read. The decoder and streaming inflater are byte-identical to the accepted source001 receiver. The manifest checker has six exact pin/scope/count edits; the receipt consumer has 34. Exact replay checks all production and fixture ports.

Production API:

1. decodePrimary32CounterLog(log,u,makeSHA)
2. checkPrimary32CounterManifest(decoded,u,refs,observed)
3. await streamPrimary32CounterFiles(decoded,plan,u,makeSHA,progress)
4. checkPrimary32CounterRecovery(transport,u,refs,observed)

The five raw refs are authority, candidates, domain, expected_data and source_binding. Their immutable pins and shared helper APIs are in references.json. The source binding must be frozen from metadata before original output retrieval. It has format PRIMARY32-COUNTER-SOURCE-BINDING-V1, numeric run_id/job_id/run_attempt, exact head_sha/workflow_path, authority byte/SHA pin, exact output path and source_outputs_read:false. The current synthetic binding is only a test fixture.

Completion requires the successful exact original job, all72 original exports with bounded1MiB raw parts and exact whole-file hashes, no missing/orphan objects, all31 successful managed phases, native matching/timing records, every public/runtime batch, strict mutation/default guards and the exact67→68→69 proof-input closure. The independently reconstructed four data hashes, all6,188 selected bindings and all27 deterministic batch transcripts are hard-pinned. Cached phases explicitly claim original-hook authentication at phase boundaries; they do not claim a strict file rehash on every callback.

The native producer checks686,868 actual interfaces. Python separately checks6,188 forced handoffs and6,188 actual OWIN samples. Every retained support has a full55-step virtual fixture; actual ordinary OWIN or full-board DRAW termination is tracked separately. Recovery verifies those fresh producer records and exact closures; it does not rerun native/public certificates or turn the synthetic fixtures into a source proof.

Validation completed: full72-file synthetic decode→manifest→inflate→receipt pipeline;20 transport cases;38 semantic cases. Negative cases cover altered data/bindings, premature DRAW, cache overclaims, source identity, missing inputs, defaults, process reaping, phase commands/order/budgets and RSS. Empty phase logs and all-DRAW fixture collections are accepted when otherwise exact. The unchanged three-case actual-ID helper is provided for the root's later frozen launch metadata.

Partial or failed original runs remain diagnostics. This receiver cannot establish the whole246,905 H7 frame, whole H6 router, ordinary opening or a concrete Lean theorem. The accepted53,262 source remains a separate unchanged boundary.
