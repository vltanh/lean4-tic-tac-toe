#!/usr/bin/env python3
"""Render publication notes only after complete canonical and inventory receipts."""
from pathlib import Path
import argparse
import json

PREFIX = 'ordinary-5x5x5/recovered_second_1_123/'
INVENTORY = 'winning_attack/inventory_closure001/'
KNOWN = [0,4,37,57,67,87,120,121,123,124]


def replace_once(text,old,new):
    assert text.count(old) == 1, old[:120]
    return text.replace(old,new,1)


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--public',type=Path,required=True)
    p.add_argument('--research',type=Path,required=True)
    args=p.parse_args()
    root=args.public.resolve(); research=args.research.resolve(); package=root/PREFIX
    read=lambda path:json.loads(path.read_text())
    outer=read(package/'root_opening123/verified.json')
    inventory=read(package/INVENTORY/'verified.json')
    release=read(package/'release.json')
    assert release['complete_canonical_replay'] and release['all_32_receipts_fresh']
    assert outer['complete_second_position'] and outer['unresolved']==[]
    assert outer['root_X2']==[1,123] and outer['root_O2']==[31,62]
    assert outer['third_entry_bindings']==121 and outer['fourth_interface_bindings']==14399
    assert inventory['complete_inventory_union'] and inventory['thirds']==654
    assert inventory['new_thirds']==109 and inventory['known_second_choices']==KNOWN
    assert inventory['third_entry_bindings']==109 and inventory['fourth_interface_bindings']==12971
    plays=outer['fullplays']
    assert len(plays)==10 and all(row['terminal'] in ('DRAW','OWIN') for row in plays)
    results={name:sum(row['terminal']==name for row in plays) for name in ('DRAW','OWIN')}

    text=f'''# Complete ordinary defense after X2={{1,123}}, O2={{31,62}}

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
Its ten fresh full-game subprocesses ended in {results['DRAW']} full-board draws
and {results['OWIN']} actual O wins. These fixtures check the runtime; the
exhaustive interface gates and completed source contracts supply the
nonloss argument for every legal continuation.

## Inventory consequences

The separate [inventory gate]({INVENTORY}README.md) checks exact
line-preserving transports of **109 new thirds**, including all 12,971
fourth continuations. Of these, 105 contain {{1,123}}; the other four are
{{1,9,115}}, {{1,19,105}}, {{1,29,95}}, and {{1,45,79}}.
The fixed-O2={{33,62}} inventory grows from **545 to 654 thirds**.
The standard-O3={{33,62,91}} inventory remains **52,749 fourths**, with
425 thirds using O3=91.

The ten known complete second-X choices after X1=1/O1=62 are
**{{0,4,37,57,67,87,120,121,123,124}}**. The other 113 legal choices remain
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
python3 -B -u {PREFIX}ci.py second123
python3 -B -u {PREFIX}{INVENTORY}verify.py
```

The [CI workflow](../../.github/workflows/second123_composition.yml) runs
all 32 source/composition gates and the separate inventory gate. Each
fresh result is compared with its committed deterministic receipt.
'''
    (package/'README.md').write_text(text)

    path=root/'README.md';old=path.read_text()
    paragraph=next(line for line in old.splitlines() if line.startswith('The [five-cube research]'))
    new=('The [five-cube research](ordinary-5x5x5/README.md) supplies verified defensive continuations '
         'and opening reductions. Its [current frontier](ordinary-5x5x5/CURRENT_FRONTIER.md) records '
         '52,749 complete fourth-position continuations and 654 third-position continuations in '
         'the stated fixed O frames. The new [second123 composition]('
         +PREFIX+'README.md) completes X2=123/O2=31 after X1=1/O1=62, covering all 121 third entries '
         'and 14,399 fourth interfaces. Exact symmetry closure adds 109 thirds. The ten known '
         'complete second-X choices in that first-move frame are '
         '{0,4,37,57,67,87,120,121,123,124}. No entire first-move class is closed. '
         'The empty-board game remains open. Most source certificates and opening compositions '
         'are external Python/C++/JavaScript proofs. The four small '
         '[h20/h100](ordinary-5x5x5/FiveCube/H20Guard/README.md) and '
         '[h24/h104](ordinary-5x5x5/FiveCube/H24Guard/README.md) guards have complete '
         'kernel-checked Lean proofs.')
    path.write_text(replace_once(old,paragraph,new))

    path=root/'ordinary-5x5x5/README.md';old=path.read_text()
    start=old.index('The completed [third and second-position composition]')
    end=old.index('\n\nThe earlier [owned124 opening lifts]',start)
    previous=old[start:end]
    previous=replace_once(previous,'The completed [third and second-position composition]',
                          'The earlier [third and second-position composition]')
    previous=replace_once(previous,'The known second-X\nchoices are now',
                          'That milestone brought the known second-X\nchoices to')
    previous=replace_once(previous,'The fixed-O2={33,62} inventory now has **545 thirds**;',
                          'Its fixed-O2={33,62} inventory contained **545 thirds**;')
    latest='''The completed [second123 composition](recovered_second_1_123/README.md)
defends X2={1,123}, O2={31,62}, binding all 121 third entries and 14,399
fourth interfaces to four complete ordinary source families and three prior
third policies. Its exact inventory gate adds **109 thirds**, bringing the
fixed-O2={33,62} inventory to **654 thirds**. The standard-O3={33,62,91}
inventory remains **52,749 fourths**, with 425 thirds using O3=91.
The ten known complete second-X choices after X1=1/O1=62 are
**{0,4,37,57,67,87,120,121,123,124}**; the other 113 legal choices remain
outside this inventory. No complete first-move class or empty-board result
follows. All 32 source/composition gates and the separate inventory gate
have fresh canonical receipts. These concrete archives remain external
Python/C++ proofs, with existing source theorems as explicit premises.
'''
    path.write_text(old[:start]+latest+'\n'+previous+old[end:])

    path=root/'ordinary-5x5x5/CURRENT_FRONTIER.md';old=path.read_text()
    start=old.index('The fixed-O2={33,62} inventory now contains')
    end=old.index('\n\n## Complete continuations',start)
    intro='''The fixed-O2={33,62} inventory now contains **654 third positions**,
including 425 with O3=91. The new second123 composition completes
X2=123/O2=31 after X1=1/O1=62. The ten known complete second-X choices
in that frame are **{0,4,37,57,67,87,120,121,123,124}**; the other 113 legal
choices remain outside the completed second-position inventory.'''
    old=old[:start]+intro+old[end:]
    anchor='|---|---|\n'
    row=('| Second choice X2=123 after X1=1/O1=62 | The [completed ordinary composition]('
         'recovered_second_1_123/README.md) plays O2=31 and checks all 121 third entries '
         'and 14,399 fourth interfaces, with four completed source families and three prior '
         'third policies. The separate inventory gate checks all 109 new third transports '
         'and 12,971 fourth continuations, giving **654 thirds** and ten known second-X choices. '
         'All 32 source/composition gates plus the inventory gate have fresh canonical receipts. '
         'Existing public source contracts are explicit premises; no whole first-move class '
         'or new concrete Lean instance is claimed. |\n')
    path.write_text(replace_once(old,anchor,anchor+row))

    helper=research/'exploration/recovery_checkpoint/second123_canonical'
    for name in ('ci.py','gate_manifest.json'):
        raw=(helper/name).read_bytes();dest=package/name
        if dest.exists():assert dest.read_bytes()==raw
        else:dest.write_bytes(raw)
    gates=read(package/'gate_manifest.json')['gates'];assert len(gates)==32
    workflow=(root/'.github/workflows/third31_composition.yml').read_text()
    workflow=workflow.replace('Third31 and second120/124 composition','Second123 ordinary composition')
    workflow=workflow.replace('third31_composition.yml','second123_composition.yml')
    workflow=workflow.replace('recovered_third_1_91_120','recovered_second_1_123')
    workflow=replace_once(workflow,'timeout-minutes: 60','timeout-minutes: 120')
    start=workflow.index('        gate:\n');end=workflow.index('    steps:\n',start)
    workflow=workflow[:start]+'        gate:\n'+''.join('          - '+name+'\n' for name in sorted(gates))+workflow[end:]
    workflow+='''  inventory:
    name: Inventory and transported thirds
    runs-on: ubuntu-latest
    timeout-minutes: 60
    steps:
      - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1
        with:
          persist-credentials: false
      - name: Reconstruct and compare the inventory receipt
        run: python3 -B -u '''+PREFIX+INVENTORY+'''verify.py
'''
    (root/'.github/workflows/second123_composition.yml').write_text(workflow)
    print(json.dumps({'rendered':True,'known_second_choices':KNOWN,'thirds':654,
                      'new_CI_jobs':33,'fullplay_results':results},sort_keys=True))


if __name__=='__main__':
    main()
