# Main24 fanout002 recovery

Read-only recovery of run49006650322, attempt1, head5b03ac0a40b94fb4e6076db4bced7c2a2094015d. Root owns refs. No Python/native/certificate replay.

Instantiate function files with eval('(' + text + ')'). common.js takes (codec,helpers); decode.js takes (originalJobLog,common); check.js takes (bundle,options,codec,helpers,common).

Options contain run, attempt, head, batch, exact completed GitHub job metadata, authorityText, inventoryText, seedFiles and requireCold. seedFiles contains the six original raw texts: candidate, receipt, targets, zeros, recovery, authority. Final authority: b613a2fc07bc4fb536b160f12d8f966bff478d9c. Inventory: b0bc9dfa6dda0298e13c656ac76987d6bcf5dc1e. Dependencies: codec02932c28d79adc3a9518f059b03ab49b71aba8bc and helpers6425844b500ebaeb9b15fc68fab5eba9f902ac3a.

Fetch run and all22 jobs with per_page100. Bind exact head/workflow/job/attempt/name. Preserve the complete original UTF-8 log including BOM, timestamps and diagnostics; reject truncated API responses.

The decoder authenticates numbered chunks, END, gzip/raw/member hashes and gzip CRC/size. Identical complete retries are allowed; conflicting exports are rejected. Incomplete prefixes are diagnostic only.

Save every original member unchanged at its exact output prefix. Also save unchanged gzip at exports/bundle.json.gz, original log at exports/original_job.log and generated metadata at exports/recovery.json. Preserve every .torn., .next and diagnostic. Never label generated metadata as an original artifact manifest. On semantic failure preserve authenticated bytes, record the error and withhold proof acceptance; on incomplete logs retrieve the original artifact separately.

Compute bytes, SHA256 and Git blob SHA locally and require matching create-blob responses. Read back small text; large authenticated objects need no repeated fetch. Deliver2–4 batches per manifest, then clear redundant decoded copies.

The checker binds39 static inputs, exact zero/old64/stride selection, all retained finite descendants and all three journals. A receipt covers only its completed subset:49 proof pins, exact depths/callbacks/terminal digest and dynamic fixtures. Partial admissions remain candidate data; the pinned Python gate supplies actual certificate replay.

Report residual bindings and global actual-board keys separately. The2859 batch-local groups represent1624 physical boards. Preserve same-board donor proposals with exact source path, parent, binding and receipt coverage. Cross-batch reuse requires separate fresh actual checks and a cold gate; do not edit existing receipts or count proposals as closures.

No whole-main24, opening, empty-board or Lean claim follows.
