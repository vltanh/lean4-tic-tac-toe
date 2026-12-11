# Selected104 finite pure sources

This package contains the exact 32 post-O7 positions listed in
`owned124_work/selected104_tasks.json`. Their common sets are

- fixed X: `{1,104,120,124}`, with the listed three additional marks;
- O7: `{0,20,33,41,62,83,91}`.

Completion is recorded by the independent `verified.json` receipt. These are
source policies only; this package makes no whole-fifth, third, or opening claim.

The final cold replay passed all 4,848 terminal checks in 110.285 seconds, with
peak RSS 96,716 KiB. All source and proof files were frozen for that replay.

## Policy representation

`catalog.json["entries"][str(task_index)]` is a standard finite node:

```text
{x: actual X, o: actual O,
 book: {next_X: [actual_O_reply, flat_certificate_or_child_node]},
 unknown: []}
```

Every initial node has all 111 legal X8 replies. A flat certificate has the form
`[slice_axis, [five support masks]]`. A nested node retains its exact actual X/O
sets and exhausts the next legal X moves. No `OWIN` marker is used: the policies
remain pure defensive policies even when a virtual O position contains a line.

The 3,552 ordered first responses use 3,528 distinct actual X8 boards. There are
3,516 quiet boards with flat O8 certificates and 12 single-four boards whose
forced O8 reply enters a complete 109-response O9 book. Thus 26 initial sources
have depth 1 and six have depth 2; all terminal certificates occur by O9.

## Independent verification

From the repository root:

```sh
python exploration/recovered_next_global/owned124_work/peer_special104/verify.py \
  --catalog exploration/recovered_next_global/owned124_work/peer_special104/complete002/catalog.json
```

The command without `--report` is read-only. To produce another receipt, pass a
fresh report path. The verifier independently regenerates the 109 board lines,
binds all 32 literal targets, exhausts every finite child domain, checks legal and
forced replies, and freshly checks every actual flat terminal using the public
local-game solver and crossing matching. Its receipt pins the data, proof code,
transitive primitive files, and their existing package initializers. Timings are
kept in `performance.json`, outside the deterministic proof receipt.

The gate covers 3,540 pure O8 terminal occurrences plus 1,308 pure O9 occurrences,
for 4,848 fresh terminal checks. No native discovery bitmap or saved matching is
a proof premise.

## Discovery provenance

The grouped H8 candidate pass found 3,516 quiet responses using 351 retained
original allocations. The 12 forced books used 1,304 exact move-order exchanges
from freshly checked H8 policies and four additional native positives. All of
those leaves are replayed again by the independent gate.

Earlier bounded flat-H7 probes were inconclusive. They imply no impossibility
claim; the delivered policies use the explicit finite continuations above.
