# Whole-main60 receipt recovery consumer

checkWholeMain60Recovery(transport,u,refs,observed) consumes the independently authenticated streaming transport. The frozen refs are raw UTF-8 authority.json and premises.json. u provides the existing strict JSON parser, canonical encoder, UTF-8 bytes, SHA-256, exact pin checker and structural equality.

The consumer is fixed to source run49058286663, job150903582601, attempt1, head226c73e4ff015e01a40e841285d467b1bc7f72e8 and workflow.github/workflows/main60_whole_source001.yml. Both frozen reference byte hashes are checked before any partial-output disposition.

## Handoff

transport.manifest is null when no complete manifest was recovered, otherwise {value,rawText,pin}. filePins contains only completely hash-checked manifest files. captured contains metadata JSON UTF-8, including all output .json files and the global complete.json descriptor. missingFiles means manifest-declared files whose object parts are incomplete. It is distinct from manifest.missing_bootstrap_paths, which records bootstrap files absent from the producer's export.

With no manifest or any incomplete listed file, the consumer returns PARTIAL_TRANSPORT_ONLY and sourceCompletionAccepted=false. A fully hashed partial export can return PARTIAL_DIAGNOSTIC_ONLY even when63 bootstrap paths were omitted. Partial receipts, partial object sets and successful observer transport do not promote source completeness.

## Completion contract

Acceptance requires all of:

- The exact observed source job is completed SUCCESS.
- The manifest claims complete_source with null validation_error and no missing bootstrap, missing file or unreferenced object.
- Exactly167 exported files:63 bootstrap inputs,5 assembled data files,60 phase/performance files,33 driver logs,5 root metadata files and the default descriptor.
- All743 static,806 prepared,811 phase and841 aggregate input-map entries match the frozen closure. Static repository bytes are bound by the frozen authority and producer execution; this consumer does not reread them from Git.
- All30 exact phase receipts,27 finite provider transcripts and2 quiet assembly transcripts agree. The3,125 finite index entries have contiguous bounded record extents, exact provider ownership, exact root statistics and recomputed root-signature digests.
- The aggregate agrees exactly with the phase results:7,157,109 direct roots;3,125 finite roots;3,235 finite nodes;358,865 callbacks;358,755 terminal occurrences;110 nested nodes; and11 genuine X-win exclusions.
- The tested no-argument default descriptor points to the original completed run and binds its exact authority/verified bytes.
- The driver reports all33 phases successful, every managed child stopped, no unreaped child and the expected bounded argv. The termination preflight and30 RSS/time observations are present.
- All63 restored files match the frozen byte pins. The bootstrap also binds the exact24 forcing gzip/raw transcript pins, both artifact identities, source run/head metadata, no credential forwarding and the allowed signed-host suffixes.

## Proof boundary

The source run freshly executes native matching, public local-game and every finite-terminal check. Recovery independently checks transport bytes, metadata, exact closures and transcripts. It does not rerun native code or public certificate verification, and it does not independently decode every policies.jsonl row body. Those bytes are completely hash-preserved by the transport and their semantics are checked by the pinned producer.

The accepted scope is the fixed local H7 main60 family. The consumer rejects ordinary-opening and concrete-Lean claims.

## Regression evidence

Sixteen synthetic cases passed. They include a complete167-file metadata fixture, three partial states, frozen source/ref identity failures, manifest-only promotion, and rehashed attacks on finite depth/counts, input closure, aggregate scope, default namespace and forcing restoration transcript. Failed API jobs and unreferenced objects cannot complete.

The fixture intentionally assumes authenticated transport and contains synthetic certificate data. It is not evidence of a game result. Its generator, mutation helper and standalone regression runner are preserved with the result. The final generator was reexecuted and reproduced every tested file and manifest pin.
