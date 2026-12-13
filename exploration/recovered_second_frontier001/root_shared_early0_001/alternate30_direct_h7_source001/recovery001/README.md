# Blind recovery of the literal direct H7 source

These functions are frozen before original source output is retrieved. They recover exact bytes and metadata; they do not execute Python, native code or the public certificate verifier.

1. `decodeAlternate30DirectH7Log(log,u,makeSHA)` hashes the untouched original UTF-8 job log and authenticates bounded durable envelopes.
2. `checkAlternate30DirectH7Manifest(decoded,u,refs,observed)` binds the original run, job, head, attempt and workflow to an externally frozen source-binding JSON. It checks the fixed authority, literal scope, permitted paths, exact one-MiB partitions, object identity and framing accounting.
3. `streamAlternate30DirectH7Files(decoded,plan,u,makeSHA,progress?)` inflates at most one MiB per raw part and checks every exact file hash. It returns text, binary bytes encoded as canonical base64, summaries and diagnostic status.
4. The independently frozen `checkAlternate30DirectH7Recovery` receipt consumer decides whether a successful original cold execution may be adopted.

The external binding has format `ALTERNATE30-DIRECT-H7-SOURCE-BINDING-V1`, source fields `run_id/job_id/head_sha/run_attempt/workflow_path`, exact output path, authority byte/hash pin and `source_outputs_read:false`. Run/job/attempt are positive safe integers. Observed API metadata adds `job_status` and `job_conclusion`. Neither a producer-supplied identity nor a later rerun can replace that frozen binding.

The helper manifest supplies exact UTF-8, SHA-256, strict JSON, canonical base64 and bounded gzip helpers. `u.rawMeta` takes bytes. The ordinary stream result retains `manifest`, `filePins`, `captured`, `binaryBase64`, `binarySummaries`, `sourceBinding`, `sourceJobSuccess`, missing/unreferenced records and the untouched log pin.

The three binary outputs are:
- `source.coverage`: 987,620 bytes, 246,905 little-endian uint32 entries.
- `flags.bin`: 246,905 bytes; its summary reports the four-value histogram and sum.
- `source.mask`: 30,864 bytes, least-significant-bit-first colex membership, with seven unused high bits required zero.

All three are preserved exactly. Selector validity and its relation to the literal mask and support rows belong to the receipt consumer and fresh producer gate. The transport has no implicit matching or certificate-validity claim.

Bounds are 32 MiB original log, 8 MiB aggregate compressed objects, 32 MiB total raw files, 64 objects, 24 files, 8 MiB per file and 12 MiB canonical application framing. The gzip trailer's exact raw size is checked before decompression. Missing manifests or objects and interrupted envelopes remain diagnostic; a complete-source label alone cannot authorize acceptance.

Nine focused synthetic cases pass, including the full-size binary selector, exact UTF-8 text, omitted objects, interrupted framing, changed source identity, binary/text confusion, allocation and gzip-size guards, and mask padding. These fixtures contain no original source output and make no source-completion claim.
