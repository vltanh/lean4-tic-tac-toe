"""Bounded fresh-witness propagation of exact-O7 original hints only."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from collections import Counter
from pathlib import Path
import argparse
import fcntl
import gc
import json
import os
import sys
import time
import common_v2 as r
from coverage_v2 import Coverage,little_endian,native_inputs
d=r.d


def write_bytes(path,raw):
    assert not path.exists()
    with path.open('xb') as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())


def journal(path):
    if not path.exists():return []
    raw=path.read_bytes()
    if raw and not raw.endswith(b'\n'):
        raw=raw[:raw.rfind(b'\n')+1]
        with path.open('r+b') as stream:stream.truncate(len(raw))
    return [json.loads(line,object_pairs_hook=r.v.unique_object) for line in raw.splitlines() if line]


def unique(values):
    rows=[];seen=set()
    for value in values:
        row=r.normalize(value);key=r.encoded(row)
        if key not in seen:seen.add(key);rows.append(row)
    return rows


def run(a):
    started=time.monotonic();pins=r.inputs();pins.update(native_inputs())
    for p in (Path(__file__),Path(__file__).with_name('coverage_v2.py'),a.hints,
              Path(__file__).with_name('tactical_assessment.json')):
        pins[r.relative(p)]=r.meta(p)
    hints=r.read(a.hints)
    assert hints['candidate_only']is True and hints['saved_selectors_used']is False
    candidates=unique(hints['supports']);del hints;gc.collect()
    ranking=r.read(Path(__file__).with_name('tactical_assessment.json'))['fixed_X_reply_order']
    ranks={e['reply']:(min(e['fixed_X_lower']),e['reply']) for e in ranking}
    candidates.sort(key=lambda row:(ranks[next(iter(set(row[0])-d.BEFORE))][0],
                                    sum(h.bit_count() for h in row[2]),row[0],row[1],row[2]))
    baseline_count=baseline_cursor=0
    original_pool_hash=r.digest(r.encoded(candidates))
    if a.baseline is not None:
        old=r.read(a.baseline)
        manifest_path=a.baseline.parent/'manifest.json'
        manifest=r.read(manifest_path)
        assert r.meta(a.baseline)==manifest['files']['table.json']
        assert old['frame']==d.frame() and old['candidate_only']is True
        assert old['pool_sha256']==original_pool_hash
        baseline_cursor=old['seed_cursor'];assert 0<=baseline_cursor<=len(candidates)
        baseline=unique(old['supports']);baseline_count=len(baseline)
        # Freshly re-admit prior originals. Saved selectors are never read.
        candidates=unique(baseline+candidates[baseline_cursor:])
        pins[r.relative(a.baseline)]=r.meta(a.baseline)
        pins[r.relative(manifest_path)]=r.meta(manifest_path)
    pool_hash=r.digest(r.encoded(candidates));saved=[];cursor=0
    lease=a.output/'inputs.json'
    if lease.exists():assert r.read(lease)=={'inputs':pins,'pool_sha256':pool_hash}
    else:r.atomic(lease,{'inputs':pins,'pool_sha256':pool_hash},immutable=True)
    latest=a.output/'latest.json'
    if latest.exists():
        record=r.read(latest);folder=(d.ROOT/record['snapshot']).resolve()
        assert folder.parent==a.output/'snapshots'
        manifest=r.read(folder/'manifest.json');assert r.meta(folder/'manifest.json')==record['manifest']
        for name,pin in manifest['files'].items():assert r.meta(folder/name)==pin
        old=r.read(folder/'table.json')
        assert old['frame']==d.frame() and old['candidate_only']is True and old['pool_sha256']==pool_hash
        saved.extend(old['supports']);cursor=old['seed_cursor']
    journal_path=a.output/'positive.jsonl'
    for item in journal(journal_path):
        assert item['candidate_only']is True and item['public_checked']is True
        assert item['pool_sha256']==pool_hash
        assert item['x']==sorted(d.decode(item['witness']))
        row=r.normalize(item['row']);q,=set(row[0])-d.BEFORE
        assert q in d.BOARD-d.decode(item['witness'])-d.BEFORE
        saved.append(row)
    saved=unique(saved);assert 0<=cursor<=len(candidates)
    new=scanned=rejected=0;stopped=False;last_snapshot=None
    before_runtime=r.runtime.state()
    with Coverage() as cover:
        supports=cover.reconstruct(saved,fresh=False)
        seen={r.encoded(row) for row in supports}
        _,initial=cover.copy()
        def snapshot():
            nonlocal last_snapshot
            values,count=cover.copy();root=a.output/'snapshots';root.mkdir(exist_ok=True)
            number=1
            while (root/f'pass{number:03d}').exists():number+=1
            folder=root/f'pass{number:03d}';folder.mkdir()
            table={'format':'OWNED124-EARLY104-PURE-CANDIDATES-V1','candidate_only':True,
                'complete_source':False,'frame':d.frame(),'supports':supports,
                'covered_nonwinning':count,'covered_required':count-int(bool(values[d.OPTIONAL_KNOWN])),
                'seed_cursor':cursor,'pool_sha256':pool_hash,'saved_selectors_used':False,
                'old_originals_replayed_this_pass':False,'inputs':pins}
            table['baseline_fresh_candidate_originals']=baseline_count
            table['baseline_old_hint_cursor']=baseline_cursor
            table['original_hint_pool_sha256']=original_pool_hash
            r.atomic(folder/'table.json',table,immutable=True)
            write_bytes(folder/'table.coverage',little_endian(values))
            write_bytes(folder/'classification.bin',cover.flags)
            result={'candidate_only':True,'complete_source':False,'before':initial,
                'covered_nonwinning':count,'covered_required':table['covered_required'],
                'new_originals':new,'retained_originals':len(supports),'scanned':scanned,
                'rejected_actual_certificates':rejected,'seed_cursor':cursor,
                'candidate_originals':len(candidates),'budget_stopped':stopped,
                'baseline_fresh_candidate_originals':baseline_count,
                'seconds':time.monotonic()-started,'statistics':cover.statistics,
                **r.runtime.collect_and_check()}
            r.atomic(folder/'report.json',result,immutable=True)
            files={name:r.meta(folder/name) for name in ('table.json','table.coverage','classification.bin','report.json')}
            r.atomic(folder/'manifest.json',{'candidate_only':True,'complete_source':False,'files':files},immutable=True)
            last_snapshot={'snapshot':r.relative(folder),'manifest':r.meta(folder/'manifest.json')}
            r.atomic(latest,last_snapshot)
            return result
        print(json.dumps({'phase':'reconstructed','covered':initial,'retained_originals':len(supports),
                          'candidate_originals':len(candidates),'seed_cursor':cursor}),flush=True)
        try:
            with r.runtime.bounded_runtime(),r.deadline(a.seconds):
                while cursor<len(candidates) and scanned<a.rows:
                    row=candidates[cursor];key=r.encoded(row)
                    if key in seen:cursor+=1;scanned+=1;continue
                    ticket=cover.probe(row)
                    if not ticket['gain']:
                        cover.discard(ticket);cursor+=1;scanned+=1;continue
                    try:cover.check(ticket)
                    except AssertionError:
                        cover.discard(ticket);rejected+=1;cursor+=1;scanned+=1;continue
                    record={'row':ticket['row'],'witness':ticket['witness'],
                        'x':sorted(d.decode(ticket['witness'])),'candidate_gain':ticket['gain'],
                        'candidate_only':True,'public_checked':True,'pool_sha256':pool_hash,'seed_cursor':cursor}
                    with r.commit_section():
                        r.append(journal_path,record)
                        token=cover.commit(ticket);supports.append(ticket['row'])
                        assert token==len(supports)
                        seen.add(key);new+=1;cursor+=1;scanned+=1
                    if new%128==0:
                        with r.commit_section():result=snapshot()
                        print(json.dumps({'phase':'checked_originals',**result}),flush=True)
                    if cover.next_token%64==0:r.runtime.collect_and_check()
        except r.BudgetStop:stopped=True
        finally:
            assert r.runtime.state()==before_runtime
            for name,pin in pins.items():assert r.meta(d.ROOT/name)==pin,('Input changed',name)
            result=snapshot()
    print(json.dumps({'phase':'bounded_seed_done','snapshot':last_snapshot,**result},sort_keys=True),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--hints',type=Path,required=True)
    p.add_argument('--baseline',type=Path)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--rows',type=int,default=100000);a=p.parse_args()
    assert 0<a.seconds<=170 and 1<=a.rows<=100000
    a.hints=a.hints.resolve();a.output=a.output.resolve();a.output.relative_to(d.ROOT)
    if a.baseline is not None:
        a.baseline=a.baseline.resolve();a.baseline.relative_to(d.ROOT)
    a.output.mkdir(parents=True,exist_ok=True)
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a)
