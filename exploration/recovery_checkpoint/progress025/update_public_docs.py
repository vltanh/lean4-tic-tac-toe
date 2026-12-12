"""Update only unpinned overview documents for the completed second cases."""
from pathlib import Path

PUBLIC=Path('/workspace/scratch/039dbd639a90/lean4-publication')

def replace(path,old,new):
    p=PUBLIC/path;text=p.read_text();assert text.count(old)==1,(path,old)
    p.write_text(text.replace(old,new))

replace('README.md',
"Its [current frontier](ordinary-5x5x5/CURRENT_FRONTIER.md) records 52,749 complete fourth-position continuations and 544 third-position continuations. The completed [owned124 family](ordinary-5x5x5/owned124_controller/README.md) and its [opening lifts](ordinary-5x5x5/owned124_openings/README.md) add 6,922 fourths and 135 thirds. The seven known complete second-X choices after X1=1, O1=62 remain unchanged; no entire first-move class is closed.",
"Its [current frontier](ordinary-5x5x5/CURRENT_FRONTIER.md) records 52,749 complete fourth-position continuations and 545 third-position continuations in the stated fixed O frames. The new [third and second-position composition](ordinary-5x5x5/recovered_third_1_91_120/README.md) completes X3={1,91,120} against O2={33,62}, with O3=31, and closes X2=120/O2=33 and X2=124/O2=93 after X1=1, O1=62. There are now nine known complete second-X choices in that first-move frame: {0,4,37,57,67,87,120,121,124}. No entire first-move class is closed.")

replace('ordinary-5x5x5/README.md',
"The completed [owned124 opening lifts](owned124_openings/README.md) add\n**6,922 fourth positions and 135 third positions**, giving an exact union\nof **52,749 fourths and 544 thirds**.",
"The completed [third and second-position composition](recovered_third_1_91_120/README.md)\ndefends `X3={1,91,120}` against `O2={33,62}`, by playing O3=31.\nAll 119 fourth entries, 13,923 fourth/fifth histories and 7,020 distinct\nsource starts are bound. The second adapter checks all 242 third entries\nand 28,798 fourth interfaces in both coordinate orientations, completing\nX2=120/O2=33 and X2=124/O2=93 after X1=1/O1=62. The known second-X\nchoices are now **{0,4,37,57,67,87,120,121,124}**. No entire first-move\nclass is complete. The fixed-O2={33,62} inventory now has **545 thirds**;\nthe fixed-O3={33,62,91} inventory remains **52,749 fourths**.\n\nThe earlier [owned124 opening lifts](owned124_openings/README.md) added\n**6,922 fourth positions and 135 third positions**, bringing their source\nunion to **52,749 fourths and 544 thirds**.")
replace('ordinary-5x5x5/README.md',
"lines. The fixed-O3=91 subfamily now has 425 thirds. These additions leave\nthe seven complete second-X choices unchanged; the third `{1,91,120}`\nis still needed for the second-X=120 route.",
"lines. The fixed-O3=91 subfamily retains 425 thirds. Those earlier additions\nleft the then-seven complete second-X choices unchanged. The separate\nO3=31 third and its two second-position consequences are completed above.")

replace('ordinary-5x5x5/CURRENT_FRONTIER.md',
"The exact completed inventory is now **52,749 fourth positions and 544\nthird positions**, including 425 thirds with fixed O3=91. The completed `{0,1,4}` route also closes X2=0 and\nX2=4 after X1=1 and O1=62. Together with five earlier choices, seven\nsecond-X choices are now complete in that fixed first-move frame;\nthe other 116 remain outside the completed second-position inventory.",
"The fixed-O3={33,62,91} inventory contains **52,749 fourth positions**.\nThe fixed-O2={33,62} inventory now contains **545 third positions**,\nincluding 425 with fixed O3=91. The new O3=31 third completes X2=120 and\nX2=124 after X1=1/O1=62. The nine known complete second-X choices in\nthat frame are **{0,4,37,57,67,87,120,121,124}**; the other 114 legal\nchoices remain outside the completed second-position inventory.")
replace('ordinary-5x5x5/CURRENT_FRONTIER.md',
"|---|---|\n| Complete owned124 opening lifts |",
"|---|---|\n| Second choices X2=120 and X2=124 after X1=1/O1=62 | The [completed second adapter](recovered_third_1_91_120/opening_lifts/second.md) plays O2=33 and O2=93 respectively. It checks all 242 third entries, 28,798 fourth interfaces and six fresh paired full-board draws, preserving every opaque source state under an exact line-preserving involution. These two choices bring the known total to nine; no complete first-move class follows. |\n| Third X3={1,91,120}, against O2={33,62} | The [completed O3=31 composition](recovered_third_1_91_120/README.md) covers all 119 fourth entries, 13,923 fourth/fifth histories and 7,020 distinct source fifths: 6,786 normal, 117 owned124 and 117 early0. The source archives and generic Lean counter theorem are explicit premises. This adds one third to the fixed-O2 inventory, giving 545; the 52,749 standard-O3 fourths and 425 fixed-O3=91 thirds are unchanged. The concrete archives are external Python/C++ proofs, without a uniform early ordinary-handoff bound. |\n| Earlier complete owned124 opening lifts |")
replace('ordinary-5x5x5/CURRENT_FRONTIER.md',
"The two new choices above bring the known total to seven of the 123 legal second-X moves.",
"The four later choices X2=0,4,120,124 bring the current known total to nine of the 123 legal second-X moves.")
replace('ordinary-5x5x5/CURRENT_FRONTIER.md',
"X2=4/O2=93 after X1=1, O1=62. The seven known complete second-X\nchoices are `{0,4,37,57,67,87,121}`. The other 116 legal second choices\nand all full first-move classes still need completed strategies.",
"X2=4/O2=93 after X1=1, O1=62. The new O3=31 composition also closes\nX2=120/O2=33 and X2=124/O2=93. The nine known complete second-X\nchoices are `{0,4,37,57,67,87,120,121,124}`. The other 114 legal second\nchoices and all full first-move classes still need completed strategies.")
replace('ordinary-5x5x5/CURRENT_FRONTIER.md',
"opening lifts raise the exact union to 52,749 fourths and 544 thirds.\nThis O4 frame differs from the earlier initially-owned-124 family with\nO4=`{4,33,62,91}`. The separate third `X3={1,91,120}`, before O3 against\nO2=`{33,62}`, remains an obstruction to completing the second-X=120 route.",
"opening lifts raised their source union to 52,749 fourths and 544 thirds.\nThis O4 frame differs from the earlier initially-owned-124 family with\nO4=`{4,33,62,91}`. The separate third `X3={1,91,120}`, before O3 against\nO2=`{33,62}`, is now complete with O3=31, bringing the third inventory\nto 545 and completing the second-X=120 route and its X2=124 image.")
replace('ordinary-5x5x5/CURRENT_FRONTIER.md','the current 544-third union.','the current 545-third union.')

overview='''# The third {1,91,120} and second choices 120 and 124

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
'''
(PUBLIC/'ordinary-5x5x5/recovered_third_1_91_120/README.md').write_text(overview)
print('Updated four unpinned overview documents.')
