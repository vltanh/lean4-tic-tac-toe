"""Bounded actual H8 books from checked H7 deletion shadows and native repairs."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from collections import Counter
from contextlib import ExitStack
import argparse
import fcntl
import importlib.util
from pathlib import Path
import sys
import time
HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(HERE/'candidate'),str(HERE/'source_proof')]
import common as r
import source as s
from marking import native_inputs
d=r.d
spec=importlib.util.spec_from_file_location('remaining124_finite_engine',HERE/'candidate/engine/engine.py')
engine=importlib.util.module_from_spec(spec);sys.modules[spec.name]=engine;spec.loader.exec_module(engine)

def flat(x,o,cert):
    r.check_certificate(x,o,cert)
    assert not d.holes(x,o)
    return [cert[0],list(cert[1])]

def loaded_pins():
    result={}
    for module in tuple(sys.modules.values()):
        value=getattr(module,'__file__',None)
        if value:
            path=Path(value).resolve()
            if path.is_relative_to(d.ROOT) and path.suffix=='.py':
                result[r.relative(path)]=r.meta(path)
    return result

def read_snapshot(directory,frame):
    latest=r.read(directory/'latest.json');snapshot=(d.ROOT/latest['snapshot']).resolve()
    assert snapshot.parent==directory/'snapshots'
    assert r.meta(snapshot/'manifest.json')==latest['manifest']
    manifest=r.read(snapshot/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    assert set(manifest['files'])=={'table.json','table.coverage','classification.bin','report.json'}
    pins={r.relative(directory/'latest.json'):r.meta(directory/'latest.json'),
          r.relative(directory/'inputs.json'):r.meta(directory/'inputs.json'),
          r.relative(snapshot/'manifest.json'):r.meta(snapshot/'manifest.json')}
    for name,pin in manifest['files'].items():
        assert r.meta(snapshot/name)==pin;pins[r.relative(snapshot/name)]=pin
    table=r.read(snapshot/'table.json')
    assert table['frame']==frame.record() and table['candidate_only'] is True
    assert table['complete_source'] is False and table['saved_selectors_used'] is False
    for name,pin in table['inputs'].items():
        assert r.meta(d.ROOT/name)==pin;pins[name]=pin
    rows=[r.normalize(row,frame) for row in table['supports']]
    assert len({r.encoded(row) for row in rows})==len(rows)
    tokens=s.binary(snapshot/'table.coverage',frame.total)
    assert all(0<=v<=len(rows) for v in tokens)
    assert (snapshot/'classification.bin').read_bytes()==frame.flags()
    assert sum(bool(v) for v in tokens)==table['covered']
    return snapshot,rows,tokens,pins

def run(a):
    began=time.monotonic();frame=d.Frame('early120')
    directory=a.discovery.resolve();output=a.output.resolve()
    assert directory.is_relative_to(d.ROOT) and output.is_relative_to(d.ROOT)
    assert not output.exists()
    output.mkdir(parents=True)
    with ExitStack() as stack:
        for path in (directory/'writer.lock',output/'writer.lock'):
            stream=stack.enter_context(path.open('a'))
            fcntl.flock(stream,fcntl.LOCK_EX|fcntl.LOCK_NB)
        snapshot,rows,tokens,pins=read_snapshot(directory,frame)
        pins.update(r.inputs());pins.update(native_inputs());pins.update(s.code_inputs());pins.update(loaded_pins())
        for path in (Path(__file__),HERE/'candidate/engine/engine.py',HERE/'candidate/engine/native_finder.cpp'):
            pins[r.relative(path)]=r.meta(path)
        identity={'format':'REMAINING-FOURTH124-FINITE-INPUTS-V1','candidate_only':True,
                  'complete_source':False,'inputs':dict(sorted(pins.items())),
                  'snapshot':r.relative(snapshot),'parameters':{k:v for k,v in vars(a).items() if k not in ('discovery','output')}}
        r.atomic(output/'inputs.json',identity,immutable=True)
        zeros=[i for i,v in enumerate(tokens) if not v]
        zeros.sort(key=lambda i:(0 if d.holes(frame.decode(i),frame.before) else 1,i))
        selected=zeros[:a.parents];trials={};counts=Counter();stopped=False
        masks={h for row in rows for h in row[2]}
        frequency=Counter(next(iter(set(row[0])-frame.before)) for row in rows)
        preferred=list(dict.fromkeys([104,100,24,41,83,*[q for q,n in frequency.most_common()],122,121,123]))
        before=r.runtime.state();engine.build()
        def record(index,node,xp,q,cert,origin):
            xx=frozenset(node['x'])|{xp};oo=frozenset(node['o'])|{q}
            cert=flat(xx,oo,cert);counts['fresh_actual_H8_checks']+=1
            offer={'candidate_only':True,'complete_source':False,'index':index,'parent_reply':next(iter(set(node['o'])-frame.before)),
                   'x':sorted(xx),'o':sorted(oo),'xp':xp,'reply':q,'certificate':cert,'origin':origin}
            with r.commit_section():
                r.append(output/'offers.jsonl',offer)
                node['book'][str(xp)]=[q,cert];node['unknown'].remove(xp)
        def shadow(index,node,xp):
            xx=frozenset(node['x'])|{xp};actual_o7=frozenset(node['o'])
            q7,=actual_o7-frame.before
            for erased in sorted(xx-frame.base):
                sx=xx-{erased};si=frame.index_of(sx);token=tokens[si]
                if not token:continue
                oo,axis,masks=rows[token-1];virtual_o7=frozenset(oo)
                if erased in virtual_o7:continue
                source_q,=virtual_o7-frame.before
                try:
                    certificate=flat(sx,virtual_o7,[axis,masks]);counts['fresh_shadow_H7_checks']+=1
                    later,cert=r.proof.response.defensive_response(xx,virtual_o7,erased,certificate)
                except AssertionError:
                    counts['rejected_shadow_candidates']+=1;continue
                assert type(later)is int and later in d.BOARD-xx-virtual_o7
                final=virtual_o7|{later}
                if source_q==q7:q8=later
                elif later==q7:q8=source_q
                else:continue
                assert q8 in d.BOARD-xx-actual_o7 and final==actual_o7|{q8}
                try:flat(xx,final,cert)
                except AssertionError:
                    counts['rejected_actual_shadow_leaves']+=1;continue
                record(index,node,xp,q8,cert,{'kind':'deletion_shadow','index':si,'erased':erased,'source_reply':source_q,'virtual_later_reply':later})
                counts['shadow_leaves']+=1
                return True
            return False

        try:
            with r.runtime.bounded_runtime(),r.deadline(a.seconds):
                with engine.Finder(masks,seed=a.seed,local_calls=a.local_calls,options=a.options) as finder:
                    for index in selected:
                        x=frame.decode(index);forced=d.holes(x,frame.before)
                        choices=list(forced) if forced else [q for q in preferred if q in d.BOARD-x-frame.before][:2]
                        assert choices and len(forced)<=1
                        trials[str(index)]=[]
                        for q7 in choices:
                            assert q7 in d.BOARD-x-frame.before and not d.holes(x,frame.before|{q7})
                            node={'x':sorted(x),'o':sorted(frame.before|{q7}),'book':{},
                                  'unknown':sorted(d.BOARD-x-frame.before-{q7})}
                            assert len(node['unknown'])==111
                            trials[str(index)].append({'reply':q7,'node':node})
                            for xp in list(node['unknown']):
                                if shadow(index,node,xp):continue
                                xx=x|{xp};oo=frame.before|{q7};hs=d.holes(xx,oo)
                                if d.won(xx) or len(hs)>1:
                                    counts['unusable_reply_children']+=1;continue
                                reply_choices=list(hs) if hs else [q for q in preferred if q in d.BOARD-xx-oo][:3]
                                for q8 in reply_choices:
                                    if counts['native_queries']>=a.queries:break
                                    counts['native_queries']+=1
                                    certificate=finder.fixed(xx,oo|{q8},seconds=a.per_query,
                                            growth=a.growth,nodes=a.nodes,axes=tuple(a.axes),check=False)
                                    event={'index':index,'xp':xp,'parent_reply':q7,'reply':q8,
                                           'candidate_only':True,'result':'UNKNOWN','x':sorted(xx),'o':sorted(oo)}
                                    if certificate is not None:
                                        with r.commit_section():
                                            record(index,node,xp,q8,certificate,{'kind':'native','statistics':dict(finder.statistics)})
                                            event['result']='POSITIVE';counts['native_positives']+=1
                                            r.append(output/'attempts.jsonl',event)
                                        break
                                    r.append(output/'attempts.jsonl',event)
                                if counts['fresh_actual_H8_checks']%32==0:r.runtime.collect_and_check()
                            if not node['unknown']:break
                        r.runtime.collect_and_check()
        except r.BudgetStop:
            stopped=True
        finally:
            assert r.runtime.state()==before
            pins.update(loaded_pins())
            assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
            complete={}
            for index,offers in trials.items():
                for entry in offers:
                    if not entry['node']['unknown']:
                        s.check_node(entry['node'],frame.decode(int(index)),frame.before|{entry['reply']},{})
                        complete[index]=entry;break
            remaining=[i for i in zeros if str(i) not in complete]
            r.atomic(output/'late.json',{'format':s.LATE_FORMAT,'entries':complete})
            r.atomic(output/'progress.json',{'candidate_only':True,'complete_source':False,
                     'snapshot':r.relative(snapshot),'trials':trials,'unknown_indices':remaining})
            report={'format':'REMAINING-FOURTH124-FINITE-CANDIDATES-V1','candidate_only':True,
                    'complete_source':False,'snapshot':r.relative(snapshot),'direct_positions':sum(bool(v) for v in tokens),
                    'finite_complete':len(complete),'unknown_indices':remaining,'selected_parents':selected,
                    'statistics':dict(counts),'budget_stopped':stopped,'runtime_restored':True,
                    'inputs':dict(sorted(pins.items())),'seconds':time.monotonic()-began}
            r.atomic(output/'report.json',report)
            print(r.encoded({k:v for k,v in report.items() if k not in ('inputs','selected_parents','unknown_indices')}).decode(),end='')
        return report

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--discovery',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--parents',type=int,default=12);p.add_argument('--queries',type=int,default=256)
    p.add_argument('--per-query',type=float,default=.75);p.add_argument('--growth',type=int,default=16)
    p.add_argument('--local-calls',type=int,default=500000);p.add_argument('--options',type=int,default=256)
    p.add_argument('--nodes',type=int,default=200000);p.add_argument('--axes',type=int,nargs='+',default=[1,0,2])
    p.add_argument('--seed',type=int,default=124120)
    a=p.parse_args()
    assert 0<a.seconds<=170 and 0<a.parents<=64 and 0<=a.queries<=1024
    assert 0<a.per_query<=2 and 0<=a.growth<=32 and a.local_calls>0 and a.options>0 and a.nodes>0
    assert a.axes and set(a.axes)<=set(range(3))
    run(a)
