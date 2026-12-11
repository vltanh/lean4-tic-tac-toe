# Last {0,1,4} third: bounded H6 pilot

This is discovery on 16 fixed sample boards in each of two frames. It does not complete either 6,555-position source, the earlier third, or the game.

For ghost 41, X6 contains {0,1,4,41} and O6 is {3,20,33,62,83,104}. For ghost 83, X6 contains {0,1,4,83} and O6 is {3,20,33,41,62,104}. The unchanged geometry generator and JSON specification define every sample. The Python driver independently reconstructs all 109 lines, the 6,555-state geometry for its selected frame, and the exact 16-sample list. Both frames have no X win, current four or quiet fork.

Run the two jobs separately from the repository root:

```sh
python3 -B -u exploration/last4_body_pilot/pilot.py --ghost 41 --seconds 170 --queries 32
python3 -B -u exploration/last4_body_pilot/pilot.py --ghost 83 --seconds 170 --queries 32
```

A short operational smoke uses `--seconds 20 --queries 2`. Repeating a command resumes that ghost's original journal and uses a new recorded seed. Outputs stay under `exploration/last4_body_pilot/results/`; an explicit `--destination` must also be below that directory.

The full-pass alarm starts before geometry, input loading and native compilation. Each pass permits at most 32 native calls, four seconds per call, with a 512 MiB address-space cap and a 240 MiB peak-RSS stopping target. Final checkpoint writes happen after the active-pass timer is disabled. Linux, Python3 with assertions, and a C++20 `g++` are required.

The driver reads the existing broad41/broad83 JSON originals as local-mask hints only. Additional repository-local JSON hints can be supplied with repeated `--mask-file` arguments; changing hints requires a new destination because resume inputs are hash-bound. No source success, coverage bitmap or saved matching is imported. The exact recovered finder files are copied into the output's private runtime directory from the restored source folder, or from the recovery archive if needed. Their bytes are checked against fixed hashes. Shared inputs are never rewritten.

Every retained original passes the public literal planar recurrence and a fresh crossing matching at its actual equal-turn X6/O6. Native positive candidates do not bypass that checker. A positive may be tested on other samples, with a fresh actual-board check for every retained witness. Native search exhaustion and budget interruptions remain UNKNOWN; invalid positive certificates are fatal errors.

A writer lease prevents concurrent use of one destination. Positive and attempt journals are flushed after each completed record; only a truncated final line is discarded on resume. Prior positives are freshly replayed before new queries. Every pass writes immutable `allocations.json`, `report.json` and a hash manifest under `passes/passNNNN/`; `latest.json` points to the last fully loaded journal snapshot. Preserve `inputs.json`, both journals, the pass directories and `latest.json` in remote artifacts. A killed pass can be resumed from those original records without using saved coverage.

Even when all 16 samples pass, reports retain `source_complete: false` and `ordinary_third_closed: false`. Early104, both-owned endpoints, and early outer setup interceptions remain separate obligations.
