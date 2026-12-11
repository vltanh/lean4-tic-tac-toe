"""Finite candidate-only H7/H8 exchanges, with fresh actual acceptance."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse
import fcntl
import json
import os
import sys
import time
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from source_proof import source as s
d=s.d

def atomic(path,value):
    raw=d.encoded(value);temporary=path.with_name(path.name+'.next')
    with temporary.open('wb') as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temporary.replace(path)

def load_snapshot(path):
    manifest=s.read(path/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    for name,pin in manifest['files'].items():assert s.meta(path/name)==pin
    table=s.read(path/'table.json');assert table['candidate_only'] is True and table['frame']==d.frame()
    rows=[s.normalize_row(row)for row in table['supports']]
    tokens=s.binary(path/'table.coverage');assert all(0<=t<=len(rows)for t in tokens)
    return rows,tokens

def key_of(x,o):
    return str(next(iter(o-d.BEFORE)))+':'+','.join(map(str,sorted(x)))

def run(a):
    started=time.monotonic();a.output.mkdir(parents=True,exist_ok=True)
    census=s.read(a.census)
    assert census['candidate_only'] is True and census['complete_source'] is False
    tasks={int(row['index']):row for row in census['rows']}
    assert len(tasks)==census['parents']==55
    inputs=s.code_inputs()
    for path in (Path(__file__),a.census,a.quiet/'manifest.json',a.forced/'manifest.json'):
        inputs[str(path.relative_to(s.ROOT))]=s.meta(path)
    pools=[]
    for path in (a.quiet,a.forced):
        rows,tokens=load_snapshot(path);pools.append((rows,tokens,str(path.relative_to(s.ROOT))))
        for name in ('table.json','table.coverage'):
            inputs[str((path/name).relative_to(s.ROOT))]=s.meta(path/name)
    old_inputs=a.output/'inputs.json'
    if old_inputs.exists():assert s.read(old_inputs)==inputs
    else:atomic(old_inputs,inputs)
    accepted={};counts=Counter();journal=a.output/'positive.jsonl'
    def admit(xx,oo,q,cert,provenance,write=True):
        assert len(xx)==8 and len(oo)==7 and not xx&oo and not d.won(xx)
        assert type(q) is int and q in d.BOARD-xx-oo
        forced=d.holes(xx,oo);assert len(forced)<=1 and (not forced or forced=={q})
        s.flat(cert);s.v.check_cert(set(xx),set(oo|{q}),cert)
        record={'x8':sorted(xx),'before_o7':sorted(oo),'reply':q,'certificate':cert,
                'public_checked':True,'candidate_only':True,'provenance':provenance}
        key=key_of(xx,oo)
        if key not in accepted:
            if write:
                raw=d.encoded(record)
                with journal.open('ab',buffering=0) as stream:
                    assert stream.write(raw)==len(raw);os.fsync(stream.fileno())
            accepted[key]=record
        return accepted[key]
    def snapshot():
        entries={};partials={};missing={};ordered=0
        for index,row in sorted(tasks.items()):
            x=d.decode(index);h=row['forced_O7'];o=d.BEFORE|{h}
            assert row['x7']==sorted(x) and d.holes(x,d.BEFORE)=={h} and not d.won(x)
            book={};unknown=[]
            for xp in sorted(d.BOARD-x-o):
                xx=x|{xp};key=key_of(xx,o)
                if key in accepted:
                    hit=accepted[key];book[str(xp)]=[hit['reply'],hit['certificate']]
                else:
                    unknown.append(xp);missing[key]={'x8':sorted(xx),'before_o7':sorted(o),'forced_O7':h}
                    ordered+=1
            assert len(book)+len(unknown)==111
            node={'x':sorted(x),'o':sorted(o),'book':book,'unknown':unknown}
            if unknown:partials[str(index)]={'reply':h,'node':node}
            else:entries[str(index)]={'reply':h,'node':node}
        report={'candidate_only':True,'complete_source':False,'assigned_parents':len(tasks),
                'complete_assigned_catalog':not partials,'completed_parents':len(entries),
                'partial_parents':len(partials),'missing_ordered_bindings':ordered,
                'missing_distinct_H8':len(missing),'accepted_distinct_H8':len(accepted),
                'counts':dict(counts),'seconds':time.monotonic()-started,'inputs':inputs}
        atomic(a.output/'candidate.json',{'entries':entries,'partial_entries':partials,'report':report})
        atomic(a.output/'missing.json',{'candidate_only':True,'targets':[missing[k]for k in sorted(missing)]})
        atomic(a.output/'late.json',{'candidate_only':True,'complete_source':False,'entries':entries})
        return report
    before=s.runtime.state()
    with s.runtime.bounded_runtime():
        if journal.exists():
            raw=journal.read_bytes()
            end=raw.rfind(b'\n')+1
            if end<len(raw):
                with journal.open('r+b') as stream:
                    stream.truncate(end);stream.flush();os.fsync(stream.fileno())
                raw=raw[:end]
            # Only fully written lines are candidate history. No saved truth
            # is consumed: every restored actual certificate is checked again.
            for line in raw.splitlines(keepends=True):
                if not line.endswith(b'\n'):break
                record=json.loads(line)
                assert record['candidate_only'] and record['public_checked']
                xx,oo=d.cells(record['x8']),d.cells(record['before_o7'])
                admit(xx,oo,record['reply'],record['certificate'],record['provenance'],write=False)
                counts['restored_fresh_actual_checks']+=1
        for number,(index,row) in enumerate(sorted(tasks.items()),1):
            x=d.decode(index);h=row['forced_O7'];o=d.BEFORE|{h}
            assert row['x7']==sorted(x) and d.holes(x,d.BEFORE)=={h}
            for xp in sorted(d.BOARD-x-o):
                xx=x|{xp};key=key_of(xx,o)
                if key in accepted:continue
                found=False
                for erased in sorted(xx-d.BASE):
                    shadow=xx-{erased};idx=d.index_of(shadow)
                    for rows,tokens,label in pools:
                        token=tokens[idx]
                        if not token:continue
                        final,axis,masks=rows[token-1];vo=frozenset(final);q,=vo-d.BEFORE
                        if q in xx:continue
                        if q!=h and d.holes(xx,vo)!={h}:continue
                        cert=[axis,list(masks)]
                        # A table membership is only a search hint. First prove
                        # this exact virtual state, then consume the actual
                        # erased X and prove the equal final actual board.
                        s.v.check_cert(set(shadow),set(vo),cert)
                        r,child=s.pure_step(s.pure_policy(shadow,vo,cert),erased)
                        assert r is not None and child['mode']=='pure'
                        if q==h:actual=r;kind='same_O7'
                        else:assert r==h;actual=q;kind='forced_O7_O8_exchange'
                        assert child['x']==sorted(xx) and child['o']==sorted(o|{actual})
                        admit(xx,o,actual,child['certificate'],{
                            'kind':kind,'snapshot':label,'token':token,'shadow_index':idx,
                            'shadow':sorted(shadow),'erased_X':erased,'virtual_O7':q,'virtual_O8':r})
                        counts[kind]+=1;found=True;break
                    if found:break
            report=snapshot()
            print(json.dumps({'finished_parent':number,**{k:v for k,v in report.items()if k!='inputs'},
                              **s.runtime.collect_and_check()},sort_keys=True),flush=True)
        report=snapshot()
    assert s.runtime.state()==before and all(s.meta(s.ROOT/name)==pin for name,pin in inputs.items())
    print(json.dumps({'materialization_complete':True,**{k:v for k,v in report.items()if k!='inputs'}},sort_keys=True),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--census',type=Path,required=True)
    p.add_argument('--quiet',type=Path,required=True);p.add_argument('--forced',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    for name in ('census','quiet','forced','output'):setattr(a,name,getattr(a,name).resolve())
    assert a.output.is_relative_to(HERE);a.output.mkdir(parents=True,exist_ok=True)
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
