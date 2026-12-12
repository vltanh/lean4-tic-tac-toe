# Combined opening selector: 283 third roots

The exact union contains **283 completed third-move positions** in the frame
`X3` contains `1`, `O2={33,62}`. It preserves the **45,806 completed fourth
roots** of `opening_frontier_union` and the **41,821 completed fifth roots**
of the earlier main source. The two frozen input selectors are unchanged.

These counts concern the stated opening frames. They do not solve an entire
first-move class or the empty-board game. Complete ordinary source policies
are explicit, byte-bound premises; their eventual permanent defenses or O
wins occur by O10. This selector adds no new finite game certificate and no
Lean bridge from those source certificates to the full game.

## Exact union and actual replies

The input selectors overlap in 258 third roots:

\[
274+267-258=283.
\]

The 274 entries from `opening_frontier_union` retain priority and play O3=91.
Eight additional entries play O3=4, and one plays O3=0. These are different
legal continuations of the same physical post-X3 domain; restricting every
entry to O3=91 would omit them.

| Additional X3 roots | Actual O3 | Complete source |
|---|---:|---|
| `{1,3,123}`, `{1,9,105}`, `{1,29,45}` | 4 | Transported `two_round_121` |
| `{1,8,16}`, `{1,28,76}`, `{1,34,94}` | 4 | Move-order commutation, with `early124_121` for X4=91 |
| `{1,37,91}`, `{1,57,91}` | 4 | Transported `early91` and `early91_exception` |
| `{1,4,120}` | 0 | `endpoint_third_bypass` |

The physical post-X3 domain has `choose(122,2)=7,381` possible sets. Every
selected third root has 119 legal X4 moves, giving **33,677 actual fourth
bindings**. The nine additions account for 1,071 of them:

| Source binding | Count |
|---|---:|
| Unchanged fourth source after O3/O4 commutation | 354 |
| `early124_121` exceptional fourth entry | 3 |
| `two_round_121` fourth entry | 357 |
| `early91` fourth entry | 236 |
| `early91_exception` fourth entry | 2 |
| `endpoint_third_bypass` fourth entry | 119 |

The exact third-set SHA-256 is
`2129137db5c9af0b3a4c9ec36936aa1791a84c989b350571be84a0311a38144b`.
The unchanged fourth-set SHA-256 is
`601aaf5bac4c62b95f4053b0720037cf7e4e523cbf27ef95a1bfccdbdf57aa79`.

## Why the move-order shortcut is valid

For each of the three `early124_121` roots, play O3=4. If X4 is not 91,
the old fourth source would have reached the same X set after O3=91 and
would answer O4=4. Play actual O4=91 instead. Both histories then have
exactly

`O4={4,33,62,91}`

and the same X4. Neither history can end in an X win before this state,
because X has only four marks. The future game therefore has the identical
occupied sets, turn, and available moves. `retime_fourth_answer` returns
the original inner continuation **by object identity**; it does not edit
private policy fields or rewrite a historical reply stored in that state.

The remaining X4=91 move enters the complete `early124_121` source under a
checked carrier-preserving permutation. The other six added third roots
use their already published source directly or through such a permutation.
The source X/O sets are checked after transport; no invented earlier move
history is used to initialize a source.

## Replay and interfaces

From the repository root:

```sh
python3 ordinary-5x5x5/strategy_extensions/opening_complete_union.py
```

Python and Node.js are required. The gate first runs the frozen
`early_third_bypass.cjs` reconstruction, including its 410-file source pin
check and all 31,773 original third-to-fourth bindings. It independently
reconstructs `opening_frontier_union`, checks the exact overlap, and checks
all 33,677 selected fourth bindings in the new union. The source manifests
and input selector files are rechecked before return.

The added runtime checks execute all 357 public `two_round_121` O4 calls
and all 351 public `early124_121` O5 calls following the three exceptional
entries. They check all 354 unchanged retimed states, all 238 early91 source
contracts, and all 119 endpoint controller bindings. The complete endpoint
controller's fresh source replay remains the separately pinned
`endpoint_third_bypass_replay.json`; this small union gate does not rerun it.

The public interface is:

- `Family.third_entry(x3)` returns the actual O3 and source state.
- `Family.third_child_source(x3, move)` returns a fresh exact fourth binding.
- `Family.retime_fourth_answer(x3, move, answer)` preserves the supplied
  original continuation while changing only the exposed O4 reply.
- `advance(node, move, family, ...)` invokes the existing public callbacks
  when available. The endpoint route requires a fully checked
  `endpoint_third_bypass.Family`, and existing frontier requirements remain
  unchanged.

The old early91 packages contain complete independently replayable proofs
but have no `strategy.py` callback. Their exact source entry is returned,
and a further call raises `MissingSourcePolicy` explicitly. A permanent
component handoff is terminal at this selector API. Thus this is a complete
**source-entry selector**, not an exported default player implementing every
old source policy. Returned metadata is copied so a caller cannot mutate
cached entries.

## Remaining nearest entries

The fixed-O3=91 frontier still has its original 474 one-child gaps. Five
of those third roots are now complete using alternate replies: the three
early124 roots, `{1,3,123}`, and `{1,4,120}`. Removing these already solved
third roots leaves **469 unresolved nearest entries**: 453 with a missing
fourth child at 4 and 16 with a missing fourth child at 120.

This does not assert that their missing fourth children are complete in the
old O3=91 frame. It distinguishes completing an earlier position by choosing
a different O move from completing that particular later position.
