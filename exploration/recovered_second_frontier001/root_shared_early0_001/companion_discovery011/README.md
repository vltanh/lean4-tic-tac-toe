# Forced-H8 continuation with compact progress output

Discovery011 repairs the concrete stdout failure in discovery010 while retaining the existing search, proof checks and resource limits.

The original010 job ended successfully at the workflow level, but shard3/pass1 hit its 128 KiB process-log cap. Its independent receiver therefore classified the output as RECOVERED_DIAGNOSTICS_ONLY. The original 377 files remain unchanged. This package uses the 52 original candidate tables as proposals and adopts no saved coverage or certificate validity.

## Fresh input construction

The exact 1,046 original010 rows are combined with the 1,054 prior seed rows and their XY images. Fresh actual-board matching on all 5,772 H8 states gives 1,682 distinct union rows and 5,264 covered children, leaving 508 UNKNOWN. Repacking retains 1,450 frame-local rows, at most 39 per frame.

Ten roots have complete candidate matching coverage: 317, 494, 897, 902, 51129, 55798, 108053, 127881, 127903 and 203837. This roster is seed metadata only. Every replay, imported proposal and new search result still requires a fresh current public check before admission.

The original six-book sidecar is unchanged byte for byte: roots 494, 897, 55798, 108053, 127881 and 203837, with 666 literal callbacks. It remains separate from current selectors and finite output. SEED_COMPLETE names the ten input matching-complete roots; KNOWN_COMPLETE names only those six preserved inputs. Neither list establishes current coverage.

## Small executable change

The six worker edits change only the description, input row limits and seed roster, and snapshot stdout. Full report files and their emission code are unchanged. Snapshot progress contains only the frame, pass, covered/unknown counts, support count, query count and budget status. Its JSON line is explicitly limited to 256 bytes.

With fewer than 64 imports and at most 64 queries per frame, each frame emits at most ten snapshot lines. A thirteen-frame shard therefore prints at most 33,410 snapshot bytes, including newlines. The actual old frame-completion lines were at most 249 bytes. All other output and errors remain subject to the unchanged 128 KiB process-log cap.

The driver changes only its workflow path. The workflow changes only its discovery identifiers and display name. No timer, native query, admission, journal, subprocess, RSS or export limit changes.

## Bounds

The plan remains prepare, four shards for pass1, four shards for pass2, and finalize. Each shard handles thirteen frames with one native frame active. Limits remain ten seconds per frame, a three-second import slice and public check, 1.5 seconds per native query, 64 queries per pass and 128 history events per frame. Search process limits remain 210 seconds and 245,760 KiB RSS.

The 544 global local-mask hints are unchanged. At most 39 imported rows and 111 retained rows give a conservative 1,294-mask Finder pool. The six retained books remain a 41,100-byte input.

All existing file and export limits are unchanged: 512 paths, 32 MiB raw members, a 48 MiB JSON envelope and 8 MiB gzip. The conservative output-file cap sum is 26,845,184 bytes. Interrupted processes or exports remain diagnostics.

## Reproduction

review/derive_inputs.js authenticates the prior seed, diagnostic receipt, actual source binding, original member index and all 52 raw candidate files. With the delivered union/repack scripts, it reproduces the exact new seed bytes. review/input_audit.js independently checks every actual H8 geometry and selected matching plus all 666 preserved callbacks. The edit ledger reconstructs every executable change exactly. The 23 inherited runtime source files were freshly fetched at checkpoint143 and their Git identities, byte counts and SHA256 hashes match.

All runtime inputs are pinned and rechecked by the producer. This package is discovery only; a later cold public/native gate is required for any strategy source. No opening theorem or concrete Lean instance is claimed.
