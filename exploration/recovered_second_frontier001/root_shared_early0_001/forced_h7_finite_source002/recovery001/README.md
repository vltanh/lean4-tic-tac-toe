# Blind recovery for the complete22 cold source

This receiver is frozen before reading any original output from forced_h7_finite_source002. Its authority and candidate inputs are exact immutable bytes. A separately frozen source binding must supply the actual run, job, attempt, head and workflow before the original job log is retrieved. The template contains null placeholders and is not an accepted binding. synthetic_binding.json is solely a test fixture.

## Pipeline

1. Evaluate common.js with codec.js and helpers.js to obtain u. Evaluate sha256_stream.js to obtain the incremental hash factory.
2. Call decodeForcedH7FiniteLog(log, u, makeSHA). The decoder is byte-identical to the accepted source001 decoder. It checks exact framing, canonical base64, compressed hashes, bounded gzip ISIZE and aggregate limits before inflation.
3. Call checkForcedH7FiniteManifest(decoded, u, refs, observed). refs has raw strings named authority, candidates, preserved, original013, original015 and source_binding. observed supplies the source fields plus job_status and job_conclusion. The manifest checker binds the frozen authority, exact source identity, output paths, object roster, part intervals and accounting.
4. Await streamForcedH7FiniteFiles(decoded, plan, u, makeSHA). This unchanged bounded streamer checks every original compressed and raw part, every complete file hash and the exact object closure.
5. Call checkForcedH7FiniteRecovery(transport, u, refs, observed). Only its complete-source acceptance result permits adopting the produced local strategy.

The complete path requires all60 original files,26 successful phases,61 receipt inputs and63 no-argument default inputs. Failed, partial or missing-output runs remain diagnostic. This boundary does not infer local game truth from candidate coverage or a synthetic fixture.

## Independent reconstruction

The consumer reads the preservedfour and both original discovery outputs. It reconstructs all21 unchanged book values and the entire XY image123740→753. It regenerates all four assembled data files using an explicitly lexical JSON serializer matching Python sort_keys.

The separate obligations derivation enumerates109 lines, all22 forced replies, every one of15,195 actual X-before-O callbacks,12,636 genuine OWIN leaves and2,442 fresh crossing matchings. It reconstructs the139-node census,22 public receipt digests, runtime callback and terminal digests, and688 ordinary fixture bindings. It does not rerun the public local checker; acceptance requires the original successful public phase receipts from the pinned producer.

The runtime payload count is3135 plus the observed fixture O responses:2,442 pure leaves,688 fixture starts and five guard-probe pure states. Ordinary OWIN and full-board DRAW timing are checked against the reported starting mark counts. Both terminal kinds are accepted only when actually reported; the receiver imposes no fabricated game result.

## Delta and tests

from001_edits.json records52 exact edits from the accepted source001 receiver. Its separator fields contain literal LF characters, including the explicit initial double LF. replay_delta.js reconstructs all seven affected or retained files and checks the exact embedded candidate and data helpers. The decoder and streamer are unchanged.

All52 synthetic cases passed: the44 inherited framing, closure, phase, timing and mutation cases, plus eight checks for the newly pinned original inputs and preservation/XY claims. Positive cases cover complete60-file transport, all-DRAW reports and zero-byte logs. The fixtures are metadata tests and execute no Python, native checker or strategy.

After freezing the actual numeric binding, repeat test ranges[0,1) and[7,9) using that binding: a complete synthetic envelope and rejection of a different observed job or head. The generic suite accepts start/stop arguments. These additional source-identity tests remain pending until actual metadata exists.

Peer review independently reproduced the production delta, original21+XY values and complete obligations without accessing original outputs. The final delta separator clarification changes review metadata only.

No complete retiming controller, broad H7 source, H6 router, opening result or concrete Lean instance is claimed by this package.
