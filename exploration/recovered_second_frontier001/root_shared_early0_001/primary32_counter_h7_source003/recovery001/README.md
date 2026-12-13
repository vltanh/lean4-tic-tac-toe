# Source003 blind recovery

This receiver is frozen before any original source003 output is retrieved. It ports the source002 receiver by fixed package-path, authority and pre-output-data bindings only. Decoder and streamer bytes are unchanged; manifest and receipt logic, exact domain, 72-file roster, 31 phases, resource limits and 67/68/69 closures are unchanged.

The exact port has ten literal groups/fourteen replacements across the production and synthetic files. Five groups/seven replacements affect production. port.json and replay_port.js reconstruct every byte; repair_tests.js is the sole added test helper.

## Checks actually run

- All 20 bounded transport cases passed.
- Ten selected existing semantic cases passed: complete metadata, failed/missing/incomplete transport diagnostics, original identity/authority rejection, aggregate closure, default closure and exact-file roster.
- Three added cases passed: rehashed old53,262-domain histograms are rejected; a wrong histogram with the correct6,188 total is rejected; a69-file late aggregate failure remains diagnostic despite all public/runtime receipts being present.
- The unchanged identity harness passed three cases with the synthetic binding. Actual numeric source IDs remain a root-owned pre-output binding step.
- The full72-file synthetic log passed decode, exact manifest validation, bounded streaming and receipt validation.

These are synthetic receiver checks. The failed source002 run is not adopted. Source003 must freshly execute native matching, public local games, runtime interfaces, guards and real defaults.

## Reproduction

Load references.json and its exact raw authority/candidates/domain/expected_data refs. To materialize synthetic files, also load the unchanged candidate_bindings pin from preoutput_reproducer. Use make_fixture.js, synthetic_gzip.js and synthetic_packet_memo.js. The memoized packet cache only reuses byte-identical compressed synthetic files.

Production APIs and the numeric external binding format remain PRIMARY32-COUNTER-SOURCE-BINDING-V1. Bind the new workflow .github/workflows/primary32_counter_h7_source003.yml and its actual run/job/head/attempt before retrieval. The source003 prefix is the only allowed output/default namespace.

Acceptance means the declared ordinary6,188-position source completed its authenticated producer gate. Independent recovery authenticates original bytes, deterministic bindings, phase/default receipts and proof-input closure. It performs no native, Python public-certificate or Lean replay and makes no whole-opening claim.
