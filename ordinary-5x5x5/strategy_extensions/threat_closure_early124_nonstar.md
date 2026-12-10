# All sixteen early-corner nonstar fours close at O7

After the main prefix, let

```
B  = {1,120}
O4 = {4,33,62,91}
O5 = O4 union {0}.
```

Suppose the quiet X5 position contains B, and X6 takes124 and creates a
four on a line not containing B. **Every such position has a complete
ordinary nonloss continuation.** O6 blocks the four; after any legal X7,
O7 enters a permanent Maker–Breaker defense. No additional ordinary setup
round is required.

This closes exactly the sixteen nonstar-four cases left in the early124
domain of [the quiet setup adapter](threat_closure_quiet_setup.md). It does
not cover that adapter's remaining quiet early124 or delayed124 domains,
and does not claim an empty-board outcome.

## Geometry reduces the domain to sixteen roots

Cell coordinates use `25*x + 5*y + z`. Of the seven winning lines through
corner124, one contains120, one is blocked by4, and one is blocked by0
and62. The remaining four are

```
{24,49,74,99,124}       {104,109,114,119,124}
{20,46,72,98,124}       {100,106,112,118,124}.
```

For one of these lines L and a hole h in `L minus {124}`, the entire X6
position is forced to be

```
X6 = B union (L minus {h}).
```

There are four choices of h on each of four lines: sixteen roots. X5 is
obtained by removing124. Its three marks on L cannot make a four, and
any other live line meets L and B at most once. Thus this is a quiet
main X5 root and the new four at X6 is unique. O6 must occupy h.

The same incidence argument makes the next round safe. Once O6 blocks L,
every surviving winning line contains at most two fixed X6 marks: at
most one from L and at most one from B. Consequently every legal X7
contains at most three X marks on a surviving line. The O7 strategy can
therefore be selected from a one-variable source without an intervening
forced-block tree.

## Eight sources and a checked symmetry

Exchanging x and y preserves every winning line, B, and O5. It exchanges
the two lines in each row above. Only the following eight canonical
sources are stored:

| Canonical hole | Reflected hole | Literal slice allocations |
|---:|---:|---:|
|20|100|40|
|24|104|34|
|46|106|31|
|49|109|38|
|72|112|45|
|74|114|50|
|98|118|36|
|99|119|55|
|**Total**||**329**|

Each source fixes six X marks and six O marks. Its domain is all113
remaining cells for X7. This gives904 canonical source positions and
1,808 actual positions including their reflected images. The source data
occupies17,591 bytes. It contains replies, slicing axes, and literal
25-bit support masks; it contains no saved coverage claims or matching
assignments.

## Why each handoff remains safe for the rest of the game

Each allocation reserves supports in five parallel coordinate planes.
For every still-live winning line within a plane, its intersection with
that plane's reserved support is an attacker target. Exact local minimax
checks a defender strategy for these targets. The largest reserved local
support in the data has18 cells.

Every other live winning line receives two distinct free cells through a
fresh bipartite matching. These pairs are disjoint from each other and
from all five planar supports. When X plays in a local game, O follows
that game's checked response; when X takes one endpoint of a pair, O
takes its mate. The disjoint supports let these responses coexist. Every
winning line is protected by one of the local games or by one of the
pairs, so X cannot complete a line.

The implementation uses the existing strict `OneVariableSource` reader.
For each of its113 positions, it reconstructs an actual legal O7 reply,
checks the local target games, and recomputes the crossing-line matching.
The gate separately reconstructs all eight reflected sources in their
actual coordinates. It also exercises actual post-handoff replies and
reports an O win if one occurs during ordinary play.

## Logical reuse behind the small source data

Most source positions reuse an existing planar allocation, or an
allocation transported across a hole change or the common rank exchange
`1 <-> 3`. Every transported allocation is checked again at its actual
occupied cells.

Two further reductions avoided extra-round response books.

First, a checked global component defense can be projected to a plane:
retain only targets whose **full winning-line carriers** lie in that
plane, then remove cells unused by the retained targets. Removing targets
weakens the attacker's objective, so the retained disjoint components
still form a defense. This supplied useful planar supports that were
absent from the earlier discovery catalog. Merely intersecting arbitrary
targets with a plane would not justify this argument.

Second, when a new X cell touches one component of a nearby allocation,
the other components can remain fixed. Release the damaged component,
occasionally one or two adjacent pair components, and solve only the
remaining small target game. Fresh global checks then bind the repaired
defense. The final h49/q87, six h74 residuals, nine h72 residuals, and
h99/q106 all closed this way. The final h99/q106 repair replaced only its
17-cell x=4 planar support. No broad continuation tree was added.

These discovery arguments explain how the compact data was found. The
verification boundary is simpler: the final literal masks must pass the
actual local games and matching checks, independently of their origin.

## Reproduction and API

Run from the repository root:

```bash
python3 -B ordinary-5x5x5/strategy_extensions/threat_closure_early124_nonstar.py
```

The default gate checks all sixteen geometric roots,904 canonical source
positions,1,808 actual source positions,32 real API handoffs, and64 later
ordinary replies. It requires assertions enabled and rejects optimized
Python mode. The verification uses the published strategy-extension
helpers, with no solver, discovery script, or larger source archive.

The interface starts at the pending O6 turn:

```python
family = Family()
reply, node = start([1,46,72,98,120,124])  # reply is the forced block20
reply, node = advance(node, 2, family)    # actual O7 and a permanent defense
reply, node = advance(node, next_x, family)
```

The first call plays only O6. Each `advance` consumes one actual X move
and returns one actual O response. A terminal `OWIN` or `DRAW` state is
not advanced further.

Files: [controller and gate](threat_closure_early124_nonstar.py) and
[literal source data](threat_closure_early124_nonstar.json).
