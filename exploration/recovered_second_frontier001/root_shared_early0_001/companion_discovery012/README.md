# Discovery012: bounded primary H8 continuation

This candidate-only run continues the exact 60,395 primary counter32 H8 targets from discovery009. Its fixed X marks are {0,1,34,60,120}; fixed O7 marks are {4,30,31,32,33,62,91}. The three variable X marks range over the same 113 cells and 234,136 colex positions. The literal selected mask excludes the same geometric exceptions, all positions owning90, and the direct-H7 candidates already removed by discovery009. It is unchanged byte for byte.

The original successful discovery009 pool supplies 2,456 rows. Its raw candidate and the independently recovered original receipt, source binding and member index are pinned. Every import still undergoes current matching and public certificate checks before fsynced journal admission. Saved selectors, historical public_checked flags, source validity and prior coverage are not adopted.

## Independent input checks

All 24 existing runtime inputs were fetched at checkpoint145, d0f1d6fb8fd3b50112855754e3d721d4ec95f119, and their raw SHA256 and Git IDs checked. The runtime roster has 28 inputs: those24 plus the new worker, driver, target metadata and unchanged capacity hints at their new paths.

All 60,395 selected boards were independently matched against all2,456 original rows. The result is exactly42,947 candidate-covered and17,448 unknown, reproducing every unknown bit of the original009 output. This is a crossing-matching check; it does not replay local games or grant proof validity. The selected H8-to-H7 projection and its exact60,395-bit H7 parent mask are included in input_audit.json.

The pool is already XY closed: normalized imports remain2,456 rows with341 distinct masks. Its Python-compatible import digest is49f3ff1ede8f7beaa5fa6ddc22215f8ce53961776abfbdeb4d664c8a97e82241.

## Execution and output bounds

Two search passes allow384 queries each, with the existing170-second pass deadline,210-second process watchdog,1.5-second native query limit,3-second public-check limit and30-second import slice. Each pass reconstructs coverage from fresh admitted rows. Prior17,448 unknown positions are diagnostic metadata; the actual query domain is the full60,395 selected positions and current matching decides which remain unknown.

Priorities remain20/100, then100/20;24/104 are secondary. New scan stride104729 is coprime to234136, so each scan traverses the whole raw domain before repeating. The offset and Finder seed change deterministically. The only producer changes are the12 literal edits recorded in review/worker_edits.json. Timers, admission, public checks, fsync/nonce ordering, process cleanup and export logic are byte-identical to009.

The support bound is2,456 +2 passes ×384 queries ×2 original/XY rows =3,992, below4,096. Sparse attempt history is at most768 records. The exact target and ownership masks are29,267 bytes each; the selected uint32 array is241,580 bytes. A worst-shape positive event is365 bytes, giving1,495,040 bytes at the4,096-row cap, below the2MiB positive journal cap. Existing fail-closed journal, process RSS and export caps remain enforced:64 files,2MiB per file,8MiB member bytes,12MiB bundle JSON and4MiB gzip. No large finite books are emitted.

Outputs remain candidate pools and diagnostics. This run establishes no complete ordinary source, opening strategy or Lean instance, even if every target obtains a candidate.

## Reproducing the audits

audit_refs.json lists immutable raw Git blobs and exact SHA256/length pins. Authenticate each raw reference before running auditCompanion012Inputs(refs,u), and compare the complete returned object with input_audit.json.

For the full selected matching census, run prepareCompanion012Matching(refs.prior_pool,refs.previous_targets,u), then the unchanged screenDirect008 kernel with mode listed in contiguous4,096-position chunks. The15 chunks end at60,395. Run summarizeCompanion012Matching on those current chunks and compare exactly with review/matching_result.json. The kernel checks each successful assignment against every duplicated crossing-line slot. Preparation and aggregation bind the exact source bytes and reject skipped, repeated, out-of-domain or shifted indices. No large stored selector is used as input.

The original012 run identity and blind recovery package will be frozen separately before its output is accessed.
