# Primary residual discovery017

This bounded candidate search targets the fixed 7,133 H8 positions left by the archived 012/014/016 union. The separate 3,912-row union has 53,262 candidate-covered positions in the 60,395-position primary domain. Its 3,800-row XY-closed compaction preserves every covered position and all 406 mask hints. Neither prior pool supplies current Coverage tokens or proof validity.

## Search boundary

The runtime reads 406 integer masks as untrusted Finder hints. It imports zero prior policy rows. Each newly discovered row still passes the unchanged native matching, public certificate check and nonce-based admission before commit. The second process freshly replays its own current-run positive journal.

The residual mask has 29,267 bytes and SHA256 `853c7e83d6ffb9f1c1ca8fc8ada717613b0ec11e09c0abc99a125d552964ba4c`. All 7,133 selected boards are quiet, contain no 90 mark, and form 3,597 XY orbits. The 50 separate Hall-repair proposals do not change this frozen target or its hints.

## Bounds and diagnostics

There are two 512-query passes. The 170-second worker deadline, 210-second process watchdog, 3-second public-check timer, RSS caps and process-group reaping are unchanged. At most two row admissions occur per query. Including one interrupted query per pass gives 2 × 2 × (512 + 1) = 2,052 current rows, below the unchanged 4,096-row cap. Positive records use at most 1,050,624 bytes; the 1,024 attempt events use at most 2 MiB. Exhausting the public-UNKNOWN journal's 256 KiB cap remains diagnostic.

`import_complete: true` means this run deliberately had zero prior imports. It does not assert that prior policies were admitted. The report also records `prior_coverage_imported: false`, `search_scope: literal_residual_only`, and 406 hint masks. Current candidate coverage and unknown bits concern only the 7,133 selected positions. A later fresh union may combine new proposals with the preserved prior pool.

## Reproduction

`review/audit_references.json` pins the 28 runtime inputs, exact 016-to017 edit ledger, 15 audit references and all compaction-verifier inputs. The compaction verifier freshly checks 53,262 positive bindings and exhausts every 7,133 unknown entry before retaining 3,800 exact rows. The input audit verifies the residual geometry, zero-import boundary, unchanged timer/admission/search loop and query/journal arithmetic. Python/native execution is deferred to Actions; these audits make no source-completion or Lean-instance claim.
