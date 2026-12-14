# All collisions of the diagonal counter endpoints

This is a complete permanent defense for all 115 positions

\[
X_6=\{1,4,31,93,120,a\},\qquad
O_5=\{0,33,62,91,124\},
\]

where `a` is any remaining cell. Both endpoints 31 and 93 of the diagonal
counter are already X-owned, so these positions require a separate actual
O6 continuation.

The literal input has **35 slice allocations, 1,938 bytes**, and local games
of at most **13 cells**. Every source position receives an immediate
permanent O6 defense. No variable cell is excluded and no future response
book is needed.

## Geometry

All ten fixed marks lie in the plane `x=y`. The five O marks block every
winning carrier contained in that plane. Any live carrier therefore meets
the plane at most once and contains at most one fixed X mark. Adding the
variable cell leaves at most two X marks on any live carrier.

Consequently there is no already completed X line, current four, or ignored
immediate X win while O establishes the permanent allocation. The checker
rederives the incidence bound for all 115 variable cells.

## Literal proof and reuse

The input contains only `[reply,axis,five_masks]` rows. The generic reader
from `endpoint20_opposite_source.py` independently checks every local
Maker-first game, reconstructs crossing pairs, and supplies the permanent
component policy. Its functions used here take the actual occupied sets
as arguments; they do not assume that cell 20 is X-owned.

Existing collision allocations and symmetries supplied 80 positions.
Recombining the already available GQD planar supports supplied the other
35. No new planar-game catalog was generated. Discovery coverage and
pairing outcomes are absent from the input.

`Family()` checks all 115 actual occupied sets before exposing a response
lookup. An uncovered variable raises an exception. The data contain no
saved coverage map, crossing pairs, or completion flag.

The component composition is the same as in the frozen generic reader:
slice supports are disjoint, crossing pairs avoid them and all occupied
cells, and every live carrier contains a defended target. O responds in
the unique touched component. Extra O moves can only remove obligations.
Thus every continuation prevents X from completing a carrier.

## API and gate

```python
from opposite_general_collision import Family, advance

source = Family()
state = source.respond({1,4,31,93,120,a})
state = advance(state, next_x)
```

The result has `kind`, `reply`, `x`, `o`, and `components` fields, with actual
occupied cells. Returned component lists are independent copies.

Run from the repository root:

```sh
python ordinary-5x5x5/strategy_extensions/opposite_general_collision.py
```

The gate checks all 115 actual O6 responses, two subsequent responses per
root, and returned-policy isolation. The ordinary policy accepts an O win
only on the actual board. The module proves this collision family only;
it does not claim that the larger opposite four-fixed-X source or the
empty-board game has been completed.
