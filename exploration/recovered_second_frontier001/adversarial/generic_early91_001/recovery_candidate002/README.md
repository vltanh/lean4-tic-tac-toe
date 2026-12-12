# Main24 candidate continuation from two saved original journals

This package continues discovery only. It does not prove a complete source or
strategy. The four reviewed files in sibling recovery_candidate001 remain
byte-identical.

## Exact starting data

The only baseline is authenticated pass048 from checkpoint041: 17,283 original
rows. The continuation adds the two immutable checkpoint044 positive journals,
in axis0-then-axis1 order:

| Journal | Records | Bytes | SHA256 |
| --- | ---: | ---: | --- |
| main24_axis0_positive001.jsonl | 1,868 | 596,855 | c1b3fb8281ac5b7f872f609d06be8ce0578f77429ea7a7fa062168fdce769b0c |
| main24_axis1_positive001.jsonl | 2,209 | 705,638 | ce398ad6323a6dfa4ecaf45441c842b9a8cef08c51cfdd63e3e89a3838debdb9 |

Their exact concatenation has 4,077 distinct rows, 1,302,493 bytes and SHA256
515b8473913ed6e15d2d1d123edb65ee16f9b8f205c07475a3cf13dd7f69732f.
The wrapper also checks every recorded witness's exact colex index, frame,
occupied sets and row format. This structural check does not replay local
games or establish union coverage.

The preflight is the original successful report from commit
c17c8c6ae76d26d4b8faf058810dad208aca775e, job 150562802772. Its SHA256 is
e727ee9b373ad6d45f9e9cb324e35e56c0906616d076648dde250cdf5cf36914.
It is explicitly labelled historical. Every job runs the unchanged authenticated
prepare and rechecks all 34 current input pins. The first job transfers a hashed,
same-commit authority record; each discovery job independently reproduces it.
No new full candidate preflight is claimed.

Each fresh output starts with only the exact positive.jsonl seed. Old selector
arrays, saved coverage and old attempt history are not copied into it. The
unchanged worker creates its own lease and reconstructs all baseline and seeded
original rows from empty native coverage before searching. Saved rows remain
candidate hints; the eventual independent source gate must replay every
retained certificate.

## Two bounded profiles

| Profile | Initial seed | Axis order | First preferred replies |
| --- | ---: | --- | --- |
| reply43_axis2 | 43101 | 2,0,1 | 43,83,81,41,119,40,87,120 |
| reply41_axis1 | 41101 | 1,0,2 | 41,81,43,83,87,119,4,120 |

Both use the identical seed pool and six quiet-only rounds. The frozen CLI
receives 1,024-query caps, 0.75 seconds/query, 128 options, growth 0 and 500,000 local
calls. Each round keeps the existing 600-second reconstruction and 170-second
search bounds. The unchanged supervisor caps each worker at 900 seconds; the
new wrapper caps the whole supervisor at 5,700 seconds. Each matrix job has a
120-minute limit.

The wrapper uses the reviewed managed-process and deferred-signal boundary.
It stops the whole owned group even when its leader has exited. Before any
preparation or discovery, small operational tests check interruption during
process registration and waiting, plus an inherited worker surviving its
leader. All managed writers stop before journal export. These are process
cleanup tests, not new game/source checks.

The workflow has read-only repository permission and pinned checkout,
setup-python and upload-artifact actions. Its trigger lists only the workflow
and continuation.py, so result/review commits do not restart discovery.

## Recovery outputs

The seed receipt records exact source-journal hashes, concatenation order,
historical preflight authority and selected profile. Artifacts retain the
frozen supervisor's archive, raw journals including partial last lines,
manifests, logs and seed/authority records.

Lossless gzip+base64 log chunks distinguish:

- all saved originals, including the 4,077 seed records;
- new original records after that exact seed prefix;
- new attempt history.

The frozen supervisor's legacy new_original_records label includes the saved
seed; the wrapper's separate new_original_records count removes it. UNKNOWN
attempts are search history, never losing certificates. Partial last records
stay in raw artifacts and are omitted from complete-line text exports.

An always-run export step executes only after the continuation's SHA check
passes. Artifact upload remains unconditional. Repeated export verifies the
existing manifest without printing the same large journal chunks again.

No source-proof files, previous completed receipts, namespace initializers or
Git refs are changed by this package. No native execution or completed-source
claim was made while preparing these files.
