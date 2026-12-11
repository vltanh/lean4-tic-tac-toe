"""Bounded quiet discovery, original-only reconstruction and positive journal.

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
import coverage as c

sys.path.insert(0,str(d.HERE/'hall_engine'))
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
def proof_pins(mask_path,extra_path):
    paths=[Path(__file__).resolve()]+[d.HERE/n for n in ('domains.py','coverage.py','coverage.cpp')]
    paths += [engine.HERE/'engine.py',engine.HERE/'native_finder.cpp',mask_path,extra_path]
    paths += [d.CASE/n for n in c.proof.SHARED]
    paths += [d.CASE/'early81_guard/proof.py',d.CASE/'bulk_verify/check.cpp',d.CASE/'matching_reduction/hall_components.hpp']
    return {str(p.relative_to(d.ROOT)):c.meta(p) for p in sorted(set(paths))}


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--ghost',type=int,choices=(41,83),required=True)
    parser.add_argument('--seconds',type=float,default=170)
    parser.add_argument('--queries',type=int,default=0)
    parser.add_argument('--seed',type=int,default=1)
    parser.add_argument('--snapshot',required=True)
    parser.add_argument('--recheck-journal',action='store_true')
    parser.add_argument('--alternates',type=int,default=2)
    parser.add_argument('--reply-limit',type=int,default=3)
    parser.add_argument('--extra',default='exploration/recovered_last4_quiet/hall_engine/benchmark001.json')
    parser.add_argument('--query-seconds',type=float,default=1.5)
    parser.add_argument('--masks',default='exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json')
    args=parser.parse_args()
    assert 0<args.seconds<=180 and 0<=args.queries<=1000 and 0<=args.alternates<=4 and 1<=args.reply_limit<=12 and 0<args.query_seconds<=5
    destination=d.HERE/f'ghost{args.ghost}';destination.mkdir(exist_ok=True)
    lease=(destination/'writer.lock').open('a+b');fcntl.flock(lease,fcntl.LOCK_EX|fcntl.LOCK_NB)
    snapshot=destination/'snapshots'/args.snapshot
    assert not snapshot.exists(),'Immutable snapshot already exists.'
    mask_path=d.ROOT/args.masks
    extra_path=d.ROOT/args.extra
    pins=proof_pins(mask_path,extra_path);catalog_path=d.HERE/f'catalog{args.ghost}.json';catalog_pin=c.meta(catalog_path)
    catalog=json.loads(catalog_path.read_text());assert catalog['ghost']==args.ghost
    journal_path=destination/'positive.jsonl';state_path=destination/'state.json'
    previous=json.loads(state_path.read_text()) if state_path.exists() else {}
    changed_pins=bool(previous and previous['proof_pins']!=pins)
    preserved_prefix=bool(previous and all((d.ROOT/path).is_file() and c.meta(d.ROOT/path)==pin for path,pin in previous['proof_pins'].items()))
    # Prior completed positives remain valid when their exact admission code and
    # public checker are still present byte-for-byte. New discovery inputs do not
    # invalidate those original-only witnesses. Interrupted suffixes still replay.
    if previous:
        assert previous['catalog_pin']==catalog_pin
        assert not changed_pins or preserved_prefix or args.recheck_journal,'Changed prior admission inputs require a full actual journal replay.'
    old=journal_path.read_bytes() if journal_path.exists() else b''
    if old and not old.endswith(b'\n'):
        old=old[:old.rfind(b'\n')+1];journal_path.write_bytes(old)
    trusted_bytes=0 if args.recheck_journal or (changed_pins and not preserved_prefix) else previous.get('checked_journal_bytes',0)
    assert trusted_bytes<=len(old)
    if trusted_bytes:assert hashlib.sha256(old[:trusted_bytes]).hexdigest()==previous['checked_journal_sha256']
    entries=[];offset=0
    for line in old.splitlines(keepends=True):
        offset+=len(line);record=json.loads(line,object_pairs_hook=c.proof.v.unique_object)
        assert record['ghost']==args.ghost and record['public_checked'] is True
        entries.append((record,offset<=trusted_bytes))
    cursor=int(previous.get('catalog_cursor',0));attempts=list(previous.get('unknowns',[]))
    assert 0<=cursor<=len(catalog['records'])
    started=time.monotonic();end=started+args.seconds;stats={'restored':0,'imported':0,'rejected_candidates':0,'native_queries':0,'native_positive':0,'alternate_positive':0}
    reason='completed bounded work';finder=None;cover=None
    c.build()
    with engine.limits(),c.proof.source_runtime():
        cover=c.Cover(args.ghost)
        journal=journal_path.open('ab',buffering=0)
        def append(row,index,gain,origin):
            record={'ghost':args.ghost,'row':row,'witness':index,'x':sorted(d.decode(args.ghost,index)),
                    'public_checked':True,'candidate_only':True,'origin':origin}
            journal.write(raw_json(record));os.fsync(journal.fileno())
        try:
            # No bitmap is read. The exact completed journal prefix is an
            # original-only discovery restart optimization, not a proof premise.
            for record,trusted in entries:
                row=record['row'];assert d.index_of(args.ghost,record['x'])==record['witness']
                if not trusted:engine.check_certificate(record['x'],row[0],[row[1],row[2]])
                cover.add(row,check=not trusted)
                stats['restored']+=1
            signal.signal(signal.SIGALRM,alarm)
            signal.setitimer(signal.ITIMER_REAL,max(.001,end-time.monotonic()))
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
            extra=json.loads(extra_path.read_text())
            assert extra['complete_benchmark'] is True and extra['candidate_only'] is True
            for record in extra['records']:
                if record['ghost']!=args.ghost or record['certificate'] is None:continue
                index=d.index_of(args.ghost,record['x']);assert not cover.flags[index]
                engine.check_certificate(record['x'],record['o'],record['certificate'])
                row=[record['o'],*record['certificate']]
                gain,_=cover.add(row,on_checked=lambda row,i,g:append(row,i,g,{'extra':str(extra_path.relative_to(d.ROOT)),'id':record['id']}))
                if gain:stats['imported']+=1
            if args.queries:
                mask_data=json.loads(mask_path.read_text())
                masks=mask_data['masks'] if isinstance(mask_data,dict) else mask_data
                masks=set(masks)|{m for row in cover.rows for m in row[2]}
                finder=engine.Finder(masks,seed=args.seed,local_calls=200000,options=128)
                values,_=cover.copy();todo=array('I',(i for i in range(d.TOTAL) if not values[i] and not cover.flags[i]))
                random.Random(args.seed).shuffle(todo)
                axes=(2,0,1) if args.ghost==41 else (0,2,1)
                for index in todo:
                    if stats['native_queries']>=args.queries:break
                    if cover.get(index):continue
                    if rss()>240*1024:raise Budget('RSS soft ceiling')
                    x=d.decode(args.ghost,index);found=False
                    for q in ((118,31,81,91,6,24,43,76,67,121,120,124) if args.ghost==41 else (43,31,76,94,91,120,90,96,115,121,118,124))[:args.reply_limit]:
                        if q in x or q in cover.before:continue
                        left=end-time.monotonic()
                        if left<1:raise Budget('wall budget')
                        chosen_axes=((1,2,0) if q in (31,81,6) else (0,2,1) if q==91 else axes) if args.ghost==41 else axes
                        cert=finder.fixed(x,cover.before|{q},seconds=min(args.query_seconds,left),growth=0,nodes=1000000,axes=chosen_axes)
                        stats['native_queries']+=1
                        if cert is not None:
                            row=[sorted(cover.before|{q}),*cert]
                            gain,witness=cover.add(row,on_checked=lambda row,i,g:append(row,i,g,{'native_index':index,'reply':q,'seed':args.seed}))
                            assert gain and cover.get(index)
                            stats['native_positive']+=1;found=True
                            print(json.dumps({'ghost':args.ghost,'index':index,'reply':q,'gain':gain,'retained':len(cover.rows),'seconds':time.monotonic()-started}),flush=True)
                            for alternative in range(args.alternates):
                                left=end-time.monotonic()
                                if left<.3 or stats['native_queries']>=args.queries:break
                                alt=finder.fixed(x,cover.before|{q},seconds=min(.18,left),growth=0,nodes=30000,axes=(cert[0],))
                                stats['native_queries']+=1
                                if alt is not None:
                                    again=[sorted(cover.before|{q}),*alt]
                                    gained,_=cover.add(again,on_checked=lambda row,i,g:append(row,i,g,{'native_index':index,'reply':q,'seed':args.seed,'alternative':alternative+1}))
                                    if gained:stats['alternate_positive']+=1
                            break
                        if stats['native_queries']>=args.queries:break
                    if not found:attempts.append(index)
        except Budget as exc:reason=str(exc)
        finally:
            signal.setitimer(signal.ITIMER_REAL,0)
            if finder is not None:finder.close()
            journal.close()
            values,count=cover.copy()
            assert all(not values[i] for i,f in enumerate(cover.flags) if f)
            rows=list(cover.rows);cover.close()
        assert proof_pins(mask_path,extra_path)==pins and c.meta(catalog_path)==catalog_pin
        saved=journal_path.read_bytes()
        state={'candidate_only':True,'complete_source':False,'ghost':args.ghost,'proof_pins':pins,'catalog_pin':catalog_pin,
               'catalog_cursor':cursor,'catalog_total':len(catalog['records']),
               'previous_admission_pins_preserved':preserved_prefix,
               'checked_journal_bytes':len(saved),'checked_journal_sha256':hashlib.sha256(saved).hexdigest(),
               'unknowns':sorted(set(i for i in attempts if not values[i]))}
        atomic(state_path,state)
        snapshot.mkdir(parents=True)
        table={'format':'LAST4-QUIET-CANDIDATE-ORIGINALS-V1','candidate_only':True,'complete_source':False,
               'ghost':args.ghost,'base_x':sorted(d.frame(args.ghost)[0]),'before_o6':sorted(d.frame(args.ghost)[1]),
               'degree':3,'supports':rows}
        atomic(snapshot/'table.json',table)
        if sys.byteorder!='little':values.byteswap()
        (snapshot/'table.coverage').write_bytes(values.tobytes())
        report={'candidate_only':True,'complete_source':False,'ghost':args.ghost,'quiet_domain':246849,'forced_separate':56,
                'quiet_candidate_covered':count,'quiet_uncovered':246849-count,'retained_originals':len(rows),
                'stats':stats,'catalog_cursor':cursor,'catalog_total':len(catalog['records']),
                'unknowns':state['unknowns'],'seconds':time.monotonic()-started,'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,'stop':reason}
        atomic(snapshot/'report.json',report);atomic(snapshot/'state.json',state)
        manifest={'candidate_only':True,'complete_source':False,'proof_pins':pins,'catalog_pin':catalog_pin,
                  'files':{p.name:c.meta(p) for p in sorted(snapshot.iterdir())}}
        atomic(snapshot/'manifest.json',manifest)
        print(json.dumps(report),flush=True)


if __name__=='__main__':main()
