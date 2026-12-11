# Primary forced-book recovery

This is a recovery pipeline, not a recovered complete source. The old complete proof bytes are unavailable. Only an exporter output followed by the independent fresh verifier establishes the new source.

## Exact obligation

For ghost41, fixed X is {0,1,4,41} and before O7 the O6 set is {3,20,33,62,83,104}. For ghost83, interchange 41 and 83.

Fresh geometry gives 56 single-four X7 parents per frame. Each forced O7 reply leaves 111 legal X8 arrivals, all quiet and nonwinning: 112 books / 12,432 flat H8 leaves in 95 O7 groups. No H9 or virtual O-win shortcut is permitted.

The Python generator derives every current four without a bitmap. All live lines contain at most one fixed X, so with three variable X marks every four is exactly a three-of-four omission on such a line. An independent JavaScript fixture agrees on every parent, forced reply, and child geometry.

## Dependencies and admission

The degree-one coverage kernel and staging wrapper are copied unchanged from the reviewed early104 recovery bundle. A native probe stages gains and freshly matches its first witness. Public Python checks of the actual witness precede journal fsync and nonce-bound commit.

Required restored engine paths:

- exploration/recovered_last4_quiet/hall_engine/engine.py
- exploration/recovered_last4_quiet/hall_engine/native_finder.cpp

These are in the durable partial001 archive. Public acceptance uses early81_guard/proof.py and its SHARED dependencies. The 90,214-mask discovery pool is blob bffdc34d0936ed02dfda4872e9a9487b14be0415, SHA256 3517583ce4a7be780e8e1ef32ef9abf0efe3cdac25ae671970fe59a9fa96ed48.

recovered_tail_rows.json supplies eight historically difficult originals. They are hints only; actual admission is checked again.

## Required operational smoke

Python/C++ execution was unavailable when this bundle was authored. The independent JavaScript geometry was executed. Run syntax, domain agreement, native compilation, and a short operational smoke before large batches.

From this directory:

    python -m py_compile domains.py common.py marking.py worker.py export.py verify.py
    python domains.py
    python -c "import common,marking; common.engine.build(); marking.build()"

Example bounded job, from the repository root:

    python exploration/recovered_last4_forced/worker.py \
      --ghost 41 --modulus 4 --residue 0 \
      --output exploration/recovered_last4_forced/work \
      --masks exploration/recovered_last4_forced/inputs/rich_masks.json \
      --originals exploration/recovered_last4_forced/recovered_tail_rows.json \
      --snapshot pass001 --seconds 170 --queries 200 --log-positives

Run residues 0..3 separately for each ghost, or use modulus1. Jobs own disjoint colex-index shards and every parent additionally holds its writer lease. Use a new snapshot name for each restart. The optional indices argument restricts work to an exact subset of the selected shard. Query duration, growth, node budget, profile cap, and per-parent query allowance are bounded. Misses remain UNKNOWN.

The 170-second alarm begins after the job lease and includes preparation, loading, and discovery. Each process has a 512MiB address-space limit and stops new work above 240MiB current RSS. Interrupted preparation does not replace a good resume pointer. Every new checked original is journaled immediately. An incomplete final journal line is safely truncated on restart.

## Resume and optional hints

No saved coverage vector is loaded as native truth. Each pass rebuilds coverage from original rows. An exact snapshot/input/journal-prefix hash permits skipping repeated local games only for that previously admitted prefix. Interrupted suffixes or changed inputs receive fresh checks. Final verification always checks every actual leaf from zero.

The originals argument accepts support rows or standard literal books. It adds mask hints and tries exact final-O8 rows plus one-O replacement/cropping candidates. These color changes carry no source theorem; every gaining candidate receives fresh actual checks.

An optional quiet-manifest enables pure-shadow lifts:

    {
      "format":"LAST4-FORCED-QUIET-LOOKUP-V1",
      "frames":{
        "41":{
          "table":"relative/immutable/table.json",
          "coverage":"relative/immutable/table.coverage",
          "encoding":"little-u32",
          "table_pin":{"bytes":0,"sha256":"replace-with-exact-digest"},
          "coverage_pin":{"bytes":0,"sha256":"replace-with-exact-digest"}
        }
      }
    }

The candidate token is only a lookup hint. At actual X8, the worker erases one nonfixed mark, independently checks the entire seven-X shadow certificate, applies the published pure response to the reinserted mark, requires exact equality with actual O7 plus one legal O8, and checks the actual resulting certificate before commit. Thus exchanging the original and forced O moves is explicitly bound to occupied sets.

## Export and complete proof gate

    python exploration/recovered_last4_forced/export.py \
      --work exploration/recovered_last4_forced/work \
      --output exploration/recovered_last4_forced/complete001

    python exploration/recovered_last4_forced/verify.py \
      --source exploration/recovered_last4_forced/complete001/source.json \
      --report exploration/recovered_last4_forced/complete001/verified.json

The exporter refuses any missing parent, zero child token, illegal response, or nonflat certificate. Its exact structure is:

    {"format":"LAST4-FORCED-H8-BOOKS-V1","books":{"41":{"INDEX":{"reply":0,"node":{"x":[],"o":[],"book":{"XP":[0,[0,[0,0,0,0,0]]]},"unknown":[]}}},"83":{}}}

The empty lists/numbers above show structure only. Real output binds all 56 exact colex parents per frame and every 111-child domain.

The final verifier imports no discovery engine, coverage kernel, bitmap, or candidate receipt. It independently regenerates the domain and checks all 12,432 actual flat certificates, with source/public-code pins before and after. Its receipt establishes only this complete forced source through O8, not either large quiet table or an earlier opening.
