"""Bounded candidate preparation and independent source replay; no opening claim."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import base64
from contextlib import ExitStack
import fcntl
import gzip
import hashlib
import json
import os
from pathlib import Path
import signal
import subprocess
import sys
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
BASE='4792208b0355b8487b38dbe05830397c007a681e'
PREFIX='exploration/recovered_second_frontier001/components/remaining_fourth124_001'
assert str(HERE.relative_to(ROOT))==PREFIX
COMPLETE=HERE/'source_proof/complete/early120'
MANIFEST=HERE/'launch_manifest.json'
CANCELLED=False
ACTIVE=None
DEADLINE=None

def unique(pairs):
    out={}
    for key,value in pairs:
        if key in out:raise ValueError('Duplicate JSON key')
        out[key]=value
    return out

def read(path):
    raw=Path(path).read_bytes()
    assert len(raw)<=64<<20
    return json.loads(raw,object_pairs_hook=unique,parse_constant=lambda x:(_ for _ in ()).throw(ValueError(x)))

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def meta(path):
    path=Path(path);h=hashlib.sha256();size=0
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''):
            h.update(block);size+=len(block)
    return {'bytes':size,'sha256':h.hexdigest()}

def atomic(path,value):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    raw=encoded(value);tmp=path.with_name(path.name+'.next')
    with tmp.open('wb') as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    tmp.replace(path)

def relative(path):
    return str(Path(path).resolve().relative_to(ROOT))

def safe(relative_path):
    assert isinstance(relative_path,str) and relative_path and '\\' not in relative_path
    p=Path(relative_path)
    assert not p.is_absolute() and '..' not in p.parts
    out=ROOT/p
    assert out.resolve()==out and out.is_file() and not out.is_symlink()
    return out

def git(*args):
    return subprocess.run(['git',*args],cwd=ROOT,check=True,stdout=subprocess.PIPE,
                          stderr=subprocess.PIPE,timeout=120).stdout

def git_blob(path,expected):
    size=path.stat().st_size;h=hashlib.sha1()
    h.update(('blob '+str(size)+'\0').encode())
    with path.open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''):h.update(block)
    assert h.hexdigest()==expected,('Changed immutable input',relative(path))

def authenticate():
    manifest=read(MANIFEST)
    assert manifest['format']=='REMAINING-FOURTH124-LAUNCH-MANIFEST-V1'
    assert manifest['source_base_commit']==BASE and manifest['package']==PREFIX
    assert manifest['complete_source'] is False and manifest['ordinary_fourth_complete'] is False
    assert manifest['ordinary_third_complete'] is False
    git('merge-base','--is-ancestor',BASE,'HEAD')
    assert manifest['frame']=={'base_x':[1,33,63,120,124],'before_o6':[0,4,20,31,62,93],
                              'degree':2,'positions':6441,'quiet':6438,'single_fours':3,'excluded_positions':[]}
    for name,pin in manifest['files'].items():
        assert name and '..' not in Path(name).parts and not Path(name).is_absolute()
        p=safe(PREFIX+'/'+name)
        assert meta(p)=={'bytes':pin['bytes'],'sha256':pin['sha256']}
        git_blob(p,pin['blob'])
    public={}
    for item in git('ls-tree','-r','-z',BASE,'--','ordinary-5x5x5').split(b'\0'):
        if not item:continue
        left,name=item.split(b'\t',1);mode,kind,blob=left.decode().split()
        assert mode in ('100644','100755') and kind=='blob'
        name=name.decode();p=safe(name);git_blob(p,blob);public[name]=blob
    assert len(public)>100
    for p in CASE.rglob('*'):
        if p.is_file() and (p.suffix in ('.py','.pyc','.so') or p.name=='__init__.py'):
            assert relative(p) in public,('Untracked executable under public premises',relative(p))
    ancestors={}
    for parent in (HERE,HERE/'candidate',HERE/'candidate/engine',*HERE.parents):
        if parent==ROOT:break
        p=parent/'__init__.py'
        name=str(p.relative_to(ROOT))
        old=git('ls-tree','-z',BASE,'--',name).split(b'\0')[0]
        if old:
            left,found=old.split(b'\t',1);mode,kind,blob=left.decode().split()
            assert found.decode()==name and kind=='blob' and mode in ('100644','100755')
            git_blob(safe(name),blob);ancestors[name]={'present':True,'blob':blob,'pin':meta(p)}
        else:
            assert not p.exists(),('New namespace initializer',name)
            ancestors[name]={'present':False}
    return {'format':'REMAINING-FOURTH124-LAUNCH-AUTHORITY-V1','source_base_commit':BASE,
            'head':git('rev-parse','HEAD').decode().strip(),'manifest':meta(MANIFEST),
            'files':manifest['files'],'public_tree':git('rev-parse',BASE+':ordinary-5x5x5').decode().strip(),
            'public_file_count':len(public),'ancestor_initializers':ancestors,
            'all_existing_public_bytes_unchanged':True,'no_source_receipt_adopted':True}

def stopped(sig,frame):
    global CANCELLED
    CANCELLED=True

def stop_process(proc):
    if proc is None:return
    # The process leader can exit while descendants remain in its group.
    try:os.killpg(proc.pid,signal.SIGTERM)
    except ProcessLookupError:pass
    limit=time.monotonic()+3
    while proc.poll() is None and time.monotonic()<limit:time.sleep(.05)
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    try:proc.wait(timeout=10)
    except subprocess.TimeoutExpired:
        raise RuntimeError('Unable to reap stopped child')

def command(run,name,args,seconds):
    global ACTIVE
    assert name.replace('_','').isalnum()
    if CANCELLED:raise InterruptedError('Cancellation requested')
    available=DEADLINE-time.monotonic()
    assert available>0,'Overall bounded deadline exceeded'
    limit=time.monotonic()+min(seconds,available)
    path=run/(name+'.log')
    print(json.dumps({'phase':name,'started':True}),flush=True)
    with path.open('xb') as log:
        proc=subprocess.Popen([sys.executable,'-B','-u',*map(str,args)],cwd=ROOT,
                              stdout=log,stderr=subprocess.STDOUT,start_new_session=True,
                              env={**os.environ,'PYTHONDONTWRITEBYTECODE':'1'})
        ACTIVE=proc
        try:
            while proc.poll() is None:
                if CANCELLED:raise InterruptedError('Cancellation requested')
                if time.monotonic()>=limit:raise TimeoutError('Bounded phase timed out: '+name)
                time.sleep(.1)
            assert proc.returncode==0,('Phase failed',name,proc.returncode)
        finally:
            stop_process(proc);ACTIVE=None
    print(json.dumps({'phase':name,'passed':True}),flush=True)

def selected_snapshot(discovery):
    pointer=read(discovery/'latest.json')
    path=(ROOT/pointer['snapshot']).resolve()
    assert path.parent==discovery/'snapshots' and path.is_relative_to(ROOT)
    assert meta(path/'manifest.json')==pointer['manifest']
    manifest=read(path/'manifest.json')
    assert manifest['candidate_only'] is True and manifest['complete_source'] is False
    assert set(manifest['files'])=={'table.json','table.coverage','classification.bin','report.json'}
    for name,pin in manifest['files'].items():assert meta(path/name)==pin
    table=read(path/'table.json');report=read(path/'report.json')
    assert table['candidate_only'] is True and table['complete_source'] is False
    assert table['covered']==report['covered'] and 0<=table['covered']<=6441
    assert table['frame']['base_x']==[1,33,63,120,124]
    assert table['frame']['before_o6']==[0,4,20,31,62,93] and table['frame']['total']==6441
    for name,pin in table['inputs'].items():assert meta(safe(name))==pin
    return path,table,report

def validate_completed(run,status):
    receipt=read(COMPLETE/'verified.json')
    assert receipt['format']=='REMAINING-FOURTH124-VERIFIED-V1' and receipt['complete_source'] is True
    assert receipt['positions']==receipt['runtime_replies']==6441
    assert receipt['direct_positions']+receipt['finite_positions']==6441
    assert receipt['excluded_positions']==[] and receipt['initial_forced_replies_checked']==3
    for name,pin in receipt['proof_inputs'].items():assert meta(safe(name))==pin
    check=read(run/'default_check.json')
    assert check['complete_source'] is True and check['ordinary_fourth_complete'] is False
    assert check['ordinary_third_complete'] is False and check['receipt']==meta(COMPLETE/'verified.json')
    expected={**receipt['proof_inputs'],relative(COMPLETE/'verified.json'):check['receipt']}
    assert check['proof_inputs']==expected
    assert status['source_receipt']==check['receipt']
    return receipt,check

def run_candidate(run):
    global DEADLINE,CANCELLED
    assert not run.exists() and not COMPLETE.exists()
    run.mkdir(parents=True)
    old_handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    for sig in old_handlers:signal.signal(sig,stopped)
    DEADLINE=time.monotonic()+3300
    status={'format':'REMAINING-FOURTH124-BOUNDED-RUN-V1','candidate_only':True,
            'complete_source':False,'ordinary_fourth_complete':False,'ordinary_third_complete':False,
            'phases':[],'unresolved_positions':None,'failed':False}
    try:
        authority=authenticate();atomic(run/'authority.json',authority)
        command(run,'seed_preflight',[HERE/'seed.py','--output',run/'seed'],600)
        preflight=read(run/'seed/preflight.json')
        assert preflight['format']=='REMAINING-FOURTH124-CANDIDATE-PREFLIGHT-V1'
        assert preflight['complete_source'] is False
        assert preflight['counts']=={'quiet':6438,'four':3}
        assert preflight['native_python_classification_equal'] is True
        assert preflight['exact_old_shadow_matches']==113
        for name,pin in preflight['inputs'].items():assert meta(safe(name))==pin
        for name,pin in preflight['outputs'].items():assert meta(run/'seed'/name)==pin
        status['phases'].append('seed_preflight')
        discovery=run/'discovery'
        profiles=[
            {'seed':124120,'axes':[1,0,2],'preferred':[104,100,24,41,83,122,121,123],'growth':0,'options':128},
            {'seed':124121,'axes':[2,1,0],'preferred':[100,104,41,83,24,122,121,123],'growth':16,'options':256},
            {'seed':124122,'axes':[0,2,1],'preferred':[24,41,104,100,83,122,121,123],'growth':0,'options':256},
            {'seed':124123,'axes':[1,2,0],'preferred':[41,83,104,100,24,122,121,123],'growth':16,'options':256}]
        for number,profile in enumerate(profiles,1):
            args=[HERE/'candidate/worker.py','--frame','early120','--output',discovery,
                  '--imports',run/'seed/hints.json','--masks',run/'seed/masks.json',
                  '--seconds','170','--queries','512','--per-query','.75','--local-calls','500000',
                  '--nodes','200000','--kind','all','--seed',str(profile['seed']),
                  '--growth',str(profile['growth']),'--options',str(profile['options']),
                  '--axes',*map(str,profile['axes']),'--preferred',*map(str,profile['preferred'])]
            command(run,'candidate_'+str(number),args,420)
            snapshot,table,report=selected_snapshot(discovery)
            status['phases'].append('candidate_'+str(number))
            status['latest_snapshot']=relative(snapshot)
            status['direct_positions']=table['covered']
            status['candidate_observation']={k:report[k] for k in
                ('covered','remaining_by_flag','retained_originals','queries','positive_queries','imports_done')}
            atomic(run/'status.json',status)
            if table['covered']==6441:break
        snapshot,table,report=selected_snapshot(discovery)
        late=None;entries={}
        if table['covered']<6441:
            command(run,'finite_candidates',[HERE/'materialize.py','--discovery',discovery,
                    '--output',run/'finite','--seconds','170','--parents','12','--queries','256',
                    '--per-query','.75','--growth','16','--local-calls','500000','--options','256',
                    '--nodes','200000','--axes','1','0','2','--seed','124124'],360)
            late=run/'finite/late.json';entries=read(late)['entries']
            assert all(str(int(k))==k and 0<=int(k)<6441 for k in entries)
            status['phases'].append('finite_candidates')
        from array import array
        values=array('I');values.frombytes((snapshot/'table.coverage').read_bytes())
        assert values.itemsize==4 and len(values)==6441
        if sys.byteorder!='little':values.byteswap()
        zeros={i for i,v in enumerate(values) if not v}
        assert table['covered']==6441-len(zeros)
        assert {int(k) for k in entries}<=zeros
        remaining=sorted(zeros-{int(k) for k in entries})
        status['finite_candidate_positions']=len(entries)
        status['unresolved_positions']=remaining
        if not remaining:
            args=[HERE/'source_proof/finalize.py','--frame','early120','--snapshot',snapshot]
            if late is not None:args+=['--late',late]
            command(run,'normalize',args,180)
            command(run,'cold_source',[HERE/'source_proof/verify.py','--frame','early120'],1200)
            status['phases']+=['normalize','cold_source']
            status['source_receipt']=meta(COMPLETE/'verified.json')
            command(run,'default_contract',[HERE/'default_check.py','--report',run/'default_check.json'],180)
            receipt,default=validate_completed(run,status)
            status['phases'].append('default_contract')
            assert authenticate()==authority
            status['complete_source']=True;status['candidate_only']=False
            paths=[HERE/'source_proof'/n for n in ('__init__.py','domains.py','source.py','finalize.py','verify.py')]
            paths += [COMPLETE/n for n in ('source.json','source.coverage','late.json','verified.json')]
            release={'format':'REMAINING-FOURTH124-SOURCE-RELEASE-V1','complete_source':True,
                     'ordinary_fourth_complete':False,'ordinary_third_complete':False,
                     'positions':6441,'source_base_commit':BASE,'receipt':status['source_receipt'],
                     'files':{relative(p):meta(p) for p in paths},
                     'proof_inputs':default['proof_inputs']}
            atomic(HERE/'source_proof/release001.json',release)
        assert authenticate()==authority
        atomic(run/'status.json',status)
        print(json.dumps({'phase':'bounded_end','complete_source':status['complete_source'],
                          'ordinary_fourth_complete':False,'ordinary_third_complete':False,
                          'direct_positions':status['direct_positions'],
                          'finite_candidate_positions':status['finite_candidate_positions'],
                          'unresolved_count':len(status['unresolved_positions'])},sort_keys=True),flush=True)
        return 0
    except BaseException as exc:
        status['failed']=True;status['complete_source']=False;status['candidate_only']=True
        status['error_type']=type(exc).__name__;status['error']=str(exc)[:400]
        atomic(run/'status.json',status)
        print(json.dumps({'phase':'failed','error_type':type(exc).__name__,'error':str(exc)[:400],
                          'complete_source':False},sort_keys=True),flush=True)
        return 1
    finally:
        stop_process(ACTIVE)
        for sig,handler in old_handlers.items():signal.signal(sig,handler)

def export(run):
    authority=authenticate()
    assert run.is_dir()
    with ExitStack() as stack:
        for directory in (run/'discovery',run/'finite'):
            if directory.is_dir():
                lock=stack.enter_context((directory/'writer.lock').open('a'))
                fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        status=read(run/'status.json') if (run/'status.json').is_file() else {
            'complete_source':False,'candidate_only':True,'ordinary_fourth_complete':False,
            'ordinary_third_complete':False,'failed':True,'error':'No final run status'}
        complete=status.get('complete_source') is True and status.get('failed') is False
        if complete:validate_completed(run,status)
        chosen=[]
        for relative_name in ('authority.json','status.json','default_check.json',
                              'seed/preflight.json','seed/hints.json','seed/masks.json','seed/exact113.json',
                              'discovery/inputs.json','discovery/latest.json',
                              'discovery/positive.jsonl','discovery/attempts.jsonl',
                              'finite/inputs.json','finite/late.json','finite/progress.json',
                              'finite/report.json','finite/offers.jsonl','finite/attempts.jsonl'):
            p=run/relative_name
            if p.is_file():chosen.append(p)
        if (run/'discovery/latest.json').is_file():
            snapshot,table,report=selected_snapshot(run/'discovery')
            chosen += [snapshot/n for n in ('manifest.json','table.json','table.coverage','classification.bin','report.json')]
        if COMPLETE.is_dir():
            chosen += [COMPLETE/n for n in ('source.json','source.coverage','late.json','verified.json','candidate_release.json')
                       if (COMPLETE/n).is_file()]
        if (HERE/'source_proof/release001.json').is_file():chosen.append(HERE/'source_proof/release001.json')
        files={}
        for p in sorted(set(chosen)):
            assert p.resolve()==p and not p.is_symlink() and p.is_relative_to(HERE)
            raw=p.read_bytes();assert len(raw)<=32<<20
            binary=p.name.endswith('.coverage') or p.name=='classification.bin'
            if binary:codec,content='base64',base64.b64encode(raw).decode('ascii')
            else:
                try:codec,content='utf-8',raw.decode('utf-8')
                except UnicodeDecodeError:codec,content='base64',base64.b64encode(raw).decode('ascii')
            files[relative(p)]={'encoding':codec,'content':content,'bytes':len(raw),
                                'sha256':hashlib.sha256(raw).hexdigest()}
        diagnostics={}
        for p in sorted(run.glob('*.log')):
            pin=meta(p)
            with p.open('rb') as stream:
                if pin['bytes']>32768:stream.seek(-32768,2)
                raw=stream.read()
            diagnostics[relative(p)]={'full_file':pin,'tail_bytes':len(raw),
                                      'tail_base64':base64.b64encode(raw).decode('ascii')}
        summary={'format':'REMAINING-FOURTH124-SOURCE-RECOVERY-SUMMARY-V1',
                 'complete_source':complete,'candidate_only':not complete,
                 'ordinary_fourth_complete':False,'ordinary_third_complete':False,
                 'source_base_commit':BASE,'head':authority['head'],'run_directory':relative(run),
                 'positions':6441,'status':status,'file_count':len(files),
                 'source_receipt':meta(COMPLETE/'verified.json') if (COMPLETE/'verified.json').is_file() else None,
                 'historical_receipts_adopted':False,'full_source_gate_required':True,
                 'public_tree':authority['public_tree']}
        bundle={'format':'REMAINING-FOURTH124-SOURCE-RECOVERY-V1','summary':summary,
                'authority':authority,'files':files,'diagnostics':diagnostics}
        raw=encoded(bundle);assert len(raw)<=48<<20
        compressed=gzip.compress(raw,compresslevel=9,mtime=0);assert len(compressed)<=8<<20
        output=run/'export';output.mkdir(exist_ok=True)
        temp=output/'final.json.gz.next';temp.write_bytes(compressed);temp.replace(output/'final.json.gz')
        pins={'gzip':{'bytes':len(compressed),'sha256':hashlib.sha256(compressed).hexdigest()},
              'raw':{'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}}
        atomic(output/'summary.json',{**summary,'bundle':pins})
        text=base64.b64encode(compressed).decode('ascii')
        parts=[text[i:i+36000] for i in range(0,len(text),36000)]
        envelope={'format':bundle['format'],'parts':len(parts),'bundle':pins,
                  'complete_source':complete,'ordinary_fourth_complete':False,'ordinary_third_complete':False}
        print('REMAINING124_RECOVERY_BEGIN '+json.dumps(envelope,sort_keys=True,separators=(',',':')),flush=True)
        for i,part in enumerate(parts):
            print('REMAINING124_RECOVERY_CHUNK '+json.dumps({'index':i,'data':part},separators=(',',':')),flush=True)
        print('REMAINING124_RECOVERY_END '+json.dumps(envelope,sort_keys=True,separators=(',',':')),flush=True)
        atomic(output/'stdout_complete.json',pins)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('action',choices=('run','export'))
    p.add_argument('--run',required=True,type=Path)
    a=p.parse_args();run=a.run.resolve()
    assert run.parent==HERE/'runs' and run.name.startswith('actions-')
    assert run.name.replace('-','').isalnum() and not run.is_symlink()
    if a.action=='run':return run_candidate(run)
    export(run);return 0

if __name__=='__main__':
    raise SystemExit(main())
