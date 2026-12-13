# Hard {20,100} predecessor: fixed endpoint flat obstruction

The earlier H6 board is X={0,1,20,60,100,120}, O={4,31,33,62,91}, global H6 index131268. Under the current O6=30, O7=32 and forced X8=34 route it has100 unresolved primary children. Of these,97 leave2,92,122 free on the only live O7 pair line {2,32,62,92,122}.

A proposed deeper counter O8=122 would ask for virtual endpoint continuations X9=2/O9=92 and X9=92/O9=2. This packet rules out flat plane-support plus disjoint crossing-pair certificates at all194 of those fixed boards. It does not rule out ordinary finite strategies or a different early O reply.

The older O-only lower bound was106,106,107 over the three axes, with107 free cells. Accounting for actual X cells changes the necessary totals to108,108,109 for both endpoint boards. On axes0/1, plane1 has four disjoint row targets and a transversal. Any winning support needs at least10 cells there. The derivation explicitly checks all50,000 supports of sizes8/9 that meet each row at least twice:20,304 have a transversal with fewer than two cells, and29,696 admit the forced Maker strategy stated in report.json. Smaller supports have a short row. Additional X occupancy only removes supports. On axis2, the two remaining targets in plane2 meet at the fixed X endpoint, so their available supports are disjoint and need four cells instead of two.

The rest of the plane lower bounds use the existing completed24-template receipt, whose exact bytes are pinned. The new V8 derivation reconstructs all4,096 propagated table values and independently checks each of the12 template images used here. This is new geometry and finite support evidence, with no new native/public execution and no Lean-kernel claim.

Run deriveHardPairEndpointObstruction(u,g,capacity,witnesses,refs), with raw inputs and helpers from references.json. All194 actual X9 boards are checked nonwinning, disjoint from the stated O9 board and free of a current X four. The three blocked pair-line parents are recorded separately. Future search should use a finite continuation or another early O move; these two flat endpoint families should not be searched again.
