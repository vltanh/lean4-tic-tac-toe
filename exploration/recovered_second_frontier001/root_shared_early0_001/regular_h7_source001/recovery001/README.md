# Independent recovery for the two regular H7 roots

This receiver is frozen before the original source run. It covers exactly the two ordinary positions below; no source admission or Lean theorem is claimed by these synthetic tests.

Cells use `25*x + 5*y + z`. Both roots have X base `{0,1,60,120}` and O6 `{4,30,31,33,62,91}`.

| Extra X cells | H7 index | H8 index | O7 | Forced X8 | O8 | Complete X9 replies |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 20,24,27 | 2251 | 2251 | 32 | 34 | 2 | 109 |
| 7,100,104 | 142514 | 133686 | 32 | 34 | 2 | 109 |

The two complete books contain four finite nodes and 440 callbacks: 220 immediate O wins, 218 pure handoffs and two finite handoffs. Every X move is checked before O replies. O8=34 wins immediately when X8 is not 34. On the live branch O8=2, each X9 choice has an explicit O9 reply and a nine-X/nine-O certificate. Finite controller ranks are 2,1,0; the corresponding actual free-cell counts are 111,109,107. Rank zero is a pure-policy handoff, never a premature draw.

## Frozen producer and independent review

Production is pinned by [production_freeze.json](production_freeze.json). It derives both literal boards, their residual indices, the 41-row discovery order and all 82 actual supports independently. It recomputes all 2,914 first-fit attempts and 218 selected crossing matchings. It binds the residual of 143 positions and both previously accepted adaptive source exclusions. The candidate data contributes no validity premise.

The exact receiver port has 54 edit groups, 68 replacements and 25 scoped header edits across seven files. The helper port has 48 groups and 80 replacements across five files. All three embedded consumer components match the separately frozen helpers byte for byte. The inherited process cleanup, state ownership, constructor and resource checks remain intact.

The producer and receiver agree on all 119 emitted receipt fields, 15 C++ fields, four prepared files, 10 explicit/no-argument constructor probes, six phases and 20 original exports. The boundary has 33 static inputs, 34 initial inputs, 38 prepared inputs, 42 receipt inputs, 43 explicit inputs and 44 default inputs. The peak RSS cap remains 245,760 KiB. Actual runtime and memory fit require the fresh source run.

## Test evidence

All **124 synthetic controls** pass: 121 focused cases and three numeric identity cases. The aggregate reconstructs 26 unchanged bounded reports across receiver, peer and root shards. It authenticates all 21 modules and seven raw references using the original hash functions. It includes complete compressed success and all-draw controls, diagnostic-only handling, provenance and first-fit mutations, strict numeric binding, public transcript mismatches, constructor probes, resource ceilings and early-win timing.

Helper revision 1's case 57 changed a mask slot that disturbed support ordering before reaching its intended rejection. [The immutable delta](preparation/helper_revision2_delta.json) retains that original failure and changes only the mutation slot from 0 to 4. Production and all other case bodies are byte-identical. Previously completed reports are preserved unchanged. Cases 55–56 had returned only inside the interrupted chunk and were executed again for the saved report; corrected case 57 now rejects at the intended support-token check. A [separate reproduction](preparation/helper1_case57_failure_reproduction.json) records the complete old-helper error after restoration; it is not presented as the original tool transcript.

The independent ordinary reference set contains 82 O wins over 2,236 actual steps. These reference games supply five mandatory original-output hashes: the two finite transcript hashes, one actual-leaf hash for each root and the complete ordinary-play record hash. The latter binds each fixture's source, finite path, move count, result and terminal board; the independently saved reference files also preserve all individual steps. [expected_data.json](expected_data.json) and [compare_actual_references.js](compare_actual_references.js) bind them. Synthetic success is not actual source acceptance.

## Original intake

The root must bind the actual numeric run ID, job ID, attempt, head, workflow and authority before reading source output. The three identity controls must pass with that binding, and their complete preoutput evidence must be staged. Retrieve the original job log once, journal it immediately, then decode and consume the archived bytes.

The production API is:

```text
decodeRegularH7Source001Log(log, u, makeSHA)
checkRegularH7Source001Manifest(decoded, u, refs, observed)
await streamRegularH7Source001Files(decoded, plan, u, makeSHA, progress)
checkRegularH7Source001Recovery(streamed, u, refs, observed)
```

A successful receipt has status `ACCEPT_COMPLETE_PRODUCER_REGULAR_H7_SOURCE`; the five independent reference comparisons must also pass. Preserve all 20 original text exports and every original compressed object, with exact staged compressed-byte readback. The returned `default_inputs` map has 44 entries: the 42 proof inputs plus the actual `verified.json` and `complete.json`. No `default_contract.json` is exported, so archive this boundary explicitly rather than inventing a source file.

The whole five-cube game, all first-move classes and the remaining H5 router stay open. Passing this future gate would admit only these two literal H7 roots; until then the accepted residual remains 143.
