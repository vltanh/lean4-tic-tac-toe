# O can defend the full cube through X’s eleventh move

**Theorem.** On the ordinary 5 × 5 × 5 board, O can prevent X from winning through X's eleventh move. This also holds when only X can win. The proof below uses two finite square calculations and a small plane census. It does not determine whether X can force a win on move twelve or later.

A line is live if it contains no O mark. A threat is a live line with four X marks. A fork site is a free cell where two live lines with three X marks meet. Call the position clean if it contains no completed X line, no threat and no fork site. Starting from a clean position, X cannot win immediately, and a single X mark can create at most one threat. Two new threats would have met at a previous fork site.

The objective is to leave the board clean after O’s ninth move. O can then block the sole possible threat after X’s tenth move, preventing a win on X’s eleventh.

## Rules for the first eight replies

The weight of a line is the number of spatial coordinates varying on it, either 1, 2 or 3. Rank each live line lexicographically by its number of X marks and then its weight. Use the following restrictions whenever X has already played a live triple.

* If a threat is present, play on a highest-ranked threat.
* Otherwise play on a highest-ranked live triple, or take a fork site. Taking a fork site eliminates both of its supporting triples.

While the X marks are collinear, after the second and each later X move take a free board cell on their carrier whenever possible. If the carrier has no free cell, any legal move suffices. There are at most five board cells on a carrier. Thus if X places three marks there before departing, every other cell on it has been occupied by O after the third reply. A carrier on which X has two marks cannot acquire a live triple by continued play: if it is a winning line, O has already occupied it.

When X first adds a mark off the carrier, the X marks determine a plane. If X stays in that plane, every live line with two or more X marks is in it. Use the planar defense below while this is true. If X later leaves the plane, its marks stay noncoplanar for the rest of the game. After the departure, the existing eight-mark incidence lemma ensures that, through X's eighth move, a fork site is unique if present and cannot coexist with a threat. Block the sole threat, otherwise take the fork site if present, otherwise hit a highest-ranked live triple if present. In the absence of all three, play anywhere. The previous clean position excludes two threats. These responses leave a clean position and satisfy the restrictions. [Eight-mark incidence lemma](HORIZON.md)

On the departure move itself, an outside line contains at most two X marks, including that move. The already clean planar lines remain clean. With fewer than nine X marks, a newly created fork or threat is governed by the same rules.

## The planar calculation

A plane containing two cube winning lines that meet at a board cell is determined by those lines. Enumerating them gives 53 planes. Fifteen coordinate planes and six diagonal planes contain 25 board cells and twelve winning lines apiece. The other 32 contain at most three winning lines. The supplied plane census checks these counts directly from the 109 lines. On a coordinate plane the projected square's row, column and diagonal weights are 1, 1 and 2. On a diagonal plane the weights are 1, 2 and 3, after a possible exchange of the two coordinates.

If no two winning lines in the plane share a board cell, forks are impossible. Before the first off-carrier mark, every live line has at most one X mark. After that move every live line has at most two. With disjoint planar cell sets, a move can create at most one threat, so a highest-ranked reply always works. If there are at most three lines, O can extinguish one on each move. After the first such reply there are at most two lines, each with at most two X marks. After the second reply at most one line survives, and O can block it on the third reply. All three replies can respect the ranking.

For a plane with twelve lines the program considers every possible first noncollinear X position. The planar X marks consist of two or three carrier cells and one off-carrier cell. For two carrier marks at least one further carrier cell has already gone to O whenever such a cell exists. For three carrier marks, all remaining carrier cells have gone to O. The program removes the lines thereby blocked and checks every subfamily of the remaining lines. Thus previous O moves elsewhere can only choose which of the checked initial subfamilies applies.

The recursion starts just after an X move and checks whether O can leave the position clean under the ranking restrictions after every remaining reply through move nine. Try an allowed free cell on a live line and remove all lines containing it. Check cleanliness. Continue on every legal X move on a surviving line, and also on a pass representing any X move off the surviving lines. A free cell on a live line cannot already belong to O. X cells on dead lines alone can be discarded. Every O move considered eliminates a live line. The horizon also decreases, so this is finite backward induction. The following counts are after square reflections and, in the equal-weight case, interchange of square coordinates.

| Planar weights | Initial position/family bounds | Initial live subfamilies checked | Result |
|---|---:|---:|---|
| 1, 1, 2 | 1,746 | 1,975,296 | All defended |
| 1, 2, 3 | 3,468 | 3,897,856 | All defended |

## The ninth noncoplanar move

There is at most one threat after X’s ninth move, since the preceding position was clean. A failure to restore cleanliness must have one of the following forms.

**A threat and a surviving fork.** Let C be the threat line. If taking its missing cell leaves a fork, choose its two supporting lines A and B. Their intersection is free, so their marked triples give six distinct points in the plane P of A and B.

If C is outside P, it meets the six marks in at most one. Its four marks and the six therefore exhaust all nine X marks, with exactly one shared mark. The only lines with three or more of the nine marks are A, B and C. In P every other line meets each of A and B at most once. Outside P, any line other than C meets P and C at most once each. At some strictly earlier X turn a line among A, B, C already had three marks: just before the ninth mark the four marks of C include at least three. On that earlier turn the prescribed restrictions necessarily killed one of these lines. This contradicts their survival.

If C is in P it meets the six marks in at most two, so at least eight marks are in P. Noncoplanarity leaves exactly eight there and one outside. This is the first finite pattern case below.

**Forks without a threat.** If two fork sites have disjoint pairs of supporting lines, consider the two marks-of-size-six supports. If their planes were distinct, their intersection would be a line, which meets each of the first two supporting lines in at most one mark unless the intersection line is itself one of them. In the latter case it is distinct from both of the second pair and meets each of those in at most one mark. Thus the supports share at most two marks. This would require at least ten X marks. Consequently the pairs share a plane P. With the supporting lines distinct, their supports share at most the four cross intersections. At least eight marks are in P. Noncoplanarity again gives exactly eight there and one outside. This is the second finite pattern case.

It remains to handle a family of forks with no disjoint pair of supports at different sites. A single site can be occupied directly. If one site has four or more supporting lines, any pair supporting a different site avoids some pair at the first site, since two vertices cannot cover all edges of a four-vertex complete graph. Thus with multiple sites and no disjoint pair at different sites, every pair of supporting edges intersects as a pair of lines. A pairwise intersecting family of two-element sets either has a common element or consists of the three edges of a triangle. In the former case block the common line. In the latter case its three lines are concurrent at one fork site or form a triangle in a plane whose three intersection points are free. For a triangle the three marked triples are disjoint, so all nine marks would be in that plane. Noncoplanarity excludes it.

## Checking the eight planar marks

Only a plane with more than three relevant lines needs the finite check. With fewer than four lines the second pattern is impossible. For the first pattern, if there are only the three required lines, any earlier live triple must be on one of them, since there is only one X mark outside P. The reply restrictions kill one of them before the ninth move. Thus the outstanding planes are full twelve-line squares.

Enumerate all eight-element subsets S of the 25 square cells. In the first pattern require two three-mark lines to meet at a free cell and a four-mark line whose only missing cell is on neither of those two lines. In the second pattern require two disjoint pairs of three-mark lines with distinct free intersection sites. For each S retain the required live lines R. The enumeration has 3,888 distinct (S,R) of the first kind and 384 of the second.

For each pattern, the following permissive test tries to realize the eight X marks in some order while all lines of R survive. Initially all twelve square lines are available. After each proper prefix of S, if no available line has three marks, allow a pass. Otherwise remove one highest-ranked line outside R. Alternatively, remove two available three-mark lines outside R meeting at a point not yet marked by X. Then choose any unused cell of S for the next X move. A removal of a single line need not specify a legal board cell. This relaxation can only give a prospective pattern more ways to survive.

Here is the coupling with actual play. Keep every genuinely live planar line among the available lines. Before the final ninth position, all genuine live triples in this case lie in P, since at most one X mark lies outside P. If a highest-ranked available line is absent from the real game and is needed to match the real rank, it can be removed freely. More explicitly, when there is a real ranked-line reply, either an absent line outranks it, in which case remove that absent line, or the chosen real line is highest-ranked among the available lines and can be removed. When the real reply is a fork site, remove its two genuine supporting triples. Neither can be in R in a history preserving R. If the real game has no live triple, all available triples are absent and a highest-ranked one can be removed. If no available triple exists, pass. Extra real line removals and the real reply to the single outside X move can be ignored. These choices preserve the inclusion of all genuinely surviving lines after each step. If the final X move was the outside one, the terminal test already accepts any prior realization of the eight planar marks without demanding one further response.

For each of the three planar weight orders (including the exchanged coordinates), zero patterns of either kind pass the test. A ninth noncoplanar position therefore admits a clean reply. The planar calculation covers a ninth coplanar position. This completes the eleven-move guarantee.

## Reproduction

The checkers use only the C++20 standard library. From the case directory run

```sh
cd eleven
c++ -std=c++20 -O3 plane_census.cpp -o /tmp/five-plane-census
c++ -std=c++20 -O3 planar_policy.cpp -o /tmp/five-planar-policy
c++ -std=c++20 -O3 fork_patterns.cpp -o /tmp/five-fork-patterns
/tmp/five-plane-census
/tmp/five-planar-policy 0
/tmp/five-planar-policy 1
/tmp/five-fork-patterns
```

These are exhaustive finite calculations supporting a written proof. The eleven-move theorem currently relies on these checkers outside Lean.
