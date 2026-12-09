# A twelve-round defense against maximum-potential openings

On the ordinary 5 × 5 × 5 board, let X open anywhere. Suppose that on moves two through twelve X always chooses a free cell giving the largest increase in the Erdős–Selfridge potential, with complete freedom among ties. Then O can force a residual pairing of every live line by the end of round twelve, or win the ordinary game earlier. X can play arbitrarily after the pairing is in place. The same pairing guarantee holds in the one-sided game where O's own lines have no effect. Twelve rounds are necessary for a uniform pairing guarantee in this class because no center opening can reach a pairing earlier. [Pairing lower bound](PAIRING.md)

## Move scores and strategy

For X marks $A$ and O marks $B$, use the potential

$$
D(A,B)=\frac1{32}\sum_{L\, :\, L\cap B=\varnothing}2^{|L\cap A|}.
$$

A move at an empty cell $p$ increases $32D$ by the sum of $2^{|L\cap A|}$ over the live lines through $p$. The checker adds the weights of every live line to its five cells, then selects all free cells with maximum score. It verifies that each internal record covers exactly these X choices, specifies a legal O reply for each, and rules out an X win on the intervening move.

The six first-move representatives have cell IDs 0, 1, 2, 7, 12 and 62 under the indexing $25x+5y+z$. Every line-preserving symmetry also preserves the scores, so the six books cover all 125 openings. Together they have 206 records, including 18 distinct terminal positions. At each terminal position the book gives two empty cells from each live line. The checker confirms that all pairs are disjoint. O can answer the first X move in a pair by taking its other cell, which prevents X from completing any line for the rest of play. [Strategy and leaf checks](FiveCube/Greedy.lean) · [Opening books](FiveCube/GreedyData.lean)

Cain, Raymond and Källersjö report a five-cube simulation in which both players use greedy moves and the potential drops below one after round 31. The twelve-round certificate above allows O to choose its opening replies specifically to reach a pairing. An unrestricted X may choose a lower-scoring move before round twelve, which takes play outside this strategy book. [Cubic tic-tac-toe, §6.2](https://arxiv.org/html/2509.21494v1#S6.SS2)

## A fixed potential defense can lose

Consider an O strategy that takes an immediate O win if available, otherwise blocks an immediate X win, otherwise removes the largest potential. Break ties by choosing the lowest cell ID. Against this deterministic defense, X can open at the center and win by move 27. The checked alternating sequence ends on X's move 26 with two different winning cells, 109 and 123. O has no immediate win. The check recomputes every earlier O reply and tests the legality of the sequence. [Counterplay and verification](FiveCube/Greedy.lean)
