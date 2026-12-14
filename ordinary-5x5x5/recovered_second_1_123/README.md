# Complete ordinary defense after X2={1,123}, O2={31,62}

After **X1=1, O1=62, X2=123, play O2=31**. The completed controller
prevents an X win against every subsequent legal move. Cell indices are
`25*x+5*y+z`, with each coordinate in `0..4`.

This is one completed second position. **The empty-board five-cube remains
unresolved, and no whole first-move class is complete.**

## Opening and source contracts

For X3=0,120,124, the controller transports three previously completed
ordinary policies. For each of the other 118 legal X3 choices it plays
O3=0, then O4=120 when X4=124 and O4=124 otherwise. The normal branch
threatens an actual O5=93 win; surviving play enters the normal, early33,
or early91 sources. The X4=124 exception has its own complete ordinary
controller. Every source receives exactly the occupied sets its theorem
requires, and its internal continuation state is preserved.

| Checked interface | Complete scope |
| --- | ---: |
| Third entries | 121 |
| Fourth interfaces | 14,399 |
| Normal fourth/fifth histories | 821,457 |
| Histories ending in an actual O5=93 win | 800,748 |
| Early33 fifth starts | 117 |
| Ordered normal fifth/sixth bindings | 780,390 |
| Normal sixth starts | 253,460 |
| Early91 sixth starts | 6,670 |
| Early124 fourth/fifth histories | 13,806 |
| Early124 distinct fifth starts | 6,903 |
| Prior-third fourth interfaces | 357 |

The [normal controller](adversarial/normal_controller/verified.json),
[early33 controller](winning_attack/offline_recovery001/controller/verified.json),
[early91 controller](components/early91_recovery001/controller_proof/verified.json),
and [early124 controller](root_early124/controller_proof/verified.json)
have separately completed gates. Early91 checks 753,710 seventh-move
histories and 37,629 eighth-move callbacks. Early124 checks 793,845
fifth/sixth histories, all 36 first-block and 48 late-block roots, and all
their required ordinary continuations. Its 13 new source families, late
guards and previously completed inner-source adapter are explicit premises.

The [outer receipt](root_opening123/verified.json) binds every prefix entry
and all four source domains, with independent Python/C++ prefix geometry.
Its ten fresh full-game subprocesses ended in 8 full-board draws
and 2 actual O wins. These fixtures check the runtime; the
exhaustive interface gates and completed source contracts supply the
nonloss argument for every legal continuation.

## Inventory consequences

The separate [inventory gate](winning_attack/inventory_closure001/README.md) checks exact
line-preserving transports of **109 new thirds**, including all 12,971
fourth continuations. Of these, 105 contain {1,123}; the other four are
{1,9,115}, {1,19,105}, {1,29,95}, and {1,45,79}.
The fixed-O2={33,62} inventory grows from **545 to 654 thirds**.
The standard-O3={33,62,91} inventory remains **52,749 fourths**, with
425 thirds using O3=91.

The ten known complete second-X choices after X1=1/O1=62 are
**{0,4,37,57,67,87,120,121,123,124}**. The other 113 legal choices remain
outside this completed inventory. The mixed-third census closes nine of
these choices; the existing second121 theorem supplies the tenth.
The census covers the 16 O2 choices in the exact symmetry orbit of 33.
It does not exclude other defensive policies or other reply constructions.

## Proof boundary and replay

These are **external Python/C++ certificate and composition proofs**.
They are not new kernel-checked Lean instances. Existing public source
archives and the generic theorem
`FiveCube.CounterDefense.two_endpoint_nonloss_of_books` remain explicit
premises. No uniform early permanent-handoff bound is claimed for the
ordinary opening composition. A search miss is never treated as a loss.

Default constructors require completed receipts and matching current
input hashes. Ordinary O wins are checked on the actual occupied board;
virtual source wins do not terminate real play. A draw requires a full board.
The [release manifest](release.json) records 32 freshly replayed canonical
gates, their authenticated research comparisons and all public dependencies.
The [inventory release](inventory_release.json) records the separate 33rd gate.

From the repository root:

```sh
python3 -B -u ordinary-5x5x5/recovered_second_1_123/ci.py second123
python3 -B -u ordinary-5x5x5/recovered_second_1_123/winning_attack/inventory_closure001/verify.py
```

The [CI workflow](../../.github/workflows/second123_composition.yml) runs
all 32 source/composition gates and the separate inventory gate. Each
fresh result is compared with its committed deterministic receipt.
