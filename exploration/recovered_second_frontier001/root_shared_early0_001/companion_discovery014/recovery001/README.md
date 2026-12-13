# Blind discovery014 candidate recovery

This receiver is frozen before the original014 output is retrieved. It is the accepted discovery012 receiver with exact identity and count substitutions, recorded in changes_from012.json. The transport, selected mask, frame, phase layout, bounds and partial-result rules are unchanged. Original job identifiers stay in an external metadata-only binding, frozen before output access.

## Binding and API

The exact reference object is {source_binding: rawUTF8, targets: rawUTF8}. targets is the unchanged c9af6a8bacb7c7e5fdc660f53566a1563b32312b file. The binding has exactly four keys:

- format: COMPANION-DISCOVERY014-RECOVERY-SOURCE-BINDING-V1
- inputs: {bytes:7826, sha256:3aa55898671f2a81bf17771c294c05ccf734a53f13cc12bc90c5895090644a59}
- source: positive integer run_id, job_id and run_attempt; a 40-hex head_sha; workflow_path .github/workflows/companion_discovery014.yml
- output: exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery014/runs/actions-RUN-ATTEMPT

observed repeats all five source fields and uses status and conclusion. A completed failed job can be recovered diagnostically; clean candidate metadata requires success. The synthetic binding supplied here has fake identifiers and must never replace the actual launch metadata.

Call decodeCompanion014(log,u,refs,observed), then checkCompanion014Candidates(decoded,u,refs,observed). Both check the external binding and exact frozen input pin. Keep the helper contracts in references.json, including the strict UTF8 and duplicate-key JSON parser. The decoder authenticates gzip bytes and exact ISIZE before inflation, canonical base64, safe member paths, every member hash and exact byte accounting. The consumer checks the allowed member set.

## Scope and changes

The one primary H8 frame and 60,395 selected targets are unchanged. Imports are exactly 2,924 rows in the producer's popcount/numeric-lexicographic ordering, SHA256 89971c908b4d800ea8342ef083db10e1faceee5ff7f9a912090bed37ef53fa2c. Each pass allows at most 288 completed attempts; the history allows 576. The conservative maximum is 4,080 retained rows and positive journal lines, including the allowance for a stopped query that journaled a positive before its attempt event.

The complete runtime roster is pinned, but no old candidate selector supplies validity. The consumer checks at most thirteen known members, exact source/build/driver/lease/table/state/report relations, the complete 234,136 nonwinning raw domain, subset bitsets, all declared row shapes, fixed-occupancy exclusions and exact import/cap records. Missing required files, torn journals, failed processes and unreaped process groups cannot produce a clean pool.

A complete_candidate_pools result means only that a clean producer supplied structurally complete candidate metadata. source_completion_accepted, ordinary_opening_complete, concrete_Lean_instance and native_or_public_certificate_replay remain false. Journal records are preserved with exact byte and row limits but are not semantically replayed. Current local/crossing validity requires a later cold source gate.

## Synthetic verification

The forty cases include complete and partial shapes, rehashed frame/filter/count violations, zero-byte logs, failed jobs, unreaped groups, torn journals, exact 4,080/4,081 row limits and 576/577 attempt limits. A stored-gzip end-to-end case includes a BOM and empty member. Oversized raw declarations, mismatched ISIZE and oversized members are rejected before prohibited allocations.

To reproduce, load synthetic_fixture.js, synthetic_framing.js, synthetic_tests.js and the pinned helpers. Call testCompanion014Candidates(makeCompanion014SyntheticFixture,checkCompanion014Candidates,decodeCompanion014,frameCompanion014SyntheticBundle,u,{source_binding:synthetic_binding_raw,targets:target_raw}). The result must equal synthetic_tests_result.json after canonical encoding.

Once the actual binding is frozen, actual_binding_tests.js accepts its independently known raw pin and runs three synthetic cases bound to those identifiers, without reading original output. It does not change either production module. No original014 logs or candidate outputs were read to construct this package.
