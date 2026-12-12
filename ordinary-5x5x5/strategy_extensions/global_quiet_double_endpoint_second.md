# A complete controller for the second endpoint interception

This theorem closes the ordinary position

\[
X_5=\{1,4,120,123,124\},\qquad O_4=\{0,33,62,91\},
\]

with O to move. O plays 20 and reaches an actual O win or a permanent defense by O10, against every later X choice. It also closes the preceding four-round position

\[
X_4=\{1,4,120,123\},\qquad O_4=\{0,33,62,91\}.
\]

If X5 is not 124, O5=124 invokes the complete 460-root theorem in `global_quiet_double_five.py`. The single interception X5=124 uses the new controller below. This is a conditional opening theorem, not a solution from the empty board.

The computation checks 779 static handoff positions, using 158 allocations stored in 10,057 bytes. The largest local game has 17 cells. Every later move is handled by a permanent component policy or the ordinary counter-pair argument. There is no search through the full game tree.

## Opening choices and permanent handoffs

Write

\[
B=\{1,4,120,123,124\},\quad E=\{0,20,33,62,91\},
\quad Q=\{41,83\},\quad S=\{41,83,104,121\}.
\]

After O5=20, X6 chooses a free cell \(a\). The response is:

| X6 choice | O6 response | Continuation |
|---|---:|---|
| \(a\notin S\cup\{122\}\) | 104 | Two permanent virtual completions on counter pair \(Q\) |
| \(a\in S\) | 122 | A permanent O7 response after every legal X7 |
| \(a=122\) | 121 | A permanent O7 response after every legal X7 |

The row \(\{120,121,122,123,124\}\) already contains three X marks. Thus O6=122 is forced when a=121, and O6=121 is forced when a=122. The other side replies block that row in advance.

The main branch has 110 possible values of a. For each, the archive supplies both Maker–Breaker defenses:

\[
\begin{aligned}
X_7&=B\cup\{a,41\},&O_7&=E\cup\{104,83\},\\
X_7&=B\cup\{a,83\},&O_7&=E\cup\{104,41\}.
\end{aligned}
\]

These are virtual completions: neither endpoint is yet played in the real main branch. The real O marks 20, 62 and 104 lie on the body diagonal

\[
\{20,41,62,83,104\}.
\]

The two remaining cells are precisely Q. The generic controller in `global_quiet_double_counter_pair.py` turns either virtual permanent defense into an actual policy.

The side branch with O6=122 has 446 distinct unordered positions. Its two extra X cells lie outside \(B\cup E\cup\{122\}\), and at least one belongs to S. This represents all 452 ordered X6/X7 histories from the four special X6 choices. The separate branch a=122 has 113 positions. The total is therefore

\[
2\cdot110+446+113=779.
\]

## Why the counter resolves by O10

Use the coordinate numbering \(25x+5y+z\), and let \(P\) be the plane \(x=y\). All five fixed X marks lie in P. A straight line outside P meets it in at most one cell.

The only O6-live lines containing two or more fixed X marks are

\[
R=\{120,121,122,123,124\},\qquad
C=\{4,34,64,94,124\}.
\]

R contains three fixed X marks, and C contains two. Every other O6-live line contains at most one. Both R and C lie in P. The common point 124 is already X.

Let b be X7 in the main branch. If b is an endpoint of Q, O takes its mate and immediately adopts the corresponding permanent policy.

Otherwise, a four can only occur on R or C. A row four needs b in \(\{121,122\}\), because the main branch excludes those two choices for a. A column four needs a and b to be two distinct cells of \(\{34,64,94\}\). These conditions cannot hold simultaneously. Both virtual defenses must block the unique real four at the same exterior cell, so the counter-pair controller can make this block while keeping both virtual policies synchronized.

If there is no four, O takes 83, forcing X to take 41. If X declines, O wins at 41. If X complies, O makes the pending response of the selected virtual policy and adopts it permanently. Because X had no four before the forced endpoint move, X cannot win while refusing the counterthreat.

After one exterior block, a second four can only occur on the other exposed line. All other live lines outside P contain at most one P mark and at most the two exterior extra marks, so they have at most three X marks. All other lines in P were already blocked by the fixed O marks.

A second block therefore means that the extra X marks all lie in P: two on C and one on R. After blocking both lines, every surviving line meets the real X set in at most one cell. Another X move cannot create a four, and the counter-pair forcing step succeeds. Hence there are at most two exterior forced blocks, followed by at most two O moves to force and adopt a permanent completion. The latest handoff is O10.

The finite geometry check confirms the route counts:

| Stage | Endpoint handoffs | Quiet counter forcings | Exterior forced blocks |
|---|---:|---:|---:|
| After main X7 | 220 | 11,984 | 226 |
| After the first block and X8 | 452 | 24,610 | 24 |
| After the second block and X9 | 48 | 2,568 | 0 |

The first row accounts for all \(110\cdot113=12,430\) main histories. The 226 first blocks consist of 220 row blocks and six column blocks. The 24 second blocks split evenly between the two possible orders. These counts are checks of the geometric proof, not a stored continuation table.

## The final local repair

The last allocation needed was the corner-heavy position

\[
X_7=B\cup\{100,104\},\qquad O_6=E\cup\{122\}.
\]

It has a permanent defense after O7=64. A nearby checked allocation for
\(X_7=B\cup\{12,104\}\) supplies four unchanged planar supports. Only its
\(x=4\) support needs replacement. The new support consists of 14 cells:

\[
\{102,103,105,106,108,109,111,112,113,114,115,116,118,119\}.
\]

Its ten target intersections comprise two pairs, four triples and four
four-cell sets. Exact local minimax verifies this small joint game, while
the remaining components stay intact. The repair converts directly into the
standard five-slice certificate format. The public verifier checks the resulting
allocation from scratch and has no dependency on the nearby discovery position.

## What the certificates prove

Each stored allocation selects one coordinate slicing and five planar supports. The verifier constructs every O-live line anew. It solves each planar target game exactly with Maker moving first, then constructs two distinct reserved free cells for each crossing line. All components are disjoint and avoid every actual X and O mark. Their response policies prevent X from completing any winning line indefinitely.

The coverage tokens merely select an allocation. Every one of the 779 selected handoffs is checked against its actual marks; no saved outcome or discovery optimizer is trusted. The permanent handoff constructor produces literal target components and checks their coverage again.

Virtual O wins are ignored. The counter adapter reports an ordinary win only when the required O marks are real. A pending virtual reply is played only after the endpoint assignment has become real. These details are necessary because ordinary turns can be delayed by a forced exterior block or a counterthreat.

The gate checks all 12,995 ordered X6/X7 histories, counts and checks the geometry of every one-block and two-block route, and exercises actual delayed replies and later permanent play. It also rechecks the earlier 460-root wrapper. It does not repeat the separately published 246,905-root source gate; the result reports that dependency explicitly.

## Use

Run from `ordinary-5x5x5`:

```sh
python -B strategy_extensions/global_quiet_double_endpoint_second.py
```

The constructor starts at the complete four-round root. Each call makes one actual X move and returns O's reply:

```python
import sys
sys.path.insert(0, "strategy_extensions")
from global_quiet_double_endpoint_second import initial, advance

state = initial()
state = advance(state, 124)  # O5=20
state = advance(state, 2)    # O6=104; keep both counter completions
state = advance(state, 41)   # O7=83; adopt a permanent defense
```

The same `advance` function handles the remaining ordinary game. The proof uses the shared counter-pair adapter and the five-round source; it requires no discovery code, optimizer, or external search log.

The completed gate reports 779 checked handoffs, 116 normal fifth-move
handoffs, all 12,995 ordered X6/X7 branches, 226 first-block continuations,
24 second-block continuations, and a latest handoff or actual win at O10.
The archive uses 21, 19, 88 and 30 allocations for its four books respectively.
