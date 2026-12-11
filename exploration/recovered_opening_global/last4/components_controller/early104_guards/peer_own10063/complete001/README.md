# Two quiet own100 ghost63 repairs

The catalog completes exactly two previously unresolved H8 positions of the
`own100_63` pair source. The common base is X6 `{0,1,4,63,100,104}` and the
before-O8 set is `{3,20,33,62,91,93,123}`.

| Colex index | Two added X cells | Actual O8 | Pure H9 leaves |
| --- | --- | --- | --- |
| 1531 | 52, 61 | 124 | 109 |
| 6207 | 114, 124 | 52 | 109 |

Each catalog entry is `{reply, node}`, where the node is the exact equal-turn
X8/O8 position with a complete 109-entry response book. Every leaf is a flat
`[axis, five_masks]` certificate. There is one remaining finite response after
O8, and the permanent pure policy is reached by O9. No virtual O win is used
as a terminal shortcut.

## Independent gate

`../verify.py` uses only the published literal proof primitives and bounded
`last4_fibers.fiber_runtime`. It independently reconstructs the 109 board
lines, both colex indices, every legal X9 insertion and the exact resulting
X/O sets. It checks forced replies and freshly replays every local game and
crossing matching on all 218 terminal certificates. The completed receipt
pins all code/data inputs and restores verifier state after the run.

Replay from the repository root:

```sh
python3 -B exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_own10063/verify.py --catalog exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_own10063/complete001/catalog.json --report exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_own10063/complete001/verified.json
```

The integration package must explicitly register these two quiet late
indices and replay its complete pair/interface gate. This catalog does not
claim completion of the full 6,216-position pair source, either early104
frame, or an earlier opening. Discovery misses remain UNKNOWN; the complete
claim here comes only from the fresh exhaustive terminal replay.
