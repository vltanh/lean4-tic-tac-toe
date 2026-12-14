# Complete adaptive certificate candidate for two hard H7 positions

This is a checked certificate candidate. It has not passed a fresh ordinary-source gate or been instantiated as a Lean theorem.

The canonical position has X7={0,1,20,60,100,119,120}, O6={4,30,31,33,62,91}, and O7=32. Its H7 index is219932 and the forced H8 index is208089. Reflecting the first two coordinates gives v99, H7 index125507 and H8 index117409.

The independent checker enumerates all109 winning lines. At each root it checks all111 legal X8 moves:110 permit the actual winning O8=34; X8=34 is the single live continuation. The live O8 reply is24 canonically and104 in the reflection. Each resulting board has109 legal X9 moves, all covered by an explicit O9 reply and a permanent decomposition.

The library has46 rows; the deterministic cover uses36. Every selected continuation has explicit disjoint crossing-line pairs. Local support validation uses93 distinct games, replayed by the exact literal recurrence with no inherited search-cache answers. The fresh replay made1,340,560 calls, with184,617 memo misses. Reflection is constructed cell by cell and checked again.

The complete_book_candidate.json file contains the literal boards, all rows, selected row indices, every crossing-pair witness, local-game edge sets, and both prefix checks. audit_complete_book.js reconstructs geometry and uses its own augmenting-path matching implementation, then cross-checks successful matchings against the established geometric checker. Supporting implementation identities are recorded in review/root_review.json.

The independent census over the88 current hard residual positions found only these two complete candidates in this fixed row library. It tested680,456 row/board combinations,9,768 first-X8 timings, and18,966 legal X9 boards. Other candidates remain incomplete; the nearest v67/v87 and v92 cases cover99 of109 replies. The70 regular residual positions were outside this census.

Accepted primary coverage remains60,237/60,395. The full5×5×5 game, the ordinary opening, and every first-move class remain unresolved.
