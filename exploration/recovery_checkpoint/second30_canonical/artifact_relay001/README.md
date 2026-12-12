# Read-only relay for the completed canonical second30 artifact

This package copies exact compressed bytes from the saved Actions artifact. It
does not import a source provider, rerun a proof gate, change a Git ref, install a
public package, or make a new strategy claim.

## Pinned source

- Repository: `vltanh/lean4-tic-tac-toe`.
- Completed run: `48957228457`, attempt `1`.
- Run head: `b0e2c64be5a6921c3cdcffbdfc80ebdbce0a9fe8`.
- Artifact: `16610581743`, named
  `second30-canonical-continue-48957228457-1`.
- Exact ZIP: 123,055,997 bytes, SHA256
  `f7de0bc4ec5200955a502f18b21f23414e6c9bcbd1e49d9fed237b44570f8655`.
- Selected member: `text_bundle.json.gz`. The ZIP also contains
  `summary.json` and `second30_recovery.tar.gz`; the tar is never extracted.

The source run has 39 complete canonical gates: 31 fresh receipts from
run48951337010 were revalidated, and the eight remaining gates were replayed in
run48957228457. No historical research receipt was adopted. This relay retains
that provenance and does not describe all39 as replayed in one run.

## Workflow

Install `relay.py` at this package path and the reviewed workflow at
`.github/workflows/second30_artifact_relay.yml`. Root alone installs or launches
these files. Push triggers name only those two files, so later results and
reviews do not restart downloads.

The inspection job requires the API run to be successful at the exact head and
attempt, and requires the artifact's exact ID, name, size, digest and source run.
It downloads with a read-only Actions token, strips authentication on redirects,
requires HTTPS, hashes the entire ZIP, and reads the two selected members
without extracting paths. Neither signed URLs nor token-bearing errors are
printed.

The driver checks the bundle/ZIP summary agreement, 39/31+8 partition, all212
canonical file hashes, release proof-file closure, 39 completed receipt fields,
strict comparison flags, the sole early33 module mode, and embedded recovery
file hashes. These are artifact-integrity checks. The unchanged publication
guard remains responsible for validating the restored current public premises.

The inspection emits a deterministic manifest and matrix. There are at least16
parts. Each part contains at most524,288 compressed bytes, so its base64 log data
stays around700 KiB. Larger bundles automatically use more parts, up to128.
Every part job authenticates the entire same ZIP again and must reproduce the
inspection manifest's exact SHA256 before emitting its range. The workflows use
Python3.11, pinned Actions, `contents: read` and `actions: read`, at most four
concurrent part jobs, and20-minute per-job limits.

No candidate or proof code runs. The only commands after checkout/setup are the
relay checksum and this standard-library reader. No source archives are
replayed.

## Exact log recovery

For each part, require the final `SECOND30_RELAY_DONE` record, the same shared
manifest hash, and the declared `SECOND30_RELAY_PART` header. Collect every
`SECOND30_RELAY_CHUNK` exactly once in chunk-index order. Base64-decode the
concatenated chunk strings, then check the part's bytes/SHA256/Git-blob pin.

Sort the verified parts by byte offset. Require consecutive, nonoverlapping
ranges from offset0 through the full compressed length. Concatenate their raw
bytes without recompression. Check the full compressed pin, decompress gzip,
and check the full raw pin. The result is the original unchanged
`SECOND30-CONTINUATION-TEXT-BUNDLE-V1` bytes.

The manifest reports the actual raw size and whether it fits the frozen
publication guard's96 MiB limit. If GitHub connector payload limits require
storing the gzip as several Git blobs, retain the ordered parts and full hash;
do not transform the proof files or receipts.

Inspection artifacts preserve the manifest, source summary, release and selected
gzip. Part artifacts preserve the manifest and raw range. Uploads run after
failures as diagnostics; an incomplete part or missing success record is not a
complete relay. The123 MB ZIP is excluded from relay uploads.

## Limits

This package was prepared and statically reviewed while the native workspace was
offline. It does not claim that its own download or reconstruction has already
run. Final publication remains a separate root-controlled step after the
authenticated publication guard succeeds.
