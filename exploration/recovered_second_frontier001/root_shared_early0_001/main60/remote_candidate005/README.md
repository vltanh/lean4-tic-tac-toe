# Main60 continuation005 after the snapshot regression

This candidate-only retry uses the privately reviewed bounded snapshot writer.
No completed source, strategy, or game-value claim is made.

## Exact prerequisites

Three separate reconstruction stages remain explicit:

| Stage | Original records | Attempt records | Required candidate coverage |
| --- | ---: | ---: | ---: |
| Frozen003 baseline | 15,137 | 8,854 | exactly 6,672,833 |
| Frozen004 union | 27,639 | 23,890 | exactly 7,039,343 |
| New005 extended union | 28,284 | 24,733 | freshly recomputed, at least 7,039,343 |

The first two stages invoke their unchanged code and input authorities.
The third stage consumes every extended original record in a fresh interpreter,
checks the exact native/Python flag census, performs the same three actual
public-witness smoke checks, and installs its report only after runtime and
input restoration. No bitmap, selector, worker lease or import cursor is copied.

The extended seed is the exact frozen004 concatenation followed by recovered
axis0 and axis1 suffixes from the failed004 run. Both suffixes remain useful
because certificate admission and journal fsync occurred before snapshot
failure. Their 645 originals are allocation-distinct from each other and from
the old seed. All 843 additional attempt occurrences are preserved as scheduling
hints; repeated boards/replies are not collapsed or treated as valid defenses.

The complete extended journals have these pins:

- Positive: 9,053,192 bytes, 28,284 records,
  bf4539453b4c44b218ce04148d671290bfdcdd6512d56e45683d56605a64cf70.
- Attempts: 10,384,511 bytes, 24,733 records,
  3c29c9ab949727fe0d154099853805cfb063b3693762e5932c4a98e4f99a650f.

The new union coverage is not obtained by adding old profile counts.

## Memory fix and historical diagnostic

The complete regression ran in Actions run 48973675842, job 150630027268, at checkpoint 059.
All 28,640,980 selector bytes matched the frozen Coverage.copy() output.
The bounded scalar scan took 4.349 seconds, and all eight live-chunk measurements
were 106,636 KiB. A fresh zero-query private worker rebuilt the same 7,039,343
candidates and saved a valid snapshot at 212,912 KiB. The cap remains 240 MiB.

This retry pins those exact completed reports and the full six-member
diagnostic envelope committed at checkpoint 060. It rechecks every executable/data input.
The three generated prerequisite reports are checked against their exact
archived bytes, because their fresh operational RSS metadata can differ on
another runner. Current prerequisite reports separately pass the unchanged
strict baseline/union gates. The historical memory result is never relabelled
as freshly replayed by this retry.

The finder, native coverage kernel, marking adapter, public acceptance and
runtime code stay unchanged. The private worker_snapshot_v4.py and its
snapshot_stream001.py helper are the exact bytes that passed the regression.
Both enter the fresh worker input lease. Its snapshot still validates every
token, count, excluded win and byte; it checks RSS while 64 KiB chunks are live.
The final independent whole-source cold gate remains mandatory.

## Bounded profiles

Each fresh runner has its own output, input lease and lock. The axis1 profile
uses axes [1,0,2] with seed 669000; axis0 uses [0,1,2] with seed 679000.
The round number is added to its seed. Reply ranking remains the frozen
worker's frequency/attempt policy.

Each profile permits up to 16 separate passes under a 4,200-second search
supervisor budget. A pass retains the 600-second reconstruction allowance,
170-second search allowance, 1,024-query cap, 1-second native query bound,
growth 8, options 256, 300,000 local calls and kind all. The supervisor preserves
the existing 900-second child timeout and 990-second remaining-budget reserve.
The managed process group and deferred-signal cleanup are imported unchanged
from the reviewed 003 helper; no worker can keep writing while export takes
the writer lock.

The workflow runs the following modes in order, each in a fresh process:

    python3 -B -u continuation.py termination-preflight
    python3 -B -u continuation.py prepare
    python3 -B -u continuation.py baseline
    python3 -B -u continuation.py base-union
    python3 -B -u continuation.py seed
    python3 -B -u continuation.py union
    python3 -B -u continuation.py run --profile axis1 --rounds 16 --budget-seconds 4200
    python3 -B -u continuation.py export --emit

Use the repository-relative package path when invoking from the repository root.
The workflow supplies it and substitutes the selected profile.

## Durable output

Every new accepted original retains the same fresh actual/public checks,
fsynced positive journal and native nonce commit. Bounded misses remain UNKNOWN.
The completed finite/source packages are untouched.

Final-only stdout carries the new positive suffix, new attempt suffix and a
compact observation. The observation includes the authenticated latest report,
preflight/run metadata, and at most 64 KiB from the last worker log, with its full
size/hash and an explicit tail label. A log tail is diagnostic text, not a
certificate. Full journals, exact snapshot bytes, all worker logs and authority
files remain in the artifact. Interrupted final JSON lines are exported
separately and cannot become accepted records.

There is no automatic source publication or Git-ref mutation. The recovered
memory reports authorize this operational candidate path; they do not establish
a completed main60 source.
