# Ten new fourth positions and five new third positions

The controller in `normal_fiber_openings.py` proves ten additional ordinary
fourth-position continuations, each reaching an actual O win or permanent
Maker–Breaker defense by **O9**. Together with the completed historical
sources, they close five additional third positions by **O10**.

The exact combined inventory is **45,819 fourth positions and 289 third
positions**. The fixed-O3=91 subfamily has 281 third positions. These are
specified later positions; no complete second-move or first-move class is
added, and the empty-board outcome remains open.

## Exact fourth entries

Use cell index `25*x+5*y+z`. All rows have O3=`{33,62,91}` and O to move
after the displayed X4 set. The exceptional X5 column identifies the one
arrival entering the compact source; all other 116 legal arrivals enter
the previously completed quiet normal source.

| X4 | Actual O4 | Exceptional X5 |
|---|---:|---:|
| `{1,12,19,120}` | 0 | 124 |
| `{1,24,115,120}` | 0 | 124 |
| `{1,30,90,120}` | 0 | 124 |
| `{1,52,79,120}` | 0 | 124 |
| `{1,90,92,120}` | 0 | 124 |
| `{1,90,94,120}` | 0 | 124 |
| `{1,92,94,120}` | 0 | 124 |
| `{1,95,104,120}` | 0 | 124 |
| `{1,4,95,124}` | 20 | 104 |
| `{1,4,115,124}` | 100 | 24 |

Six canonical X4 sets have the form `{1,120}` plus one of
`{90,94}`, `{92,94}`, `{52,79}`, `{90,92}`, `{30,90}`, `{24,115}`.
For each, play O4=0. Every line not already blocked by O has at most two
of the four fixed X marks. Thus any next X move leaves at most three,
and the safe normal reply O5=124 is available unless X took that cell.
The complete [general normal controller](general_normal_prefix.md) then
gives the O9 continuation. If X5=124, the new
[compact fifth controller](../normal_owned124_fibers/README.md) supplies
every later reply, also by O9.

The wrapper enumerates all 192 line-preserving board automorphisms and
the 24 preserving O3 as a set. The images containing cell 1 give exactly
the ten rows above. It transports the actual occupied sets, replies,
flat certificates, and permanent component policies. In particular,
the last two rows require actual O4 moves at 20 and 100; their exceptional
fifth moves are 104 and 24. The proof is about occupied sets, so a
transport need not preserve the order in which X's four marks arrived.

## Five third-position corollaries

With O2=`{33,62}` and O to move, play O3=91 at each of these X3 sets:

- `{1,30,90}`
- `{1,95,104}`
- `{1,24,115}`
- `{1,95,124}`
- `{1,115,124}`

Each has 119 legal X4 arrivals. Exactly one enters a newly completed
fourth row, and the other 118 enter the historical 45,807-position
inventory. The gate checks all **595 actual fourth replies**: five new
entries and 590 historical entries. The latter retain their original
continuing policies and O10 bound. No older policy is replaced.

The earlier 284 third roots and all their 33,796 child bindings remain
premises of the historical theorem. The five new roots add 595 bindings,
for 34,391 across the combined 289-root inventory. The finite census
independently checks every child in the fixed-O3=91 closure and retains
the older selected replies for the other eight third roots.

## Executable interface

`Family().start(x4)` returns the actual fourth reply and state for any
row in the table. `Family().advance(state, xp)` returns the next actual
reply and continuation. Every one of these ten fourth policies is
executable through continued permanent play without a source callback.

`Family().start_third(x3)` accepts the five new third roots. A child in
the table uses the new controller. Other children delegate to the
historical inventory interface. Its named continuing-policy callbacks
remain explicit and can be supplied as keyword arguments to `advance`.
The combined inventory is not asserted to be a complete default player
for all 45,819 positions.

## Default proof replay

From the repository root, run:

```sh
python3 -B ordinary-5x5x5/strategy_extensions/normal_fiber_openings.py \
  --report ordinary-5x5x5/strategy_extensions/normal_fiber_openings_replay.json
```

The gate first replays every original certificate and every nonterminal
ordinary branch in the compact fifth package, including all eight physical
roots. It then checks all **1,170 actual fifth replies** and **134,550
actual sixth replies** of the ten fourth roots, a terminal trace from
every fifth arrival, and a deliberate O7 permanent handoff with a further
actual response for each of the ten transported entries. The final phase
checks all 595 new third-to-fourth bindings and the exact inventory union.

The two inventory digests are:

```text
fourths 6117eac24556b3d916c4b4ac757421cde270e0a93099c7f9c23b4b601d745533
thirds  d073d34e4c5501ec0720df60d632d79ed223bbc4d1fe16639331ede56e862963
```

All current source and adapter inputs are pinned by bytes and SHA-256,
including the full certificate-transport dependencies. The large
historical coverage archives are explicit completed theorem premises;
this finite gate does not repeat their full coverage runs. The compact
source gate freshly proves its own certificates. Python assertions must
be enabled, and the replay runs under a reversible 512 MiB address-space
limit. This addition is an external finite proof, not a new Lean theorem.
