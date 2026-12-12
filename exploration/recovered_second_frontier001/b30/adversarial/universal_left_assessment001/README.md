# Proposed universal left source

The geometry supports testing a common source. It does not yet establish that
all target positions have a pure certificate.

The proposed source starts immediately after X8 with
`{1,4,93} ⊆ X8` and `O7={0,31,33,62,91,120,124}`. This exact interface would
contain the corresponding left-endpoint source for every fixed extra second
mark. It would not, by itself, prove the earlier setup, interception, or
first-block controllers for those second marks.

## Exact domain and tactical exceptions

`geometry.py` independently regenerates the 109 lines and the following counts.

| Class | Positions |
| --- | ---: |
| Raw H8 domain, C(115,5) | 153,476,148 |
| X already has a line | 1,164 |
| Nonwinning positions with two distinct current holes | 18 |
| Proposed target after these exclusions | 153,474,966 |
| Nonwinning positions with one current hole | 273,864 |

The 18 double-fours have 90 ordered H7 predecessors, collapsing to 54 actual
H7 boards against `O6={0,31,33,62,91,124}`. Of these, 36 already require a
forced O7 block and 18 are quiet forks. Their exact occupied sets are recorded
in `geometry.json`. These are concrete guards to address before attempting
the ordinary O7=120 adoption. No guard strategy is supplied by this census.

The double-fours contain an extra fixed marker only from
`{6,8,11,12,16,20,21,26,28,51,52,76,100,101}`. A restricted fixed-marker family
outside this set cannot meet these particular 18 exclusions.

## Further exact tactical screens

`forced_chains.cjs` independently rebuilds the same line geometry and all
273,864 single-four roots. After the mandatory O8 block, it explores every
sequence in which X immediately makes another four and O must answer its
unique hole. This visits 11,758 distinct equal-turn boards and 16,752 forced
arrivals, with the deepest board after O10. No such chain produces a
double-hole obstruction. Quiet X moves and O's freely chosen replies are
outside this screen.

`quiet_forks.py` exhausts all pairs of live triples with a common free cell.
It finds 2,856 quiet H8 fork roots. Each has exactly one immediate fork
constraint and exactly three O8 cells that prevent it. No root in this class
has an empty intersection of the required blocking choices. Preventing this
one tactic is not a certificate for the remaining game.

## Existing source inclusion

Exact full-board transports of the completed universal and companion sources
cover the proposed source's states containing at least one of
`{30,34,121,123}`. Inclusion supplies 25,311,393 safe positions after removing
48 already-winning states from that union. The remaining target has
128,163,573 positions. This uses completed source contracts as premises; their
archives were not replayed here.

The published universal and companion residual line hypergraphs do not simply
identify with this whole left domain: root's independent colored-incidence
test distinguishes them. Transported allocation masks can still be useful
candidate hints, provided their actual local games and matching are checked.

## Decision boundary

A common source could remove repeated fixed-marker work at this exact H8
interface. The main unresolved requirement is the source itself, followed by
actual guards and controller bindings for its exclusions. The tactical screens
found no additional forced-loss class, but they do not prove flat-format
feasibility, finite-policy feasibility, or a new opening outcome. Candidate
support coverage should be measured before committing to another large table.
