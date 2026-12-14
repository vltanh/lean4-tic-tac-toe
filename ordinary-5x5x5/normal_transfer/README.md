# Complete fixed-32 eighth-round family

O has a permanent defense from every nonwinning position with

- fixed X cells `{1,32,93,120}` and any four additional unoccupied X cells;
- O7 cells `{0,4,31,33,62,91,124}`;
- O to play its eighth move.

Cell `(x,y,z)` is numbered `25*x + 5*y + z`, with coordinates from 0 through 4.
There are `C(114,4) = 6,672,876` positions. Exactly **12** already contain
an X winning line. Every other position, **6,672,864** in total, admits a
legal O8 reply followed by a permanent full-board defense.

This closes the late-position family whose earlier
[frozen transfer experiment](../strategy_extensions/transfer_zdd.md) left
59,194 gaps. That experiment remains a correct measurement of its smaller
support pool. The present proof uses a larger pool and additional checked
supports, and establishes the complete family.

This is a conditional position theorem. It does not supply an opening
controller forcing the displayed marks. **The ordinary empty-board outcome
remains open. This certificate is not yet formalized in Lean.**

## Reproduce

From the repository root:

```sh
python3 -B ordinary-5x5x5/normal_transfer/verify.py
```

The public input is **48,201 original support rows** in a **518,215-byte**
gzip archive. The wrapper checks its SHA-256 and exact domain. Python then
solves every local game from its rules. A freshly compiled C++20 program
regenerates the board geometry and crossing graphs, derives the exact
component Hall conditions, and reconstructs the complete support union
from an empty coverage bitmap.

The complete complement must equal the independently regenerated set of
12 X-winning positions. No coverage array, saved decision diagram, search
checkpoint, or discovery solver is an input. Allocation or compilation
failure rejects verification. See the
[support-union checker](../support_union/README.md) for the enumeration
invariant, fresh-matching fallback, and resource limit.

The original exhaustive table is also independently replayed during
preparation. Its matching audit and the published fresh-union replay check
the same exact position domain through separate enumeration paths.
