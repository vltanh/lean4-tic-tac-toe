"""Bounded ordinary H8 discovery, original-only reconstruction and positive journal.

All coverage is candidate-only. A later independent all-position gate is required.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')
import argparse
from array import array
import fcntl
import hashlib
import json
import os
from pathlib import Path
import random
import resource
import signal
import sys
import time
import domains as d
import marking as c

sys.path.insert(0,str(d.ROOT/'exploration/recovered_last4_early104/diagnosis/engine_partial'))
import engine


class Budget(Exception):pass
def alarm(*_):raise Budget('wall budget')
def raw_json(value):return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()
def atomic(path,value):
    path=Path(path);tmp=path.with_name(path.name+'.tmp')
    with tmp.open('wb') as stream:stream.write(raw_json(value));stream.flush();os.fsync(stream.fileno())
    tmp.replace(path)
def rss():
    with open('/proc/self/status') as stream:
        return next(int(s.split()[1]) for s in stream if s.startswith('VmRSS:'))
def proof_pins():
    paths=[d.HERE/n for n in ('run_v4.py','domains.py','marking.py','coverage.cpp','prepare.py')]
    paths += [d.CASE/n for n in c.proof.SHARED]
    paths += [d.CASE/'early81_guard/proof.py',d.CASE/'bulk_verify/check.cpp',d.CASE/'matching_reduction/hall_components.hpp']
    paths += [engine.HERE/'engine.py',engine.HERE/'native_finder.cpp']
    return {str(p.relative_to(d.ROOT)):c.meta(p) for p in sorted(set(paths))}


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--ghost',type=int,choices=(63,123),required=True)
    parser.add_argument('--seconds',type=float,default=170)
    parser.add_argument('--queries',type=int,default=0)
    parser.add_argument('--seed',type=int,default=1)
    parser.add_argument('--snapshot',required=True)
    parser.add_argument('--masks',default='exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json')
    parser.add_argument('--growth',type=int,default=0)
    parser.add_argument('--per-query',type=float,default=5)
    parser.add_argument('--options',type=int,default=128)
    parser.add_argument('--destination',required=True)
    parser.add_argument('--import-source',action='append',default=[])
    parser.add_argument('--alternatives',type=int,default=2)
    parser.add_argument('--skip-catalog',action='store_true')
    args=parser.parse_args()
    assert 0<=args.alternatives<=4
    assert 0<args.seconds<=180 and 0<=args.queries<=500
    destination=d.ROOT/args.destination;destination.mkdir(parents=True,exist_ok=True)
    lease=(destination/'writer.lock').open('a+b');fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
    snapshot=destination/'snapshots'/args.snapshot
    assert not snapshot.exists(),'Immutable snapshot already exists.'
    pins=proof_pins();mask_path=d.ROOT/args.masks;mask_pin=c.meta(mask_path);catalog_path=d.HERE/f'catalog{args.ghost}.json';catalog_pin=c.meta(catalog_path)
    catalog=json.loads(catalog_path.read_text());assert catalog['ghost']==args.ghost
    import_paths=[d.ROOT/x for x in args.import_source]
    import_order=[str(p.relative_to(d.ROOT)) for p in import_paths]
    assert len(import_order)==len(set(import_order))
    import_pins={str(p.relative_to(d.ROOT)):c.meta(p) for p in import_paths}
    journal_path=destination/'positive.jsonl';state_path=destination/'state.json'
    previous=json.loads(state_path.read_text()) if state_path.exists() else {}
    if previous:
        assert previous['format']=='EARLY104-H8-DISCOVERY-STATE-V4', 'Fresh V4 destination required.'
        assert previous['proof_pins']==pins and previous['catalog_pin']==catalog_pin and previous['mask_pin']==mask_pin
        assert previous['import_pins']==import_pins and previous['import_order']==import_order
    import_cursor=dict(previous.get('import_cursor',{'source':0,'row':0}))
    assert set(import_cursor)=={'source','row'} and all(type(v)is int and v>=0 for v in import_cursor.values())
    assert import_cursor['source']<=len(import_paths)
    if import_cursor['source']==len(import_paths):assert import_cursor['row']==0
    imported_before=import_cursor=={'source':len(import_paths),'row':0}
    if previous:assert previous['imports_done']==imported_before
    initial_import_cursor=dict(import_cursor)
    old=journal_path.read_bytes() if journal_path.exists() else b''
    if old and not old.endswith(b'\n'):
        old=old[:old.rfind(b'\n')+1];journal_path.write_bytes(old)
    trusted_bytes=previous.get('checked_journal_bytes',0)
    assert trusted_bytes<=len(old)
    if trusted_bytes:assert hashlib.sha256(old[:trusted_bytes]).hexdigest()==previous['checked_journal_sha256']
    entries=[];offset=0
    for line in old.splitlines(keepends=True):
        offset+=len(line);record=json.loads(line,object_pairs_hook=c.proof.v.unique_object)
        assert record['ghost']==args.ghost and record['public_checked'] is True
        entries.append((record,offset))
    cursor=int(previous.get('catalog_cursor',len(catalog['records']) if args.skip_catalog else 0));attempts=list(previous.get('unknowns',[]))
    assert 0<=cursor<=len(catalog['records'])
    started=time.monotonic();end=started+args.seconds;stats={'restored':0,'imported':0,'rejected_candidates':0,'native_queries':0,'native_positive':0,'alternative_queries':0,'alternative_gaining':0,'import_gaining':0,'import_rows_completed':0,'import_files_completed':0}
    reason='completed bounded work';finder=None;cover=None
    c.build()
    old_handler=signal.getsignal(signal.SIGALRM)
    with engine.limits(),c.proof.source_runtime():
        cover=c.Cover(args.ghost)
        journal=journal_path.open('ab',buffering=0)
        def append(row,index,gain,origin):
            record={'ghost':args.ghost,'row':row,'witness':index,'x':sorted(d.decode(args.ghost,index)),
                    'public_checked':True,'candidate_only':True,'origin':origin}
            journal.write(raw_json(record));os.fsync(journal.fileno())
        last_completed_offset=0;reconstruction_finished=False
        signal.signal(signal.SIGALRM,alarm)
        signal.setitimer(signal.ITIMER_REAL,max(.001,end-time.monotonic()))
        try:
            # No bitmap is read. The exact completed journal prefix is an
            # original-only discovery restart optimization, not a proof premise.
            for record,end_offset in entries:
                trusted=end_offset<=trusted_bytes
                row=record['row'];assert d.index_of(args.ghost,record['x'])==record['witness']
                if not trusted:engine.check_certificate(record['x'],row[0],[row[1],row[2]])
                cover.add(row,check=not trusted)
                stats['restored']+=1
                last_completed_offset=end_offset
            reconstruction_finished=True
            if not imported_before:
                from prepare import crop
                # Skip only completed rows in the exact ordered, hash-bound
                # import files, after reconstructing all journal originals.
                for source_number,ip in enumerate(import_paths):
                    if source_number<import_cursor['source']:continue
                    assert source_number==import_cursor['source']
                    obj=json.loads(ip.read_text(),object_pairs_hook=c.proof.v.unique_object)
                    source_before=frozenset(obj['before_o7']);supports=obj['supports']
                    assert len(source_before)==7 and isinstance(supports,list)
                    assert 0<=import_cursor['row']<=len(supports)
                    for ridx in range(import_cursor['row'],len(supports)):
                        old_o,axis,masks=supports[ridx]
                        old_o=frozenset(old_o);qs=old_o-source_before
                        assert len(old_o)==8 and len(qs)==1
                        q,=qs
                        if q not in cover.base and q not in cover.before:
                            new_o=cover.before|{q};row=[sorted(new_o),axis,crop(masks,axis,cover.base|new_o)]
                            try:
                                gain,witness=cover.add(row,on_checked=lambda row,i,g:append(row,i,g,{'import':str(ip.relative_to(d.ROOT)),'row':ridx,'candidate_reframe':True}))
                            except c.CandidateRejected:gain=0;stats['rejected_candidates']+=1
                            if gain:stats['import_gaining']+=1
                        # Budget inside probe/check/commit leaves this row
                        # unadvanced. Complete rejection is candidate-only.
                        import_cursor={'source':source_number,'row':ridx+1}
                        stats['import_rows_completed']+=1
                        if rss()>240*1024:raise Budget('RSS soft ceiling')
                    import_cursor={'source':source_number+1,'row':0}
                    stats['import_files_completed']+=1
                assert import_cursor=={'source':len(import_paths),'row':0}
                imported_before=True
            while cursor<len(catalog['records']):
                if rss()>240*1024:raise Budget('RSS soft ceiling')
                item=catalog['records'][cursor]
                try:
                    gain,witness=cover.add(item['row'],on_checked=lambda row,i,g:append(row,i,g,{'catalog':cursor,**item['origin']}))
                except c.CandidateRejected:
                    stats['rejected_candidates']+=1;gain=0
                cursor+=1
                if gain:
                    stats['imported']+=1
                    if stats['imported']%25==0:print(json.dumps({'ghost':args.ghost,'catalog_cursor':cursor,'retained':len(cover.rows),'seconds':time.monotonic()-started}),flush=True)
                if time.monotonic()>=end:raise Budget('wall budget')
            if args.queries:
                mask_path=d.ROOT/args.masks;mask_data=json.loads(mask_path.read_text())
                masks=mask_data['masks'] if isinstance(mask_data,dict) else mask_data
                masks=set(masks)|{m for row in cover.rows for m in row[2]}
                finder=engine.Finder(masks,seed=args.seed,local_calls=200000,options=args.options)
                values,_=cover.copy();todo=array('I',(i for i in range(d.TOTAL) if not values[i] and cover.flags[i]!=1))
                random.Random(args.seed).shuffle(todo)
                axes=(2,0,1)
                for index in todo:
                    if stats['native_queries']>=args.queries:break
                    if cover.get(index):continue
                    if rss()>240*1024:raise Budget('RSS soft ceiling')
                    x=d.decode(args.ghost,index);found=False
                    holes={next(iter(e-x)) for e in d.LINES if not e&cover.before and len(e&x)==4}
                    assert len(holes)<=1
                    replies=sorted(holes) if holes else (26,24,31,91,43,83,6,19,49,79,96,109,116,120,124)
                    for q in replies:
                        if q in x or q in cover.before:continue
                        left=end-time.monotonic()
                        if left<1:raise Budget('wall budget')
                        cert=finder.fixed(x,cover.before|{q},seconds=min(args.per_query,left),growth=args.growth,nodes=500000,axes=axes)
                        stats['native_queries']+=1
                        if cert is not None:
                            row=[sorted(cover.before|{q}),*cert]
                            gain,witness=cover.add(row,on_checked=lambda row,i,g:append(row,i,g,{'native_index':index,'reply':q,'seed':args.seed}))
                            assert gain and cover.get(index)
                            stats['native_positive']+=1;found=True
                            print(json.dumps({'ghost':args.ghost,'index':index,'reply':q,'gain':gain,'retained':len(cover.rows),'seconds':time.monotonic()-started}),flush=True)
                            for alt in range(args.alternatives):
                                left=end-time.monotonic()
                                if left<.3:break
                                extra=finder.fixed(x,cover.before|{q},seconds=min(.8,left),growth=0,nodes=100000,axes=(cert[0],))
                                stats['alternative_queries']+=1
                                if extra is None:continue
                                extra_row=[sorted(cover.before|{q}),*extra]
                                extra_gain,_=cover.add(extra_row,on_checked=lambda row,i,g:append(row,i,g,{'native_index':index,'reply':q,'seed':args.seed,'alternative':alt}))
                                if extra_gain:stats['alternative_gaining']+=1
                            break
                        if stats['native_queries']>=args.queries:break
                    if not found:attempts.append(index)
        except Budget as exc:reason=str(exc)
        finally:
            signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old_handler)
            if finder is not None:finder.close()
            journal.close()
            values,count=cover.copy()
            assert all(not values[i] for i,f in enumerate(cover.flags) if f==1)
            rows=list(cover.rows);cover.close()
        assert proof_pins()==pins and c.meta(catalog_path)==catalog_pin and c.meta(mask_path)==mask_pin
        assert {str(p.relative_to(d.ROOT)):c.meta(p) for p in import_paths}==import_pins
        saved=journal_path.read_bytes()
        if reconstruction_finished:
            approved_bytes=len(saved)
        else:
            # No appends occur before reconstruction finishes. Preserve only
            # the old hash-bound checked prefix or newly completed records.
            assert saved==old
            approved_bytes=max(trusted_bytes,last_completed_offset)
            assert 0<=approved_bytes<=len(old)
        assert approved_bytes==0 or saved[approved_bytes-1:approved_bytes]==b'\n'
        # Derive the summary from the cursor after disabling the timer; an
        # interruption between the last cursor update and flag assignment is safe.
        imported_before=import_cursor=={'source':len(import_paths),'row':0}
        state={'format':'EARLY104-H8-DISCOVERY-STATE-V4','candidate_only':True,'complete_source':False,'ghost':args.ghost,'proof_pins':pins,'catalog_pin':catalog_pin,'mask_pin':mask_pin,'import_pins':import_pins,'import_order':import_order,'import_cursor':dict(import_cursor),'imports_done':imported_before,
               'catalog_cursor':cursor,'catalog_total':len(catalog['records']),
               'checked_journal_bytes':approved_bytes,'checked_journal_sha256':hashlib.sha256(saved[:approved_bytes]).hexdigest(),
               'reconstruction_finished':reconstruction_finished,'last_completed_offset':last_completed_offset,
               'unknowns':sorted(set(i for i in attempts if not values[i]))}
        atomic(state_path,state)
        snapshot.mkdir(parents=True)
        table={'format':'EARLY104-H8-CANDIDATE-ORIGINALS-V1','candidate_only':True,'complete_source':False,
               'ghost':args.ghost,'base_x':sorted(d.frame(args.ghost)[0]),'before_o7':sorted(d.frame(args.ghost)[1]),
               'degree':3,'supports':rows}
        atomic(snapshot/'table.json',table)
        if sys.byteorder!='little':values.byteswap()
        (snapshot/'table.coverage').write_bytes(values.tobytes())
        report={'candidate_only':True,'complete_source':False,'ghost':args.ghost,'nonwinning_domain':234134,'geometry_counts':[233416,2,712,6],
                'candidate_covered':count,'uncovered':234134-count,'covered_by_kind':{str(k):sum(bool(values[i]) for i,f in enumerate(cover.flags) if f==k) for k in (0,2,3)},'retained_originals':len(rows),
                'stats':stats,'initial_import_cursor':initial_import_cursor,'import_cursor':dict(import_cursor),'imports_done':imported_before,'catalog_cursor':cursor,'catalog_total':len(catalog['records']),
                'unknowns':state['unknowns'],'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,'stop':reason}
        atomic(snapshot/'report.json',report);atomic(snapshot/'state.json',state)
        manifest={'candidate_only':True,'complete_source':False,'proof_pins':pins,'catalog_pin':catalog_pin,'mask_pin':mask_pin,'import_pins':import_pins,'import_order':import_order,'import_cursor':dict(import_cursor),'imports_done':imported_before,
                  'files':{p.name:c.meta(p) for p in sorted(snapshot.iterdir())}}
        atomic(snapshot/'manifest.json',manifest)
        print(json.dumps(report),flush=True)


if __name__=='__main__':main()
