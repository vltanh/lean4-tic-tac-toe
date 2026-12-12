"""Exhaust the actual6,441-root subset, with cold local games and matching."""
if not __debug__:
    raise RuntimeError('Assertions required')
from argparse import ArgumentParser
from itertools import combinations,product
from pathlib import Path
from time import monotonic
import gc,json,os,resource,sys
if __package__:
    from . import double as s
else:
    import double as s
d=s.d

def geometry():
    lines=set()
    for a in range(125):
        aa=(a//25,a//5%5,a%5)
        for b in range(a+1,125):
            bb=(b//25,b//5%5,b%5);dd=tuple(q-p for p,q in zip(aa,bb))
            if any(q not in(-4,0,4) for q in dd):continue
            lines.add(frozenset(sum((aa[j]+i*dd[j]//4)*(25,5,1)[j] for j in range(3))for i in range(5)))
    assert len(lines)==109 and lines==set(d.LINES)==set(map(frozenset,s.v.LINES))
    base=frozenset((1,4,30,93,120));before=frozenset((0,31,33,62,91,124))
    assert (base,before)==(s.BASE,s.BEFORE)
    assert all(line&before or len(line&base)<=1 for line in lines)
    variables=tuple(sorted(set(range(125))-base-before));assert len(variables)==114
    assert set(d.DOUBLE_MOTION)==set(range(125))
    assert {d.image(line,d.DOUBLE_MOTION)for line in lines}==lines
    assert d.image(s.old_d.B,d.DOUBLE_MOTION)<=base
    assert d.image(s.old_d.O,d.DOUBLE_MOTION)==before
    return variables

def loaded_bound(pins):
    out=[]
    for module in tuple(sys.modules.values()):
        filename=getattr(module,'__file__',None)
        if not filename:continue
        path=Path(filename).resolve()
        if path.suffix=='.py' and path.is_relative_to(s.ROOT):
            name=str(path.relative_to(s.ROOT));assert name in pins,('Unpinned loaded code',name)
            assert d.meta(path)==pins[name];out.append(name)
    return sorted(set(out))

def run(report=None):
    started=monotonic();pins=s.input_pins();vars=geometry();before=s.runtime.state()
    roots=continued=calls=draws=virtual_wins=0;fixtures=[]
    with s.runtime.bounded_runtime():
        f=s._CandidateFamily()
        for pair in combinations(vars,2):
            x=s.BASE|frozenset(pair);q,node=f.reply(x)
            assert node['mode']=='pure' and node['remaining']==0
            assert d.cells(node['x'])==x and d.cells(node['o'])==s.BEFORE|{q}
            assert q in s.BOARD-x-s.BEFORE and not d.won(x)
            # reply() freshly invokes the full actual local-plus-matching check.
            roots+=1
            if roots in(1,6441):fixtures.append(node)
            if roots%1024==0:print(json.dumps({'actual_roots':roots}),flush=True)
        assert roots==6441 and len(fixtures)==2
        for i,node in enumerate(fixtures):
            while node['mode']!='DRAW':
                x,o=d.cells(node['x']),d.cells(node['o']);virtual_wins+=int(d.won(o))
                xp=min(s.BOARD-x-o) if i==0 else max(s.BOARD-x-o)
                q,child=f.step(node,xp);calls+=1;xx=x|{xp}
                assert d.cells(child['x'])==xx and not d.won(xx)
                if q is None:
                    assert child['mode']=='DRAW' and d.cells(child['o'])==o
                    assert xx|o==s.BOARD and len(xx)==63 and len(o)==62;draws+=1
                else:
                    assert q in s.BOARD-xx-o and child['mode']=='pure' and child['remaining']==0
                    assert d.cells(child['o'])==o|{q};s.v.check_cert(set(xx),set(o|{q}),child['certificate']);continued+=1
                node=child
        assert continued==110 and calls==112 and draws==2
        f.pin_check();f.close();assert pins==s.input_pins();loaded=loaded_bound(pins)
    assert s.runtime.state()==before and pins==s.input_pins()
    result={'format':s.FORMAT,'complete_source':True,'positions':roots,'base_x':sorted(s.BASE),'before_o':sorted(s.BEFORE),'fresh_actual_root_checks':roots,'fresh_continued_checks':continued,'actual_continuation_calls':calls,'full_board_DRAWs':draws,'continued_virtual_O_wins':virtual_wins,'max_reply_remaining':0,'no_virtual_OWIN':True,'source_table_used_as_candidate_selector_only':True,'whole_old_source_archive_replayed':False,'runtime_restored':True,'loaded_repository_python_inputs_bound':True,'loaded_repository_python_modules':loaded,'proof_inputs':pins,'earlier_opening_claim':False}
    path=Path(report) if report else s.HERE/'double_verified.json'
    tmp=path.with_name(path.name+'.tmp');tmp.write_bytes(d.encoded(result));os.replace(tmp,path)
    print(json.dumps({'complete_source':True,'positions':roots,'seconds':monotonic()-started,'peak_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}),flush=True)
    return result

if __name__=='__main__':
    parser=ArgumentParser(description=__doc__);parser.add_argument('--report',type=Path)
    run(parser.parse_args().report)
