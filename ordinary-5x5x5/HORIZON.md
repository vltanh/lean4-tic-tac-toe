# The first player cannot force a win in ten moves

On the ordinary 5 × 5 × 5 board, the second player can prevent the first
player from completing a line through the first player's tenth move. This
also holds under Maker–Breaker rules, where the defender never wins by making
a line. A second defense works for the entire game if Maker makes at most six
moves outside the plane determined by their first noncollinear marks. These
outside moves can be interleaved arbitrarily with their moves in the plane.

Call a line **live** when it has no Breaker mark. An **immediate threat** is
a live line with four Maker marks. A **fork site** is an empty cell where
two live lines with three Maker marks meet. Distinct winning lines meet in
at most one cell.

### A noncoplanar position with at most eight Maker marks

Suppose there is a fork site, witnessed by lines A and B. Their six marked
cells are distinct. Write P for the plane they span. At most two Maker marks
are outside the six, and call these the spare marks.

* A third line carrying four Maker marks must contain both spare marks and
  one marked cell from each of A and B. The latter two points put the line
  in P, so all Maker marks are in P.
* Consider a second, different fork site. If it uses A and a third line C,
  the three marks of C are off A because its intersection with A is empty.
  They must be the two spare marks and one marked cell of B. Its intersections
  with A and B are distinct points of P, so C and both spare marks lie in P.
  The same argument applies if the new site uses B.
* If the second site uses two other lines C and D, their marked triples are
  disjoint. Each uses at least one spare mark since each meets A and B at
  most once. Each therefore uses exactly one spare and one marked cell on
  each of A and B. Both C and D lie in P, as do both spare marks.

Consequently, in a noncoplanar position with at most eight Maker marks, a
fork site is unique whenever it exists, and its existence excludes any
immediate threat.

### Defense while Maker stays in a plane

The first two Maker marks determine a carrier line in real three-space.
On the second reply, Breaker blocks this line if it is a live winning line.
The other replies while Maker remains collinear may be arbitrary. From then
on, at most four Maker marks can lie on the carrier. Any five collinear cells
on this board constitute a winning line.

The first Maker mark off the carrier determines a plane P. A projection onto
two coordinate axes is injective on P for at least one choice of axes. It maps
every winning line contained in P to a winning line of the ordinary 5 × 5
square. Distinct lines have distinct images, so there are at most twelve of
them and at most four through each point.

For live lines in P, use the integer weight `2^m` on a line containing `m`
Maker marks. Just before the first off-carrier move, every live planar line
has weight at most two, because the carrier is already blocked if it is a
winning line. If there are at most eleven live lines, their total weight is
at most 22. If there are twelve, their images include all five rows of the
square. At most four rows contain a previous Maker mark, so the total weight
is at most 23. The first off-carrier move doubles the weights on at most
four lines and increases the total by at most eight. It follows that the
total weight immediately after this move is at most 31.

The finite square check in `FiveCube/PlanarOpening.lean` improves 31 to 28.
It pessimistically grants Maker every projected cell on the carrier and the
first off-carrier move, and drops the carrier itself if it is a square
winning line. This dominates every genuine live planar line: if the carrier
was a winning line in space, Breaker already blocked it. Otherwise no
winning line projects onto it. The bound 28 is attained in this conservative
calculation by a main diagonal carrier and an off-carrier corner.

Breaker now claims a free cell maximizing the total live planar weight
through it. If the maximum is zero, any legal move suffices. Breaker's move
removes that weight. Maker's next move increases the weight by at most the
amount removed, because memberships and weights of surviving lines did not
increase on Breaker's move. Thus the total remains below 32 after every Maker
move in P. Completing just one line would have weight 32. Until Maker leaves
P, every line outside P contains at most one Maker mark. This proves the
unbounded claim for play confined to a plane.

### Defense after Maker leaves the plane

On the first move outside P, Maker adds no immediate threat, since a line
through that cell met P in at most one previous Maker mark. No planar
immediate threat survived the last Breaker move either. If one had survived,
Maker could have completed it on the very next move, contrary to the planar
weight bound. From this point onward the Maker set stays noncoplanar.

After each Maker move through move eight, block an immediate threat if
present. Otherwise occupy the unique fork site if one exists. In the absence
of both, play anywhere. Inductively this leaves no immediate threat before
the next Maker move and prevents that move from creating two immediate
threats. Indeed, two new immediate threats must both pass through the newly
played cell, which would previously have been a fork site. The noncoplanar
lemma guarantees that the defense never has to choose between distinct fork
sites or between a fork site and an immediate threat. Playing a Breaker mark
can only remove threats and fork sites.

It follows that after Maker's ninth move there is at most one immediate
threat. Breaker blocks it, preventing a win on move ten. If the first
departure from P comes on move nine or ten, that move creates no immediate
threat and the same conclusion follows. The argument gives no bound on
the outcome from move eleven onward once Maker has left the plane.

### Why the eight-mark fork lemma stops there

Use coordinates 0 through 4. After Maker's ninth move, give Maker the nine
cells `(j,0,0)`, `(0,j,0)`, and `(1,0,j)` for `j = 1,2,3`. Give Breaker
the eight cells `(x,y,4)` with `x,y ∈ {1,2,3}`, omitting `(1,1,4)`.
These disjoint sets can be played in any alternating order within each color.
No earlier line could have been completed, since neither final set contains
a full line.

The nine Maker marks are noncoplanar. Breaker must take `(1,0,4)` to stop
an immediate win. Maker can then take the origin, creating threats at
`(4,0,0)` and `(0,4,0)`. Breaker has at most three marks on any line even
after the forced reply, so cannot win first. Maker therefore wins by move
eleven from this position under ordinary rules. This example establishes
the limit of the eight-mark lemma. The Lean theorems `position_counts`,
`position_live`, and `forced_win` in `FiveCube/Tactic.lean` check the
position and forced ordinary-game win with four plies left. Whether Maker
can force such a position from the empty board remains open.

### A separate defense allowing six moves outside the plane

Use the same carrier and planar initialization. Once P is determined, answer
each Maker move in P by the planar weight rule. For each winning line not
in P, consider just its cells outside P, called its trace. Every trace has
at least four cells. Distinct traces intersect in at most one cell because
their full lines do. Completing a nonplanar line requires taking its entire
trace, irrespective of the intervening planar moves.

Number the outside Maker marks in their order of play. On the second
outside reply, block the trace through marks 1 and 2 if such a live trace
exists. After mark 3, every live trace with two marks joins mark 3 to 1
or 2. Block one such trace if possible. At most one live trace B now contains
two of the first three marks. No trace yet contains three.

After mark 4, a live trace one cell short of completion must be B, since
the trace has size at least four and contains at least two of the first
three marks. Block it if present. To see what to do otherwise, consider
a cell at which mark 5 could create two immediate threats. Before this move
the two traces would each contain at least two of the first four marks.
Their intersection at the prospective move is unmarked, so these two
sets of older marks are disjoint. Each set is therefore a pair, the pairs
partition the four marks, and both traces have size four. One pair is
drawn from the first three, forcing its trace to be B. Thus B must contain
exactly two of the four marks. The complementary pair determines at most one other trace, which meets B at most once.
Consequently there is at most one dangerous cell. Block it if present.
If B had an immediate threat, the required block on B already removed
every such pair of traces.

After mark 5, at most one immediate threat exists. Breaker blocks it,
preventing completion through mark 6. If Maker makes no further outside
moves, no outside trace can ever be completed. The argument applies to
any family of sets of size at least four with pairwise intersections of
size at most one. The interleaved planar moves and replies can only
remove outside threats, and the outside replies never increase planar
weight.

If a part of the board offers no required reply, any legal cell may be used.
Extra Breaker marks only decrease the planar weights and eliminate traces.
If the board is exhausted the game is over. This argument uses separate
responses from the ten-move defense after Maker leaves P.

### An alternative defense for four occupied parallel layers

Once P is determined, partition the board into its sections by planes parallel
to P, including P itself. On each Maker move apply the planar weight rule in
that move's layer. The initial layer P has the bound established above. Each
other layer starts with at most twelve winning lines, of which at most four
contain the first Maker move there. Its total weight after that move is at
most sixteen. Moves in other layers preserve or decrease this weight, so
Breaker prevents every line lying wholly in one layer throughout the game.

A line transverse to P occupies five distinct layers. Consequently this
defense prevents any win as long as Maker's cells occupy at most four layers,
with no limit on the number of moves in them. The same proof works if the
slicing direction is fixed before play. Which layers will be occupied can
be decided during play.

The planar weight argument is the Erdős–Selfridge potential, scaled by 32.
For the danger potential on cubic boards, see Cain, Raymond and Källersjö,
[*Cubic tic-tac-toe*, §6.1](https://arxiv.org/html/2509.21494v1#S6.SS1).
