# Discovery006 original-output recovery

This package authenticates the original bounded candidate run. It does not rerun discovery or adopt terminal validity.

decodeCompanion006(log, u, observed) accepts only the fixed original run, job, attempt, head and workflow. It bounds the original log at 8 MiB, gzip at 4 MiB and the envelope at 12 MiB; checks the gzip ISIZE before inflation; and verifies every exported member byte/hash. The framed transport and helper implementations are inherited from discovery005.

checkCompanion006Candidates(decoded, u, {source_binding: raw}, observed) additionally binds the external frozen source metadata, the exact 28-file input roster, three managed phases, full primary H8 frame, 64 old exclusions and all 6,216 boards owning 90. The owned90 mask is independently reconstructed and hash-checked. It accepts only 10 required output names and 3 optional journals. Unknown bits must belong to the 227,856 selected targets. Exact report, lease, import pool and coverage arithmetic must agree.

The code records clean complete or partial candidate pools separately from interrupted diagnostics. A failed job/process, missing required file, skipped file or torn journal cannot become clean completion. All results retain source_completion_accepted:false and native_or_public_certificate_replay:false, including a zero-residual pool.

Journal files retain their exact bytes. Positive, attempts and public-check diagnostic journals receive their producer byte/row caps; attempt history is limited to 1,024 completed lines. Their records are not semantically replayed. Candidate masks receive shape, uniqueness and occupied-cell checks, which do not establish their local game or crossing validity.

The synthetic fixture deliberately uses zero masks and assumes authenticated transport. Its 20 cases exercise the new owned90 domain, three-phase scope, 512-query cap, enlarged bounded journals, complete/partial classification and rejection paths. They supply no evidence of native execution or winning certificates. A later cold source gate must freshly check all selected actual boards.

Observed metadata uses status and conclusion, plus run_id, job_id, head_sha, run_attempt and workflow_path. The external source binding is frozen before reading original output; it is not supplied by the producer.
