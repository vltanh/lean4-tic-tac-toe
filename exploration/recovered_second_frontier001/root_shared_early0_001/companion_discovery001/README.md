# Bounded companion discovery

This run searches for pure certificates for the force30 endpoint positions,
its collision position, and then the larger force90 frame. Every output remains
a candidate. A separate complete source replay and the corresponding controller
proof are required before any source or opening claim.

## Exact targets

| Task | X already fixed | O before the next reply | Required reply or search |
| --- | --- | --- | --- |
| endpoint32 | 0,1,32,60,90,120 plus one variable | 4,30,31,33,62,91 | O34 |
| endpoint34 | 0,1,34,60,90,120 plus one variable | 4,30,31,33,62,91 | O32 |
| collision | 0,1,32,34,60,90,120 | 4,30,31,33,62,91 | Search a legal O7 reply |
| force90 | 0,1,60,120 plus three variables | 4,31,33,62,90,91 | Search a legal O7 reply |

Each endpoint frame has 113 colex roots. The one root owning the designated O
reply is excluded, leaving exactly 112 equal-cardinality post-O7 positions per
orientation. The collision is searched separately. The force90 frame has
246,905 raw roots; actual X wins, if any, are excluded by independent Python and
native classification. The discovery engine continues its policy after a
virtual O win; it does not use an O-win stopping rule.

These are explicit generic Frame instances. The historical b30 CLI's named
force90 frame also fixes X30 and is a different domain.

## Reused machinery

The worker imports the existing generic Frame/Coverage/Finder implementation
under b30/root_early0/h7_preemptive. The frozen inputs file pins every local
Python import, both C++ sources and their repository headers, this worker and
driver, and the 1,576-row force90 candidate pool committed at checkpoint127.

Donor rows are proposals. Endpoint proposals replace the final O set with the
exact designated O7 set. Collision proposals replace donor O90 by O30.
Occupied fixed cells are removed from local support masks. Every retained new
original must pass:

1. A current native crossing-matching probe at an actual newly covered witness.
2. The unchanged public local-game and matching checker at that witness.
3. A flushed original-row journal write followed by the native nonce commit.

A native search positive is additionally checked at its queried board. Resume
replays journal originals with fresh public checks and rebuilds candidate
coverage; saved coverage arrays are not inputs. Unknown results and failed
proposals are recorded explicitly.

## Budget

The serial plan is preparation, collision, endpoint pass1, endpoint pass2, and
force90. Each search process has a 170-second alarm, 210-second outer wall cap,
240-MiB process-group RSS cap and 512-MiB address-space cap. Preparation gets
120 seconds and 384-MiB RSS. The collision tries at most 24 varied legal replies
at up to 2 seconds each. Each other pass permits at most 128 queries, up to
1.5 seconds each. Finder uses 200,000 local calls, 128 options and 200,000 packing
nodes; the second endpoint pass also tries growth16. Imports get a 30-second
round-robin scheduling slice before Finder starts. Each exact public check has
a 3-second cap; a stopped check records UNKNOWN and admits no certificate. The
check timer restores only the remaining outer deadline, including on exceptions.
The parent stops and reaps
the entire process group before starting another pass.

Native UNKNOWN, a timeout or a memory stop is diagnostic only. A collision
remaining unknown needs a separately designed finite fallback; this harness
does not invent one or treat a failed search as a game result.

## Recoverable outputs

Each frame writes its exact identity, positive and attempt journals, current
candidate supports, unknown colex indices, and counts. The parent records the
run/head, every process outcome and its limits, and preserves at most 256 KiB of
each child log.

The final job log contains a COMPANION_DISCOVERY_BEGIN/CHUNK/END envelope. Its
gzip and decoded JSON byte counts and SHA256 hashes are explicit. The decoded
bundle contains at most 64 exact output files, each with a byte count, SHA256
and base64 content. Raw member bytes are capped at 8 MiB, gzip at 4 MiB and its
base64 text at 6 MiB. Any omitted oversized or temporary files are listed.
This is a diagnostic transport, never a completion receipt.

The ordinary artifact upload is an additional copy. Neither its existence nor
successful Actions status establishes source completeness.

## Validation before launch

The prelaunch review independently enumerates all 224 fixed endpoint boards
and the collision board: the endpoint boards have disjoint equal-cardinality
X/O sets, and none has an actual X win. Repository pins match checkpoint126,
with the candidate pool supplied by checkpoint127. The current workspace had
no native executor; the preparation process in Actions is the first Python/C++
execution of this harness.
