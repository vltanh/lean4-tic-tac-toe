# Four-board main60 H8 repair

This bounded candidate repair uses the exact batch 0 output from run
49033182951, job 150821770573. It preserves all 128 parent entries and all
14,202 existing child payloads. Only six missing aliases on four quiet actual
H8 boards may change.

| Actual X8 | Actual O7, before O8 | Parent index / X8 arrival |
|---|---|---|
| 0, 1, 5, 10, 11, 20, 50, 120 | 4, 15, 31, 33, 60, 62, 91 | 2459 / 50 |
| 0, 1, 10, 15, 17, 18, 20, 120 | 4, 5, 31, 33, 60, 62, 91 | 2817 / 18; 2908 / 17 |
| 0, 1, 5, 15, 18, 20, 118, 120 | 4, 10, 31, 33, 60, 62, 91 | 2903 / 118 |
| 0, 1, 5, 7, 12, 18, 24, 120 | 4, 6, 31, 33, 60, 62, 91 | 6478 / 7; 6480 / 5 |

The private geometry uses BASE={0,1,120} and O6={4,31,33,60,62,91}.
It independently derives 109 lines and all 5,223 single-four H7 parents.
There is no carrier exclusion. The original 128 selected roots have 14,208
quiet H8 bindings on 13,529 distinct boards.

The Finder engine and reply scheduler are copied byte for byte from the
reviewed batch19 repair. All existing masks are search hints only. Each
round freshly checks the 660 original siblings of the six affected parents,
then rechecks every resumed positive. A new native certificate must pass the
unchanged public checker on the exact actual X8/O8 sets. A native/public
disagreement fails the run. Every alias of a board is installed together,
after the positive is journaled and fsynced.

Three profiles retain the existing 170-second search, 600-second setup,
900-second process and 240 MiB live-runtime ceilings. Each profile permits at
most 128 starts and eight starts per board. Four boards therefore permit at
most 96 starts across all three profiles. Durable START records consume
their allowance even if interrupted; free replies do not repeat between
profiles. Limits and negative searches leave UNKNOWN. No H9 query, new
finite H8 child, full-pool reconstruction or selector reuse occurs.

The independent cold gate covers only newly completed parents among
2459, 2817, 2903, 2908, 6478 and 6480. It freshly checks all 111 actual H8
children of each, including every retained sibling, and runs two pure
continuations through a newly repaired slot to full-board DRAW. The old
122-parent receipt remains a separate historical record and supplies no
validity premise to this gate. If no new parent completes, no cold receipt
is emitted. This does not complete the main60 family or any opening.

Authority pins 36 input files plus itself. The 17 public inputs are checked
against immutable checkpoint 110; the eight seed/evidence files are exact
copies of the recovered source blobs. No source module is changed. The
preflight checks native compilation without queries, six actual certificates,
reply rotation, eight rejection cases, and normal/nested-exception restoration.

The 5,400-second driver stops and reaps each process group before locked
export. Original seed bytes, all candidate/partial policies, full journals,
torn suffixes and logs are retained. An incoherent interrupted snapshot is
exported as raw evidence with a validation error, never as a completed subset.
The gzip envelope has exact file/raw/compressed hashes and a marker written
only after its END line. Guarded fallback export and unconditional artifact
upload remain available.

Run and export commands, all pins and fixed limits are in `proposal.json`.
Root owns installation, Actions launch and Git refs. Preparation used static
review and a bounded independent JavaScript geometry census; no Python,
native Finder or certificate replay has yet run for this package.
