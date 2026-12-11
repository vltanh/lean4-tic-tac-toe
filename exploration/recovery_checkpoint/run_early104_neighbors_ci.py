"""Bounded candidate-only neighbor shards from pinned checked journal prefixes.

No candidate bitmap or prior receipt completes a source. Each novel original is
checked at discovery and freshly re-admitted by the ordinary V3 union worker.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import gzip
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath
import subprocess
import sys
import tarfile

ROOT=Path(__file__).resolve().parents[2]
BASE=ROOT/'exploration/recovered_early104_h8'
ARCHIVE_SHA='bc447ef4418de7389e052f6ca77d99dfbdbe52d304e347a0810af80d171218c3'
sys.path.insert(0,str(Path(__file__).resolve().parent))
from run_early104_h8_ci import bounded,SEEDS


def meta(raw):return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def restore(ghost,shard):
    seed=BASE/'ci_seed003';manifest=json.loads((seed/'manifest.json').read_text())
    raw=(seed/'baselines.tar.gz').read_bytes()
    assert meta(raw)==manifest['archive'] and hashlib.sha256(raw).hexdigest()==ARCHIVE_SHA
    out=BASE/'ciwork'/f'ghost{ghost}_shard{shard}'
    assert not out.exists(),'Each shard needs a fresh destination.'
    out.mkdir(parents=True)
    with tarfile.open(fileobj=io.BytesIO(gzip.decompress(raw)),mode='r:')as archive:
        members=archive.getmembers();assert len(members)==len(manifest['files'])
        assert {m.name for m in members}==set(manifest['files'])
        for member in members:
            parts=PurePosixPath(member.name).parts
            assert member.isfile() and not member.name.startswith('/') and '..'not in parts
            data=archive.extractfile(member).read();assert meta(data)==manifest['files'][member.name]
            if parts[0]!=f'ghost{ghost}':continue
            p=out.joinpath(*parts[1:]);p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(data)
    state=json.loads((out/'state.json').read_text());journal=(out/'positive.jsonl').read_bytes()
    assert state['ghost']==ghost and state['imports_done'] and state['reconstruction_finished']
    assert state['checked_journal_bytes']==len(journal)
    assert hashlib.sha256(journal).hexdigest()==state['checked_journal_sha256']
    for path,pin in state['proof_pins'].items():assert meta((ROOT/path).read_bytes())==pin
    for path,pin in state['import_pins'].items():assert meta((ROOT/path).read_bytes())==pin
    catalog=BASE/f'catalog{ghost}.json'
    if not catalog.exists():
        subprocess.run([sys.executable,'-B',str(BASE/'prepare.py'),'--ghost',str(ghost)],cwd=ROOT,check=True,timeout=60)
    assert meta(catalog.read_bytes())==state['catalog_pin']
    return out


def append_novel(destination,source,ghost):
    path=destination/'positive.jsonl';old=path.read_bytes()
    key=lambda row:json.dumps(row,sort_keys=True,separators=(',',':'))
    seen={key(json.loads(line)['row'])for line in old.splitlines()}
    raw=source.read_bytes();assert not raw or raw.endswith(b'\n')
    added=0
    with path.open('ab',buffering=0)as journal:
        for line in raw.splitlines():
            record=json.loads(line)
            assert record['ghost']==ghost and record['public_checked']is True and record['candidate_only']is True
            k=key(record['row'])
            if k in seen:continue
            seen.add(k);journal.write(line+b'\n');added+=1
            print('EARLY104_MAIN_ORIGINAL '+line.decode(),flush=True)
        os.fsync(journal.fileno())
    return added


def run(ghost,shard,passes):
    for name,expected in SEEDS:assert hashlib.sha256((BASE/name).read_bytes()).hexdigest()==expected
    destination=restore(ghost,shard);baseline=destination/'snapshots/union003'
    tag=os.environ.get('CI_RUN_ID','local');outer_timeouts=0;last_report=None;stop='bounded rounds complete'
    for turn in range(passes):
        output=destination/f'neighbor{tag}_{turn:03d}'
        command=[sys.executable,'-B','-u',str(BASE/'repair_main_neighbors.py'),'--ghost',str(ghost),
                 '--baseline',str(baseline),'--output',str(output),'--seconds','170',
                 '--seed',str(205710000+ghost*1000+shard*100+turn*137)]
        timed_out=bounded(command);outer_timeouts+=timed_out
        if timed_out:
            stop='outer neighbor timeout; completed journal remains candidate-only';break
        report=json.loads((output/'report.json').read_text())
        assert report['ghost']==ghost and report['candidate_only'] and not report['complete_source']
        assert report['reconstruction_finished'] and report['new_originals_public_checked']
        added=append_novel(destination,output/'positive.jsonl',ghost)
        print('EARLY104_NEIGHBOR_PROGRESS '+json.dumps({k:report[k]for k in('ghost','initial','candidate_covered','stats','seconds','stop')},sort_keys=True),flush=True)
        # New records remain an untrusted suffix until the ordinary V3 worker
        # has independently checked each actual witness and rebuilt coverage.
        reconstructed=False
        for attempt in range(5):
            snapshot=f'neighbors{tag}_{turn:03d}_{attempt:02d}'
            command=[sys.executable,'-B','-u',str(BASE/'run_v3.py'),'--ghost',str(ghost),
                     '--destination',str(destination),'--snapshot',snapshot,'--seconds','170',
                     '--queries','0','--skip-catalog']
            for name,_ in SEEDS:command+=['--import-source',str((BASE/name).relative_to(ROOT))]
            timed_out=bounded(command);outer_timeouts+=timed_out
            report_path=destination/'snapshots'/snapshot/'report.json'
            if not report_path.exists():
                assert timed_out;continue
            report=json.loads(report_path.read_text());assert report['candidate_only'] and not report['complete_source']
            last_report={k:v for k,v in report.items()if k!='unknowns'}
            print('EARLY104_MAIN_PROGRESS '+json.dumps(last_report,sort_keys=True),flush=True)
            state=json.loads((report_path.parent/'state.json').read_text())
            if state['reconstruction_finished']:
                reconstructed=True;baseline=report_path.parent;break
        if not reconstructed:
            stop='bounded union incomplete; remaining suffix must be checked on resume';break
        if last_report['uncovered']==0:break
    journal=(destination/'positive.jsonl').read_bytes()
    summary={'ghost':ghost,'shard':shard,'candidate_only':True,'complete_source':False,
             'last_report':last_report,'outer_timeouts':outer_timeouts,'stop':stop,
             'journal_bytes':len(journal),'journal_sha256':hashlib.sha256(journal).hexdigest(),
             'fresh_complete_source_gate_required':True}
    (destination/'ci_summary.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n')
    print('EARLY104_MAIN_FINAL '+json.dumps(summary,sort_keys=True),flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--ghost',type=int,choices=(63,123),required=True)
    parser.add_argument('--shard',type=int,choices=(0,1),required=True);parser.add_argument('--passes',type=int,default=6)
    args=parser.parse_args();assert 1<=args.passes<=6;run(args.ghost,args.shard,args.passes)
