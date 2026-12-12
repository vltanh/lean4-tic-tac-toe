# Focused continuation for 17 shared91 H8 boards

This package continues the exact 64-parent candidate repair from Actions run 48957228465, attempt 1. Its final pass008 contains 54 complete candidate parents and 17 unresolved H8 bindings across ten parents. These candidate books have not passed the independent whole-source cold gate.

The frozen repair driver, engine, source checker and public primitives are unchanged. This package adds only authenticated restoration and a bounded search schedule.

## Authenticated starting point

Checkpoint ca5f4e1035a1e90b63aef933835c6f62bf39add3 contains the complete 546-file recovery bundle from checkpoint047, its exact final report and missing-board list, and the prior attempted-reply map in progress048/shadow_remaining17_tried.json.

restore.py checks the compressed and raw bundle hashes, every member, all five frozen code files, all 64 final root pins, the candidate catalog and exact 17-board list before writing any member. Existing files must already have identical bytes. Paths cannot escape the repository or traverse symlinks.

The old positive and attempt journals are preserved as historical bytes. The old preflight was not exported, so it is not reused. The workflow invokes the unchanged driver with the restored final report, creates a fresh preflight and output directory, and starts a new input lease. No old journal is relabelled under that lease.

The unresolved parent-to-X8 bindings are:

| Parent index | X8 arrivals |
| --- | --- |
| 64 | 83, 87 |
| 704 | 87, 95 |
| 1093 | 83 |
| 1099 | 94 |
| 1104 | 26, 73, 83 |
| 1161 | 83, 89, 98 |
| 3044 | 75, 87 |
| 3058 | 87 |
| 4248 | 87 |
| 4322 | 87 |

All 17 physical boards are distinct. An independent JavaScript line census found no current X four or quiet fork in these boards. This is geometry only, not a certificate.

## Bounded profiles

The first two historical passes tried reply41 followed mostly by81, with a few83/115 exceptions. The fresh preferred order begins 43,20,90,92,94,104,120. The first six legal choices for every unresolved board are absent from that board's historical attempted replies; an occupied94 is skipped.

The unchanged driver tries one native reply per unresolved board during each stopped pass. Its new attempt journal rotates to the next legal reply on the following pass. Same-O geometry hints may close a board first, but every accepted actual certificate is checked by the public checker.

| Pass | First axis order | Growth | Option limit | Seconds per query |
| --- | --- | ---: | ---: | ---: |
| 1 | 2,0,1 | 32 | 512 | 4 |
| 2 | 0,1,2 | 64 | 512 | 4 |
| 3 | 1,2,0 | 128 | 512 | 5 |
| 4 | 2,1,0 | 64 | 1024 | 5 |
| 5 | 0,2,1 | 128 | 512 | 5 |
| 6 | 1,0,2 | 128 | 1024 | 5 |

Each pass permits at most 170 seconds of search, 600 seconds of fresh journal reconstruction, 64 native queries, 750,000 local calls per native search profile and 400,000 packing nodes per query. These remain within the unchanged driver's parameter bounds. Each process also has an outer timeout; later passes stop after an operational failure. UNKNOWN results remain UNKNOWN.

The workflow uses one isolated job with a 120-minute ceiling. Pinned Actions and contents:read are used; triggers cover only the workflow and this package's code/configuration/manifest.

## Acceptance and preservation

The inherited driver regenerates the exact main24 root domain, actual forced O7 replies and all 111 children of every selected parent. Previously complete parent payloads must remain identical. Nested payloads remain intact.

Imported baseline leaves are candidate hints. New and resumed H8 certificates receive fresh actual public checking before fsynced admission. No ordinary or virtual OWIN shortcut is introduced. The eventual source must still satisfy its pure continuation contract.

The fresh preflight is stored inside the new candidate output so it is included in every full recovery export. The output also contains the new restoration report, configuration and launch manifest. The locked final export retains all complete and incomplete books, UNKNOWN children, positive/attempt journals and interrupted suffixes as deterministic gzip/base64 plus an artifact. An unconditional raw artifact preserves partial output if an earlier step fails.

A successful search job or a zero-UNKNOWN candidate catalog is not a completed source receipt. The independent cold source gate must replay the resulting finite terminals before any source-complete claim.

## Local commands on a restored checkout

The workflow supplies all pinned paths and parameters. Manual use must create a new output under recovery_four_books001/runs and run the unchanged driver's prepare and preflight commands before run. Use the exact restored pass008 report as --source-report, and retain the fresh preflight inside that output.

This package was authored and statically checked while the native workspace was unavailable. Python preparation, compilation, preflight and bounded queries remain mandatory at execution time.
