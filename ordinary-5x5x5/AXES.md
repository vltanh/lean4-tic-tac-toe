# A defense against every axis-parallel line

**Theorem.** In Maker–Breaker play on the 5×5×5 board, Breaker can prevent Maker from taking any of the 75 axis-parallel lines. Breaker may choose any legal first reply. In ordinary play this gives a draw for the game with those 75 winning lines.

The opening freedom gives three consequences for the ordinary 109-line board.

* Against any one prescribed additional diagonal, choose the first reply on an unoccupied cell of that diagonal. Breaker then protects the 75 axes and the additional diagonal throughout play.
* Breaker can protect **77 prescribed lines** from every opening: all axes and any two space diagonals. The center opening uses both of Breaker’s initial replies, as proved below.
* If Maker opens anywhere except the center, Breaker can occupy the center and protect **85 lines** at once. These comprise all 75 axes, all four space diagonals, and the six face-direction diagonals in the three central coordinate planes. This holds for all 124 noncentral openings. The other 24 face-direction diagonals still offer winning opportunities.

The defense is stated for Maker–Breaker play, in which Breaker's own lines have no effect. It therefore remains valid until an ordinary game ends. On the restricted board, the standard strategy-stealing argument precludes a win for the second player under optimal play. Equivalently, the first player can use the same blocking strategy with a surplus mark to prevent the second player from completing an axis.

## A twelve-cell local game

Use twelve cells indexed by ordered pairs `ij`, with distinct digits from 0 through 3. A local target consists of the three pairs with a prescribed first digit, or the three pairs with a prescribed second digit. These are the eight vertex-stars of the graph obtained by deleting a perfect matching from the complete bipartite graph on two sets of four vertices.

Simultaneous permutation of the digits makes the first local Maker move `01`. Breaker answers `21`. If the next local Maker move differs from `02`, Breaker plays `02`. For each of the nine possibilities the table `secondLeaves` supplies four disjoint pairs of still-empty cells. Every local target either contains a Breaker mark or contains one of these pairs. In the exceptional branch Maker plays `02` and Breaker replies `03`. The eight possible third Maker moves have answers and residual pairs in `thirdLeaves`. Responding to the first mark in a pair by taking its mate protects that pair. The tables index the twelve ordered pairs lexicographically from 0 through 11.

The theorem `starDefense` checks every listed reply for legality, checks that its residual pairs are disjoint and empty, and tests all eight targets. At a leaf, the same checks rule out a completed Maker target on the move immediately preceding the reply.

## Opening reduction

Rows, columns and layers may be relabeled independently in the axis game. An arbitrary permutation of the three coordinates also preserves this target family. Choose any legal first Breaker reply and denote it by `111` after relabeling. Turn every differing coordinate of Maker's first move into 0. Sort the coordinates to obtain `000`, `001`, or `011` for that move.

For Maker's second move, each coordinate that uses a previously unseen digit can receive the least unused label. The coordinates having the same first Maker digit can still be permuted. Sorting the second digits within each such group leaves the following possibilities. A three-digit string gives coordinates in x, y, z order.

| First Maker move | Second Maker moves |
|---|---|
| 000 | 001, 002, 011, 012, 022, 112, 122, 222 |
| 001 | 000, 010, 011, 020, 021, 110, 120, 121, 220, 221 |
| 011 | 000, 001, 100, 101, 200, 201, 211 |

These 25 cases exhaust all legal openings through Maker's second turn. In each case the certificate gives Breaker's second move, five disjoint copies of the twelve-cell game, and disjoint ordinary pairs. The four opening marks are excluded from all groups. A typical construction places one local game per layer by choosing four rows, four columns, and deleting a matching of their intersections. The table supplies the actual cells for each opening.

## Choosing both opening replies

Suppose the first Maker move and the first two Breaker replies have three distinct values in each coordinate. They can be labeled `000`, `111`, and `222`, respectively. For the second Maker move, relabel any fresh coordinate digit as 3 and sort its three digits. There are 20 nondecreasing triples from four digits. Removing the three occupied cells gives 17 legal second moves. The table `prescribedCases` gives axis defenses for all 17. Seven cases are shared with the first table. Breaker can therefore choose any legal second reply meeting the coordinate condition after seeing Maker's second move.

To protect two prescribed space diagonals, play at their common center whenever it is available. If Maker opens at the center, place the first Breaker mark at an outer corner of the first prescribed diagonal. The second prescribed diagonal contains two inner-cube corners, each having all coordinates in {1,3}. At most one is occupied by Maker's second move. Choose the other as the second Breaker mark. The opening Maker mark has all its coordinates equal to 2 and the first Breaker mark uses only 0 and 4. The required coordinate condition holds, so Breaker protects every axis. Both prescribed space diagonals already contain Breaker marks.

## Composing the defenses

Every axis either contains an opening Breaker mark, contains both cells of a response pair, or contains the three cells of a local target. Whenever Maker enters one of the disjoint groups, run that group's response strategy. Maker cannot complete the pair or target contained in an axis.

If Maker plays outside the groups, Breaker may play any legal move. To handle these extra Breaker marks, keep a separate record of the local game in each group. Record Maker's real moves and the responses prescribed by its local strategy. Every recorded response is already occupied by Breaker or can be occupied immediately. If that cell is already occupied by Breaker, use the real turn anywhere else. Inductively every recorded Breaker mark is real, and every real Maker move is legal in its local record. Local play stays synchronized even if the opponent moves between groups. If a real Maker move fills the board, each local strategy already rules out winning on that move.

[FiveCube/Axes.lean](FiveCube/Axes.lean) contains the response tables and all 35 distinct certificates used in the two reductions. It encodes a cell as `25*z + 5*x + y` so that each z-layer occupies 25 consecutive positions. The file constructs every geometric axis directly from the three coordinates. The theorems `recordedOrbits`, `allAxisCertificates`, `prescribedOrbits` and `allPrescribedCertificates` check the opening list, cell bounds, absence of overlaps, and incidence of every axis. The Lean kernel checks these finite assertions using `decide +kernel`. The arguments transporting arbitrary openings to representatives and composing the local strategies into a full strategy are given above.
