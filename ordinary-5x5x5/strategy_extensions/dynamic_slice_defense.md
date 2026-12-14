# A full-board defense that needs the dynamic theta core

The literal position

\[
X_7=\{3,6,7,19,24,120,124\},\qquad
O_6=\{0,4,33,62,91,100\}
\]

has a complete continuing defense after **O7=72**. Its five constant-x
slice supports are

```text
15153440, 15900183, 885683, 30430397, 6551900
```

These are 25-bit planar masks in the existing slice-coordinate convention.
They reserve **63 cells**, with no planar component larger than 14 cells.
The remaining crossing obligations use **47 cells**: 15 disjoint pairs and
the 17-cell theta component. One free board cell remains unreserved.

Ordinary two-cells-per-crossing-carrier matching fails for this allocation.
The [dynamic crossing theorem](dynamic_crossing_core.md) supplies the
missing defense. This is an actual source position and an executable
full-board strategy, rather than a successful optimizer result.

## Why the local repair is needed

Keeping the ten shared theta cells free is insufficient by itself. In the
previous minimum-size slice menus, plane 1 reserves 49 and plane 3 reserves 99.
That leaves only 74 on the crossing line `{24,49,74,99,124}`, whose endpoints
24 and 124 are already X marks.

The 14-cell plane 1 mask `15900183` frees both 39 and 49 while preserving the
theta cells. It also resolves the competing use of 64: the planar line
`{104,109,114,119,124}` forces both 104 and 114 into the plane 4 defense when
109 and 119 are reserved for the theta and 124 belongs to X. The theta
carrier `{24,44,64,84,104}` therefore needs buffer 64. Freeing 39 lets the
separate crossing line `{14,39,64,89,114}` use other cells.

For this particular X7, an additional 14-cell plane 4 repair releases 123.
That allows the crossing line `{23,48,73,98,123}` to remain defended after
the plane 1 repair reserves 48. These are targeted local changes; the final
allocation is independently checked from its literal masks.

## Certificate boundary and actual policy

`dynamic_slice_defense.py` introduces an explicit certificate tag:

```python
row = {
    'reply': 72,
    'certificate': [0, [15153440, 15900183, 885683, 30430397, 6551900]],
    'crossing': 'dynamic-core-v1',
}
```

`from_allocation(x7,row)` verifies the five planar games with the existing
small exact checker, reconstructs the crossing component plan, checks all
support disjointness, and checks every live winning carrier. It returns a
state of kind `dynamic_permanent`. The ordinary static certificate checker
is unchanged and still rejects the failed matching.

```python
from dynamic_slice_defense import from_allocation, advance

state = from_allocation({3,6,7,19,24,120,124}, row)
state = advance(state, xp)
```

The continuing policy responds within the component X touches. Planar
responses preserve their checked local games. The first X move in the
theta uses its literal reply table and replaces that component by disjoint
pairs. Moves outside every support are also handled. After every actual
round the checker establishes the same complete carrier-cover invariant;
only actual O marks can produce an `OWIN` result.

## Standalone gate

```sh
python ordinary-5x5x5/strategy_extensions/dynamic_slice_defense.py
```

The gate reconstructs the full source defense, independently confirms the
failed static matching, and executes all 111 possible next X moves: 63 in
planar supports, 47 in crossing supports, and one outside. It also runs
three complete actual policy traces through their terminal results. The
crossing tables use no minimax; only the planar games use the existing
small exact solver.

The stated source position is complete. This fixture and adapter do not
claim that all 246,902 positions in the larger outer source are covered,
or that the empty-board game is solved.
