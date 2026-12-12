# All six quiet forks in the outer source

This package gives a complete ordinary defense for every quiet-fork position
in the following source:

\[
X_7\supseteq B=\{19,24,120,124\},\qquad
O_6=\{0,4,33,62,91,100\}.
\]

There are exactly **six** such positions. O plays **72** in each and obtains
a permanent Maker–Breaker defense. This result does not complete the other
positions of this source or solve the empty-board game.

## Why only six cases remain

A quiet fork is a free intersection of two unblocked lines that each already
contain three X marks. The intersection must be free; their variable X marks
are therefore disjoint. Only three X marks are available beyond the four
fixed marks in B. Consequently, the fixed occupancies of the two lines must
sum to at least three.

No live line contains more than two fixed X marks. The three lines containing
two fixed X marks lie on the face y=4. Checking the eligible line pairs on
this geometry leaves exactly one pair with a free intersection:

\[
D_1=\{24,48,72,96,120\},\qquad
D_2=\{20,46,72,98,124\}.
\]

The intersection is 72. The first diagonal already has X at 24 and 120, so
it needs one of 48 and 96. The second already has X at 124, so it needs two
of 20, 46 and 98. These choices give precisely 2×3=6 extra-mark sets:

| Extra X marks | O7 | Certificate axis | Largest local game |
|---|---:|---:|---:|
| 20,46,48 | 72 | 0 | 13 cells |
| 20,46,96 | 72 | 0 | 13 cells |
| 20,48,98 | 72 | 0 | 13 cells |
| 20,96,98 | 72 | 0 | 13 cells |
| 46,48,98 | 72 | 2 | 13 cells |
| 46,96,98 | 72 | 0 | 13 cells |

The checker regenerates the 109 winning lines and checks the necessary
carrier-pair condition. It then verifies directly that all six resulting
positions are nonterminal, have no current four, and have exactly the stated
fork site. It does not enumerate all 246,905 three-variable positions to
classify the forks.

## Permanent defenses and actual continuation

The JSON contains six literal allocations: a slicing axis and five local
support masks. The first four allocations are also the four square-source
fork defenses in `initial0_outer_forks.py`. The final two extend the result
to the cases without X20. Their correctness is checked independently of
their discovery provenance.

For each allocation the standard-library checker solves the local games
afresh, rejects occupied support cells, and reconstructs a new disjoint
pairing of all crossing lines. Every unblocked winning line contains a
defended target. The local supports and crossing pairs are disjoint, so an
X move touches at most one component; O follows that component's defensive
response. This invariant gives a continuation for the entire remaining
game.

`start(x7)` returns the actual reply 72 and its reconstructed component
policy. `advance(state, xp)` consumes one actual X move and returns an actual
O reply. It stops on an O win only when the actual O marks contain a winning
line, and reports a draw only when the board is full.

The finite regression also exercises all 111 next X moves from each root,
giving **666 actual continuation checks**. The full future guarantee comes
from the permanent component invariant, not from stopping this regression
after one further round.

## Replay

Run from the repository root:

```sh
python -B ordinary-5x5x5/strategy_extensions/initial0_outer_six_forks.py
```

The gate requires assertions and checks the strict literal-data schema,
the exact six-root domain, all local games and fresh crossing matchings,
and all 666 next replies. The maximum local support is 13 cells and every
root reaches its permanent defense at O7. No optimizer, discovery catalog,
saved coverage, external proof archive, or saved crossing matching is read.
This is an executable certificate proof, not a Lean kernel theorem.
