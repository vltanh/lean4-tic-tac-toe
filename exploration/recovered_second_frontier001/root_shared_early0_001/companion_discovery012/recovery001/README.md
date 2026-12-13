# Blind discovery012 output recovery

Production APIs:

- decodeCompanion012(log, u, refs, observed)
- checkCompanion012Candidates(decoded, u, refs, observed)

refs has exactly two raw UTF8 strings: source_binding and targets. The externally frozen original binding is442736127577e0a81b1bf518e1e9022961617dbf. It names run49096232331, job151023750064, attempt1, headf68c3d33c0b57fbe86d5720acffac17fbb5f1c08, workflow.github/workflows/companion_discovery012.yml. observed supplies those five fields plus status and conclusion from the original API metadata. The binding was frozen before original outputs were accessed.

## Transport and candidate boundary

The decoder preserves the exact original log byte pin, including an initial BOM. It enforces one complete numbered envelope, exact canonical base64 and SHA256, a4MiB gzip cap, a12MiB raw JSON cap and matching ISIZE before inflation. Members are bounded before base64 allocation:64 members,2MiB each,8MiB total. Empty byte members are handled explicitly. Source identity, workflow, output directory and exact7,521-byte input roster are bound externally.

The consumer allows only the current compact single-frame files. It checks the exact60,395-bit selected domain in the234,136-position H8 frame,2,456 import lease and normalized import SHA, retained-row shape/occupied exclusions, selected unknown bits and coverage complement, all three process phases, input and source pins, journal byte/line bounds and report consistency. It requires all raw H8 boards to be nonwinning as known from the fixed frame.

The only differences from accepted009 recovery are012 identities and raw pins, the current2,456-row import lease,384 queries per pass,768 total query records and3,992 retained/positive records. All transport, process, partial and no-promotion boundaries are unchanged. changes_from009.diff displays these changes; its display adds a final LF to both versions when absent, while the delivered production bytes and their pins remain exact.

A clean result may be partial_candidate_pools or complete_candidate_pools. Interrupted/failed processes, missing output or torn journals remain diagnostic_partial. Even complete_candidate_pools is only candidate metadata. The consumer never replays native certificates, adopts old validity, establishes a source strategy, or claims an ordinary opening or Lean instance. JSONL records are preserved and bounded but not semantically replayed.

## Reproduction

Construct the frozen utilities from the helper pins in references.json. Evaluate each source as a function. Run:

testCompanion012Candidates(makeCompanion012SyntheticFixture, checkCompanion012Candidates, decodeCompanion012, frameCompanion012SyntheticBundle, u, {source_binding: syntheticBindingRaw, targets: targetRaw})

All32 cases passed, including complete/partial shapes, external source mismatch, the384/385 query boundary,769 query-history lines,3,993 positive lines, occupied/frame/filter metadata checks, interrupted diagnostics, empty-member/BOM stored-gzip decoding, and pre-inflate/per-member allocation guards. Synthetic zero-mask rows intentionally test metadata only.

Then run testCompanion012ActualBinding with the same four production/fixture functions, u, and the actual frozen binding/target raw refs. All three synthetic actual-bound cases passed: complete metadata, all-targets-unknown metadata and wrong-job rejection before inflation. These fixtures contain no original execution evidence.

No original012 output was accessed while freezing or testing this package. Root independently reviews and executes the frozen receiver before retrieving the original log.
