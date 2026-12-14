# A hand counterexample to the active-target repair invariant

## Statement

The following conditions do **not** guarantee a defensive reply after every X move, even when O already owns the center:

1. All live cube lines containing at least two X marks have pairable free targets.
2. There is no individual forcing fan of the kind defined below.
3. Every affine plane in three-dimensional real space is individually defensible: the live full cube lines contained in that plane have disjoint defensive pairs.

The example below satisfies both conditions, but X has an ordinary-game forcing win. Its purpose is to identify the missing anticipation requirement, not to refute a particular opening policy that may exclude the position.

## 1. The position

Coordinates belong to {0,1,2,3,4}; cell numbers are 25x+5y+z. Let I={1,3,4}. Put

    X = {(i,1,2),(i,3,2),(i,2,1),(i,2,3) : i in I}
        union {(0,0,2),(0,2,0)}.

O owns the four central-axis points

    (1,2,2),(2,2,2),(3,2,2),(4,2,2),

and these ten points in the face x=0:

    (0,0,0),(0,0,1),(0,0,3),(0,0,4),
    (0,1,0),(0,1,3),(0,3,0),(0,3,4),(0,4,0),(0,4,1).

Thus |X|=|O|=14, and X is to move. In cell numbers:

    X = {2,10,32,36,38,42,82,86,88,92,107,111,113,117}
    O = {0,1,3,4,5,8,15,19,20,21,37,62,87,112}.

Neither player has a completed line. This is a legal ordinary-game position: any alternating order ending at these sets has no earlier completed line, since a completed line would remain completed. One can additionally avoid passing an available immediate O win by starting X2,O62,X10 and putting O112 last. Before that last O move, the only possible unblocked O-four—the central x-axis—has at most three O marks. The two four-O face lines already contain X2 or X10.

## 2. The old active family is just four disjoint pairs

The only live lines containing at least two X marks are the four x-axis lines with fixed (y,z) equal to

    (1,2),(3,2),(2,1),(2,3).

Each contains X at x=1,3,4, and its two free cells have x=0,2. Their targets are

    {7,57}, {17,67}, {11,61}, {13,63}.

They are pairwise disjoint.

There is also no individual forcing fan. Such a fan consists of a live
carrier with r free cells, r−1 of which belong to distinct compulsory
pair targets whose other endpoints lie off the carrier. Here the pair
support is the four-point yz cross in each of the planes x=0 and x=2.
Every line varying in x meets this support in at most two cells. In a
fixed-x plane, a row or column meets the cross in at most two cells,
and a full diagonal misses it. Thus no carrier can supply the three
or four pair endpoints needed for a four- or five-cell fan. There are
no three-cell targets before Xp, and the only two-cell targets are
disjoint, excluding the smaller fans too.

This assertion needs no search through a game tree. For axes, the only other lines with two X marks lie in planes x=1,3,4 and pass through an O point (i,2,2). For planar diagonals, a face with fixed y=2 or z=2 has its diagonals blocked by the global center. In a face with another fixed coordinate, the listed X points either miss both diagonals or supply at most one X. Every body diagonal contains the O center.

## 3. One move activates two disjoint winning bridges

X now takes

    p=(0,2,2)=12.

It activates exactly two new targets:

    {7,17,22}, {11,13,14}.

The resulting active family splits into two disjoint components:

    A = {{7,57},{17,67},{7,17,22}}
    B = {{11,61},{13,63},{11,13,14}}.

Each component has the form

    {a,a'}, {b,b'}, {a,b,c}.

Such a component is a Maker win when Maker moves first. Maker takes a, forcing a' to block the old four. Maker then takes b, creating two distinct winning holes b' and c. One reply cannot block both.

An O reply can touch at most one of A and B, since their free supports are disjoint. Therefore at least one component remains intact, and the same forcing argument wins there. In particular, no O reply restores Breaker safety of the whole active rank-three game; allowing more general safe components than pairings does not repair the invariant.

### Ordinary-game timing

After Xp, every live O line has at most two O marks. To see this geometrically, all O marks lie in the face x=0 or on the central x-axis. A different line outside the face meets each of these sets in at most one point. The central axis is blocked by p. Inside the face, the only lines with more than two O marks are its first row, first column, and anti-diagonal; these are blocked by X2, X10, and Xp respectively.

After O's arbitrary reply q, no live line has four O marks. The forced replies 57,67 have z=2, while 61,63 have y=2. A line through one of them and the central O-axis lies in z=2 or y=2 respectively; the O marks in the face avoid both these central face lines. Consequently each forced reply lies on live lines containing at most one old O mark. Adding q and the forced reply raises their O counts to at most three. O cannot complete its own line during the bridge sequence. This is an ordinary-game X win, not merely a Maker–Breaker obstruction.

## 4. Every full 5 by 5 plane is separately pairable before Xp

Here a diagonal plane means x=y, x+y=4, x=z, x+z=4, y=z, or y+z=4. Along with the 15 coordinate planes, these give 21 natural 5 by 5 planes.

The following short constructions verify their safety without treating a solver result as a premise. In a local square, write rc for the cell in row r and column c.

### A basic Hall fact

All 12 lines of an empty 5 by 5 square can be assigned disjoint pairs avoiding any one specified cell. For r rows, c columns, and d diagonals, put m=r+c. Their union has size at least

- 5m-rc if d=0;
- 5m-rc+max(0,5-m) if d=1;
- 5m-rc+max(0,9-2m) if d=2.

For 0<=r,c<=5, each nonempty family has union size at least 2(m+d)+1. For d=2 the smallest excess is 1, attained only at m=10; the displayed bounds otherwise have more slack. Removing one cell therefore preserves Hall's condition for two representatives per line. Existing O marks only delete lines, so the same fact covers every plane with at most one X.

### The face x=0

All lines except its two central axes are blocked by O. Their remaining targets are the four-cell sets

    {7,12,17,22} and {11,12,13,14}.

Use the disjoint pairs {7,22} and {11,14}.

### Planes x=1,3,4

O owns the local center and X occupies the four adjacent points on its central row and column. The eight surviving axes meet the wholly free 4 by 4 grid obtained by deleting the central row and column. Label its rows and columns cyclically 0,1,2,3. Assign row i its cells in columns i and i+1. Assign column j its cells in rows j+1 and j+2. These are disjoint pairs for all eight lines.

The plane x=2 has no X and is covered by the basic Hall fact.

### Planes y=1,3 and z=1,3

With the x-coordinate as row coordinate, these have the pattern

    X={12,32,42}, O={00,0k}, k in {1,3,4}.

The following pairs cover every live line. R and C denote row and column, and D the surviving anti-diagonal.

| k | Pairs |
|---|---|
|1| C2:{02,22}; D:{31,40}; R1:{10,11}; R2:{20,21}; R3:{30,34}; R4:{41,44}; C3:{03,13}; C4:{04,14} |
|3| C2:{02,22}; D:{13,40}; R1:{10,14}; R2:{20,23}; R3:{30,33}; R4:{43,44}; C1:{01,11}; C4:{04,24} |
|4| C2:{02,22}; R1:{10,14}; R2:{20,24}; R3:{30,34}; R4:{40,44}; C1:{01,21}; C3:{03,23} |

Each entry is checked simply by membership and disjointness.

### Planes y=2 and z=2

The live lines are the local row 0 and columns 0,1,3,4. Use

    R0:{02,04}; C0:{10,20}; C1:{01,21}; C3:{03,23}; C4:{14,24}.

The other coordinate planes have at most one X and are covered by the basic Hall fact.

### Diagonal planes x=y and x=z

Use x as row coordinate. The only surviving lines are the three disjoint rows 1,3,4. In each, columns 0 and 1 form a free pair.

### Diagonal planes x+y=4 and x+z=4

Use x as row coordinate. Their O marks occupy 00,0k,22 for k=1 or 3; their X marks are 12 and 32. The only live lines are rows 1,3,4 and the two columns outside {0,k,2}. Assign each live row its cells in columns 0,k. Assign each live column its cells in rows 0,2. These pairs are disjoint and free.

The remaining diagonal planes y=z and y+z=4 have no X, so the basic Hall fact applies.

## 5. In fact, every affine plane is separately pairable

The previous section treats the 21 natural 5 by 5 planes. All other affine planes follow from a short classification.

Write an arbitrary plane as

    ax+by+cz=d,

with (a,b,c) nonzero.

### All three coefficients are nonzero

Such a plane contains no coordinate-axis line. All body diagonals are already blocked by the O center, so only full face-diagonal carriers need consideration.

For each coordinate pair, at most one of its two diagonal directions is parallel to the plane. For example, an xy-diagonal direction requires a+b=0 or a-b=0; both cannot hold because a and b are nonzero. Thus at most three face-diagonal directions qualify.

For each qualifying direction, at most one full cube carrier belongs to the plane. For instance, a full xy-diagonal has x=t,y=t,z=k or x=t,y=4-t,z=k. Once the direction condition cancels the coefficient of t, the equation fixes k uniquely because c is nonzero. The same argument applies to the other coordinate pairs.

Hence at most three live full lines remain. None is one of the four old active x-axis lines, so each has at most one X and at least four free cells. Distinct straight lines intersect in at most one point. A family of one, two, or three such free targets therefore has union size at least 4,7,9 respectively, exceeding the Hall requirements 2,4,6. They admit disjoint pairs.

### Exactly one coefficient is zero

By permuting coordinates, suppose a=0 and b,c are nonzero. The plane contains only x-parallel coordinate axes. These carriers are mutually disjoint, and every live one has at least two free cells.

If |b| differs from |c|, no face-diagonal direction lies in the plane. If their magnitudes agree, a full non-axis carrier can occur only in the plane y=z or y+z=4: a full same-direction yz diagonal has y=z, while a full opposite-direction yz diagonal has y+z=4. The offset planes y-z=k with k nonzero, or y+z=k with k differing from 4, contain no full non-axis cube carrier. Body diagonals are O-blocked in any event.

The two exceptional central planes, and their coordinate permutations, are among the six diagonal planes already handled. Every other plane in this case contains only disjoint parallel live axes, which can be paired independently.

### Exactly two coefficients are zero

This is a coordinate plane. If it meets the board in full winning lines, it is one of the fifteen coordinate planes already handled.

This proves safety for **every affine plane**, despite the losing global position. Checking individual planar safety, even over all orientations and offsets, cannot by itself supply the missing global response rule.

## 6. The missing requirement

The failure is latent before activation. A line with only one X can already connect endpoints of two compulsory defensive pairs. Its second X turns it into a winning bridge. Two such dormant bridges sharing their activation cell can become dangerous simultaneously, while every individual plane and every currently active target remains safe beforehand.

A preserved invariant must track these dormant bridges, or an equivalent overlap/anticipation condition. Current active-target safety plus separate planar safety does not see them.

Computation helped find the fixture and check its arithmetic. The proof above rests on the displayed pairs, the forcing argument, and elementary line incidence; no script or saved outcome is a premise.

## 7. A precise sufficient condition for the next repair

There is also a positive one-step lemma.

Let P be a collection of disjoint free pairs protecting every currently active line. Suppose every live line L containing exactly one X satisfies one of these conditions:

1. L already contains a whole pair of P; or
2. L contains at most one endpoint among all pairs in P.

Then after any next X move, O can preserve pairability of all active lines. If X takes a paired endpoint, reply with its mate. Otherwise, O may make any legal move. Discard pairs whose endpoints have been claimed: every line they protected is now O-blocked. Retain the other old pairs.

For a newly activated line not already protected by a retained pair, its three free cells meet the old pair support in at most one point. If the O move hits it, it needs no protection. Otherwise at least two of its free cells remain outside the old pair support. Choose those two as a new pair. All newly activated lines passed through the latest X move, so their free triples are pairwise disjoint; their newly selected pairs cannot conflict.

This establishes active safety for one further round. The extra condition is
not preserved in general. Four disjoint pair targets `{a_i,b_i}`, together
with a previously empty five-cell carrier `{a_1,a_2,a_3,a_4,w}`, already
form a forcing fan. The carrier is not inspected by the one-X condition.
After X takes `a_1` and O is forced to take `b_1`, the now one-X carrier
has three compulsory pair endpoints and only one other free cell. No pair
allocation can restore the condition. The forcing-fan proof is given in
[global_hall_deficit.md](global_hall_deficit.md).

Thus a full invariant must also control previously empty carriers. The
[forest repair theorem](reserve_forest_repair.md) supplies an explicit
sufficient repair under stronger reserve and boundary conditions; their
preservation along a strategy from the empty board remains unproved.
