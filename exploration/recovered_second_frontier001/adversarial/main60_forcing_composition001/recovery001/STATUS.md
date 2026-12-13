# Full2963 forcing-family recovery

The completed source run 49050590217, job 150878471363, attempt 1, at immutable head `9fb0b3b6ed3597cee56748b39bbdf6efece9d61a` passed the frozen recovery consumer. The newly computed result is exactly equal to the previous durable result `7ce59d967c140208a4f109eb05fbafc34239bc0c`.

| Item | Verified result |
|---|---:|
| Exact forcing roots | 2,963 |
| Fresh source-run terminal occurrences | 328,893 |
| Source batches | 24 |
| Repair aliases / actual boards | 130 / 74 |
| Pure draw fixtures | 48 |
| Exported files preserved exactly | 108 |
| Exported member bytes | 21,073,825 |

The terminal signature is `ce2dda4d72b53bce09020d3fe08dad4115ce610739903fd3838e373fe21fb46d`. All 108 exported files were persisted at their original run paths and read back byte-for-byte. The original job log, gzip bundle, source API records, frozen helpers and references, reviews, regression records and actual consumer result are retained here. The gzip upload returned its locally computed Git blob identity; binary readback requires the staged commit's base64 file API.

The final receipt binds 259 inputs: 135 static reference inputs, 76 recovered output inputs, and 48 artifact-only original candidate/target files totaling 20,260,805 bytes. `artifact_only_inputs.json` gives the exact 48 paths and restoration selectors. Those original bytes are absent from this export and must be restored separately before a complete whole-source input inventory is claimed.

Recovery independently checked geometry, policy structure, current-input unions, the 10,526 retained repair siblings, all 130 graft aliases, and local/global terminal digests. Preservation of all 328,763 old bindings and fresh public certificate replay are properties of the reviewed producer and its successful run. This recovery executed no native search or public certificate replay and did not expand historical journal validity.

This closes the exact forcing family only. `whole_main60_complete` remains false; no whole-main60, opening, or empty-board theorem is claimed. `PROTOCOL.md`, `output_members.json`, `materialization_ledger.json`, and `recovery_receipt.json` define the scope and evidence.
