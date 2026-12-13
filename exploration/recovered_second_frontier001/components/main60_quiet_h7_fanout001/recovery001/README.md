# Quiet H7 fanout lossless recovery

This recovery binds run 49049073826, attempt 1, head 73c71f4e065d6fc675f422e6170cbe13c8411762 and each of its 62 distinct quiet-batch job IDs. The frozen domain is 3,918 actual quiet H7 boards, in 61 batches of 64 and one of 14. The 16 previously cold-checked pilot roots are explicitly excluded.

## Acceptance

The decoder verifies the original returned UTF-8 log, every complete numbered envelope, gzip and raw JSON size/hash, and every member size/hash. Identical retries are allowed; a torn or interrupted envelope remains explicit evidence. Malformed protocol, conflicting complete retries, an incorrect batch, or a changed member rejects decoding.

The checker authenticates the immutable authority and eight reference texts, independently classifies the accepted remaining list and reproduces the entire disjoint target/reply partition. Each batch must match its exact source job, output path, fresh hint provenance and 89/90/93/40 input closures. Immutable shared masks are proposal data only.

Durable START and positive chains, per-profile and per-root budgets, exact query provenance, actual-board positives, journal-derived candidates, report prefixes, live memory checks and full cold receipts are all checked. Cold terminal digests and a complete pure DRAW fixture for every accepted root are required. Source success alone establishes no subset.

The independent selection may be memoized only when all four JSON argument strings are identical; every checker invocation still authenticates all reference text hashes and current output members. The frozen checker itself does not cache or trust a caller's coverage count.

## Stored evidence

Each batch has its original source_job.log and exact source_bundle.json.gz under recovery001/batch-NN/. The compressed original preserves every original member, including common hint data, preflight, diagnostics, phase snapshots and any torn/partial bytes. It is never a reconstructed stdout envelope.

At the original actions output path, the six output files named by the cold receipt are materialized: candidate.json, report.json, inputs.json, positive.jsonl, attempts.jsonl and targets.json. verified.json and verification_performance.json are also materialized. The recovery consumer result and member/source manifest bind both forms.

Every blob is checked against its locally calculated Git identity and SHA256 metadata. Original logs, consumers and manifests have exact text readbacks; materialized member bytes are independently bound by the authenticated original envelope and their returned Git identities. Root independently compares them with its own source-log recovery and performs committed binary readback. Shared hint/preflight bytes remain in each exact compressed envelope rather than adding redundant filesystem copies.

All paths are supplied in small addition-only delivery groups. Recovery never changes source or proof code, runs Python/native certificate code, moves a ref, or infers a new coverage gain. The aggregate is exactly the union of cold-checked actual indices; all unresolved indices remain explicit.
