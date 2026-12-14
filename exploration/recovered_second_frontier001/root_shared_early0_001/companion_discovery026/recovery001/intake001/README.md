# Discovery026 candidate-only intake helpers

This package binds an actual Discovery026 run before its original output is read, consumes the root's once-read journal, and archives recovered bytes. It uses frozen receiver delivery 930ca8869fa621a98feff56a41adc462a1f0b309 and producer delivery 80f3e898905f972f1b7d6ea9d4c437792707c19d.

The production freeze is efc70794c22657471f3ad0c5ab59c7ae125f2749. All 36 focused synthetic tests passed after that freeze. Test fixtures are not original-source evidence. Actual source identifiers and the root's final review are external inputs.

## APIs

Evaluate each source file as a function expression.

- bindDiscovery026ActualSource(key, namespace, run, job, env?)
- recoverDiscovery026Original(key, namespace, env?)
- archiveDiscovery026Original(key, namespace, env?)

The common function discovery026IntakeContext is internal. The optional env supplies an isolated synthetic store and immutable-write functions in tests. Normal root use omits it and uses r172:UtilCode plus global load/store. All wrappers verify the exact common.js bytes, SHA256 and Git blob before evaluating it.

key and namespace must each match [A-Za-z0-9_-]{1,64}. Set n = namespace + ":" + key. Every state suffix below is appended directly to n.

## Required setup

Store the common.js raw text at namespace + ":Discovery026IntakeCommonRaw". Load the established utility bootstrap into r172:UtilCode and its resume:codec, resume:helpers, resume:common and resume:git dependencies.

Set namespace + ":FinalHead" to the root's frozen actual commit. Set n + "LaunchSpec" to:
```json
{
  "kind": "discovery026",
  "prefix": "exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery026",
  "workflow_path": ".github/workflows/companion_discovery026.yml",
  "job_name": "discover",
  "binding_format": "COMPANION-DISCOVERY026-RECOVERY-SOURCE-BINDING-V1"
}
```

Set these n-prefixed stores:

- RawRefs: exactly the raw-text keys schedule, targets and source_binding from the frozen receiver references. The initial binding is only a template.
- ReceiverProduction: raw source keyed by basename, including decode.js, consume.js, synthetic_fixture.js, synthetic_framing.js and actual_binding_tests.js. Their frozen identities are checked.
- ProducerDeliveryGit and ReceiverDeliveryGit: the two delivery IDs above.
- RootReviewPin: the root's frozen review pin.

The binder requires an unread, unbound store. It checks numeric run/job/attempt identity, matching run_id, the actual head, exact workflow path, attempt 1 and job name discover. It writes an exact four-key binding: format, inputs, output and source. The inputs value pins the 10,528-byte producer input authority by SHA256; there is no authority key or source_outputs_read field.

The binder runs the receiver's three actual-bound synthetic identity cases and freezes metadata, actual_source_binding.json, actual_binding_tests_result.json and preoutput_review.json. It initializes the fields used by the root reader and leaves SourceAccepted false.

## Once-read original sequence

1. Call bindDiscovery026ActualSource with root-observed run and job metadata.
2. Root separately calls its frozen readOriginalOnceWithJournal(key, namespace), blob 0fa0807932bc322d098d284605df479ffabc5316.
3. Call recoverDiscovery026Original.
4. Call archiveDiscovery026Original.
5. Root stages and verifies archived binary bytes before claiming staged readback.

These helpers never call the original reader or an original endpoint. The reader must set OriginalLogReadAttempted, OriginalOutputsRead and SuccessfulOriginalLogRetrievals=1, plus OriginalLogRaw/Pin, OriginalLogJournalRaw/Pin, OriginalJournalCommit and Observed. The journal must use ROOT-ORIGINAL-LOG-JOURNAL-V1, the research/five-cube-intake-journal branch, exact_journal_readback=true, original_log_retrievals=1 and source_completion_not_claimed=true, with the exact source and log pin.

Observed may use the root reader's job_status/job_conclusion fields. The adapter converts these to the decoder's status/conclusion fields and rejects conflicting aliases. A completed terminal observation is required.

## Candidate recovery

The adapter calls decodeCompanion026(log,u,refs,observed), then checkCompanion026Candidates(decoded,u,refs,observed). It preserves the receiver receipt or records an explicit recovery_rejected diagnostic if decoding or consumption fails. Producer failure remains diagnostic_partial when that is the receiver's result.

Only a clean partial_candidate_pools receipt sets CandidateIntakeAccepted true. It always leaves SourceAccepted false and source_completion_accepted false. Even all 70 regular targets covered leaves at least 100 hard targets unknown. CandidateRecoveryComplete records a completed intake attempt, including diagnostics.

The recovery saves candidate_recovery_attempt.json, recovered_receipt.json and candidate_recovery_record.json. Repeating recovery reuses the receipt only when the saved record matches the current source, original-log pin, original-journal pin and receipt pin. It never retrieves output again.

## Lossless archive

The archive saves every decoded original member, exact original gzip bytes and the original bundle JSON text, retaining whitespace and spelling. It verifies the decoded snapshot against the recovery record. If decoding failed, it archives the log, receipt and provenance without inventing a bundle. Invalid UTF8 members remain diagnostic bytes and can be stored as binary blobs.

Archive stores include OriginalFilePins, GzipPins, GzipBase64Map, OriginalBinaryMemberPins, OriginalBinaryMemberBase64Map, ArchiveFiles, ArchiveIndexRaw/Pin and ArchiveDeliveryRaw/Pin. It emits archive_index.json and archive_delivery.json. CandidateArchiveComplete and ArchiveComplete mean byte-archive completion only. SourceAccepted stays false.

Text saves receive exact immutable readback. Binary writes verify their Git object identity and retain original_gzip_staged_readback_pending and original_binary_staged_readback_pending until root performs staging/readback. The helper does not claim that later step. It never writes ordinary complete.json, verified.json or default_proof_inputs.json.

## Focused verification

tests.js runs against isolated stores and fake immutable writes, using the real frozen receiver, hashes and compressed fixtures. It accepts {start,count,progress} for checkpointed ranges. The 36 cases cover exact binding and identity rejection, once-read journal checks, candidate-only positive and failed paths, retry identity, lossless JSON/gzip/member archiving, diagnostic binary preservation, altered decoded-state rejection, ordinary-completion rejection and idempotence. test_results.json binds the final production freeze and exact test code.

No original endpoint was called and no ref or PR was mutated while preparing this package.
