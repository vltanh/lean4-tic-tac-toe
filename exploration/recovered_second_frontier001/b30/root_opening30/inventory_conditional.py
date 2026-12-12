#!/usr/bin/env python3
"""Inventory consequence only, conditional on completing second30."""
if not __debug__:raise RuntimeError('Assertions required')
from pathlib import Path
import hashlib
import json
import sys
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0,str(ROOT))
from exploration.recovered_second_frontier001.winning_attack.inventory_closure001 import domains as prior
from exploration.recovered_second_frontier001.b30.root_opening30 import domains as d


def census():
    receipt=prior.read(prior.HERE/'verified.json')
    assert receipt['complete_inventory_union'] is True and receipt['thirds']==654
    old=prior.prior_inventory()|frozenset(prior.census()[0])
    assert len(old)==654 and prior.digest(old)==receipt['third_sha256']
    group=prior.motions();routes={}
    source={d.X2|{p} for p in d.BOARD-d.X2-d.O2}
    eligible=[i for i,m in enumerate(group) if prior.image(d.O2,m)==prior.ACTUAL_O2]
    for i in eligible:
        m=group[i]
        for x in sorted(source,key=lambda v:tuple(sorted(v))):
            xx=prior.image(x,m)
            if 1 in xx and not xx&prior.ACTUAL_O2:
                routes.setdefault(xx,{'motion':i,'source_x3':sorted(x)})
    new=frozenset(routes)-old;union=old|new
    choices,domain=prior.second_census(union)
    known=sorted(set(receipt['known_second_choices'])|set(choices))
    binding=hashlib.sha256();count=0;early=0
    for raw in sorted(new,key=lambda x:tuple(sorted(x))):
        row=routes[raw];m=group[row['motion']];inverse=tuple(m.index(p) for p in d.BOARD)
        x=prior.cells(row['source_x3'],3);a,=x-d.X2
        q3=4 if a==0 else 0
        before=d.O2|{q3};actual=prior.ACTUAL_O2|{m[q3]}
        assert prior.image(x,m)==raw and prior.image(before,m)==actual and m[q3] not in raw|prior.ACTUAL_O2
        early+=a==0
        for xp in sorted(d.BOARD-raw-actual):
            cp=inverse[xp];xx=x|{cp}
            assert cp in d.BOARD-x-before
            if a==0:q4=91 if cp==33 else 33
            else:q4=d.fourth_route(xx)[2]
            assert q4 in d.BOARD-xx-before and m[q4] in d.BOARD-(raw|{xp})-actual
            assert prior.image(xx,m)==raw|{xp}
            assert prior.image(before|{q4},m)==actual|{m[q4]}
            binding.update(d.encoded([sorted(raw),row,xp,cp,q3,q4]));count+=1
    assert count==119*len(new)
    paths=[Path(__file__),HERE/'domains.py',prior.HERE/'domains.py',prior.HERE/'geometry.json',prior.HERE/'verified.json']
    report={'format':'SECOND30-CONDITIONAL-INVENTORY-GEOMETRY-V1',
            'conditional_on_complete_second30':True,'new_completeness_claim':False,
            'source_X2':sorted(d.X2),'source_O2':sorted(d.O2),'source_thirds':121,
            'prior_thirds':654,'transport_maps':len(eligible),'transported_distinct_thirds':len(routes),
            'new_thirds_if_complete':len(new),'thirds_if_complete':len(union),
            'new_early0_transports':early,'new_third_roots':prior.roots(new),
            'prior_third_sha256':prior.digest(old),'new_third_sha256':prior.digest(new),
            'third_sha256':prior.digest(union),'new_third_fourth_bindings':count,
            'binding_sha256':binding.hexdigest(),'known_second_choices_if_complete':known,
            'new_second_choices_if_complete':sorted(set(known)-set(receipt['known_second_choices'])),
            'mixed_second_census_domain':domain,'second_reply_options':{str(k):v for k,v in choices.items()},
            'empty_board_claimed':False,'complete_first_position_claimed':False,
            'proof_inputs':{str(p.relative_to(ROOT)):d.meta(p) for p in paths}}
    return report


if __name__=='__main__':
    result=census();out=HERE/'inventory_conditional.json';raw=d.encoded(result)
    if out.exists():assert out.read_bytes()==raw
    else:out.write_bytes(raw)
    print(json.dumps({k:v for k,v in result.items() if k not in ('proof_inputs','new_third_roots','mixed_second_census_domain','second_reply_options')},sort_keys=True))
