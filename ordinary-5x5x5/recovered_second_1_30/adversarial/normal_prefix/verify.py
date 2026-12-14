"""Exact ordinary prefix bindings; completed provider strategies are premises."""
if not __debug__:raise RuntimeError('Assertions required')
from array import array
from collections import Counter
from itertools import combinations,product
from pathlib import Path
import argparse,gc,hashlib,json,resource,sys,time
if __package__:from . import source as s
else:import source as s
d=s.d

def independent_lines():
    out=set()
    for delta in product((-1,0,1),repeat=3):
        if not any(delta):continue
        starts=[range(5)if q==0 else(0,)if q==1 else(4,)for q in delta]
        for start in product(*starts):
            out.add(frozenset(sum((start[j]+i*delta[j])*(25,5,1)[j]for j in range(3))for i in range(5)))
    assert len(out)==109 and out==set(d.LINES)
    return out
LINES=independent_lines()
def won(x):return any(e<=x for e in LINES)
def holes(x,o):return {next(iter(e-x))for e in LINES if not e&o and len(e&x)==4}
def progress(stage,**counts):
    gc.collect();current=s.runtime.current_rss();peak=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert current<=384*1024 and peak<=384*1024,(stage,current,peak)
    print(json.dumps({'stage':stage,'rss_kib':current,**counts},sort_keys=True),flush=True)

def loaded_inputs(pins):
    for module in tuple(sys.modules.values()):
        name=getattr(module,'__file__',None)
        if not name:continue
        p=Path(name).resolve()
        if p.suffix=='.py'and p.is_relative_to(d.ROOT):
            key=str(p.relative_to(d.ROOT));assert key in pins and pins[key]==d.meta(p),key

def validate(x,before,q,node):
    assert node['x']==sorted(x) and not won(x)
    if q is None:
        assert node['kind']=='DRAW'and node['o']==sorted(before)and x|before==d.BOARD
        assert len(x)==63 and len(before)==62 and not won(before)
    else:
        assert type(q)is int and q in d.BOARD-x-before and node['o']==sorted(before|{q})
        assert (node['kind']=='OWIN')==won(before|{q})
        if node['kind']!='OWIN':
            hs=holes(x,before);assert len(hs)<=1 and(not hs or hs=={q})
        if node['kind']=='delegate':assert node==s.adopt(node['provider'],q,node['payload'])

def geometry():
    fifth_counts=Counter();sixth_counts=Counter();digest=hashlib.sha256()
    for x in d.fifths():
        assert not x&d.O4 and not won(x)
        route='OWIN'if 93 not in x else'early33'if 33 in x else'wait_sixth'
        fifth_counts[route]+=1
        if route=='OWIN':assert won(d.O4|{93})
        else:assert not holes(x,d.O4)
        digest.update(d.encoded([sorted(x),route]))
    for x in d.sixths():
        assert not won(x);sixth_counts['early91'if 91 in x else'normal']+=1
    assert dict(fifth_counts)=={'OWIN':266916,'early33':117,'wait_sixth':6786}
    assert dict(sixth_counts)=={'normal':253460,'early91':6670}
    return {'fourth_roots':7021,'fifth_roots':273819,'fifth_partition':dict(fifth_counts),
            'sixth_source_starts':dict(sixth_counts),'X4_X5_bindings':821457,'X5_X6_bindings':780390,
            'geometry_sha256':digest.hexdigest()}

def fullplay(f,root,first=None):
    q,state=f.start(root);steps=1
    while state['kind']not in('OWIN','DRAW'):
        x,o=d.cells(state['x']),d.cells(state['o']);available=sorted(d.BOARD-x-o)
        xp=first if steps==1 and first is not None else available[0]
        assert xp in available
        q,child=f.step(state,xp);validate(x|{xp},o,q,child)
        state=child;steps+=1;assert steps<=58
    return {'root':sorted(root),'first_X6':first,'terminal':state['kind'],'actual_replies':steps}

def run():
    started=time.monotonic();pins=s.input_pins();before=s.runtime.state();g=geometry()
    with s.runtime.bounded_runtime():
        f=s._SourceBoundFamily();loaded_inputs(pins)
        replies=bytearray([255])*273819;seen=array('H',[0])*273819
        fifth_counts=Counter();early_entries=set();first_digest=hashlib.sha256()
        for x in d.fifths():
            q,node=f.start(x);validate(x,d.O4,q,node);i=d.fifth_index(x)
            assert replies[i]==255;replies[i]=q
            route='early33'if node['kind']=='delegate'else node['kind'];fifth_counts[route]+=1
            if route=='early33':
                assert node['provider']=='early33'and s.early33.BASE<=x
                early_entries.add(x)
        assert dict(fifth_counts)==g['fifth_partition']and len(early_entries)==117 and 255 not in replies
        fourths=physical=0
        for pair in combinations(d.VARIABLES,2):
            x=d.BASE|frozenset(pair);state=f.after_four(x)
            assert state['x']==sorted(x)and state['o']==sorted(d.O4)and state['reply']==124
            assert not won(x)and not holes(x,d.O3);fourths+=1
            for xp in sorted(d.BOARD-x-d.O4):
                xx=x|{xp};i=d.fifth_index(xx);q=replies[i]
                assert q in d.BOARD-xx-d.O4;seen[i]+=1;physical+=1
                first_digest.update(d.encoded([sorted(x),xp,q]))
        assert fourths==7021 and physical==821457 and set(seen)=={3}
        del seen,replies,early_entries
        progress('all_fourth_fifth_bindings',fifths=273819,histories=physical)
        sixth_replies=bytearray([255])*260130;sixth_counts=Counter()
        for name in ('normal','early91'):
            for x in d.sixths():
                if ('early91'if 91 in x else'normal')!=name:continue
                q,node=f.sixth(x);validate(x,d.O5,q,node);i=d.index(x)
                assert sixth_replies[i]==255 and node['kind']=='delegate'and node['provider']==name
                assert node['payload']['x']==sorted(x)and node['payload']['o']==sorted(d.O5|{q})
                sixth_replies[i]=q;sixth_counts[name]+=1
            progress('source_entry_family',provider=name,count=sixth_counts[name])
        assert dict(sixth_counts)==g['sixth_source_starts']and 255 not in sixth_replies
        seen=array('H',[0])*260130;histories=0;second_digest=hashlib.sha256()
        for pair in combinations(d.SIX_VARIABLES,2):
            x=d.NORMAL_BASE|frozenset(pair);q,state=f.start(x)
            assert q==33 and state['kind']=='wait_sixth'and state['o']==sorted(d.O5)
            for xp in sorted(d.BOARD-x-d.O5):
                xx=x|{xp};i=d.index(xx);reply=sixth_replies[i]
                assert reply in d.BOARD-xx-d.O5
                forced=holes(xx,d.O5);assert len(forced)<=1 and(not forced or forced=={reply})
                seen[i]+=1;histories+=1;second_digest.update(d.encoded([sorted(x),xp,reply]))
        assert histories==780390 and set(seen)=={3}
        del seen,sixth_replies
        progress('all_fifth_sixth_bindings',histories=histories)
        # A real O win may finish immediately despite X's current four.
        x4=frozenset((1,6,11,30));state=f.after_four(x4);q,child=f.step(state,16)
        assert holes(x4|{16},d.O4)=={21}and q==93 and child['kind']=='OWIN'
        validate(x4|{16},d.O4,q,child)
        fixtures=[(frozenset((1,30,33,93,120)),None),
                  (frozenset((1,2,3,30,93)),4),(frozenset((1,2,3,30,93)),91)]
        plays=[]
        for x,first in fixtures:
            f.close();plays.append(fullplay(f,x,first));progress('ordinary_fixture',result=plays[-1])
        f.pin_check();loaded_inputs(pins);f.close();del f
        progress('complete_prefix')
    assert s.runtime.state()==before and s.input_pins()==pins
    report={'format':s.FORMAT,'complete_normal_fourth_family':True,**g,
            'fourth_fifth_binding_sha256':first_digest.hexdigest(),'fifth_sixth_binding_sha256':second_digest.hexdigest(),
            'all_provider_contracts_complete':True,'opaque_payloads_preserved':True,
            'actual_only_OWIN':True,'actual_win_precedes_future_X_threat_fixture':True,'ordinary_playouts':plays,
            'loaded_repository_python_inputs_bound':True,'runtime_restored':True,
            'provider_archives_replayed':False,'whole_second_claimed':False,'proof_inputs':pins}
    return report,{'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--geometry-only',action='store_true');p.add_argument('--report',type=Path);a=p.parse_args()
    if a.geometry_only:report={'complete_normal_fourth_family':False,**geometry(),'proof_inputs':s.code_inputs()};performance={}
    else:report,performance=run()
    output=a.report or d.HERE/('geometry_verified.json'if a.geometry_only else'verified.json')
    raw=d.encoded(report);assert output.resolve()not in {(d.ROOT/n).resolve()for n in report['proof_inputs']}
    if output.exists():assert output.read_bytes()==raw
    else:output.write_bytes(raw)
    if not a.geometry_only and output.resolve()==d.HERE/'verified.json':s.completed_receipt()
    print(json.dumps({'report':str(output),'sha256':hashlib.sha256(raw).hexdigest(),**performance}),flush=True)
