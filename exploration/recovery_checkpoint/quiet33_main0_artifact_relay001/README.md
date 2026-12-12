# Final quiet33 main_0 candidate artifact relay

This read-only relay recovers the unchanged final gzip from one completed candidate job whose full log is too large for the connector. It performs no candidate search, source replay, publication or Git ref update.

## Fixed authority

| Field | Exact value |
| --- | --- |
| Repository | vltanh/lean4-tic-tac-toe |
| Source run / attempt | 48959622353 / 1 |
| Source head | ca5f4e1035a1e90b63aef933835c6f62bf39add3 |
| Job | 150585555460, Bounded candidates (main_0) |
| Artifact | 16611201940, quiet33-candidates-main_0-48959622353-1 |
| ZIP bytes | 25,851,259 |
| ZIP SHA256 | 05c6c24ff0dc09b017253f0e25ebe52666f28b5e67d46fa7ab9e1529d8d17402 |
| Frozen producer driver blob | a3a5242de11b916928df6271f25cc80035398bc8 |
| Frozen producer workflow blob | 3eb3229a8e68cbe6a06f6740a3f87df7a0edf5df |
| Producer proposal blob | db1e811119d9ca95ebc08b2bf3dcdb720dec354a |

The source run, job and artifact must still match those exact API fields and successful status. The ZIP is streamed to a fresh temporary directory and its full length and SHA256 are checked. The read-only GitHub token is supplied only to the API origin and removed on HTTPS redirects; failures omit exception details that might contain signed URLs.

Only two exact ZIP members are read: `final/recovery.json.gz` and `final/summary.json`. Earlier round bundles, logs and `checkpoint.tar.gz` are ignored. No ZIP paths are extracted. Selected members have explicit size caps; gzip expansion is capped at 64 MiB.

## Candidate-only validation

The final bundle must have the producer's exact candidate format, frame main, job main_0, final label, original checkpoint 5279888b1570ea6da9961609257b2dcfebdc423f and no export error. The relay checks each of the four exported files' UTF-8 bytes and hashes, the restart lease hash and import cursor, complete journal prefixes, saved candidate/public-check labels, and exact summary equality including compressed and raw hashes.

The source's prepared-input pins are preserved as metadata. They are not re-executed or treated as a source receipt. Candidate coverage is a saved observation; this relay does not recompute coverage or verify certificates. A bounded successful job may stop before all eight rounds; the exact round count and budget-stop flag are retained. Any excluded partial journal suffix remains explicitly reported.

## Workflow and outputs

The workflow runs an inspection job followed by a dynamic matrix of byte-range jobs. Every job authenticates the same immutable artifact again. Each range job must reproduce the inspection manifest's exact SHA256 before it prints any payload.

Ranges are contiguous, nonempty and at most 393,216 compressed bytes each, with at most 64 jobs. Each range has byte offset, size, SHA256 and Git blob hash. The gzip is never recompressed. Base64 is printed in 16,384-character chunks, keeping each part log comfortably below 1 MiB. Only the final selected bundle is relayed.

Log records are:

- `QUIET33_FINAL_RELAY_MANIFEST`: shared manifest, complete compressed/raw/summary pins and candidate observations.
- `QUIET33_FINAL_RELAY_PART`: range identity and chunk count.
- `QUIET33_FINAL_RELAY_CHUNK`: one indexed base64 chunk.
- `QUIET33_FINAL_RELAY_DONE`: successful completion of that inspection or range.

For recovery, require one matching manifest across all completed jobs; order chunks within each part, strictly decode base64, validate each part hash and offset, concatenate all parts in offset order, then validate the full compressed pin. Decompress and validate the full raw pin before consuming the candidate bundle. Keep it candidate-only.

Inspection artifacts preserve the manifest, source summary and unchanged final gzip. Part artifacts preserve their shared manifest and exact part bytes. Always-run uploads contain only these selected outputs, never the full source ZIP or earlier rounds. The workflow has read-only contents/actions permissions, pinned actions, no stored credentials, 20-minute job limits and four concurrent range jobs. Exact driver/workflow push filters prevent result commits from relaunching it.

## Invocation

Run with Python 3.11 and a read-only GH_TOKEN, GITHUB_REPOSITORY, GITHUB_WORKSPACE and GITHUB_OUTPUT in the Actions environment:

```sh
python3 -B -u exploration/recovery_checkpoint/quiet33_main0_artifact_relay001/relay.py \
  --mode inspect --output "$RUNNER_TEMP/quiet33-main0-final-relay-inspect"

python3 -B -u exploration/recovery_checkpoint/quiet33_main0_artifact_relay001/relay.py \
  --mode part --index "$PART_INDEX" \
  --expected-manifest-sha256 "$INSPECTION_SHA256" \
  --output "$RUNNER_TEMP/quiet33-main0-final-relay-part"
```

Preparation and review do not imply that an artifact download or relay has already run.
