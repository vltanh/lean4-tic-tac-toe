# Earliest defensive positions after noncentral openings

Fix a noncentral first X mark and any first O reply. The earliest round at which some legal continuation reaches a five-slice defense is as follows. The central coordinate planes are $x=2$, $y=2$, and $z=2$.

| First O reply | Earliest round | Opening classes | Labeled openings |
|---|---:|---:|---:|
| Center or off all three central planes | 6 | 73 | 7,996 |
| On a central plane away from the center | 7 | 79 | 7,380 |

These counts cover all 15,376 legal opening pairs with X off center. The moves up to the handoff may be chosen by both players. The defense after the handoff must handle every legal X move. The earlier universal six-round lower bound applies throughout. [Five-slice definition and universal lower bound](SLICES.md)

## Reaching rounds six and seven

The Lean certificates reach round seven for every noncentral X opening and round six for all 27 classes in which O opens on a body diagonal, including the center. They retain the five horizontal strategy books and the six O marks of the original position, optionally adding a seventh O mark. The transverse pairs may change. X occupies unused cells outside the pairs and the five original local boards. If the extra O lies in a local board, that cell already belongs to O whenever the original book asks for it. Every surviving horizontal line retains its original target. [Kernel-checked opening templates and symmetry witnesses](FiveCube/SliceOpenings.lean)

Four additional templates give round six for the other 46 classes with O off all three central planes. The O marks are $0,8,43,62,81,124$ in each template, with cell numbers $25x+5y+z$ and first O mark 8. Each template supplies five local masks. The checker solves the five local games by exact minimax. For each candidate first X cell outside the masks and O marks, it reserves that cell and matches two other distinct exterior cells to every live transverse line. The matching leaves exactly six cells for X, including its prescribed first mark. These six cannot contain a line. A transverse line meets O or its assigned pair, and a surviving horizontal line contains a nonempty local target. Likewise O has no line, so the players can put their prescribed marks first in any ordering of their final sets.

The checker verifies 192 board symmetries against all 109 lines and transports the four templates to all 5,904 labeled openings in these 46 classes. Run `python3 -m slices.noncenter_six` from this directory. [Additional six-round witnesses](slices/noncenter_six.py)

## Why a noncentral O mark on a central plane costs a round

A round-six handoff requires O at the center. Fix the slicing direction as $z$ and enumerate the five other O marks. If they hit $h$ transverse lines together with the center, the remaining transverse lines require $2(49-h)$ pair cells. Each of the five slices also requires enough free cells to protect its surviving row, column and diagonal targets. Only 113 cells are free after six rounds. [Center requirement](SLICES.md)

The axis bounds and the two elementary planar checks in the center proof leave 182,944 candidate O sets. To refine these, the checker validates 24 planar bounds by enumerating all supports smaller than the proposed bound and finding a Maker attack on every support. A two-cell target forces a response. The search also permits up to two general Maker moves, testing every relevant response. Row and column permutations and transposition transfer each verified bound whenever they map its surviving lines to the desired surviving lines. The checker verifies that every slice of every candidate receives a bound this way.

Summing those five bounds and the transverse pair cost leaves 768 candidate O sets. In every one, the center is O's only point on any central coordinate plane. This excludes all 79 indicated opening classes at round six. Permuting the coordinates gives the same conclusion for each slicing direction. From this directory, run the following commands. [Exhaustive lower-bound checker](slices/noncentral_bound.cpp)

```sh
c++ -O3 -std=c++20 slices/noncentral_bound.cpp -o /tmp/noncentral_bound
/tmp/noncentral_bound
```
