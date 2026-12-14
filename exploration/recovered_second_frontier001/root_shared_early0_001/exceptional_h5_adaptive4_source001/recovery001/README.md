# Fourth exceptional book: pre-output recovery receiver

This frozen receiver covers the sole literal book **H5_90_X6_91**. Source admission is pending. The root reviewer owns the actual numeric source binding and original-output read.

- Final authority: `6b24006ffc7102a44fa89bf9bb2383de2dab928f`
- Expected data: `c2c07ad3a916d7e2d99f86a328ce79fd69108e76`
- Receiver freeze: `8edb7ef615550cc21886be1cd964a38fac7c28be`

## Exact local domain

The H6 position is X = [0,1,60,90,91,120], O = [4,20,30,31,33,62].

| Branch | Count | Actual reply and state |
|---|---:|---|
| Direct X7 choices | 112 | Selected O7 reply; pure state with 111 free cells |
| X7 = 93 | 1 | O7 = 32; pending state with 111 free cells |
| Pending X8 other than 34 | 110 | O8 = 34; actual OWIN and remaining 0 |
| Pending X8 = 34 | 1 | O8 = 41; the identical prepared pure future, remaining 109 |

The gate requires 40 direct support rows plus 1 forced row, 113 selected pure bindings, 41 row witnesses, 205 local slices and 154 public certificate checks. It covers all 113 initial interfaces and 111 counter interfaces.

Runtime coverage requires 41 virtual plays totaling 2,295 steps and 223 ordinary plays: 112 direct openings plus 111 counter openings. Each immediate win has an exact final board and exactly two replies from H6. The forced opening cannot end at its nonwinning O8 handoff.

The caller's cross-book accounting distinguishes **direct 448/449** from **proposed mixed 449/449**. This receiver certifies only the fourth local book. The mixed aggregate remains conditional on source admission and the caller's composition gate. It creates no whole H5/H6/opening claim or concrete Lean LocalBooks instance.

## Admission boundary

The production pipeline is decode → manifest → streamed reconstruction → receipt checking. It requires an externally frozen binding with numeric run_id, job_id and run_attempt, exact head/workflow identity, and source_outputs_read = false. The manifest checks that binding before compressed objects are inflated.

All 22 exports must be present, hashed and captured. All six phases must succeed, with managed children stopped and reaped. Static/initial/prepared/receipt/explicit/default closures are exactly 32/33/37/41/42/43. RSS remains capped at 245,760 KiB. The 31 guards, 15 mutation rejections, 18 completion flags, and explicit/default mixed-branch and lifetime flags are mandatory.

Failed or incomplete exports remain diagnostics. A partial manifest cannot carry verified.json, default_contract.json or complete.json. Provisional completion files from a failed aggregate cannot admit a source.

Initial and counter transcripts are independently derived. Fullplay summaries are checked for complete domains, actual terminal geometry and timing, then bound across runtime and aggregate receipts. The receiver does not rerun Python/native/public engines.

## Verification completed

- All 166 matched tests passed, covering compressed transport, full-board DRAW geometry, mixed branches, source identity, strict closures, failed-driver handling and lifetime checks.
- The numeric identity helper passed 3/3 cases.
- The positive transport checked 22 files: 231,801 raw bytes and 63,589 gzip bytes.
- A second compressed fixture used the peer's exact independent reference plays: 223 ordinary plays / 3,106 steps and 41 pure plays / 2,295 steps, with all ordinary views OWIN. It checked 264,773 raw bytes and 70,572 gzip bytes.
- The independent seed audit checked 4,481 row-board pairs and 41 witnesses, and freshly solved 109 distinct local games in 321,515 optimized states.
- The final producer audit, all four prepared files and native-selection bytes were reproduced exactly.
- Exact port replay passed: four production modules, 33 edit groups / 61 replacements; three matched helpers, 39 groups / 84 replacements.
- Producer-author code/schema compatibility review passed with no requested changes.

These are pre-output checks and independent reference execution. No original output was read, and no native/Python source run was performed during receiver preparation.

## Use

Read references.json for all immutable blobs and inputs. The consumer reference object has exactly four UTF8 strings: authority, candidates, expected_data and source_binding. Replace only source_binding with the root's actual frozen numeric binding.

The fixture helper also needs options.prepared_files and options.native_selection. For tests, wrap api.make to supply those frozen raw inputs and api.pack to use the pinned bounded gzip helper. API keys are decode, manifest, stream, check, make, pack and makeSHA. Tests support start/count slices and a progress callback.

For a real intake, independently compare these hashes with the accepted original runtime receipt:

| Transcript | SHA256 |
|---|---|
| initial_H7 | 3c4093f8910169be52db3bacd81627c4c11ab32c6b116ccc032bed1cb0555927 |
| counter_H8 | 5eb00821dcd04cd299b18eb848ab625f69a04c46ca9486b7949fd3d7524e38dc |
| pure fullplays | cc8ac3862a25e455fe77fee071f4ee581aeb1d7869efd6e9b454b0a51ef38aa3 |
| ordinary fullplays | 21a51861398a2cd38f79f98b2099c5fa79197f57f2b8aea2327c7d64d65652bc |

The final freeze superseded `9b455ac20da929b6be5907ee7ec7f895bf914ee8` only to bind the producer's corrected one-root package docstring. No matched test or original output preceded that supersession. Production remained unchanged throughout all final tests.
