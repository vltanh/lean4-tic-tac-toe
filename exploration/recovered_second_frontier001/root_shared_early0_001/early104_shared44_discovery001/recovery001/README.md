# Shared early104 blind candidate recovery

This receiver is frozen before any original discovery output. It authenticates the exact producer input pin, numeric external source identity, contiguous durable framing, canonical base64, gzip size before inflation and every member byte/hash.

The decoder is an exact 11-group / 14-replacement port from the prior Parent92 discovery decoder. Its limits match the reviewed shared producer: 16 MiB log, 24 MiB decompressed envelope, 8 MiB gzip, 12 MiB base64, at most 64 transport members and 16 MiB member data. The metadata consumer narrows this to the producer's exact 33-path roster and individual file/journal caps.

The consumer is newly authored for degree-two shared frames. It independently regenerates the 109 winning lines, all raw colex boards, selected masks, 14,520 per-family projections, current support/selector geometry, forced replies and the literal 44-family general-counter proposal. It checks both variable cells against reserved masks. Input selectors and earlier coverage never become current coverage.

A complete clean metadata result is RECOVERED_CANDIDATES_ONLY. Failed/stopped sources and coherent stale first-pass snapshots retain authenticated counts/books as RECOVERED_DIAGNOSTICS_ONLY with zero credited complete candidate families. A first-pass snapshot is possible when the second-pass timer expires before Coverage construction and therefore before any replacement snapshot. Conflicting or torn normal metadata is rejected. Transport still preserves every authenticated byte independently of receipt acceptance.

Journal replay is explicitly a producer-reported flag. This consumer validates journal structure, actual witnesses, import/native origins and query-family accounting; it does not reexecute local games, crossing admission or the producer's Python/native runtime. No recovery outcome establishes an ordinary strategy, finite depth bound, complete opening or Lean instance.

## Use

Load common.js with codec.js and helper.js. The five raw refs in references.json are exact UTF-8 strings under keys pins, seeds, targets, schedule and contract. Pass a separately frozen external binding to decodeSharedEarly104, then pass its result and observed metadata to consumeSharedEarly104.

The binding format is EARLY104-SHARED44-DISCOVERY-SOURCE-V1, with positive numeric run_id/job_id/run_attempt, a 40-hex head_sha, exact workflow_path, exact actions-RUN-ATTEMPT output path, the pinned inputs object and original_outputs_read:false. Synthetic IDs are only test data. Root must bind actual source metadata before any original-output access.

## Verification

All 57 bounded synthetic cases pass: 15 compressed transport/metadata cases and 42 consumer-metadata cases. They include complete, freshly matched seeded and empty full 33-file pipelines. The complete fixture deliberately uses synthetic metadata certificates and makes no local-validity claim. The seeded fixture independently rematches the 278 input rows and reproduces 6,933 shared hits / 4,749 unknowns, with 8,837 / 5,683 expanded family leaves.

The suite covers source identity, strict interleaving rejection, raw-size limits, unsafe paths, member hashes/base64, stale snapshots, earlier X wins, forced replies, masks on variable cells, journal origins and actual boards, per-pass limits and every literal pure-book boundary. A separate three-case external-binding helper passes with synthetic IDs and is ready for root's actual-ID test.

Construct complete/seeded/empty fixtures once, then call tests.js with the desired case indices. The synthetic compressor alone raises its input bound from 1 MiB to 4 MiB for test bundles; all production limits stay fixed. No original outputs, Python/native execution, workflow launch or ref mutation occurred.
