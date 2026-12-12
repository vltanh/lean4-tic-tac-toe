# Read-only main24 candidate artifact observer

This observer recovers the latest candidate reports and small metadata from two
completed, pinned Actions artifacts. It performs no source import, native
certificate check, discovery, candidate propagation or proof replay. Reported
coverage stays candidate-only; the two profiles' coverage is not combined.

## Immutable source

Both artifacts come from run48959622381, attempt1, at commit
`ca5f4e1035a1e90b63aef933835c6f62bf39add3`.

| Profile | Completed job | Artifact | ZIP bytes | ZIP SHA256 |
| --- | --- | --- | ---: | --- |
| reply41_axis1 | 150585688460 | 16611042607 | 472358242 | c0be5f90c0dc63dfab6da9570f4e2a25aaab169f2430e6474c9a5845cb6e12de |
| reply43_axis2 | 150585688493 | 16611082906 | 468621697 | 5c16ef178bb8b69575ad424717c515ac1548803e79b866ed12b4a18cda8f422b |

The API run, exact successful job and artifact identity are checked before the
whole ZIP is downloaded and SHA256 authenticated. Read-only token handling and
HTTPS redirect stripping are copied unchanged from the reviewed canonical
artifact relay. ZIP paths are read without extraction or execution.

## Selected bytes

Each observation includes these original, unchanged artifact members:

- `candidate/latest.json` and `candidate/inputs.json`.
- The exactly referenced snapshot's `manifest.json` and `report.json`.
- `authority.json`, `seed_receipt.json` and `run_status.json`, together with
  their identical `continuation_export/` copies.
- `continuation_export/manifest.json` and `bounded.tail.log`.
- `bounded_export/manifest.json`.

The snapshot path must be inside that exact run/profile's candidate snapshot
directory. Every one of its four manifest members is stream-hashed, including
the table, coverage array and classification bytes. Those three payloads are
not parsed as proof inputs, copied into the observation, or used to recompute
coverage. The saved positive/attempt journals are also stream-hashed against
the wrapper export; their records are not replayed.

The observer checks the historical-preflight label, exact34-pin authority
shape, unchanged wrapper identity, 4,077-record seed pin, exit0/restored-pin
status, original/attempt record counts already recovered by root, and exact
metadata-copy equality. These are integrity checks on a saved candidate run.
They do not substitute for a cold source gate.

## Workflow and output

The reviewed workflow has two independent jobs, one per profile. It uses only
`contents: read` and `actions: read`, pinned Actions, Python3.11, fresh output
directories and30-minute job limits. Push triggers cover only its workflow and
observer script. No existing candidate/proof code is edited.

`SHARED91_OBSERVER_REPORT` prints the latest reported coverage, remaining
counts by the original numeric flag, retained-original count, seed/new record
counts and all selected byte pins. It explicitly says no coverage was
recomputed and no source was completed here.

The selected metadata is also emitted losslessly as gzip+base64 under
`SHARED91_OBSERVER_ARCHIVE` / `SHARED91_OBSERVER_CHUNK`. Require the final
`SHARED91_OBSERVER_DONE`, collect every chunk exactly once in index order,
decode base64, verify the compressed pin, then decompress and verify the raw
pin. Each embedded file retains its exact original path, bytes and hash.

The compressed observation is capped at524,288 bytes so each job log stays
bounded. The full ~470 MB source ZIP is excluded from new artifact uploads;
only the compact report, export manifest and metadata bundle are retained.
Failures preserve available diagnostics but make no complete-observation claim.

Root controls installation, workflow launch and all refs. This package's static
preparation did not download either ZIP or rerun any candidate/proof logic.
