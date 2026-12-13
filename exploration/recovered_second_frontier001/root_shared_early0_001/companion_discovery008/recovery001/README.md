# Discovery008 original-output recovery

This package binds the original quiet endpoint H7 discovery run. It authenticates candidate output bytes and metadata without rerunning discovery or adopting terminal validity.

decodeCompanion008(log, u, observed) checks the fixed run, job, attempt, head, workflow and input pin. It limits the original log to 8 MiB, gzip to 4 MiB, envelope to 12 MiB, each member to 2 MiB and all members to 8 MiB. Gzip ISIZE is checked before inflation; each member's declared length and aggregate bound are checked before base64 decoding. Zero-byte members are preserved explicitly.

checkCompanion008Candidates(decoded, u, {source_binding: raw}, observed) binds the external source record, the 28-file input roster, three managed phases and the exact H7 frame. It reconstructs the 12,544-target selection: X owns32 or34 and does not own90. The full 30,864-byte mask is hash-checked. Unknown bits must belong to this selection, and the seven unused high bits must be zero. The complete raw frame has zero X wins: each O6-live line meets the fixed X set in at most one cell, and a board adds only three variable X cells. Required coverage must therefore equal 246,905.

Only ten required member names and three optional journals are allowed. Frame, lease, target pin, 694-row import identity, report counts and coverage arithmetic must agree. A failed job or process, missing/skipped output or torn journal remains diagnostic. Even a complete candidate pool retains source_completion_accepted:false and native_or_public_certificate_replay:false. Certificate shape and occupied fixed cells are checked; local games and actual crossing matchings still require a cold source gate.

Journal bytes are preserved with the producer's file, row and history bounds. Their records are not semantically replayed. The 23 synthetic cases use intentional zero-mask shape data and assumed authenticated transport. They cover the selected domain, complete/partial boundary, query and journal caps, empty logs and unused-bit rejection. They are not evidence of native execution or game validity.

Observed metadata uses status and conclusion alongside run_id, job_id, head_sha, run_attempt and workflow_path. The external source binding was frozen from root-supplied API metadata before any original output was accessed.
