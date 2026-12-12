# A defensive continuation after any two rounds

After **every legal history of two complete rounds**, there exists a legal continuation to a five-slice defense by round twelve. This covers 58,148,250 distinct positions, or 232,593,000 ordered four-ply histories. The middle moves can be chosen by both players. Once the handoff is reached, O can prevent X from winning against every continuation.

The checker starts from five legal positions with six, seven or eight marks per player. It verifies their disjoint transverse pairs and reconstructs the targets on each of the five planar supports. Exact local minimax verifies that O can defend each support when X plays first.

To incorporate two prescribed X and two prescribed O marks, the checker extends a source position as follows.

- A prescribed mark already owned by its player is retained.
- For a new mark in a transverse pair, award the other cell to the other player. One additional round settles each activated pair. If both prescribed players use the same pair, their assignments must agree.
- A new X mark in a planar support can be answered in that same support using its local defense. At most one prescribed X mark is added per planar support. Prescribed O marks are confined to the source O set and transverse pairs, so the response in one local game leaves the other prescribed moves available. For an irrelevant X move, O may take any other free cell of that support and retain its defense.

At most four extra rounds are needed. Each activated transverse pair now meets O. Each affected planar support retains its defensive continuation, with already occupied cells removed. Before accepting the extension, the checker verifies that X has no complete line and that O cannot have a complete line for any placement of its local responses. Thus the final X and O sets can be ordered to begin with the prescribed four-ply history, without either player winning before the handoff.

The 192 verified symmetries reduce the unordered X pairs to 97 representatives. For each representative the checker tests every pair of distinct remaining O cells, giving $97\binom{123}{2}=727{,}791$ tests. [Five source positions and local verification](slices/two_rounds.py) · [Full four-ply coverage](slices/two_rounds.cpp)

Run from this directory.

```sh
c++ -O3 -std=c++20 slices/two_rounds.cpp -o /tmp/fivecube-two-rounds
python3 -B -m slices.two_rounds /tmp/fivecube-two-rounds
```
