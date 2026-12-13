# Hard H6 index 131268: earlier O6=24 proposal inputs

The actual H6 frame is X={0,1,20,60,100,120}, O5={4,31,33,62,91}. This packet considers the legal O6=24. It contains candidate inputs and an independently reproducible V8 local-game/matching screen; it does not establish a complete ordinary strategy.

There are 113 legal X7 moves. Search 112 directly, excluding X7=90. The four live-four cases are X7=30/40/80/90, requiring O7=90/80/40/30 respectively. Three donor rows cover nine direct targets; 103 direct targets remain unknown.

For X7=90, play mandatory O7=30. O then owns 30,31,33 and can use counter endpoints 32 and34. The existing CounterDefenseGeneral.two_endpoint_nonloss_of_books theorem reduces this actual board to two complete pure virtual books: X8=X7+32, O8=O7+34 and X8=X7+34, O8=O7+32. Each has exactly109 legal X9 moves. The first has13 positive donor rows covering63 targets; the second has40 covering108. Their46+1 unknown targets remain explicit. The general theorem uses repeated common preview replies; no safeTwo assumption or fixed handoff-depth bound is claimed.

All donor transformations are proposals. Each admitted row in this screen has freshly checked exact actual-board crossing matching and all five local mini-games. The script verifies every actual X7 and virtual X9 board is nonwinning with at most one current winning hole. It records all donor origins and rejects local UNKNOWN. A later bounded native discovery must re-admit every seed through the public checker and cannot trust these saved coverage bits.

The three discovery domains contain330 targets, with180 proposal-covered and150 unknown. Global mask hints contain961 distinct values. A complete candidate result must cover all112 direct targets and all109 targets in each pure virtual book; even that would still require a separate cold ordinary controller gate before source acceptance.

Reproduce by loading the exact helper/raw pins from refs.json and calling deriveHardEarly24Inputs(u,g,makeLocal,refs). Compare all four UTF8 outputs byte-for-byte. This packet does not change references, read new original logs, run Python/native/Lean, or claim the opening solved.
