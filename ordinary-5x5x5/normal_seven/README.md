# Two further complete eighth-round families

For each of the two fixed X sets below, add any four unoccupied X cells and
give O the seven cells `{0,4,31,33,62,91,124}`. Whenever X has not already won,
O has a legal eighth reply followed by a permanent full-board defense.

| Fixed X marks | Nonwinning positions | Genuine X wins | Support rows | Compressed bytes |
|---|---:|---:|---:|---:|
| `{7,65,93,120}` | 6,672,862 | 14 | 44,288 | 503,020 |
| `{7,93,117,120}` | 6,672,862 | 14 | 39,923 | 450,429 |

Each domain consists of all `C(114,4) = 6,672,876` four-cell extensions.
The domains can overlap; their counts are not a count of distinct positions
in their union. Cell `(x,y,z)` is numbered `25*x + 5*y + z`, with coordinates
from 0 through 4.

These are conditional position theorems. They do not provide an earlier
controller forcing the fixed marks. **The ordinary empty-board outcome
remains open. These certificates are not yet formalized in Lean.**

## Reproduce

From the repository root:

```sh
python3 -B ordinary-5x5x5/normal_seven/verify.py
```

The two proof inputs total **953,449 compressed bytes**. Their manifest
binds each archive's SHA-256 and the exact position domain. The default
verifier checks every original local support by exact minimax, then calls
the [fresh support-union checker](../support_union/README.md).

The native phase independently regenerates the full geometry, every crossing
graph, and the exact component Hall conditions. Starting with an empty
coverage bitmap, it reconstructs the support union and requires that its
complete complement equal the 14 winning positions derived from the
geometry. It reads no coverage array or saved decision diagram. It imports
no discovery solver and rejects allocation, compilation, or checking failure.

During preparation, a separate exhaustive replay compared the Hall predicate
with fresh crossing matchings at every nonwinning position in each family.
Both audits passed with zero deferred response books and zero unresolved
positions. The public proof needs only Python's standard library, a C++20
compiler, Linux, and the compact source archives in this directory.
