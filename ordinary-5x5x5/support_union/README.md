# Fresh coverage from original supports

This checker proves a complete four-variable handoff family from its original
support rows. It needs no coverage array, saved decision diagram, external
solver, discovery code, or prebuilt binary.

```sh
python3 ordinary-5x5x5/support_union/verify.py TABLE.json.gz
```

The domain is four fixed X cells, seven fixed O cells, and every four-cell
extension of X. Each live line must contain at most one fixed X mark.
The Python phase uses the existing independent bulk parser and exact planar
minimax checker. It validates every original row and its local games.

A freshly compiled C++20 program independently regenerates all 109 lines,
local support cells, and crossing graphs. It constructs the exact
[component Hall conditions](../matching_reduction/README.md) for each row.
A component beyond that checker's expansion limit uses fresh matching.

The native phase starts with an empty 6,672,876-byte coverage bitmap. For
each support it enumerates all four-subsets avoiding the occupied cells,
local supports, and compulsory crossing cells. A subset is marked only
after the exact crossing predicate accepts it. Its bitmap address is the
colex rank `a + C(b,2) + C(c,3) + C(d,4)` of its four variable indices.

Once fewer than 100,000 subsets remain, the checker reconstructs that exact
remaining set from the bitmap and tests subsequent supports against it.
Discarding entries already proved cannot change the coverage union. This
switch only changes enumeration order; it adds no accepted positions.

Finally, it regenerates every winning four-cell extension directly from the
geometry. The complete bitmap complement must equal that exact sorted set
of colex indices. Both accidentally omitted nonwinning positions and
incorrectly accepted already-winning positions reject verification.

The native process has a 512 MiB address-space limit. Allocation or compiler
failure rejects the run. The Python requirements are the standard library;
the native requirements are a C++20 compiler and Linux resource limits.

The native implementation reuses the public bulk checker's parsing,
geometry, and fresh matching helpers. It is independent of the discovery
coverage generator. The Python local-game phase remains mandatory: the
native union phase alone does not establish the local defenses.

The two [normal expansion families](../normal_expansion/README.md) also have
an independently implemented fresh ZDD reconstruction. Their unchanged
default checker remains available as a second coverage algorithm.
