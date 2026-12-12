# Fresh-only validation of the recovered main60 XY journals

This job reconstructs the candidate pool from authenticated original records and freshly rechecks the 8,689 accepted XY records from failed run 49012155102. It performs no new proposal phase or Finder query. A successful receipt establishes a fresh candidate reconstruction, not a complete main60 source or an opening result.

## Why a separate check is needed

All three original proposal phases finished, accepting 2,418, 3,620 and 2,651 rows. The final check hit its 600-second alarm while running a full cyclic garbage collection. Its result remains a failure with fresh_final_reconstruction_passed=false. The three phase reports, original lease, two complete journals and exact traceback remain unchanged.

The recovered source archive contains 18 exact members in 16 authenticated range files. Its provenance is the saved Actions artifact. It is not labelled as reconstructed original stdout. The original source-log hashes and separate archive provenance remain in the recovery observation.

This package is bound to immutable checkpoint 34f6257d7639b6d59a4b10f0021e3c0d34372046. It restores only the authenticated source bytes and byte-identical generated runtime copies that the frozen source API requires. It never restores a saved selector as an input. A new output folder and a new check lease bind the restored records, current code and private operational delta.

## Narrow operational delta

The private enrich_replay_gc001.py reproduces exactly one replacement in the frozen replay loop:

- Every accepted row still receives the same native probe, positive-gain comparison, exact witness comparison, public actual-certificate check and nonce-bound commit.
- Every accepted row receives a live RSS check at the unchanged 245,760 KiB ceiling.
- Full cyclic GC runs every 64 accepted rows and once at the final boundary, instead of once per accepted row.

The original source file, native kernel, certificate checker and frozen candidate worker are unchanged. The private copy is never used for new proposals. gc_delta001.json binds the exact original and private bytes and literal replacement.

The unchanged 600-second setup/replay alarm remains inside a 900-second process deadline. The bootstrap has a 300-second deadline. No timing success is inferred from the code review: a timeout preserves partial diagnostics and produces no passed completion record.

## Fresh reconstruction gates

The first stage authenticates every source/recovery input, rebuilds the original runtime provenance and checks the failed result and original lease. The fresh child then requires:

| Boundary | Exact requirement |
| --- | --- |
| Original seed | 35,137 input originals; 34,942 retained; 7,111,252 covered |
| Original selector/flags | Full byte equality with the authenticated baseline hashes |
| Accepted XY records | All 8,689 replayed, with all 21,273 event records bound |
| New public witnesses | 8,689 fresh actual checks |
| Native retained witnesses | 43,631 |
| Final input/retained rows | 43,826 / 43,631 |
| Claimed gain | 39,897, freshly reproduced |
| Final covered/required zeros | 7,151,149 / 9,085, only accepted after fresh replay |
| Exact symmetry intersection | 7,087, still contained in the fresh zero list |
| Unresolved selected donors | 3,669; no claim that the symmetry target was exhausted |
| Native search queries / proposal phases rerun | 0 / 0 |

The fresh receipt records the original failure separately. It includes the exact remaining ranks, selector/flags/retained hashes, current input closure, actual check counters, runtime restoration and live memory checks.

The status command runs only after a successful fresh child. It rehashes all current inputs and generated files, checks the exact report semantics and writes a separate completion record. Export requires that record and a second current-pin validation before it can label the fresh reconstruction passed. An interrupted or incoherent snapshot remains partial.

## Commands

Run from the repository root with Python 3.11 and assertions enabled. The authority SHA is fixed in the launch workflow.

    check.py bootstrap --authority-sha256 SHA --output NEW_ABSOLUTE_OUTPUT
    check.py check --authority-sha256 SHA --output SAME_ABSOLUTE_OUTPUT
    driver.py status --authority-sha256 SHA --output SAME_ABSOLUTE_OUTPUT
    driver.py export --authority-sha256 SHA --output SAME_ABSOLUTE_OUTPUT

The output must be a new child of this package's runs directory. The workflow uses GNU timeout process groups for each child and takes a nonblocking writer lock before status/export.

## Recovery and limits

The final log envelope contains the new bootstrap/lease/report/manifest/completion or failure records, exact remaining-zero list, authority, GC delta and 64 KiB diagnostic tails. It does not repeat the already preserved original journals. The complete selectors, flags, ordered retained tables and full logs remain in the Actions artifact.

Export is bounded to 16 MiB raw JSON and 2 MiB gzip. It runs after success or failure, only after code/authority authentication. A post-END marker is written after the complete numbered envelope; a failed export can be retried without rerunning reconstruction. The full artifact upload is unconditional.

The forcing pilot may use this pool only after this new fresh gate passes and its own final authority binds the receipt and exact original journals. The failed source run is never relabelled successful.
