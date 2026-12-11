"""Exact conditional forced-block reductions, without new source replay.

The two main pure tables and32 special104 policies remain unproved inputs.
The published uniform and double families are explicit completed premises.
Every retiming below binds literal occupied sets and a forced pure response.
"""
if not __debug__:raise RuntimeError('Assertions required')
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import hashlib,json,sys,time
import geometry as d
CASE=d.ROOT/'ordinary-5x5x5';sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from normal_owned124_double import strategy as old_double

O6=d.O5|{104};U=d.B|{4}
V=tuple(sorted(d.BOARD-d.B-d.O5-d.R-{4}));RANK={p:i for i,p in enumerate(V)}
SPECIAL=json.loads((d.HERE/'selected104_tasks.json').read_text())
SPECIAL_X={frozenset(e['x'])for e in SPECIAL['targets']}
@lru_cache(maxsize=1024)
def live(o):
    ob=d.bits(o);return tuple(m for m in d.LM if not m&ob)
def status(x,o):return d.status(d.bits(x),live(frozenset(o)))
def maximum(x,o):return max(len(e&x)for e in d.LINES if not e&o)
def index3(extra,rank):
    i,j,k=sorted(rank[p]for p in extra);return i+j*(j-1)//2+k*(k-1)*(k-2)//6

def pure_source(ghost,x):
    final=d.O5|(d.R-{ghost})
    if len(x)!=7 or not d.B|{ghost}<=x or x&final:return None
    if status(x,final)[0]!='safe':return None
    if 4 in x:
        if ghost not in(41,83):return None
        assert U|{ghost}<=x and len(x-(U|{ghost}))==2
        return 'published_uniform',None
    if ghost==104:
        if x not in SPECIAL_X:return None
        return 'special104',index3(x-d.B-{ghost},RANK)
    return 'main'+str(ghost),index3(x-d.B-{ghost},RANK)

def forced_lift(actual,h,ghost):
    final=d.O5|(d.R-{ghost})
    if actual&final or status(actual,final)!=('four',(h,)):return None
    for erased in sorted(actual-d.B-{ghost}):
        source_x=actual-{erased};entry=pure_source(ghost,source_x)
        if entry:return {'source':entry[0],'index':entry[1],'erased':erased}
    return None


def main():
    started=time.monotonic();data=json.loads((d.HERE/'geometry.json').read_text())
    pins={str(p.relative_to(d.ROOT)):d.meta(p)for p in(Path(__file__),d.HERE/'geometry.py',d.HERE/'geometry.json',d.HERE/'selected104_tasks.json')}
    published=old_double.Family();pins.update(published.inputs)
    digest=hashlib.sha256();counts=Counter();ordinary_missing=[];early_missing=[];free_missing=[];uniform_missing=[]
    def bind(row):digest.update(d.encode(row))
    # Build the full ordinary H7 interface for an already-owned41/83. The
    # safe fixed-mate rows supply all but371 forced parents in each frame.
    # Those parents need one pure insertion, not independent111-child searches.
    for ghost in(41,83):
        mate=124-ghost
        for e in data['source_frames'][str(ghost)]['unsafe']:
            if e['kind']=='win':continue
            assert e['kind']=='four'
            x=d.B|{ghost}|set(e['extra']);h,=e['holes'];actual_o=O6|{h}
            assert status(x,O6)==('four',(h,))and maximum(x,actual_o)<=2
            for xp in sorted(d.BOARD-x-actual_o):
                actual=x|{xp};assert status(actual,actual_o)[0]=='safe'
                if xp==mate:
                    choices=[]
                    for erased in sorted(x-d.B-{ghost}):
                        shadow=actual-{erased}
                        assert old_double.BASE<=shadow and not shadow&O6
                        q,cert=published.lookup(shadow)
                        if q in actual:continue
                        assert q in d.BOARD-shadow-O6
                        if q!=h:assert status(actual,O6|{q})==('four',(h,))
                        choices.append((erased,q))
                    if not choices:ordinary_missing.append({'ghost':ghost,'index':e['index'],'xp':xp,'x8':sorted(actual)})
                    else:
                        erased,q=choices[0];counts['ordinary_forced_double_lifts']+=1
                        counts['ordinary_forced_double_same_reply'if q==h else'ordinary_forced_double_swap']+=1
                        bind(['ordinary_double',ghost,e['index'],xp,erased,q])
                else:
                    lift=forced_lift(actual,h,ghost)
                    if lift is None:ordinary_missing.append({'ghost':ghost,'index':e['index'],'xp':xp,'x8':sorted(actual)})
                    else:
                        counts['ordinary_forced_'+lift['source']+'_lifts']+=1
                        bind(['ordinary_pure',ghost,e['index'],xp,h,lift])
                counts['ordinary_forced_X8_bindings']+=1
            counts['ordinary_forced_parents']+=1
    assert counts['ordinary_forced_parents']==742 and counts['ordinary_forced_X8_bindings']==742*111
    # Exact H7 union of the proposed early104 O6=4 source. This is a source
    # obligation, not a claim that any leaf has yet been found.
    early_base=d.B|{104};early_o=d.O5|{4};ev=tuple(sorted(d.BOARD-early_base-early_o));erank={p:i for i,p in enumerate(ev)}
    assert len(ev)==115
    early_required=set()
    for raw in data['early104_X6']:
        x=frozenset(raw);assert early_base<=x and not x&early_o
        for xp in d.BOARD-x-early_o:
            xx=x|{xp};assert status(xx,early_o)[0]!='win'
            early_required.add(index3(xx-early_base,erank))
    # Earlier forced O6 roots. All have reset incidence<=2. An intercepted
    # endpoint adopts a full ordinary source via an exact O6/O7 exchange.
    # With every endpoint free, two pure source insertions feed the generic
    # counter; their occupied sets agree independently of the block order.
    for e in data['forced_X6']:
        x=frozenset(e['x6']);h=e['reply'];actual_o=d.O5|{h}
        assert maximum(x,actual_o)<=2 and status(x,d.O5)==('four',(h,))
        if h in d.R:
            assert h==104 and not x&d.R
            for ghost in(41,83):
                source=pure_source(ghost,x|{ghost});assert source is not None
                bind(['initial_forced_counter',sorted(x),h,ghost,source])
            counts['forced_O6_immediate_primary_counter']+=1
            continue
        for xp in sorted(d.BOARD-x-actual_o):
            xx=x|{xp};assert status(xx,actual_o)[0]=='safe'
            if 4 in xx:
                choices=[]
                for erased in sorted(xx-U):
                    sx=xx-{erased}
                    if status(sx,d.O5)[0]!='safe':continue
                    q=24 if {104,112}<=sx else 112 if 104 in sx else 104
                    if q in xx:continue
                    assert q in d.BOARD-sx-d.O5
                    if q!=h:
                        assert status(xx,d.O5|{q})==('four',(h,))
                        assert max(len(line&(d.O5|{q}))for line in d.LINES if not line&xx)<=3
                    choices.append((erased,q))
                if not choices:uniform_missing.append({'x7':sorted(xx),'h':h})
                else:bind(['published_uniform_retime',sorted(x),xp,h,*choices[0]])
                counts['forced_O6_uniform_retime']+=1
            elif 104 in xx:
                idx=index3(xx-early_base,erank)
                if idx not in early_required:early_missing.append({'index':idx,'x7':sorted(xx),'actual_h':h})
                if h!=4:
                    assert status(xx,early_o)==('four',(h,))
                    assert max(len(line&early_o)for line in d.LINES if not line&xx)<=3
                bind(['early104_retime',sorted(x),xp,h,idx]);counts['forced_O6_early104_retime']+=1
            elif xx&{41,83}:
                ghost=min(xx&{41,83});assert not xx&O6
                assert status(xx,O6)==('four',(h,))
                assert max(len(line&O6)for line in d.LINES if not line&xx)<=3
                bind(['ordinary_primary_retime',sorted(x),xp,h,ghost]);counts['forced_O6_owned_endpoint_retime']+=1
            else:
                lifts={}
                for ghost in sorted(d.R):
                    lift=forced_lift(xx|{ghost},h,ghost)
                    if lift is not None:lifts[ghost]=lift
                if len(lifts)<2:free_missing.append({'x7':sorted(xx),'h':h,'available':lifts})
                else:
                    pair=(41,83) if 41 in lifts and 83 in lifts else tuple(sorted(lifts)[:2]);counter,=d.R-set(pair)
                    assert counter not in xx|actual_o
                    for ghost in pair:
                        mate,=set(pair)-{ghost}
                        assert d.O5|{h,counter,mate}==(d.O5|(d.R-{ghost}))|{h}
                        counts['forced_O6_counter_'+lifts[ghost]['source']+'_lifts']+=1
                    bind(['postblock_counter',sorted(x),xp,h,counter,{g:lifts[g]for g in pair}])
                counts['forced_O6_postblock_counter']+=1
            counts['forced_O6_X7_bindings']+=1
    published.pin_check()
    report={'format':'OWNED124-FORCED-REDUCTION-GEOMETRY-V1','new_sources_proved':False,
       'conditional_on_primary_pure_sources_and_early104':True,'counts':dict(counts),
       'ordinary_forced_missing':ordinary_missing,'uniform_retime_missing':uniform_missing,
       'postblock_counter_missing':free_missing,'early104_extra_H7_obligations':early_missing,
       'early104_required_H7_count':len(early_required),'early104_excluded_H7':sorted(set(range(246905))-early_required),
       'bindings_sha256':digest.hexdigest(),'proof_inputs':pins}
    assert all(d.meta(d.ROOT/p)==m for p,m in pins.items())
    output=d.HERE/'forced_contract.json';assert not output.exists();output.write_bytes(d.encode(report))
    print(json.dumps({'counts':dict(counts),'ordinary_missing':len(ordinary_missing),'uniform_missing':len(uniform_missing),
      'free_counter_missing':len(free_missing),'early104_extra':len(early_missing),'early104_required':len(early_required),'seconds':time.monotonic()-started},sort_keys=True),flush=True)

if __name__=='__main__':main()
