# Quiet33 candidate recovery

This is bounded discovery for two shared early33 H7 source domains. It does not issue a completed source receipt or establish an opening result.

| Frame | Fixed X | Before O6 | Raw H7 roots | Quiet | Single four | Quiet fork | Excluded X wins |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |
| main | 1, 33, 93 | 0, 4, 31, 62, 63, 124 | 7,160,245 | 7,154,975 | 5,223 | 36 | 11 |
| midpoint | 1, 33, 63, 93 | 0, 3, 24, 31, 62, 124 | 246,905 | 246,849 | 56 | 0 | 0 |

## Authenticated recovery scope

The driver extracts immutable research commit `5279888b1570ea6da9961609257b2dcfebdc423f` into a new directory outside its control checkout. The exact main60/quiet33 proof-code recovery bundle is Git blob `eecbe4f5da05ecc818a2595af2f0b8888bf459f9`, 100,258 bytes, SHA256 `7660d627f4576519837e837c5320899a6b3781d1461d471789b43eb6c25c3f36`. It became reachable in checkpoint042. Its historical manifest authenticates the restored source text; it contains no source data or completed receipt.

Checkpoint041 has no surviving shared-main or midpoint working snapshot in this namespace. The local pre-outage candidate totals and later journals are therefore not recovered or assumed. The following durable completed-source originals are used only as proposals or planar-mask hints:

- Main: 6,783 b30, 6,169 b123, and 5,659 b121 rows; 18,611 before deduplication.
- Midpoint: 1,045 b30, 1,037 b123, and 740 b121 rows; 2,822 before deduplication.
- Shared intercepted4: 7,088 changed-O6 proposals, cropped at the actual new fixed X and O sets.

All seven inputs supply mask hints. Old selectors, finite policies and receipts supply no acceptance premise. Every newly retained row receives actual public local-game and matching checks before the fsynced journal append and native nonce commit.

## Files and authority

`proposal_manifest.json` binds these exact driver, preparation, preflight, job, code-bundle, seed-inventory and documentation bytes. The workflow pins that manifest's Git blob. `prepare.py` verifies the immutable donor hashes and counted code substitutions before writing only its isolated candidate files. The engine and acceptance code are unchanged; degree-four and degree-three domain/kernel adaptations are separately recorded.

The preflight compiles the private engine/kernel, compares every native classification flag with the independent Python carrier construction, exercises actual admission, checks colex boundaries, and rejects five malformed restart cases. It emits a candidate preflight report, never a source receipt. These commands were prepared while the native workspace was unavailable; no new Python/native execution is claimed before Actions runs them.

## Bounded jobs

Four independent jobs use two search profiles per frame. Every job performs its own preflight. The growth-zero profile uses 256 options; the growth-eight profile uses 512. Seeds, axis order, preferred replies and the quiet/four/fork round schedule are in `jobs.json`. Search misses remain `UNKNOWN`.

Each job allows at most eight rounds, 170 seconds of search per round, a separate 600-second original-reconstruction allowance and a 900-second outer command cap. The driver has a 5,400-second total budget with export reserve. The workflow has a longer hard limit. Candidate coverage may be incomplete even when a job succeeds; the process success means its bounded tasks and exports completed without an execution error.

Example, with the exact proposal blob substituted:

```bash
python3 -B -u exploration/recovered_second_frontier001/winning_attack/shared_early33_001/recovery_candidate001/driver.py \
  --repository "$GITHUB_WORKSPACE/research" \
  --proposal-blob EXACT_PROPOSAL_BLOB \
  --work "$RUNNER_TEMP/quiet33-main_0" \
  --artifact "$GITHUB_WORKSPACE/quiet33-artifact-main_0" \
  --job main_0 --budget-seconds 5400
```

The output paths must be new and outside the control checkout. The driver never writes Git refs or canonical/public source inputs.

## Recovery and restart

After each stopped round and at final exit, the driver emits:

- `QUIET33_RECOVERY_BUNDLE`: compressed/uncompressed hashes and chunk count.
- `QUIET33_RECOVERY_CHUNK`: ordered 16 KiB base64 chunks of a deterministic gzip JSON envelope.
- A recovery artifact with the latest candidate snapshot, journals, code, preflight and logs.

The envelope carries complete positive/attempt journal lines, their input lease, and a hash-bound processed-import cursor. Interrupted partial lines are omitted and counted. A failed export also attempts an explicitly unvalidated raw backup. The workflow's independent final backup preserves raw journals if the driver is interrupted. An execution failure stays a failed job; a backup is not a successful search or proof receipt.

To resume a job, recover its exact `recovery.json.gz` from logs or artifact, anchor that immutable file in the control repository, and put its relative path, byte count and SHA256 in that job's `resume` field. Freeze a new proposal manifest and update the workflow's manifest blob. Preparation must reproduce the exact same frame/code/catalog pins. Only `inputs.json`, `positive.jsonl`, `attempts.jsonl` and `restart.json` are restored. Coverage is reconstructed from originals; saved selectors are never restored as an acceptance premise. A cursor cannot advance through an interrupted import.

An unvalidated raw backup requires a separate checked recovery step; it cannot be passed as a validated resume bundle. Any candidate completeness must later be checked by the independent complete-source gate, including every original local game, actual matching and any finite complement. No such gate or receipt is part of these jobs.
