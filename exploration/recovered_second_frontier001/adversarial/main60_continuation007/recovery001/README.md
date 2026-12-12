# Main60 continuation007 recovery

This read-only consumer authenticates separate log envelopes from run 49001137500, attempt 1, job 150717908125, at research head 0d5d95b12994a611066bd6b4111ff99a24cd10e6. It does not execute the search, replay certificates or recompute coverage.

The four input implementations are immutable: consumer.js, codec blob02932c28d79adc3a9518f059b03ab49b71aba8bc, Git SHA1 helper blob484509f2cbd3bb13605dc0fec5b9e7fbb9852d54, and authority.json blob6f83fbb7fc119dc2e43dee3efe9a5d84bcd38b9c. All exact byte and SHA256 pins are in delta001.json.

Evaluate the two helpers, then evaluate consumer.js and call the returned function with those helpers. Its decode(log, expected) method takes the original decoded job log and this trusted expected object:

```javascript
{
  run: 49001137500,
  attempt: 1,
  head: "0d5d95b12994a611066bd6b4111ff99a24cd10e6",
  job: 150717908125,
  authorityRaw: exactAuthorityText,
  requireSuccessful: true,
  expectedCompleteEnvelopes: 2,
  requireIdentical: true
}
```

Each complete envelope is authenticated independently: gzip bytes, uncompressed JSON, each member, fixed inputs, private copies, seed and report closure, and every new actual allocation witness or scheduling board. The consumer reports incomplete envelopes separately. If two complete envelopes differ, inspect their individual authenticated results with requireIdentical disabled; the comparison lists changed members. Do not concatenate envelope bodies.

The exact fresh seed is32,282 original allocations and29,435 scheduling occurrences. The mandatory fresh rebuild is7,090,261 covered states and32,087 retained allocations. Its77 prepared inputs are reconstructed from64 fixed inputs and12 generated runtime copies plus preparation.json. The previous006 evidence is pinned historical evidence; no old generated runtime or lease is accepted.

The summary separates the measured fresh union, zero-query equality and later search gain. Per-round bounds remain512 queries,170 seconds of search and245,760 KiB RSS, with at most1,536 new records. Full positive and attempt journals remain in the Actions artifact; stdout carries their exact new suffixes and pins. Large selector/classification/table files are represented by exact metadata in this export.

regression.js is a pure-V8 parser test. Call its returned function with the consumer factory, the two helpers, and exact authority text. It constructs explicitly synthetic envelopes and performs30 negative mutations, tests the512-query boundary, detects different valid envelopes, and accepts an incomplete prefix followed by a complete envelope. regression.json records the executed result. These tests make no claim about real candidate validity.

All source/opening completion flags remain false. Only a separate successful cold source gate can support a source theorem.
