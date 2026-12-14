# Seven fifth-move proofs and fourteen earlier continuations

The [seven-root controller](../seven_fifth_roots/README.md) adds seven
complete ordinary continuations to the [previous source union](main_prefix_reuse.md).
Every added fifth-move root has X containing `{1,120}` and
O4=`K={4,33,62,91}`. The union now contains **34,649 fifth-move roots**.
Every later legal X choice leads to an O win or a permanent defensive
certificate by **O10**.

The exact backward census gives **35,014 complete fourth-move roots**
containing 1, with O3=`{33,62,91}` and 4 free. In each case play O4=4.
This extends the previous 35,000-root family by fourteen roots; the
empty-board outcome and the rest of this opening remain open.

## New fifth-move sources

| Exact X5 | O5 | Source |
|---|---:|---|
| `{0,1,120,121,122}` | 24 | Row continuation |
| `{0,1,120,121,123}` | 24 | Row continuation |
| `{0,1,120,122,123}` | 24 | Row continuation |
| `{1,9,20,104,120}` | 0 | Outer interception |
| `{1,19,20,104,120}` | 0 | Outer interception |
| `{1,24,29,100,120}` | 0 | Reflected outer interception |
| `{1,24,79,100,120}` | 0 | Reflected outer interception |

The small package contains eight complete response books with 898 new
responses. Its independent replay checks each local game and a fresh
crossing matching, then all 90,965 actual X6/X7 histories. The published
`initial0_normal` and `normal_six` theorems supply the other continuations.
The gate binds their executable and data files by hash; it does not repeat
their large archive replays. Its full default replay passed in 106.579
seconds. No lost discovery table is a premise.

The prefix census independently regenerates all 109 winning lines and
checks 192 explicit line-preserving cell permutations. Twelve preserve K.
Applying all twelve to these seven sources and retaining X ownership of 1 and 120
adds exactly these same seven roots. They are disjoint from the previous
34,642-root union. This is a finite transport check, without a claim that
the generated permutations classify every possible board automorphism.

## Backward step

When X4 already owns 120, every one of its 117 legal fifth moves must
belong to the completed source union. Exactly **373** fourth-move roots
meet that condition, seven more than before.

When 120 is free, O4=4 threatens the actual line
`{4,33,62,91,120}`. If X cannot win immediately, it must play X5=120;
every other move loses to O5=120. Deleting 120 from the complete fifth
sources gives **34,641** safe fourth-move roots, seven more than before.
The census explicitly excludes exactly the eight axial fours obtained by
deleting a non-1 cell from either `{1,6,11,16,21}` or
`{1,26,51,76,101}`. It checks the no-immediate-X-win condition separately
for every retained parent.

| Complete fourth-move family | Roots | Legal X5 histories |
|---|---:|---:|
| 120 already owned | 373 | 43,641 completed source entries |
| 120 free | 34,641 | 4,018,356 actual O5 wins and 34,641 completed source entries |
| **Total** | **35,014** | **4,096,638** |

The counter argument has a conditional Lean proof in
[`PrefixCounter.lean`](../FiveCube/PrefixCounter.lean). The finite source
policies and this census remain external proofs; that lemma does not
formalize them.

## Exact frontier and replay

The main fifth-move domain has 273,819 roots. Exactly **239,170** remain
outside this union. Among fourth-move roots whose children are almost
all covered, these four still have the single missing fifth move X5=0:

```
{1,20,24,120}, {1,20,100,120},
{1,24,104,120}, {1,100,104,120}.
```

Other fourth-move roots can have many missing children. These four are
nearby obligations, not an exhaustive list of the game's open branches.
The original quiet-setup Python adapter remains unchanged.

From the repository root:

```sh
python3 -B ordinary-5x5x5/seven_fifth_roots/verify.py
node ordinary-5x5x5/strategy_extensions/main_prefix_seven.cjs
```

The second command reproduces [`main_prefix_seven.json`](main_prefix_seven.json).
It checks the exact source hashes, all source-set inclusions, every legal
child of the 373 all-child parents, and the counter preconditions for all
34,641 remaining parents. `buildSevenPrefixReuse()` exports the report,
the exact `fifthSource(points)` selector and the complete `fourthRoots`
list. Its baseline is the published source composition at commit
`a90bc66b138a01e3e8e064772d7149104f148b0b`; the seven new source proofs are
separately pinned by their manifest hash.
