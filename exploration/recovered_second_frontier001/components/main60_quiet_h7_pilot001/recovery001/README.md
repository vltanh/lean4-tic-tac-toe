# Quiet H7 pilot: exact recovery

The immutable source is Actions run **49045232115**, job **150860893863**, attempt 1, at research commit `c942238433d71260242794ecb906a8898216c654`. All workflow steps completed successfully. This recovery preserves the original API job log and its one complete authenticated stdout envelope; it does not reconstruct stdout from an artifact.

## Accepted scope

All 16 selected actual H7 roots have flat certificates and a fresh independent cold subset receipt. The search issued 19 durable STARTs and 19 DONEs: 16 positives and three UNKNOWN results. It used only profile 0, took 15.528069438 seconds, and reported 61,632 KiB RSS. The complete driver took 37.953718187 seconds. Replies were six at 24, nine at 104, and one at 100.

The cold gate checked all 16 actual certificates and all 16 pure full-board DRAW continuations, with 56 moves and 55 continued checks per fixture. Its terminal transcript digest is `ff1b9c1132c69f1b3539006b766fa5564cc3d5542ca5edf375fa2f3ec67c4ecf`. Static, prepared, search and cold input counts are 68, 70, 73 and 30 respectively.

These are separately checked literal roots. The previously measured direct pool is unchanged. Exact subtraction of these 16 roots from its 3,934 quiet gaps leaves 3,918 quiet obligations; no propagated coverage gain, first-class opening result or whole-family completion is claimed.

## Lossless evidence

The `runs/actions-49045232115-1/` files are the original 16 decoded members with identical bytes and names. They include both journals, candidate, targets, hints, current input lease, preflight, profile snapshot, cold receipt, performance, run result and all three diagnostic tails. The source artifact preserves the full restored hint journal and full child logs; the stdout envelope binds that reproducible journal by exact size/hash.

`original_job.log`, `bundle.json.gz`, `bundle.json.gz.base64` and `bundle.json` preserve the original transport. All UTF-8 files were uploaded and read back exactly. The binary gzip was created with its independently computed Git identity, and its read-back base64 representation is preserved. The final committed binary path should be read with GitHub `fetch_file(..., encoding="base64")` to finish binary path readback.

No torn journal suffix or incomplete envelope occurred in this source run. The decoder and checker nevertheless preserve these as raw evidence without promoting a partial candidate to a completed subset.

## Reproduction

Read the frozen UTF-8 files. Evaluate `codec.js` and `helpers.js` as expressions, `common.js` as a parenthesized function applied to those two objects, and `git_primitives.js` as an expression whose `.primitives` member supplies Git identities. Evaluate `decode.js`, `check.js`, and the existing package `selection.js` as parenthesized functions.

Decode the exact original log, then invoke the checker with the unchanged authority, the four exact accepted117 reference texts listed in `references.json`, the observed source run/job/head/workflow/conclusion, the common helpers, Git primitives and selection function. The resulting object must equal `consumer_result.json`. The reference document is the frozen pre-result review map; its historical pending-result language is superseded by `summary.json` and the source/API evidence, not by a change to its input pins.

The 38 framing cases in `parser_regression.js` passed before recovery. The 53 actual-output cases in `semantic_regression.js` passed after recovery: 43 invalid mutations reject, seven valid baseline/pending-alarm states preserve exact journal/cold boundaries, and three incomplete cases remain raw evidence only. These are protocol/metadata tests, not new mathematical replays. Existing cold proof validity comes from the authenticated source run.

## Scope of reviews

The root review independently fetched the live source API/log, decoded the original envelope and ran the complete checker. The peer semantic review checks the journal chains, current input closures, actual board/digest scope and cold/fullplay evidence. Neither a local native replay nor a full main60 source replay is claimed by the recovery consumer.
