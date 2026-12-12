# Main60 continuation008 recovery

This read-only consumer authenticates separate log envelopes from run 49006422744, attempt 1, job 150734977394, at research head 0b4c9eece4527ab67aedbe751df92c9901e9ae55. It does not execute search, replay certificates or recompute native coverage.

The immutable implementations are consumer.js; gzip/SHA256 codec blob 02932c28d79adc3a9518f059b03ab49b71aba8bc; Git SHA1 helper blob 484509f2cbd3bb13605dc0fec5b9e7fbb9852d54; and authority.json blob 907043933a7fcaaea2db23b80e60ae230002fbff. Exact pins and the mechanical 17-edit consumer delta are in delta001.json.

Evaluate the two helpers, evaluate consumer.js, and call its returned factory with those helpers. Call decode(log, expected) with:

```javascript
{
  run: 49006422744,
  attempt: 1,
  head: "0b4c9eece4527ab67aedbe751df92c9901e9ae55",
  job: 150734977394,
  authorityRaw: exactAuthorityText,
  requireSuccessful: true,
  expectedCompleteEnvelopes: 2,
  requireIdentical: true
}
```

Each complete envelope is authenticated independently: gzip bytes, uncompressed JSON, every member, fixed inputs, private copies, seed/report closure, and every new actual allocation witness or scheduling board. Incomplete envelopes are reported separately. If two valid envelopes differ, requireIdentical:false exposes their individual results and changed-member comparison. Never concatenate their bodies.

The real run has two byte-identical complete envelopes and all 18 expected members. Its fresh seed is 33,723 original allocations and 30,971 scheduling occurrences. Fresh reconstruction gives 7,102,469 covered states and 33,528 retained allocations, followed by exact zero-query selector/flags/retained-row agreement. The 88 prepared inputs are reconstructed from 75 fixed inputs plus 12 private generated files and preparation.json. Prior007 evidence remains historical metadata; no old runtime directory, lease or selector is adopted.

Three bounded rounds made 1,536 queries, accepted 1,414 distinct new allocations, and added 8,783 covered states. The final result is 7,111,252 covered / 34,942 retained, from 35,137 total original records. Remaining candidate zeros are 45,674 quiet, 3,299 single-four and nine quiet-fork roots; 11 actual X wins stay excluded. All new origin indices match the successful attempt sequence; 968 native-selected coverage witnesses differ legitimately from their original query target. The per-round journal lengths, record partitions and summed allocation gains were independently reconciled.

Maximum completed-round RSS is 219,572 KiB under the unchanged 245,760 KiB cap. Per-round limits remain 512 queries and 170 seconds of search. Fresh union reconstruction took 18.836220077 seconds and the driver took 562.236189429 seconds.

Full prior journals and large selector/classification/table files are not duplicated into stdout. This delivery preserves both exact suffixes, the complete bounded metadata/log members, their native snapshot pins, the full decoded job log, the raw export JSON and the exact gzip via a lossless base64 wrapper. It does not claim to restore the complete transient working directory.

regression.js is a pure-V8 parser test. It passes 30 negative mutations, the 512-query boundary, independent comparison of different valid envelopes, and an incomplete prefix followed by a complete envelope. Its fixtures are synthetic and are not source-validity evidence.

All source/opening completion flags remain false. A separate successful cold source gate is still required for a source theorem.
