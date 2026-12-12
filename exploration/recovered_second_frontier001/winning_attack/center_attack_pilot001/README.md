# Bounded central-X ordinary attack pilot

This is an isolated positive-only search for the ordinary 5 x 5 x 5 game after X opens at cell 62. No opening result is claimed by this delivery. The Python preflight and searches must run before any result is reported.

## Why this is a separate constructive target

The repository evidence at commit 5279888b1570ea6da9961609257b2dcfebdc423f does not exhaust unrestricted central-opening attacks. It contains a defense through X11, a defense against completed-core-only attacks, and a defense against maximum-potential X openings. Those statements have different scopes. The checked counterplay against a fixed greedy O policy wins on X27, but is not a strategy against arbitrary O. See repository_assessment.json and its exact primary-file pins.

A winning strategy from X62 would establish an X win from the empty board without completing every defensive first-move class. This requires a positive strategy against every first O reply.

The independently regenerated geometry records 109 winning lines and 192 explicit line-preserving permutations. The five first-O representatives and exact X2 stabilizer tasks are:

| First O | O orbit size | Stabilizer size | X2 representatives |
| --- | ---: | ---: | ---: |
| 0 | 16 | 12 | 22 |
| 1 | 48 | 4 | 46 |
| 2 | 24 | 8 | 31 |
| 7 | 24 | 8 | 26 |
| 12 | 12 | 16 | 22 |

geometry.json includes a concrete permutation witness for every omitted O1 and X2 cell. Counts alone are never used to justify an omitted reply.

## Search and proof boundary

search.py is selective at X turns. It orders moves by live-line scores, ordinary O threats and 72 adjacent-edge templates from the two-core decomposition. At an unforced O turn it checks every legal reply. It may compress replies only with an independently checked ordinary immediate-win, two-tip fork or forced-block lemma.

Actual X and O wins both matter. In particular, a proposed X fork is rejected if O can win first. Completed games cannot continue, and a full board without a win is not a positive leaf.

Each node contains the exact physical X/O masks, one legal X move and one of:

- win: that move completes an X line;
- fork: two distinct free winning cells remain and no O move wins first;
- force: every O reply except the specified block loses immediately, and the blocked child is proved;
- branch: every legal O reply has an exact child board and positive proof.

verify.py imports no search module. It regenerates all 109 lines, checks node hashes, rejects missing/cyclic/wrong-board children and verifies every retained node. Proof nodes are checked before fsynced journal admission. The search may save a useful late-board lemma even when no opening root is proved; such a lemma is labelled by its exact board.

Every time, depth, node, journal or beam limit returns UNKNOWN. No negative game value is exported. An UNKNOWN attempt cursor is only a scheduling cursor and is never a mathematical premise.

The DAG shapes match the existing OrdinaryMoves, OrdinaryAcross and OrdinaryNode theorem interfaces. This pilot does not yet emit Lean terms. A positive external-checker result and a completed Lean certificate must be reported separately.

## Bounded execution

The Actions workflow has five independent jobs, one for each first-O representative. Each job:

1. authenticates the proposal, all six executable/data files and twelve primary basis files;
2. compiles Python syntax without importing the candidate code;
3. runs mandatory independent geometry, ordinary-terminal, full 108-O-reply branching, malformed-proof and journal-recovery regressions;
4. runs at most 900 seconds of search, with at most 20 seconds and 50,000 visits per root attempt;
5. replays any proof snapshot in a fresh checker process;
6. exports exact raw output files and journals, including interrupted tails.

Root horizons are absolute X moves 12, 18, 27 and 40. The pilot is not restricted to the known insufficient eleven-X horizon. At most 2,500 proof nodes and 8 MiB of positive journal are retained per job. The search process has a 512 MiB address-space cap. A hard workflow timeout remains a resource limit, not a loss.

The O0 job first attempts a few exact late positions from the checked greedy-counterplay trace. These are useful tactical/persistence regressions and possible local lemmas, not alternative opening certificates.

The workflow uses pinned Actions, contents:read, no checkout credentials and narrow exact code/manifest triggers. Result files do not retrigger it. There are no ref, PR or publication writes.

## Commands and restart

Run from a repository checkout after installing these files. Replace MANIFEST_SHA with the exact proposal_manifest.json SHA256 listed in delivery.json.

~~~sh
python3 -B -u preflight.py --manifest-sha256 MANIFEST_SHA --report /path/to/new-preflight.json
python3 -B -u driver.py run --manifest-sha256 MANIFEST_SHA \
  --output /path/to/repository/_center_attack_runs/manual/o0 \
  --preflight /path/to/new-preflight.json --o 0 \
  --seconds 900 --attempt-seconds 20 --nodes 50000 --seed 62001
~~~

driver.py uses one exclusive writer lock per output directory. To resume, restore the entire exact output folder, rerun the authenticated preflight and add --resume with the same O representative and input pins. Every complete positive record is independently replayed. A torn suffix is saved separately and removed only after all complete records pass. Partial attempts are preserved separately. Changing the seed creates a new scheduling plan without changing the proof rules.

Independent replay:

~~~sh
python3 -B verify.py --proof /path/to/proof.json --report /path/to/new-check.json
~~~

Only if all five exact root proofs independently pass may an aggregate be attempted:

~~~sh
python3 -B verify.py --aggregate /path/o0/proof.json /path/o1/proof.json \
  /path/o2/proof.json /path/o7/proof.json /path/o12/proof.json \
  --geometry geometry.json --report /path/to/new-aggregate.json
~~~

That is an external Python proof check, not a Lean replay. Preserve the five input hashes, the geometry hash and the checker bytes with any aggregate report before claiming a completed result.

## Recoverable output

Every admitted proof node is an exact JSONL record. Incremental gzip/base64 log envelopes contain new complete positive records and exact offset/prefix metadata. The final envelope contains every owned output file, including attempts, plans, proof snapshots, independent reports and interrupted suffixes. A workflow-owned raw fallback acquires the writer lock and runs only after successful code authentication. It makes no mathematical claim about raw files.

A completed envelope has CENTER_ATTACK_BUNDLE_BEGIN, ordered CENTER_ATTACK_BUNDLE_CHUNK records and CENTER_ATTACK_BUNDLE_END with the uncompressed JSON digest. Verify compressed and uncompressed lengths/hashes and each member hash before restoring. Raw recovery is not admission: the resumed search/checker must replay complete proof records.

The artifact upload is unconditional. No installed source dataset, defensive receipt or public proof input is modified.
