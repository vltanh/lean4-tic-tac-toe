# Eight more fourth positions and eight more third positions

The two [pair-24 sources](../normal_owned124_pair24/README.md) give eight
new ordinary fourth-position policies through **O9**, and eight new
third-position corollaries through **O10**. The exact completed union is
**45,827 fourth positions and 297 third positions**, including 289 thirds
with the fixed reply O3=91. No complete second-move or first-move class is
added; the empty-board outcome remains open.

## Exact fourth entries

Number cells by `25*x+5*y+z`. O3 is `{33,62,91}`, and O moves after the
displayed X4 set. The exceptional fifth move enters a new compact source;
each of the other 116 legal fifth moves enters the completed quiet normal
source under the same board automorphism.

| X4 | Actual O4 | Exceptional X5 |
|---|---:|---:|
| `{1,24,95,120}` | 0 | 124 |
| `{1,24,105,120}` | 0 | 124 |
| `{1,45,104,120}` | 0 | 124 |
| `{1,104,115,120}` | 0 | 124 |
| `{1,4,95,100}` | 20 | 104 |
| `{1,4,20,115}` | 100 | 24 |
| `{1,4,45,124}` | 20 | 104 |
| `{1,4,105,124}` | 100 | 24 |

The canonical fourth sets are `{1,24,95,120}` and `{1,24,105,120}`.
After O4=0, each O-live line contains at most two fixed X marks.
Any fifth arrival leaving 124 free therefore permits the quiet reply
O5=124 and the complete O9 normal continuation. X5=124 enters the new
fifth source. The O3 stabilizer in the 192 line-preserving board
automorphisms gives exactly the eight rows above.

`normal_pair24_openings.py` reuses the checked actual transport methods
from [the preceding adapter](normal_fiber_openings.md). It supplies its
own exact source domain, its own pinned fifth controller, and its own
third entries. The original six-pair package and all earlier controllers
are unchanged. The two source packages have separate helper module names
and can be imported together.

## Third-position corollaries

With O2=`{33,62}`, play O3=91 at these X3 sets:

`{1,24,95}`, `{1,95,100}`, `{1,45,104}`, `{1,24,105}`,
`{1,20,115}`, `{1,104,115}`, `{1,45,124}`, `{1,105,124}`.

Each has exactly one newly closed fourth child and 118 children in the
historical 45,807-position inventory. All **952 actual fourth replies**
are checked: eight new entries and 944 historical entries. The latter
retain their original continuing policies and O10 bound. Together with
the previous 34,391 third-to-fourth bindings, this gives 35,343 across the
combined 297-root inventory.

## Interface and complete replay

`Family().start(x4)` and `.advance(state, xp)` provide every actual reply
for the eight new fourth policies, including continued permanent play.
`Family().start_third(x3)` accepts the eight new third roots. Historical
children retain their named continuing-policy callbacks, supplied as
keyword arguments to `advance`. The entire inventory is not claimed to
have a complete default player.

From the repository root, run:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/normal_pair24_openings.py \
  --report ordinary-5x5x5/strategy_extensions/normal_pair24_openings_replay.json
```

The default gate freshly replays all 448 virtual, two double-endpoint,
and 226 collision certificates in the new fifth package, together with
every nonterminal actual branch of its four physical roots. The opening
phase checks all **936 fifth replies** and **107,640 sixth replies**,
a terminal trace from every fifth arrival, eight deliberate transported
O7 permanent handoffs with a further actual reply, and all 952 new
third-to-fourth bindings.

The exact combined inventory digests are:

```text
fourths c1033c66fcb7d3491e55865bc5792ea73426b6631c3ab7a5fe9ea2f56a1010c9
thirds  349df30705c523df688bfe09c665253d1918ccbf8a44543873699cb494d09644
```

All proof inputs and the preceding completed composition receipt are
pinned by bytes and SHA-256 and checked again at the end. The earlier
large source theorems remain explicit completed premises; their full
coverage archives are not replayed by this finite extension. The new
source certificates are freshly proved. Assertions must be enabled, and
the gate uses a reversible 512 MiB address-space limit. This is an external
finite proof and adds no new Lean theorem.
