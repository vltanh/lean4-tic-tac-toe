# The whole X124 endpoint exception is complete

O has an ordinary nonlosing continuation from every one of the **117** positions

\[
X_5=\{1,4,120,124,a\},\qquad O_4=\{0,33,62,91\},
\]

where `a` is any other free cell. O wins on the actual board or establishes a
permanent defensive policy by **O10**. Cell indexing is `25*x+5*y+z`.

The input is **107,941 bytes** of literal slice allocations. All local games
have at most **15 cells**. It contains no saved game outcomes, crossing
matchings, or source-coverage map. The reader independently reconstructs all
19,323 principal source positions and 1,665 actual next-turn responses.
This completes this occupied-set family; the empty-board game remains open.

## 1. Two rich carriers control the initial detour

Put `B={1,4,120,124}` and `P={x=y}`. The only live carriers contained in P are

\[
R=\{120,121,122,123,124\},\qquad C=\{4,34,64,94,124\}.
\]

They meet only at the fixed X mark 124. Every other live carrier meets B at
most once. Thus X5 has at most three marks on any live line. Unless `a=20`,
O can safely play **O5=20**. The already completed
[endpoint-20 exception](endpoint20_interception.md) handles `a=20`, by O9.

After X6 there are only two non-B X marks. A four requires both to lie on R
or both to lie on C: exactly six unordered occupied sets. O blocks the
remaining cell `h`. Every other rich carrier contains neither new mark;
every nonrich carrier contains at most one. Hence **all surviving carriers
reset to at most two X marks**. X7 cannot create a four, so O has a free
setup turn. This is the same separated-carrier argument formalized in
[`SeparatedCarriers.lean`](../FiveCube/SeparatedCarriers.lean).

## 2. A counter replaces the unbounded continuation tree

Normally play O6=104. O then owns 20,62,104 on the body diagonal
`{20,41,62,83,104}`. The free counter pair is `Q={41,83}`.

For each virtual endpoint assignment, the source supplies a complete
permanent Maker–Breaker defense. Actual exterior fours force the same
block in both virtual policies. A quiet exterior move lets O take 83,
forcing X to take 41; O then makes the pending source reply. Taking an
endpoint voluntarily adopts the corresponding source immediately.
Refusing a counter is declared a win only after the actual O line is made.
The generic [counter-pair adapter](global_quiet_double_counter_pair.py)
ignores virtual O wins.

Every interception is included in five finite families:

| Source | Fixed X marks | O before its next reply | Positions |
|---|---|---|---:|
| Virtual 41 | B plus 41 | `{0,20,33,62,91,104}` | 6,328 |
| Virtual 83 | B plus 83 | The same set | 6,328 |
| Early X104 | B plus 104 | `{0,20,33,62,91,112}` | 6,441 |
| Both counter endpoints | B plus 41,83 | `{0,20,33,62,91,104}` | 113 |
| Both X104 and X112 | B plus 104,112 | `{0,20,24,33,62,91}` | 113 |

The first three rows have two variable X marks; the last two have one.
The virtual sources play the other counter endpoint when quiet. Their six
current-four positions instead receive their unique forced block and an
immediate permanent defense. The double-endpoint source is also immediate.

If X104 is already present after X6, O preplays 112. If both 104 and 112
are X-owned, O instead plays 24. These choices lead exactly to the last
three table rows, with no excluded variable cells.

## 3. One more turn closes the hard source positions

The early-X104 family has **6,429 direct O7 defenses** and **twelve complete
O8 books**. Eleven deferred positions have a current four. Their forced
block resets every surviving line to at most two X marks, so every next X
move is safe while O establishes its permanent allocation. The remaining
quiet position has variable marks `{24,64}`; O7=34 and all 111 actual X8
replies are checked explicitly.

The X104/X112 family has **110 direct defenses** and **three complete O8
books**. The variable marks 108 and 116 require their opposite forced block.
For variable mark 100, O7=108 blocks the sole live triple. Each book covers
all 111 legal next moves. These are actual two-turn ordinary continuations,
not an assertion that the first O reply already provides a permanent cover.

The source data comprise 1,523 direct allocations and 551 allocations in
these fifteen later books. All small games and actual crossing matchings
are freshly verified. The local exact checker never searches the ordinary
125-cell game tree.

## 4. An earlier block is replayed into the same sources

Suppose X6 creates a four using the two non-B marks `a,b`, and O6 blocks at
`h`. If X7=104, take the early-X104 source at the same X7 occupied set.
Its forced reply is h after the virtual O6=112. Exchanging those two O moves
makes the actual O7=112 and yields exactly the same occupied sets, including
any pending O8 book.

Otherwise O7=104 creates the counter. To construct a virtual policy, delete
one of a,b and h, enter the original seven-X source, then replay the deleted
X mark. The reply is forced to h, giving exactly the required eight-X
virtual completion. No new two-variable source is needed.

When both endpoints have become real, a double-endpoint source could itself
choose the deleted X cell. The implementation explicitly tries the other
erasure in that case. In the concrete problematic pair `{121,122}`, retaining
121 selects O122, while retaining 122 selects O100; replaying 121 is then
legal and forces O123. If a source has already played h, its next legal
reply becomes the actual reply instead. The full gate checks every such
actual retiming; it never assumes that an arbitrary source selector has
this additional property.

## 5. Why O10 is a uniform bound

Three distinct historical four-carriers require at least ten X marks.
If their four-element X subsets used at most nine marks, linearity forces
all three pairwise intersections to be distinct X marks and their union
to contain exactly nine marks. The three carriers are therefore coplanar.
By X9 these would be all X marks, including B. The noncollinear points
1,4,120 force their plane to be P. But only R and C are live in P, a
contradiction. A concurrent triple already needs ten marks.

A blocked carrier can never become a later threat, so historical carriers
are distinct. Before X10 there can consequently be at most two forced
blocks. For a counter established on O6, the latest sequence is two blocks
on O7/O8, a counter on O9, and adoption on O10. An earlier O6 block leaves
at most one additional block after the O7 counter setup. Direct and later
source routes finish by O8; the special a=20 route finishes by O9.

## Verification and actual play

```sh
python -B ordinary-5x5x5/strategy_extensions/uniform_endpoint_exception.py
```

The full gate checks all 6,670 unordered X6 sets, representing 13,340 ordered
histories in the a≠20 branch, and freshly replays the a=20 controller. It
also checks all 19,323 source entries, 1,665 O8 responses, 678 continuations
after an initial block, 1,332 further replies after a blocked endpoint
entry, and 555 reordered O8 responses. Two actual traces attain O10, and a
counter-refusal trace verifies an actual O win. Returned-policy isolation
and proof-input hashes are checked too. The recorded run passed in 129.4 s.

```python
from uniform_endpoint_exception import Family, initial, advance

family = Family()       # Runs all source gates before exposing policies.
state = initial(a)      # Makes actual O5.
state = advance(state, next_x, family)
```

The generic reset lemma is compiled Lean. The concrete source family,
ordinary controller, and three-carrier bound here remain an external
computer-assisted proof; this module does not claim a new Lean theorem or
an empty-board solution.
