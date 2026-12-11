# Shared 1056/1058 pure H10 source

This release proves a complete 107-child pure response book at the exact equal-turn state

- X9 = {0,1,4,26,28,52,63,100,104}
- O9 = {3,20,33,62,76,78,91,93,123}.

It is entered at own100_63 index1056 after X9=28/O9=76, or index1058 after X9=26/O9=78. The verifier independently regenerates both forced entry bindings and all 109 board lines. All 107 legal X10 choices receive a legal O10 and a freshly checked flat local-game/crossing-matching certificate. The node has remaining depth 1 after O9. Virtual O wins are never terminal substitutes.

The cold gate passed all 107 leaves in 4.805 seconds, with peak RSS 28,156 KiB. It imports no native discovery engine or saved matching. The bounded literal runtime and every proof dependency are pinned and restored. This proves only the listed node, not the whole own100 pair family, early104 guard, or opening.

Discovery used 106 exact forced-hole exchanges from neighboring candidate books, each freshly checked on the actual board, plus one newly searched leaf at X10=47. The independent gate does not use that provenance as a premise. The flat H9 format remained UNKNOWN on axes 0/2; the proven lower bound excludes only axis 1 (bounds 105/109/107 against 107 free cells).

To replay from repository root:

```sh
python3 -B exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_own10063/verify_shared_h10.py --book exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_own10063/shared_h10_complete001/book.json --report exploration/recovered_opening_global/last4/components_controller/early104_guards/peer_own10063/shared_h10_complete001/verified.json
```

The standard node may replace only the terminal certificate at the two named entries. Its integration must preserve the additional finite response depth and exact actual sets.
