# Joining defensive components on a protected pair

A defensive component need not be disjoint from every other component.
Two components can share a **protected pair** and coordinate their replies.
This provides new compound defenses on 21 cells for 17 full winning lines
and on 24 cells for 19 lines. It does not by itself provide a defense from
an unrestricted opening.

## The composition lemma

Let a finite Maker–Breaker game be the union of target families H_i on
supports V_i. X is Maker and moves first; O only needs to prevent an X
completion. Suppose every shared cell belongs to one of a collection of
pairwise disjoint pairs P_j. A component containing an endpoint of P_j must
contain both endpoints. Its augmented target family is

    H_i together with every pair P_j incident to that component.

If every augmented local game is O-defensible, their union is O-defensible.
The conclusion also protects the shared pairs themselves. The graph of
component intersections may have cycles. The hypothesis requires a defense
with **all** of a component's incident pair targets present simultaneously;
separate defenses for each pair are insufficient.

Here is a constructive proof. Maintain a defensible local position just
before an X turn in every component. Actual X marks in a component are also
virtual X marks there. Virtual O marks are actual O marks. A virtual X mark
may be an unplayed ghost at one endpoint of a resolved interface.

When X plays a private cell, feed it to its component and use that component's
O policy. A move at an unresolved shared endpoint p is fed to every incident
component. Each such policy must answer at the other endpoint q: otherwise
X would complete the adjoined pair on its next move. Thus one actual O move
satisfies every pending local response.

A different event occurs when a local policy answers a private X move by
preemptively taking q in an unresolved shared pair {p,q}. Only that component
has received an actual X move. In every other incident component, simulate
one whole local round **Xp, Oq**. This round is legal and defensible: the
component was before X's turn, Xp cannot win immediately, and the adjoined
pair makes Oq the unique possible defense. The ghost p has now become a
virtual X mark there. Only the component that made the actual Oq reply still
needs to process a later actual Xp. All other components ignore that later
move because they already simulated it. There is no unfinished local reply
and no need for an extra actual O turn.

Once either endpoint is occupied by actual O, the interface is resolved.
It can never require a second shared response. This is why cycles among
components do not cause a chain of simultaneous obligations.

If a move is irrelevant to every active local game, O may take any free
cell. Additional O marks cannot spoil a Maker–Breaker defense. To justify
this familiar monotonicity directly, simulate a winning policy while keeping
those marks as already-owned actual O cells. If the simulated policy later
requests one, claim it virtually and spend the actual turn on any other
free cell. Actual X has fewer legal cells than the simulated opponent. If
there is no free reply, the nonwinning board is already full. An actual O
claim at a ghost X cell can simply be ignored in the corresponding virtual
game; the virtual opponent remains stronger than the real one. When an
extra O claim first resolves another interface, use the same virtual Xp,Oq
round in every incident component.

These rules preserve the local invariant after every complete actual round.
An actual X completion would also complete the corresponding virtual local
target, contradicting that component's defense. Every actual move consumes a
cell, so finite play ends without an X win.

For two components whose intersection is exactly {p,q}, there is just one
port and the hypothesis is particularly simple: both H_left + {p,q} and
H_right + {p,q} must be defensible. This is the case used by the geometric
generator below.

## Concrete local ingredients

`global_response_ports.py` contains 16 ten-cell planar supports with eight
targets and 144 thirteen-cell planar supports with ten targets. Targets are
the intersections of those supports with the rows, columns, and two diagonals
that contain at least three selected cells. The source stores support and
pair masks, not game outcomes. There are **400** protected-pair witnesses;
the exact local solver recomputes every augmented local game.

The ten-cell supports have one protected pair each. Among the selected
thirteen-cell supports, 128 have one listed pair, eight have 13, and eight
have 19. These are a sufficient collection of verified ingredients, not a
claim to classify every possible planar defense.

A representative ten-cell support is

    {0,5,6,8,11,12,13,15,16,18}

in a planar 5-by-5 numbering. Its protected pair is {8,16}. Its targets are
seven triples and the four-cell diagonal {0,6,12,18}; adjoining {8,16}
replaces the other diagonal triple {8,12,16} by its endpoint pair.

Each planar ingredient embeds in any of the 21 full five-by-five planes
of the cube. Two embeddings are joined only when their supports intersect
in exactly a protected pair. Their common full carrier contains that pair.
The union has a defense by the composition lemma. Replacing both old targets
on that carrier by their stronger common pair is exactly the minimal target
family of the augmented union.

The generator obtains **2,976** distinct full compound target families:

| Ingredients | Cells in the union | Distinct protected full carriers | Compounds |
| --- | ---: | ---: | ---: |
| Ten-cell and thirteen-cell | 21 | 17 | 384 |
| Two thirteen-cell | 24 | 19 | 2,592 |

No winning strategy for a 21- or 24-cell compound is accepted as a stored
Boolean. Its two small local port certificates and exact geometric overlap
are sufficient proof data.

## Use after actual O marks

Construct the full compound first. Then delete every target whose full
carrier contains an actual O mark, and discard cells no longer used by any
remaining target. Finally require that the retained support avoid every
actual X mark.

This order matters. An O mark in an original local support or even in its
shared interface does **not** invalidate the component: it blocks every
carrier target using that point. Deleting targets weakens Maker, so the full
compound defense still applies. Similarly, an actual X point that occurred
only in deleted targets need not invalidate the reduced component.

For example, with O={4,33,62,91} and required X mark 1, the generator supplies
2,142 reduced compounds, including 24 complete 24-cell/19-line compounds,
36 with 15 cells and 11 live lines, and 24 with 12 cells and nine live lines.
At O={0,4,33,91,124} with X at 62, 2,484 reduced compounds survive, even though
no original full-support thirteen/thirteen pair avoids all these occupied
cells. These counts describe available local components; they are not full
covers of the board and do not establish that either position is defensible.

## Independent verification

From the repository root:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_response_ports.py
python3 -B ordinary-5x5x5/strategy_extensions/global_response_port_policy.py
```

The first command recomputes all 400 local protected-pair certificates,
regenerates all geometric compounds, and checks every retained compound at
the two displayed positions. The optional `--exact-example` independently
solves one entire 24-cell/19-line compound by exact Maker–Breaker minimax,
without applying the composition lemma.

The second command audits the **actual response policy**, including the
virtual Xp,Oq rounds and ignored ghost moves. It checks all 1,225 combinations
of 35 defensible five-cell local games from its stated three- and four-cell-target
census, plus eight cyclic three-component examples. An extra outside cell
exercises spare O moves. It checks 372,707 policy positions, including 23,152
virtual pair resolutions, 9,258 simultaneous shared X moves, 99,530 ignored
ghost moves, and 321,561 extra O claims. These finite tests exercise the
implementation; the unrestricted composition theorem is the invariant proof
above, not a generalization from those tests.

The API `geometric_pair_glues(o, x)` yields `lines`, `targets`, `support`,
`parts`, `port`, and `full_rows` for use as permanent defensive components.
`verify_glue` reconstructs the two original local games, checks their port
defenses, and verifies the exact monotone reduction to the supplied position.
The new results are currently outside Lean.

## Nonplanar components with protected pairs

`global_response_cubic.py` also checks all five connected simple cubic graphs
on eight vertices. Use graph edges as twelve cells and each vertex's three
incident edges as its target. All five resulting local games are defensible.
The optional `--classify` check enumerates all 553 labeled cubic completions
with the neighbors of vertex0 fixed to 1,2,3; they fall into these five
classes and the disconnected union of two copies of K4. This is a small
abstract-graph classification, not a five-cube game search.

One class consists of two K4 graphs with an edge deleted from each, joined
by two cross edges between their deficient vertices. It has four protected
pairs and two compatible choices of two disjoint ports. The exact small
local solver checks these promises. Its carrier-intersection realizations
in the five-cube include nonplanar components.

`global_response_cubic_ports.py` joins this component to the planar ingredients
using exactly the same protected-pair lemma. It constructs the full compound
before deleting O-blocked targets. In the tight center position
O={0,4,33,91,124}, X containing62, there are 1,316 distinct surviving compounds
using strictly fewer than three cells per two live carriers:

| Retained cells | Live carriers | Compounds |
| ---: | ---: | ---: |
| 23 | 17 | 72 |
| 23 | 16 | 412 |
| 22 | 15 | 800 |
| 20 | 14 | 8 |
| 19 | 13 | 24 |

The size filter is a search choice; it is not a statement that other compounds
are useless or that these compounds fit together into a full-board cover.
Every yielded object keeps its two source components and shared port, so a
selected compound can be checked independently. This optional command
regenerates all 36,816 full cubic port embeddings, verifies the 1,316 reduced
compounds, and independently solves one whole 23-cell/17-line example:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/global_response_cubic_ports.py --exact-example
```
