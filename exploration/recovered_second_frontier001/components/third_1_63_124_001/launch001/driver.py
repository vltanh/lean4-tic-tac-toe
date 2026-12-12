"""Isolated public-premise replay for the exact third163124 ordinary adapter."""
if not __debug__:raise RuntimeError("Assertions required")
from contextlib import contextmanager
from pathlib import Path
import argparse,base64,gzip,hashlib,importlib,json,os,signal,subprocess,sys,tarfile,time,traceback

HERE=Path(__file__).resolve().parent
TASK=HERE.parent
ROOT=next(p for p in TASK.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
PUBLIC='185ce4579e28b6cdbc4bf6e2bf839867ec5c86c8'
TARGET='ordinary-5x5x5/recovered_third_1_63_124'
PREFIX='exploration/recovered_second_frontier001/components/third_1_63_124_001'
def encoded(v):return (json.dumps(v,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()
def read(raw):
    def unique(pairs):
        v=dict(pairs);assert len(v)==len(pairs);return v
    def bad(v):raise ValueError(v)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)
def meta(path):
    raw=Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}
def part(v):return {k:v[k] for k in ('bytes','sha256')}
def safe(root,name):
    p=Path(name);assert str(p)==name and not p.is_absolute() and '..' not in p.parts
    v=root/p;assert v.resolve()==v and not v.is_symlink();return v
def checked(root,pins):
    for n,p in pins.items():assert meta(safe(root,n))==part(p),n
def immutable(path,raw):
    path=Path(path);assert path.resolve()==path and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw;return
    temp=path.with_name(path.name+'.pending');assert not temp.exists()
    with temp.open('xb') as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    temp.replace(path)

_STOP_REQUEST = None
_LAUNCHING = False
_CLEANING = False

class Termination(BaseException):
    pass

def request_stop(signum, frame):
    global _STOP_REQUEST
    _STOP_REQUEST = signum
    # Popen must finish returning its handle before cleanup can reap the child.
    # Final exports run only after all managed children have been stopped.
    if not _LAUNCHING and not _CLEANING:
        raise Termination("Termination signal " + str(signum))


def emit(tag,value):
    print(tag+" "+encoded(value).decode().rstrip("\n"),flush=True)

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def read_json(raw):
    def pairs(items):
        out=dict(items)
        assert len(out)==len(items),"Duplicate JSON keys"
        return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=pairs,parse_constant=bad)

def stop(proc):
    # The group can outlive its leader; stop descendants before exporting.
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    try:proc.wait(timeout=20)
    except subprocess.TimeoutExpired:pass
@contextmanager
def managed_process(argv, **kwargs):
    global _LAUNCHING, _CLEANING
    assert not _LAUNCHING
    proc = None
    try:
        _LAUNCHING = True
        try:
            kwargs["start_new_session"] = True
            proc = subprocess.Popen(argv, **kwargs)
        finally:
            _LAUNCHING = False
        if _STOP_REQUEST is not None:
            raise Termination("Deferred termination signal " + str(_STOP_REQUEST))
        yield proc
    finally:
        previous_cleanup = _CLEANING
        _CLEANING = True
        try:
            if proc is not None:
                stop(proc)
        finally:
            _CLEANING = previous_cleanup
        if _STOP_REQUEST is not None and not previous_cleanup:
            raise Termination("Termination signal " + str(_STOP_REQUEST))

def termination_preflight():
    """Isolated real-signal regression; no candidate files or source premises."""
    global _STOP_REQUEST, _CLEANING, _LAUNCHING
    assert _STOP_REQUEST is None and not _CLEANING and not _LAUNCHING
    handlers = {s: signal.getsignal(s) for s in (signal.SIGTERM, signal.SIGINT)}
    real_popen = subprocess.Popen
    passed = []
    try:
        for sig in handlers:
            signal.signal(sig, request_stop)
        for phase in ("registration", "wait"):
            spawned = []
            def interrupted_popen(*args, **kwargs):
                proc = real_popen(*args, **kwargs)
                spawned.append(proc)
                if phase == "registration":
                    os.kill(os.getpid(), signal.SIGTERM)
                return proc
            subprocess.Popen = interrupted_popen
            try:
                with managed_process(
                    [sys.executable, "-c", "import time; time.sleep(30)"],
                    stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL
                ) as proc:
                    assert phase == "wait", "Deferred signal was not raised"
                    os.kill(os.getpid(), signal.SIGTERM)
                    raise AssertionError("Signal did not interrupt wait")
            except Termination:
                assert _STOP_REQUEST == signal.SIGTERM
            finally:
                subprocess.Popen = real_popen
            assert len(spawned) == 1 and spawned[0].poll() is not None
            assert not _LAUNCHING
            passed.append(phase)
            _STOP_REQUEST = None
    finally:
        subprocess.Popen = real_popen
        for sig, handler in handlers.items():
            signal.signal(sig, handler)
        _STOP_REQUEST = None
        _LAUNCHING = False
        _CLEANING = False
    emit("THIRD163124_TERMINATION_PREFLIGHT",
         {"operational_only": True, "complete_actual_third": False,
          "real_SIGTERM_cases": passed, "all_children_reaped": True})

@contextmanager
def protected():
    global _CLEANING
    old=_CLEANING;_CLEANING=True
    try:yield
    finally:_CLEANING=old

def authenticate(digest):
    raw=(HERE/'authority.json').read_bytes()
    assert hashlib.sha256(raw).hexdigest()==digest
    a=read(raw)
    assert a['format']=='THIRD163124-ISOLATED-LAUNCH-AUTHORITY-V1'
    assert a['public_base']==PUBLIC and a['research_prefix']==PREFIX and a['target_prefix']==TARGET
    assert a['expected_proof_inputs']==1429 and a['expected_default_inputs']==1430
    assert len(a['parent_inputs'])==1426 and len(a['case_files'])==4
    assert len(a['research_files'])==6 and set(a['case_files'])=={TARGET+'/'+n for n in ('__init__.py','source.py','verify.py','README.md')}
    checked(ROOT,a['research_files'])
    assert subprocess.check_output(['git','-C',str(ROOT),'rev-parse','--verify',PUBLIC+'^{commit}'],timeout=30).decode().strip()==PUBLIC
    return a

def proof_pins(a):
    p={n:part(v) for n,v in a['parent_inputs'].items()}
    for name,row in a['case_files'].items():
        if name.endswith('.py'):
            assert name not in p;p[name]=part(row)
    assert len(p)==1429
    return dict(sorted(p.items()))

def prepared(a,out):
    case=out/'case'
    report=read((out/'preparation.json').read_bytes())
    assert report['format']=='THIRD163124-PUBLIC-PREPARATION-V1'
    assert report['public_base']==PUBLIC and report['target_prefix']==TARGET
    assert report['authority']==meta(HERE/'authority.json')
    assert report['parent_inputs']=={n:part(v) for n,v in a['parent_inputs'].items()}
    assert report['proof_inputs']==proof_pins(a)
    checked(case,report['parent_inputs'])
    checked(case,{n:part(v) for n,v in a['case_files'].items()})
    for n in a['absent_case_initializers']:assert not safe(case,n).exists(),n
    return case

def prepare(a,out):
    assert not out.exists();out.mkdir(parents=True)
    case=out/'case';case.mkdir()
    archive=out/'public.tar';started=time.monotonic()
    with archive.open('xb') as stream:
        with managed_process(['git','-C',str(ROOT),'archive','--format=tar',PUBLIC],stdout=stream,stderr=subprocess.PIPE) as proc:
            _,err=proc.communicate(timeout=300)
            assert proc.returncode==0,err.decode('utf-8','replace')[-4096:]
    with tarfile.open(archive,'r:') as tar:
        names=set()
        for member in tar:
            name=member.name.rstrip('/')
            assert name and name not in names;names.add(name)
            path=safe(case,name)
            assert member.isdir() or member.isfile(),('Unexpected archive type',name)
            if member.isdir():path.mkdir(parents=True,exist_ok=True)
            else:
                path.parent.mkdir(parents=True,exist_ok=True)
                assert not path.exists()
                source=tar.extractfile(member);assert source is not None
                remaining=member.size
                with path.open('xb') as target:
                    while remaining:
                        block=source.read(min(1<<20,remaining));assert block
                        target.write(block);remaining-=len(block)
                    assert not source.read(1)
                assert path.stat().st_size==member.size
    archive.unlink()
    assert not (case/TARGET).exists()
    for target,row in a['case_files'].items():
        raw=safe(ROOT,row['source']).read_bytes()
        assert meta(safe(ROOT,row['source']))==part(row)
        immutable(safe(case,target),raw)
    for n in a['absent_case_initializers']:assert not safe(case,n).exists(),n
    checked(case,a['parent_inputs'])
    parent=read(safe(case,a['parent_receipt']).read_bytes())
    assert parent['format']=='OWNED124-OPENING-LIFTS-VERIFIED-V1'
    assert parent['complete'] is True and parent['unresolved']==[] and len(parent['proof_inputs'])==1425
    want={**parent['proof_inputs'],a['parent_receipt']:meta(safe(case,a['parent_receipt']))}
    assert want=={n:part(v) for n,v in a['parent_inputs'].items()}
    assert not (case/TARGET/'verified.json').exists()
    report={'format':'THIRD163124-PUBLIC-PREPARATION-V1','public_base':PUBLIC,
        'target_prefix':TARGET,'authority':meta(HERE/'authority.json'),
        'parent_inputs':want,'proof_inputs':proof_pins(a),
        'new_receipt_absent':True,'source_archives_replayed':False}
    immutable(out/'preparation.json',encoded(report))
    emit('THIRD163124_PREPARED',{'parent_inputs':1426,'fresh_proof_inputs':1429,'seconds':time.monotonic()-started})
    return case

def command(name,argv,out,seconds):
    log=out/(name+'.log');assert not log.exists()
    started=time.monotonic()
    with log.open('xb') as stream:
        with managed_process(list(map(str,argv)),cwd=out/'case',stdout=stream,stderr=subprocess.STDOUT) as proc:
            try:code=proc.wait(timeout=seconds)
            except BaseException:
                print(log.read_bytes()[-65536:].decode('utf-8','replace'),flush=True);raise
            if code:
                print(log.read_bytes()[-65536:].decode('utf-8','replace'),flush=True)
                raise subprocess.CalledProcessError(code,argv)
    emit('THIRD163124_PHASE',{'name':name,'seconds':time.monotonic()-started,'log':meta(log)})

def default(a,out):
    case=prepared(a,out);sys.path.insert(0,str(case/'ordinary-5x5x5'))
    s=importlib.import_module('recovered_third_1_63_124.source')
    assert Path(s.__file__).resolve()==case/TARGET/'source.py'
    from last4_early104_guards import runtime
    old=runtime.state()
    with runtime.bounded_runtime():
        report=s.completed_receipt();assert report['proof_inputs']==proof_pins(a)
        f=s.Family()
        try:
            q,state=f.start();assert q==93
            reply,child=f.step(state,4)
            assert reply==0 and child['x']==[1,4,63,124] and child['o']==[0,31,62,93]
            pins=f.proof_inputs()
            expected={**proof_pins(a),TARGET+'/verified.json':meta(case/TARGET/'verified.json')}
            assert pins==expected and len(pins)==1430
            f.pin_check()
            loaded=[]
            for module in tuple(sys.modules.values()):
                raw=getattr(module,'__file__',None)
                if raw:
                    path=Path(raw).resolve()
                    if path.is_relative_to(case) and path.suffix=='.py':
                        name=str(path.relative_to(case));assert pins.get(name)==meta(path),name
                        loaded.append(name)
            performance=runtime.collect_and_check()
        finally:f.close()
    assert runtime.state()==old
    checked(case,pins)
    value={'format':'THIRD163124-FRESH-DEFAULT-VERIFIED-V1','complete_actual_third':True,
        'reply':93,'fourth_X4':4,'fourth_reply':0,'inputs':pins,
        'loaded_repository_python_inputs_bound':True,'loaded_repository_python':sorted(set(loaded)),
        'runtime_restored':True,'whole_second_claimed':False}
    immutable(out/'default_verified.json',encoded(value))
    immutable(out/'default_performance.json',encoded(performance))
    emit('THIRD163124_DEFAULT',{'complete_actual_third':True,'proof_inputs':1430})

def validate_complete(a,out):
    case=prepared(a,out);path=case/TARGET/'verified.json';r=read(path.read_bytes())
    assert r['format']=='THIRD163124-OWNED120-TRANSPORT-VERIFIED-V1'
    assert r['complete_actual_third'] is True and r['actual_X4_bindings']==119
    assert r['base_x']==[1,63,124] and r['before_o2']==[31,62] and r['actual_O3']==93
    assert r['fourth_reply_counts']=={'0':1,'4':118} and r['zero_fourth_reply_arrivals']==[4]
    assert r['full_ordinary_plays']==4 and r['rejection_cases']==7
    assert r['source_payloads_preserved'] is True and r['actual_only_OWIN'] is True
    assert r['runtime_restored'] is True and r['loaded_repository_python_inputs_bound'] is True
    assert r['prior_source_replayed'] is False and r['prior_complete_ordinary_source_is_explicit_premise'] is True
    assert all(r[n] is False for n in ('whole_second_claimed','whole_first_claimed','empty_board_claimed','lean_formalization_claimed'))
    assert r['proof_inputs']==proof_pins(a)
    final={**proof_pins(a),TARGET+'/verified.json':meta(path)}
    default=read((out/'default_verified.json').read_bytes())
    assert default['format']=='THIRD163124-FRESH-DEFAULT-VERIFIED-V1'
    assert default['complete_actual_third'] is True and default['inputs']==final
    assert default['reply']==93 and default['fourth_reply']==0 and default['runtime_restored'] is True
    checked(case,final)
    return r,final

def release(a,out):
    r,pins=validate_complete(a,out)
    files={n:meta(out/'case'/n) for n in a['case_files']}
    files[TARGET+'/verified.json']=meta(out/'case'/TARGET/'verified.json')
    v={'format':'THIRD163124-FRESH-ORDINARY-RELEASE-V1','complete_actual_third':True,
        'public_base':PUBLIC,'authority':meta(HERE/'authority.json'),
        'root_x':[1,63,124],'before_o2':[31,62],'actual_O3':93,
        'actual_X4_bindings':119,'binding_sha256':r['binding_sha256'],
        'default_report':meta(out/'default_verified.json'),'files':files,'proof_inputs':pins,
        'source_archives_replayed':False,'whole_second_claimed':False,
        'whole_first_claimed':False,'empty_board_claimed':False,'lean_formalization_claimed':False,
        'public_ref_changed':False}
    immutable(out/'release.json',encoded(v))

def export(a,out):
    assert out.is_dir()
    checked(ROOT,a['research_files'])
    files={}
    def add(name,path):
        raw=path.read_bytes();assert len(raw)<=8<<20
        files[name]={**raw_meta(raw),'encoding':'base64','content':base64.b64encode(raw).decode()}
    for n in ('preparation.json','default_verified.json','default_performance.json','release.json','failure.txt','status.json','gate.log','default.log'):
        p=out/n
        if p.is_file():add('recovery/'+n,p)
    add('recovery/authority.json',HERE/'authority.json')
    for n in a['case_files']:
        p=out/'case'/n
        if p.is_file():add('case/'+n,p)
    p=out/'case'/TARGET/'verified.json'
    if p.is_file():add('case/'+TARGET+'/verified.json',p)
    complete=(out/'release.json').is_file()
    if complete:
        r,pins=validate_complete(a,out);v=read((out/'release.json').read_bytes())
        assert v['proof_inputs']==pins and v['complete_actual_third'] is True
        assert v['default_report']==meta(out/'default_verified.json')
        assert v['files']=={n:meta(out/'case'/n) for n in [*a['case_files'],TARGET+'/verified.json']}
    value={'format':'THIRD163124-ORDINARY-RECOVERY-V1','complete_actual_third':complete,
        'whole_second_claimed':False,'public_base':PUBLIC,'target_prefix':TARGET,
        'authority':meta(HERE/'authority.json'),'source_head':os.environ.get('GITHUB_SHA'),
        'source_run':os.environ.get('GITHUB_RUN_ID'),'source_attempt':os.environ.get('GITHUB_RUN_ATTEMPT'),
        'files':files}
    raw=encoded(value);assert len(raw)<=24<<20
    packed=gzip.compress(raw,compresslevel=9,mtime=0);assert len(packed)<=4<<20
    header={'format':'THIRD163124-ORDINARY-ENVELOPE-V1','gzip':raw_meta(packed),'json':raw_meta(raw),
        'members':len(files),'complete_actual_third':complete,'whole_second_claimed':False}
    folder=out/'exports';folder.mkdir(exist_ok=True)
    digest=header['gzip']['sha256']
    immutable(folder/(digest+'.json.gz'),packed);immutable(folder/(digest+'.manifest.json'),encoded(header))
    text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
    emit('THIRD163124_BUNDLE_BEGIN',{**header,'chunks':chunks})
    for i in range(chunks):print('THIRD163124_BUNDLE_CHUNK '+str(i)+' '+text[4096*i:4096*(i+1)],flush=True)
    print('THIRD163124_BUNDLE_END '+digest,flush=True)
    immutable(folder/'log_complete.json',encoded(header))

def run(a,out,digest):
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for sig in handlers:signal.signal(sig,request_stop)
    started=time.monotonic();success=False
    try:
        termination_preflight()
        case=prepare(a,out)
        command('gate',[sys.executable,'-B','-u',str(case/TARGET/'verify.py')],out,2700)
        command('default',[sys.executable,'-B','-u',str(HERE/'driver.py'),'default',
            '--authority-sha256',digest,'--output',str(out)],out,600)
        release(a,out);success=True
    except BaseException:
        out.mkdir(parents=True,exist_ok=True)
        immutable(out/'failure.txt',traceback.format_exc().encode())
        raise
    finally:
        with protected():
            out.mkdir(parents=True,exist_ok=True)
            immutable(out/'status.json',encoded({'format':'THIRD163124-LAUNCH-STATUS-V1',
                'complete_actual_third':success,'all_managed_children_stopped':True,
                'seconds':time.monotonic()-started,'public_ref_changed':False}))
            export(a,out)
        for sig,handler in handlers.items():signal.signal(sig,handler)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('mode',choices=('authenticate','run','default','export'))
    p.add_argument('--authority-sha256',required=True);p.add_argument('--output',type=Path,required=True)
    v=p.parse_args();a=authenticate(v.authority_sha256);out=v.output.resolve()
    assert out==v.output.absolute() and out.is_relative_to(TASK/'runs') and out!=TASK/'runs'
    if v.mode=='authenticate':
        assert not out.exists();emit('THIRD163124_AUTHENTICATED',{'parent_files':1426,'proof_inputs':1429})
    elif v.mode=='run':run(a,out,v.authority_sha256)
    elif v.mode=='default':default(a,out)
    elif not (out/'exports/log_complete.json').is_file():
        with protected():export(a,out)

if __name__=='__main__':main()
