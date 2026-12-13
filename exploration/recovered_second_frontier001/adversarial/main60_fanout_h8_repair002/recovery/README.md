# Generalized main60 H8 repair: lossless recovery

This archive preserves source run 49045232128, job 150860893804, attempt 1, at immutable checkpoint120 c942238433d71260242794ecb906a8898216c654. The observed source job and every step succeeded.

The strict recovery consumer accepted one complete numbered envelope and all 60 exact members. It independently projected the 96 selected parents from 20 original source batches, checked all 10,526 retained child payloads, derived 130 missing aliases grouped into 74 actual H8 boards, and linked every new payload to its hash-chained journal. It authenticated 87 prepared inputs and the 95-input cold receipt. All 96 selected parents are now cold-complete, with 10,656 actual terminal occurrences and no remaining unknown children.

The repair used 65 native starts, all positive, plus five freshly checked propagation proposals and four freshly checked seed hints. It needed only profile 0. The independent cold phase took 85.286688063 seconds and reported 64,812 KiB current RSS. Its terminal digest is 287db5fe240ae26a801e3be61e460daf5ba54efa4e98e4fdf5a47ec00d560583. The two pure full-game continuations ended in DRAW.

## Exact storage

All 60 producer members are installed at their original run-relative paths. The original API log is retained unchanged. source_bundle.json.gz is the exact 3,720,544-byte producer gzip, and source_bundle.json.gz.base64 is a separately read-back exact textual encoding. Decompressing it yields the original 24,407,188-byte JSON with SHA256 67d74e2cf045a639950d25192a5498c797e460cab2f38c0123d40efc224496df. archive.json binds every member, transport pin and source observation.

The original observer ZIP remains independently pinned by the frozen source map; this recovery does not duplicate that 110 MB artifact. Its relevant 40 candidate/target members are included here unchanged.

## Consumer

Evaluate codec.js and helpers.js; instantiate common.js with those objects. Call decode.js on the original log, then check.js with the four exact reference texts and observed source context from references.json. The mechanical delta reproduces the complete checker and decoder from the accepted batch0 consumer. The checker validates structure, geometry, raw journals, preservation and recorded cold scope; it does not rerun native or public certificate checks. Root separately ran it against its own fresh API log and obtained the same result.

Incomplete or incoherent output remains raw or candidate evidence. A missing cold receipt cannot establish a completed subset. This successful receipt establishes only the 96 listed repaired parents. It does not widen any earlier receipt or establish the whole main60 source. The full 2,963-parent forcing-family composition still requires its separate exhaustive cold replay.

Focused additional mutation regressions may be added separately. Existing donor regression evidence, the exact mechanical delta, both static reviews, and two independent actual recoveries are retained.
