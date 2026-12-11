"""Geometric assessment of the alternative24/43/62/81/100 construction."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import hashlib
import importlib.util
import json
import geometry as g

R=frozenset((43,81,100))
BAD=R|{24}
XY=tuple(25*((p//5)%5)+5*(p//25)+p%5 for p in range(125))


def run():
    path=g.ROOT/'exploration/recovered_last4_early104/diagnosis/bounds.py'
    spec=importlib.util.spec_from_file_location('pivot24_bounds',path)
    b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b);b.values()
    pins={str(Path(__file__).relative_to(g.ROOT)):g.meta(Path(__file__)),
          str(Path(g.__file__).relative_to(g.ROOT)):g.meta(Path(g.__file__))}
    pins.update(b.inputs())
    receipt=path.parent/'verified_bounds.json';pins[str(receipt.relative_to(g.ROOT))]=g.meta(receipt)
    assert {frozenset(XY[p] for p in line) for line in g.LINES}==set(g.LINES)
    assert not BAD&{XY[p] for p in BAD}
    frames={};setup={}
    for name,base4,before4 in [('owned124',g.P|{124},g.O3|{0}),
                                ('early0',g.P|{0},g.O3|{124})]:
        assert {XY[p] for p in base4}==set(base4) and {XY[p] for p in before4}==set(before4)
        before5=before4|{24}
        physical=sorted(g.BOARD-base4-before4);assert len(physical)==117
        normalized={a:XY[a] if a in BAD else a for a in physical}
        assert all(a not in BAD for a in normalized.values())
        canonical=sorted(set(normalized.values()));assert len(canonical)==113
        frame_rows=[]
        for ghost in sorted(R):
            base=base4|{ghost};final_o=before5|(R-{ghost})
            variables=tuple(sorted(g.BOARD-base-final_o));assert len(variables)==113
            counts=Counter();unsafe=[];binding=hashlib.sha256()
            for j in range(1,113):
                for i in range(j):
                    index=i+comb(j,2);x=base|{variables[i],variables[j]}
                    kind,hs=g.classify(x,final_o);counts[kind]+=1
                    binding.update(g.encoded([index,kind,hs]))
                    if kind!='quiet':unsafe.append({'index':index,'x7':sorted(x),'kind':kind,'holes':hs})
            assert sum(counts.values())==6328
            bounds=[b.capacity(final_o,axis,base) for axis in range(3)]
            frame_rows.append({'name':f'{name}_pure_ghost{ghost}','base_x':sorted(base),
                'fixed_o7':sorted(final_o),'variables':list(variables),'degree':2,
                'raw_H7':6328,'counts':dict(counts),'unsafe':unsafe,
                'capacity_lower_by_axis':bounds,'free_after_O7':111,
                'candidate_axes':[axis for axis,value in enumerate(bounds) if value<=111],
                'binding_sha256':binding.hexdigest(),'complete_source':False})
        frames[name]=frame_rows
        categories=Counter();special=[];unique={}
        for a in canonical:
            x5=base4|{a};assert g.classify(x5,before5)[0]=='quiet'
            for xp in g.BOARD-x5-before5:
                x6=x5|{xp};kind,holes=g.classify(x6,before5)
                assert kind!='X_win'
                key=','.join(map(str,sorted(x6)))
                if kind!='quiet':
                    categories[kind]+=1;unique[key]={'x6':sorted(x6),'kind':kind,'holes':holes}
                elif x6&R:
                    assert len(x6&R)==1
                    categories['owned_endpoint']+=1
                else:
                    unsafe=[]
                    for ghost in sorted(R):
                        status,hs=g.classify(x6|{ghost},before5|(R-{ghost}))
                        if status!='quiet':unsafe.append([ghost,status,hs])
                    categories[f'ordinary_quiet_unsafe{len(unsafe)}']+=1
                    if len(unsafe)>1:special.append({'x6':sorted(x6),'unsafe':unsafe})
        setup[name]={'physical_fifths':117,'canonical_fifths_after_XY':113,
                     'normalization':[[a,normalized[a]] for a in physical if normalized[a]!=a],
                     'ordered_X6_counts':dict(categories),'distinct_forced_or_fork_H6':list(unique.values()),
                     'multiple_unsafe_endpoint_occurrences':special,
                     'all_remaining_controller_bindings_unproved':True}
    assert all(g.meta(g.ROOT/n)==pin for n,pin in pins.items())
    return {'format':'THIRD31-PIVOT24-ASSESSMENT-V1','complete_source':False,
            'complete_fifth_or_third':False,'native_queries':0,'frames':frames,'setup':setup,'proof_inputs':pins}


if __name__=='__main__':
    result=run();raw=g.encoded(result);out=g.HERE/'pivot24.json'
    if out.exists():assert out.read_bytes()==raw
    else:out.write_bytes(raw)
    print(json.dumps({'path':str(out),'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
        'frames':{f['name']:{'counts':f['counts'],'capacity':f['capacity_lower_by_axis']} for fs in result['frames'].values() for f in fs},
        'setup':{k:{n:v for n,v in a.items() if n in ('ordered_X6_counts','canonical_fifths_after_XY')} for k,a in result['setup'].items()}},sort_keys=True),flush=True)
