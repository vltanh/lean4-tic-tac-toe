#!/usr/bin/env python3
"""Include whole-second transports separately from the fixed-O2 third census."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
import json
import sys
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.b30.root_opening30 import inventory_conditional as first
d=first.d;prior=first.prior


def census():
    r=first.census()
    assert r==d.read(HERE/'inventory_conditional.json')
    parent={}
    for i,m in enumerate(prior.motions()):
        x=prior.image(d.X2,m);o=prior.image(d.O2,m)
        if 1 not in x:continue
        a,=x-{1};q=m[31]
        assert x=={1,a} and o=={q,62} and q not in x|{62}
        assert prior.image(d.BOARD-d.X2-d.O2,m)==d.BOARD-x-o
        parent.setdefault(a,{'motion':i,'actual_O2':q})
    assert set(parent)=={30,94}
    prior_choices=set(d.read(prior.HERE/'verified.json')['known_second_choices'])
    mixed=r.pop('known_second_choices_if_complete')
    r.pop('new_second_choices_if_complete')
    known=sorted(prior_choices|set(mixed)|set(parent))
    r.update(format='SECOND30-CONDITIONAL-INVENTORY-GEOMETRY-V2',
             mixed_inventory_second_choices_if_complete=mixed,
             separate_parent_second_transports={str(k):v for k,v in sorted(parent.items())},
             known_second_choices_if_complete=known,
             new_second_choices_if_complete=sorted(set(known)-prior_choices),
             first_projection_only_counted_the_fixed_O2_third_inventory=True)
    for path in (Path(__file__),HERE/'inventory_conditional.py',HERE/'inventory_conditional.json'):
        r['proof_inputs'][str(path.relative_to(ROOT))]=d.meta(path)
    return r


if __name__=='__main__':
    result=census();path=HERE/'inventory_projection002.json';raw=d.encoded(result)
    if path.exists():assert path.read_bytes()==raw
    else:path.write_bytes(raw)
    print(json.dumps({k:result[k] for k in ('new_thirds_if_complete','thirds_if_complete',
        'new_second_choices_if_complete','known_second_choices_if_complete',
        'separate_parent_second_transports','conditional_on_complete_second30','empty_board_claimed')},sort_keys=True))
