# Discovery017 blind recovery

This package recovers the original bounded discovery run. It preserves exact framed gzip and every original member, checks transport hashes and the current candidate metadata, and never accepts source or game-certificate validity.

## Scope

The literal selected domain contains 7,133 residual H8 boards in the 234,136-board `alternate30_counter32_h8` frame. The separate 53,262 previously candidate-covered boards remain an immutable prior premise. They are not imported into current Coverage or added to this receiver's covered count. All 406 old masks are Finder hints only.

The consumer binds the exact 8,096-byte input roster, 40,700-byte target file, 4,468-byte hint file, empty import-pool digest and zero import cursor/rows. It checks the newly explicit import-completion flag, hint count and residual-only scope. Both passes retain the existing public/native admission process; this receiver only checks the resulting metadata.

The current bounds are two 512-query passes, 1,024 attempt records and at most 2,052 retained/positive rows, including the conservative interruption allowance. The unchanged framing limits are 8 MiB log, 4 MiB gzip, 12 MiB decoded bundle, 8 MiB member bytes, 2 MiB per member and 64 envelope members; the consumer allows only the 13 named original outputs.

## Use and provenance

Load the four exact helpers and production functions identified in `references.json`. Supply raw UTF-8 refs with exactly `source_binding` and `targets`. The externally frozen original-source binding must contain numeric run/job/attempt IDs and the exact head, workflow, output and input lease. It is frozen before reading that run's outputs. Observed source metadata uses `status` and `conclusion`.

Call the decoder on the unmodified original log, then pass its result to the consumer. Preserve the returned gzip bytes, bundle and member bytes. Journal records are preserved and bounded by bytes/line counts; this consumer does not semantically replay them. A completed candidate pool still needs fresh cold source matching and public certificate checks.

Missing/skipped members, failed processes, unfinished journal replay, torn journals or unreaped children stay diagnostic. A clean budget stop can retain partial candidate metadata. In particular, UNKNOWN remains unresolved, and a stopped run cannot convert missing selected targets to covered ones.

## Verification

The exact seven-file port from frozen016 is recorded in `changes_from016.json` and reproduced by `replay_port.js`. All 50 synthetic cases pass, including a stored-gzip decoder-to-consumer case with an initial BOM and empty log member. The other metadata mutations assume authenticated transport. Zero masks in fixtures are intentional shape-only values and provide no certificate evidence.

No original017 source output was read while freezing this package. After launch, run the three synthetic actual-binding cases with the separately frozen binding; production code remains unchanged.
