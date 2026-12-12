# B30 normal fourth and fifth prefix

The actual board after O4 is O={0,31,62,124}, with X4 containing {1,30}. All 7,021 legal X4 roots are covered. The next 273,819 distinct X5 boards split into 266,916 actual O5=93 wins and 6,903 continuing boards containing 93.

Those continuing boards have 117 early33 entries and 6,786 O5=33 waits. The waits reach exactly 260,130 actual X6 boards: 253,460 normal entries and 6,670 early91 entries. Each X5 appears in three X4 histories; each waiting X6 appears in three X5 histories. The exhaustive gate checks 821,457 and 780,390 ordered bindings respectively.

API: `Family().after_four(x4)` returns the post-O4 waiting state. `start(x5)` returns `(q5,state)`, and `step(state,xp)` returns the next actual reply and state. The three completed ordinary provider contracts are required by default construction. Their payloads are retained unchanged and dispatched back to the same provider. Provider instances are released between entry groups to bound retained memory.

An immediate actual O win is permitted while X has a current four. X has not already won at that arrival, and the game ends on O's move. Every continuing response must block the unique current hole.

Geometry-only output is conditional. The completed prefix receipt requires all actual interface bindings and full ordinary plays; it does not repeat the provider certificate archives or claim a completed second opening.

Reproduce the full gate with `python3 -B -u verify.py --report /tmp/b30-normal-prefix.json` and compare with `verified.json`.
