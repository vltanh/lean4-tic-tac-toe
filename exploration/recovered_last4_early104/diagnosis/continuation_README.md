# Compressed early104 H8 continuation geometry

This is a complete tactical and binding census, not a source theorem. It keeps the original setup for both ghosts. For `g=63,123`, the fixed X subset is `{0,1,4,104,g}` and O6 is `{3,20,33,62,93,186-g}`.

Each frame has 6,441 H7 parents: 6,435 quiet and six single fours, with no X win, double four or quiet fork. The following partition covers every parent exactly once. The own100 replies are proposed grouping choices; the guard owner may replace them.

| Parent class | Actual O7 | H7 parents | Required distinct H8 boards | Ordered H7/H8 bindings |
|---|---:|---:|---:|---:|
| Quiet, 100 free | 100 | 6,322 | 234,134 | 701,742 |
| Owns100, 91 free | 91 | 112 | 6,216 | 12,432 |
| Owns100 and91 | 31 | 1 | 111 | 111 |
| Six current fours | Unique current hole | 6 | 666 | 666 |
| **Total per frame** | | **6,441** | **241,127** | **714,951** |

Each parent has exactly111 legal X8 arrivals. The nine resulting O7 sets are distinct, so the distinct-board total includes the occupied O set as well as X.

## Main reply100 source

The raw source is degree3 over113 variables, with 234,136 colex entries. Exactly two are unreachable X wins: the extra triples `{26,52,78}` and `{29,54,79}`. Every H7 predecessor of either triple is already forced and uses its hole instead of100.

The remaining 234,134 roots are all required:

- 233,416 quiet roots;
- 712 single-four roots, whose actual O8 is forced;
- six quiet-fork roots, each with three legal fork-preempting O8 cells. Cell26 preempts all six.

There are no double fours and no forced reply that leaves a tactical fork. After the forced O8, 685 roots have maximum live-X incidence2 and27 have incidence3. The 660 roots with one excluded forced H7 predecessor occur twice; the other233,474 occur three times. Forced and fork H8 roots remain source obligations; they are not silently filtered from the source table.

## Smaller groups

The own100/reply91 degree2 source contains6,216 required roots:6,197 quiet,15 single fours and four quiet forks. Every root occurs twice. The unique forced reply clears each current four without leaving a fork; cell52 preempts all four quiet forks.

The own100-and91/reply31 literal and each of the six original forced-H7 books have111 required H8 roots, all quiet. The original forced replies are26,29,52,54,78,79. The report includes the exact H7 parent indices/marks and every H8 forced/fork board.

## Source interface

A candidate implementation can expose the existing finite LocalBook interface:

1. `start(x6)` at the exact equal-turn H6 state returns a dispatcher with remaining2.
2. On X7, select one of the nine groups and make its actual O7. Return a grouped one-response policy with remaining1, keeping the exact X7/O7 state.
3. On X8, use that group's actual H8 selector to choose O8 and return a freshly verified pure certificate with remaining0.

This depth assumes every required H8 leaf obtains a flat certificate. Any H9 reserve needs an explicit larger depth and complete child domain; this census does not authorize a hidden extra turn.

`continuation_geometry.frame(ghost)`, `groups(frame)` and `raw_roots(group)` expose the exact domains. All indexing is colex. `continuation_geometry.json` includes parent membership, raw and reachable sizes, tactical classes, exclusions, predecessor multiplicities and binding digests.

Reproduce from the repository root:

```sh
python3 -B exploration/recovered_last4_early104/diagnosis/continuation_geometry.py --report /tmp/early104_continuation_geometry.json
```

The program independently constructs all109 lines two ways, enumerates every required root and parent/child binding, and checks every reported fork preemption. It imports no search engine, coverage bitmap or source policy. All certificates and completed-source receipts remain outstanding premises.
