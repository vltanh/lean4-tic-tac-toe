# A further complete eighth-round family

O has a permanent defense from every nonwinning position with

- fixed X cells `{59,93,107,120}` and any four additional unoccupied X cells;
- O7 cells `{0,4,31,33,62,91,124}`;
- O to play its eighth move.

Cell `(x,y,z)` is numbered `25*x + 5*y + z`, with coordinates from 0 through 4.

There are `C(114,4) = 6,672,876` positions. Exactly **14** already contain an
X winning line. Each of the other **6,672,862** positions has a legal O8 reply
followed by a permanent full-board defense. The verifier regenerates the
14 exceptions from the geometry; they are not supplied as trusted data.

This is a conditional position theorem. It supplies no strategy forcing the
fixed marks from an earlier opening. **The ordinary empty-board outcome
remains open. This certificate is not yet formalized in Lean.**

## Reproduce

From the repository root:

```sh
python3 -B ordinary-5x5x5/normal_diverse/verify.py
```

The public proof input contains **44,681 original support rows** in a
**533,370-byte** gzip archive. The verifier binds its hash and advertised
position domain, solves all planar games by exact minimax, and reconstructs
the entire support union from an empty coverage bitmap. It checks that the
complete complement consists precisely of the 14 geometric X wins.
No coverage array, saved decision diagram, or search result is an input.

The [support-union checker](../support_union/README.md) documents the exact
Hall predicates, colex enumeration, sparse final pass, and resource limit.
Python's standard library, a C++20 compiler, and Linux are sufficient.

During preparation, the original exhaustive table was independently replayed
at every position. A separate audit compared the Hall predicate with a fresh
crossing matching on all 6,672,862 nonwinning entries. The published default
reconstructs the same full domain without that table's coverage array.
