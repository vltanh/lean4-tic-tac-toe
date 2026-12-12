# Exact failed XY artifact recovery

The source run `49012155102` failed during the final fresh replay. This archive preserves that result unchanged. Its three proposal phases recorded 8,689 accepted originals, but no final coverage report was produced. A 600-second setup/replay alarm interrupted `gc.collect()`; no RSS assertion appears in the recovered traceback.

## Exact payload

`archive.json` names sixteen bounded files under `ranges/`. Read them in index order, verify each file's byte/SHA256/Git pin, base64-decode its `content`, and verify its embedded range header. The decoded ranges must be a gap-free partition of the selected gzip: 4,689,483 bytes, SHA256 `a33a884e59f59a6988b3585c25c9009282c887251818404b3e5779daa48b822d`. Decompress it and require the exact 21,285,561-byte JSON SHA256 `6c8bb45ce26a44c7d3d9ff42e641a7268c061415f5297c9ca37d79f92f49cdfe`. All eighteen embedded files are byte-identical to the authenticated source artifact. `members.json` gives their independent Git/SHA256/size pins. Large journals are preserved losslessly inside these ranges, avoiding oversized connector fetches.

The raw source artifact ZIP was authenticated by the frozen relay at checkpoint 096. Each of its sixteen range jobs independently reauthenticated the same ZIP and exact selection hash. `logs/` preserves their actual relay stdout, and `observer.log` preserves the observer stdout. `observation.json` contains the full selected-export metadata, phase reports and traceback tails.

## Original stdout is separate

The observer downloaded the source job's original stdout and preserved `original_job.log.gz` in its observation artifact. That original log is 12,642,606 bytes, SHA256 `4e503bb291811dfdd5dfc7b1d880a4f03c08d0e1ed931a2dd3f6fd362bdd468e`; its gzip is 9,494,501 bytes, SHA256 `761f8b6090d59d4af8c40c06698ebe8eaad21fa2ff7a75f99a4fff15c9f20d8e`. The relay reported zero complete source envelopes, two interrupted attempts and two OrphanEnd diagnostics. This delivery does not contain that complete original-log gzip and makes no claim that stdout envelopes matched the artifact. The selected artifact payload is the recovery route; it is never relabelled as original stdout.

## Validation and scope

`artifact_receiver.js` checks the observer and exact range partition. `consumer_linear001.js` is the previously reviewed mathematical consumer with one isolated linear base64-shape check, preserving the old decoder and canonical re-encoding. The old repeated-group regex exceeded V8's call stack on this 6.25-million-character envelope. The delta, independent review and transport mutation regression are included.

The recovered data pass all eighteen member hashes, the old 75/88 and current 92/105 closures, all 8,689 actual witness shapes, both journal chains and all phase-prefix checks. The initial census has 48,982 zeros, an intersection of 7,087 and 14,305 useful donors. There are 10,637 START records, 10,636 resolved donors and 3,669 unresolved donors. The accepted journal gains sum to 39,897. This would imply 7,151,149 covered positions and 9,085 required zeros if a fresh native replay passes; those figures remain candidate claims. `recovery.json` preserves that distinction.

No native code, local certificate or source gate was replayed by this recovery. No main60 source or opening is claimed complete. The next permitted check reconstructs from exact originals and freshly checks every retained new row under unchanged mathematical admission and the 240 MiB cap.
