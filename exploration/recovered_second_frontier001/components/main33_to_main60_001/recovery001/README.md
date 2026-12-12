# Main33 to main60 experiment recovery

This directory preserves the original stdout and exact 25-member export from run 49030925396, attempt 1, job 150814454231 at commit 8bb8611d737c700c3b1903548b25931dcf643272. The observed run and all 13 job steps succeeded.

The fresh candidate reconstruction contains 45,689 input originals, 45,494 retained originals and 7,153,168 covered required roots. Four newly accepted original rows added 21 quiet positions. The remaining 7,066 required roots are 3,941 quiet, 3,121 single fours and four forks. These are candidate counts; no completed source or opening result follows.

## Evidence and scope

`source_job.log` is the original fetched log, including its transport BOM. `bundle.json.gz` is the exact compressed stdout payload; `bundle.json.gz.base64` is an identical-byte recovery mirror with one trailing LF. `bundle.json` is the exact decompressed payload. The 25 members are installed at their original run-relative paths. `archive.json` lists every hash, byte count and Git identity.

Archive the original evidence before interpreting it. Hash or semantic failure does not authorize replacement or deletion of partial data. A truncated envelope has no accepted bundle; preserve its original chunks and obtain the artifact. Malformed protocol lines and orphan chunks reject. Identical completed retries may share decoded buffers; protected input changes or loss of complete journal prefixes reject. Diagnostic-delimited incomplete retries and torn final journal bytes remain explicitly recorded.

Binary Git identity was checked when the gzip blob was created. After installation, fetch that path as base64 and recheck the full gzip hash; the UTF-8 API cannot read binary blobs. All UTF-8 evidence has exact blob readback.

## Pure V8 invocation

Read the exact files in `reference_inputs.json`, authenticate their listed pins, and construct the expected object. Each `prior.*` role becomes a key in `expected.priorRaw`; each `donor.*` role becomes a key in `expected.donorRaw`. Also supply the exact current authority and committed workflow text.

```javascript
const codec = eval(codecText);
const primitives = eval(primitivesText).primitives;
const api = eval(consumerText)(codec, primitives);
const expected = {
  ...referenceManifest.expected,
  authorityRaw,
  workflowRaw,
  priorRaw,
  donorRaw
};
const transport = api.decodeTransport(originalLog);
const checked = api.checkTransport(transport, expected);
const regression = eval(regressionText)(api, codec, originalLog, expected);
```

Do not serialize typed byte arrays through shared stores. Save exact text or base64 and release decoded buffers after use. The typed codec and unchanged Git/SHA-1 helper are pinned in the reference manifest. No filesystem, network, native process or ref mutation occurs inside the consumer.

## Checks

The consumer authenticates the accepted XY002 baseline, exact ordered 15-piece original seed, donor catalog and four transforms, 173 static inputs, 175 historical prepared inputs and 224 current prepared inputs. The source's current closure freshly checked all original seed pieces; this recovery does not download or replay the full 18 MB seed again.

Every START binds the ranked donor, transformed row and ordered eligible target list. TRY records retain UNKNOWN or ACCEPTED status. Each positive is tied to the exact actual target, native propagation witness, lease, sequence and prior hash. A positive recorded before its final TRY or DONE remains recoverable, but a contradictory UNKNOWN never supports it. Final report, manifest, remaining ranks, fresh counters, phase prefixes and accumulated gain must agree. The public/native checker results are source evidence; the consumer does not re-prove local certificates.

The regression has 13 accepted scenarios and 40 rejection mutations, including the actual successful export, strict JSON, retry/torn transport, journal contradictions, wrong transforms, missing pins, altered counts, remaining ranks and RSS limits. The derivation record distinguishes reused XY002 helper bytes from new frame and protocol logic.

Reference inputs and code are frozen. Root acceptance and repository installation remain separate from this recovery report.
