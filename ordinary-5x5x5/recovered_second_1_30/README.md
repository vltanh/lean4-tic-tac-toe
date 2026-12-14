# Ordinary defenses after second choices 30 and 94

After **X1=1 and O1=62**, these completed contracts defend both second
positions against every subsequent legal X move:

| X's second choice | O's second reply | Post-reply occupied sets |
| --- | ---: | --- |
| 30 | 31 | X2={1,30}, O2={31,62} |
| 94 | 91 | X2={1,94}, O2={62,91} |

Cells use the index `25*x+5*y+z`, with coordinates in `0..4`.
The result is an ordinary nonlosing continuation from each stated prefix.
**No entire first-move class is complete, and the empty-board five-cube
remains unresolved.**

## Second30: exact ordinary routing

For X3=0, the controller plays O3=4 and enters the completed early0
family. For each other legal third move, it plays O3=0 and routes the
fourth move as follows:

| Actual fourth-position condition | O4 | Continuing family |
| --- | ---: | --- |
| 124 is free | 124 | Normal fourth family |
| 124 is owned and 93 is free | 93 | The same normal family through M52 |
| Both 93 and 124 are owned | 24 | Fourth-collision family |

M52 maps `(x,y,z)` to `(r(y),r(x),r(z))`, where
`r=(1,0,2,4,3)`. It preserves all 109 winning lines, the unordered X pair
{1,30}, and O3={0,31,62}. Moves and occupied sets are transported while
each child's internal continuation state remains unchanged.

The [outer receipt](root_opening30/verified.json) binds all **121 third
entries and 14,399 ordered fourth interfaces**. The 120 nonzero third
choices give 7,021 distinct ordinary normal fourths, 118 transported
fourths and one collision fourth, each reached in two orders. The
early0 branch supplies the other 119 fourth histories.

The [normal prefix](adversarial/normal_prefix/verified.json),
[collision controller](components/collision/controller_proof/verified.json)
and [early0 controller](root_early0/controller_proof/verified.json)
are separate completed premises. Their gates exhaust the required source
entries, finite continuations and ordinary interfaces. Ten fresh outer
full-game fixtures cover normal, transported, collision, early33,
early91 and early0 routes; nine end in full-board draws and one in an
actual O win. These fixtures test the runtime. The exhaustive interface
checks and completed source contracts establish the continuation for
every legal opponent choice.

## Second94: transport of the whole strategy

Let `R=(0,3,2,1,4)` and
`M(25*x+5*y+z)=25*R[x]+5*R[y]+4-R[z]`.
This involution preserves all 109 lines, fixes the first marks 1 and 62,
sends 30 to 94, and sends the second reply 31 to 91.

The [second94 adapter](root_second94/source.py) retains the entire parent
policy unchanged. Its [completed gate](root_second94/verified.json)
checks all **121 third entries and 14,399 fourth interfaces**, then runs
six paired parent/transported games. The paired states and terminal
outcomes must agree exactly. Five pairs reach full-board draws and one
reaches an actual O win.

## Inventory consequences

The [inventory gate](inventory_closure001/verified.json) takes the
[previous 654-third inventory](../recovered_second_1_123/winning_attack/inventory_closure001/README.md)
as an explicit completed premise. Exact line-preserving transports add
these five third positions against O2={33,62}:

| X3 | Actual O3 |
| --- | ---: |
| {1,3,34} | 4 |
| {1,8,29} | 4 |
| {1,9,28} | 4 |
| {1,45,108} | 120 |
| {1,48,105} | 120 |

All five actual starts and their **595 fourth interfaces** are checked.
The resulting fixed-O2 inventory contains **659 thirds**. The
fixed-O3={33,62,91} inventory remains **52,749 fourths**, with 425
thirds using O3=91.

The twelve known complete second-X choices after X1=1/O1=62 are
**{0,4,30,37,57,67,87,94,120,121,123,124}**. The other 111 legal
second choices remain outside this completed inventory. This is not an
impossibility result for those choices.

The second30 and second94 strategies are separate whole-position
contracts. They do not follow from the fixed-O2={33,62} third inventory
alone. The inventory gate also binds all 121 third entries from each
new second-position contract.

## Proof boundary

These are **external Python/C++ certificate and ordinary composition
checks**, with previously completed public source contracts as explicit
premises. They add no concrete kernel-checked Lean instance. The generic
`FiveCube.CounterDefense.two_endpoint_nonloss_of_books` theorem and
existing source books retain their stated hypotheses. No uniform early
permanent-handoff round is claimed for the opening strategy.

Every default provider requires a completed receipt and matching current
input hashes. Finite child policies keep their exact occupied sets and
decreasing remaining depth. Ordinary O wins are tested on the actual
board, and a draw requires a full board. Old public source archives are
not silently replayed or strengthened by the thin adapters.

The [release manifest](release.json) records **39 fresh canonical
receipts**, their authenticated research comparisons and the unchanged
public dependencies. The source data are relocated without changing
their meaning; research-path receipts are not installed as canonical
receipts. Publication combines 31 fresh canonical receipts from Actions run
48951337010, revalidated against their exact current inputs, with eight
fresh gates in its continuation. All numeric semantic comparisons remain
strict; these receipts were not all produced in one run.

## Reproduce the complete gates

Use Python 3.11 and g++ from the repository root:

```sh
python3 -B -u ordinary-5x5x5/recovered_second_1_30/ci.py second30
python3 -B -u ordinary-5x5x5/recovered_second_1_30/ci.py second94
python3 -B -u ordinary-5x5x5/recovered_second_1_30/ci.py inventory659
```

The [gate manifest](gate_manifest.json) contains every exact verifier
path, argument list and deterministic receipt:

| Gate group | Gates |
| --- | ---: |
| Normal sources and prefix | 4 |
| Early33 sources and controller | 5 |
| Early91 sources and controller | 6 |
| Fourth-collision sources and controller | 6 |
| Early0 sources, premise adapter and controller | 15 |
| Second30, second94 and inventory659 | 3 |
| **Total** | **39** |

Thirty-eight gates use file invocation. The early33 controller uses its
documented module invocation, which loads its already pinned initializer.
The [CI wrapper](ci.py) runs the full selected verifier and byte-compares
its result with the committed receipt. It uses a temporary report path wherever supported; the
default-output-only early33 controller is regenerated in place and then
compared with the saved expected bytes. The ordinary-union gate retains
its required explicit report argument.

The [public CI workflow](../../.github/workflows/second30_composition.yml)
runs all 39 gates independently with their completed public dependencies.
