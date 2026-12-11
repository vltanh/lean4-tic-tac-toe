# Literal A: both-primary early93

Exact actual state after O6=91:
- X6: 0,1,4,41,83,93
- O6: 3,20,33,62,91,104

The standard book contains all113 legal X7 choices. Each has one legal O7 and a flat pure Maker-Breaker allocation. O7=43 is used112 times; X7=43 uses O7=31. No later book or O-win shortcut is used.

A fresh independent JavaScript replay regenerated all109 winning lines, checked all113 actual domains, five exact planar games per leaf, and all5650 crossing-line matching clones. It passed in6.499 seconds. Public Python replay is still required before integration. This is not a complete earlier-opening claim.

Run the standalone replay with Node:
```sh
node verify_A.cjs book_A.json
```

Candidate tools:
- profile_finder.js exposes OfflineSliceFinder(pool, seed, deadlineMs). Its candidates(xMask,oMask,growth) returns checked planar support hints. layer/local maps translate actual cells to slice cells.
- learned_packing.js exposes learnedPack({x,o,axis,profiles,milliseconds,nodes,seed}). profiles contains five arrays of25-bit masks. It filters occupied support cells, packs candidates using necessary Hall cuts, and checks exact crossing matching.
- The packer does not establish planar games itself. Every positive MUST pass an independent actual flat-certificate check. UNKNOWN means only a bounded miss or exhaustion of these supplied options.
- Profiles for one fixed final O and six fixed X marks can be reused across all legal seventh X marks by filtering supports containing the new X. The final actual matching and independent certificate replay are repeated for every accepted leaf.
- Failed augmentations learn a cut from the reached crossing lines: their full free-cell union must retain two distinct cells per line. Domain minima and branch propagation only prune candidate allocations. The positive-acceptance boundary remains the independent checker.

All artifacts were generated in pure V8 while the native workspace was offline. No repository refs, trees, or commits were changed. The mask pool is discovery-only and is not a proof premise of the replay.
