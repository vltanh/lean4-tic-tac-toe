# The third {1,91,120} and second choices 120 and 124

The ordinary continuation from **X3={1,91,120}, O2={33,62}** is complete:
play **O3=31**. Its opening adapter covers every later legal X move using
the completed source families below. After X1=1/O1=62, this also completes
**X2=120 with O2=33** and **X2=124 with O2=93**.

The empty-board outcome remains unresolved. No entire first-move class is
complete. These additions give 545 third positions in the fixed-O2={33,62}
inventory and nine known second-X choices after X1=1/O1=62:
{0,4,37,57,67,87,120,121,124}. The standard-O3={33,62,91} inventory
remains 52,749 fourth positions, with 425 fixed-O3=91 thirds.

## What the composition checks

The [third adapter](opening_lifts/README.md) plays O4=124 if X4=0;
otherwise it plays O4=0. Every fifth arrival then enters exactly one of
three completed ordinary controllers. It preserves their complete internal
states and checks ordinary terminal handling on the actual board.

| Component | Complete checked scope |
|---|---|
| Normal prefix | 6,786 distinct fifth starts; 780,390 sixth-entry calls, 753,710 seventh bindings and 4,662 finite callbacks |
| Owned124 controller | All 117 fifth starts after X4={1,91,120,124}, O4={0,31,33,62} |
| Early0 controller | All 117 fifth starts after X4={0,1,91,120}, O4={31,33,62,124}; 59,995 actual calls, with 13 full draws and one actual O win in the complete-play fixtures |
| Third composition | All 119 fourth entries, 13,923 ordered fourth/fifth histories and 7,020 distinct source fifths |
| Earlier fourth interfaces | All 7,140 fourth positions containing {1,120}, against O3={33,62,91}; completed public sources are explicit premises |
| Second composition | All 242 third entries and 28,798 fourth interfaces across the two orientations; six fresh paired full-board draws |

The [second adapter](opening_lifts/second.md) uses O3=91 for its 120 older
thirds and the new O3=31 policy when X3=91. The coordinate involution
`m(x,y,z)=(r(x),r(y),4-r(z))`, with `r=(0,3,2,1,4)`, preserves all
109 winning lines, fixes cells 1 and 62, and maps 120 to 124 and 33 to 93.
The transport keeps each opaque canonical source state unchanged.

## Source families

| Package | Exact initial scope | Initial finite policy depth |
|---|---|---|
| `normal31_main/source_proof` | 246,905 X7 states containing {1,91,93,120}, against O6={0,31,33,62,90,124}; 246,863 direct policies and 42 finite books | At most 1 after O7 |
| `peer_early90/source_proof` | 6,441 early90 positions and 113 owned94 positions | Pure after O7 |
| `peer_pivot24_owned124/source_proof` | Quiet H7 frames for markers 43,81,100: 6,322,6,322,6,319 positions | At most 1 after O7 |
| `peer_pivot24_early0/source_proof` | Quiet H7 frames for markers 43 and 81: 6,319 positions each | At most 1 after O7 |
| `peer_pivot24_early0/early100_ordinary/source_proof` | 6,441 ordinary100 positions: 6,431 direct policies and 10 finite books | At most 2 after O7 |
| `peer_early0_special100` | Six exact ghost100 H7 positions | At most 2 after O7 |
| `peer_pivot24_early0/actual_guards/source_proof` | 113 both-endpoint H7 positions and six mate-interception H8 positions | Pure at entry |
| `root_pivot24_forced/source_proof` | Three owned124 and six early0 initial forced H6 guards | Ordinary counters with separately bounded source policies |

Quiet pivot sources exclude their explicitly enumerated current-four positions;
the ordinary controllers send those positions to the completed actual guards.
Every finite node binds its exact occupied sets, all legal next X cells,
actual O replies and a strictly smaller remaining depth. A pure policy uses
five defensible planar supports and a fresh matching for the remaining lines.

## Proof boundary

These concrete source archives and compositions are **external Python/C++
certificate proofs**. The existing Lean theorem
`FiveCube.CounterDefense.two_endpoint_nonloss_of_books` supplies the generic
ordinary counter argument. The new archives are not newly kernel-checked
Lean instances. No uniform early permanent-handoff bound is claimed for the
ordinary counter compositions.

Every default constructor requires completed receipts and exact current code
and data hashes. Search journals and saved coverage do not supply a proof
premise. Virtual source policies continue through virtual O lines; ordinary
OWIN is accepted only on the actual O marks, and DRAW only on a full board.

## Replay

The [20-job workflow](../../.github/workflows/third31_composition.yml) runs
every full source and composition verifier in a fresh process and compares
its deterministic receipt byte for byte. The [gate manifest](gate_manifest.json)
records every command and dependency. From the repository root:

```sh
python3 -B -u ordinary-5x5x5/recovered_third_1_91_120/ci.py main31
python3 -B -u ordinary-5x5x5/recovered_third_1_91_120/ci.py early_controller
python3 -B -u ordinary-5x5x5/recovered_third_1_91_120/ci.py third
python3 -B -u ordinary-5x5x5/recovered_third_1_91_120/ci.py seconds
```

The source receipts were regenerated from the canonical paths. Normalized
certificate data retain their authenticated research bytes; executable changes
are limited to exact import/path relocation and correction of the generic
theorem's namespace label. Every final receipt pins its complete public inputs.
The [release manifest](release.json) records the exact relocations, all 20
receipt comparisons, and the unchanged public prerequisites.
