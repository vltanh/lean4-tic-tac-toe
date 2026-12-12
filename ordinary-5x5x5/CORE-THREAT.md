# A center opening forces a live four by X's ninth move

In the one-sided game on the full 5 × 5 × 5 board, X can open at the center and force a line containing four X marks and one empty cell by X's ninth move. This permits arbitrary legal O moves. O must then take the empty cell to avoid an X win on the next turn. In ordinary play the same strategy forces that threat unless O wins first. The initial game value remains open.

Repeatedly claiming outside cells only after completing their core triples cannot force a win: an explicit O response defeats that entire attack class. The [core obstruction and two-core decomposition](CORE-STRUCTURE.md) describe this limitation and the additional interactions a successful attack would need to use.

## The 27-cell reduction

Take the 27 cells whose coordinates all belong to $\{0,2,4\}$. Divide their coordinates by two to obtain the ordinary 3 × 3 × 3 cube. Each of its 49 winning triples lies on a five-cell line of the original board. Call the other two cells its tail.

The tails partition all 98 cells outside the core. Given such a cell, its odd coordinates are exactly the coordinates that vary along the extended line. On these coordinates the values 1 and 3 determine the signs of the direction up to simultaneous reversal. The remaining coordinates are fixed at their given even values. This reconstructs a unique core triple.

X plays on the core first. In a virtual core game, a move completing a previously incomplete triple earns X another core move with no intervening O mark. Two triples completed on the same move finish the core attack. A move completing no triple allows O a core reply. The two-triple condition counts ordinary geometric triples afresh through the newly claimed cell.

To simulate a free O reply played outside the core, assign O an unclaimed cell on the corresponding triple if possible. If none exists, use any unclaimed core cell. An O move on an unclaimed core cell is recorded there. An O move on an already assigned virtual O cell can be recorded at any unclaimed core cell. Every real O core mark is thereby a virtual O mark. Before X finishes a virtual triple, no real O move can have hit its tail: when such a move has an unclaimed core cell available, it assigns a blocking virtual mark. If all three core cells were already claimed at that time, either the triple already contained a virtual O mark or X had already completed it. This also holds for O's first reply, when at most one core cell has been taken.

When X completes one new virtual triple, both its tail cells are therefore empty. An O reply outside that tail allows X to take a tail cell on the next turn and obtain a live four. A reply in the tail consumes O's turn without placing a virtual core mark. Since tails are disjoint, this reply cannot block any other surviving virtual triple. When X completes two new triples, O can hit at most one tail, and X obtains a live four on the next move. All fallback assignments have free cells available: the core certificate uses at most eight X moves, starting from the center.

## The finite certificate

The companion Lean module checks a strategy with 229 rows and 340 choices of move. A mask has bit $9x+3y+z$ for a core cell $(x,y,z)$. A row records the X mask and a set of relevant cells called its support. It also records every free-of-X cell that would complete at least two triples. Any such cell outside the O mask wins the core attack immediately.

Each entry in a row specifies a set $B$ of allowed virtual O marks on the support, an X move $p$, and a successor row. It applies whenever the current virtual O marks on the support form a subset of $B$. The checker verifies the following facts.

* The X move belongs to the support, is available even against $B$, and adds exactly its bit to the successor's X mask. The successor's support is contained in the current support.
* If $p$ finishes a triple, O receives no core move. The successor is covered with the inherited marks $B$ restricted to its support.
* If $p$ finishes no triple, the checker also verifies coverage after adding each other possible O bit in the successor's support. A reply outside that support is covered by the inherited case.

Coverage means that X either has an immediate double completion or can apply another entry. Both tests are preserved when O has fewer marks. Every successor has smaller row index. Each row contains at most seven existing X marks, so the double completion occurs by X's eighth move. The root has only the center X mark and covers all three orbits of replies, represented by a corner, an edge midpoint and a face center. Permuting and reflecting coordinates preserves all triples. This proves the claim for all 124 first O replies on the real board.

These finite assertions are checked with Lean's kernel using only the standard distribution. The argument relating virtual replies and the full-board threat is given above. An uninterrupted ordinary-game strategy must also address O's own winning lines. For example, under one choice of legal moves in the core attack, the following alternating history ends in an O win on move seven. Cell numbers here are $25x+5y+z$ on the original board.

```
X  62 124   0 120   4  64  60
O   7  32  31 107  33  34  30
```

[Lean certificate](FiveCube/CoreThreat.lean)
