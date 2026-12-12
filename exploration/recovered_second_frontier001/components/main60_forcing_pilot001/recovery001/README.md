# Main60 forcing pilot recovery

This package preserves run 49024954612, job 150795200510, attempt 1, at research head 66acf82e78fc5e21da665c7fed861545e12162fb.

## Accepted scope

The structural consumer independently reconstructs the exact 128-parent selection, all 16,949 journal admissions and shared physical-board aliases, all finite policies, and the cold receipt's terminal transcript. The actual result has 14,208 H8 bindings, 26,304 terminals, 26,416 callbacks, 240 finite-node occurrences and maximum remaining depth 2. There are no unresolved H8 or H9 bindings. The 112 H8 finite-node occurrences account for the extra H9 layer.

The producer performed fresh native/public certificate checks and an independent cold replay. This recovery consumer checks bytes, geometry, policy retention, current input maps and receipt consistency. It does not repeat native matching or local-game certificate replay. No whole-main60 or opening result follows from this subset.

## Lossless evidence

The original log, API run/jobs records, gzip and every original exported member are bound by the raw recovery delivery. Nineteen members are saved at their original output paths. The 17,548,181-byte positive journal is saved in 17 contiguous byte ranges with exact readbacks; journal_ranges.json binds their offsets, individual hashes, full-file SHA256 and computed Git blob identity. The full journal object's direct storage response was not authenticated, so it is not claimed stored as a single blob. restore_journal.py reconstructs it without changing any byte.

Keep raw partial or torn output as evidence. Only a successful invocation of check.js authenticates the completed subset receipt; decoder success alone establishes no mathematical completion.

## Pure V8 invocation

Load these exact files as strings. No filesystem, network or native operations occur inside them.

```javascript
const codec = eval(codecText);                 // codec_bounded.js
const helpers = eval(parserHelpersText);       // blob 6425844b500ebaeb9b15fc68fab5eba9f902ac3a
const common = eval("(" + commonText + ")")(codec, helpers);
const bundle = eval("(" + decodeText + ")")(originalJobLog, common);
const result = eval("(" + checkText + ")")(bundle, {
  authority_text: exactPilotAuthorityText,
  run_text: originalRunApiText,
  jobs_text: originalJobsApiText
}, common);
```

The authority is the unchanged blob 33ed3e6428f12296945ccef179f91bce99363718. The API records must be fetched independently from the observed run, rather than inferred from envelope metadata. The checker derives the exact 173/182/183/192/65 input-map closures.

The bounded codec is a nine-edit typed-buffer adaptation of codec 02932c28d79adc3a9518f059b03ab49b71aba8bc. It enforces the gzip ISIZE bound and exact output/trailer length while retaining CRC and SHA checks. The bounded Git helper changes only byte-buffer allocation and concatenation; its three replacements were differentially checked at eleven boundary lengths against 484509f2cbd3bb13605dc0fec5b9e7fbb9852d54.

## Storage and validation boundaries

Original bytes and computed/create identities are recorded separately from exact readback evidence. The original gzip's computed Git identity matched its create response. All 17 journal ranges and the other 19 members passed exact UTF-8 readback. No large journal readback was retried. The complete original gzip can independently reconstruct the same members.

The parser/codec peer audit is c0d6df999e3aa6452e95e528987238837fa07b76. It includes independent SHA, gzip, UTF-8, retry and protocol mutation checks. Structural peer review is delivered separately and must not be inferred from that parser audit.
