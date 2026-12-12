"""Separately authenticated inventory supplement; no Git or 32-gate writes."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse,fcntl,hashlib,json,os,subprocess,sys,time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
RESEARCH=HERE.parent/'inventory_closure001'
PREFIX=Path('ordinary-5x5x5/recovered_second_1_123')
TARGET=PREFIX/'winning_attack/inventory_closure001'
AUTH='7b07eae8714b0bc5cd377b6d5bbc85db0088b351b0ab0b5d213dafc00820ee8e'
SEALED_AUTH='9a81a64c8cd0044aae019222de6d0efaf0b0dcc47b1b2e0d20c8fe00d34d1364'
RECEIPT='SECOND123-COMPLETED-INVENTORY-TRANSPORT-V1'

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()

def read(path):
    def unique(pairs):
        result=dict(pairs);assert len(result)==len(pairs);return result
    def bad(value):raise ValueError(value)
    return json.loads(Path(path).read_bytes(),object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    h=hashlib.sha256();size=0
    with Path(path).open('rb') as stream:
        for part in iter(lambda:stream.read(1<<20),b''):h.update(part);size+=len(part)
    return {'bytes':size,'sha256':h.hexdigest()}

def install(path,raw):
    path=Path(path)
    if path.exists():assert path.read_bytes()==raw,('Existing frozen bytes differ',str(path))
    else:
        path.parent.mkdir(parents=True,exist_ok=True);tmp=path.with_name(path.name+'.next')
        with tmp.open('xb') as stream:
            assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
        tmp.replace(path)

def namespace(public):
    # No ancestor initializer is introduced by this separately scoped package.
    result={}
    for folder in ((public/TARGET).parent,public/PREFIX,public/'ordinary-5x5x5',public):
        p=folder/'__init__.py'
        result[str(p.relative_to(public))]=meta(p) if p.is_file() else None
    assert all(pin is None for pin in result.values()),'Unexpected ancestor initializer'
    return result

def authority():
    p=RESEARCH/'verified.json';assert meta(p)['sha256']==AUTH
    report=read(p)
    assert report['format']==RECEIPT and report['complete_inventory_union'] is True
    assert report['thirds']==654 and report['new_thirds']==109
    assert report['known_second_choices']==[0,4,37,57,67,87,120,121,123,124]
    for name,pin in report['proof_inputs'].items():
        path=(ROOT/name).resolve();assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT))==name
        assert meta(path)==pin,('Changed research authority',name)
    return report

def prepare(public,sealed):
    authority();assert public!=ROOT and (public/'ordinary-5x5x5/FiveCube/Board.lean').is_file()
    assert meta(sealed)['sha256']==SEALED_AUTH,'Unexpected sealed32 authority'
    assert (public/'.second123_recovery/plan.json').read_bytes()==sealed.read_bytes()
    initializers=namespace(public);changes=[];files={}
    substitutions={
        'domains.py':[
            ("LIFTS = ROOT/'exploration/recovered_next_global/owned124_lifts/verified.json'",
             "LIFTS = CASE/'owned124_openings/verified.json'"),
            ("THIRD = ROOT/'exploration/recovered_third_1_91_120/opening_lifts/verified.json'",
             "THIRD = CASE/'recovered_third_1_91_120/opening_lifts/verified.json'"),
            ("SECONDS = ROOT/'exploration/recovered_third_1_91_120/opening_lifts/second_verified.json'",
             "SECONDS = CASE/'recovered_third_1_91_120/opening_lifts/second_verified.json'")],
        'source.py':[
            ('sys.path.insert(0,str(ROOT))','sys.path.insert(0,str(d.CASE))'),
            ('from exploration.recovered_second_frontier001.root_opening123 import strategy as parent',
             'from recovered_second_1_123.root_opening123 import strategy as parent')],
        'verify.py':[
            ('sys.path.insert(0,str(ROOT))',"sys.path.insert(0,str(ROOT/'ordinary-5x5x5'))"),
            ('from exploration.recovered_second_frontier001.winning_attack.inventory_closure001 import source as s',
             'from recovered_second_1_123.winning_attack.inventory_closure001 import source as s')]}
    for name in ('__init__.py','domains.py','source.py','verify.py','geometry.json','README.md'):
        source=RESEARCH/name if name!='README.md' else HERE.parent/'inventory_complete_README.pending'
        raw=source.read_bytes();new=raw
        for old,replacement in substitutions.get(name,[]):
            assert new.count(old.encode())==1,(name,old)
            new=new.replace(old.encode(),replacement.encode())
            changes.append({'file':name,'old':old,'new':replacement,'occurrences':1})
        if name=='README.md':
            old='python3 -B -m exploration.recovered_second_frontier001.winning_attack.inventory_closure001.verify'
            replacement='python3 -B ordinary-5x5x5/recovered_second_1_123/winning_attack/inventory_closure001/verify.py'
            assert new.count(old.encode())==2;new=new.replace(old.encode(),replacement.encode())
            new=new.replace(b'`release.json` gives',b'`../../inventory_release.json` gives')
        destination=public/TARGET/name
        install(destination,new)
        files[str(destination.relative_to(public))]=meta(destination)
        if name in ('__init__.py','geometry.json'):assert new==raw
    assert len(changes)==7 and namespace(public)==initializers
    plan={'format':'SECOND123-INVENTORY-CANONICAL-SUPPLEMENT-PLAN-V1',
          'research_receipt':{'path':str((RESEARCH/'verified.json').relative_to(ROOT)),**meta(RESEARCH/'verified.json')},
          'helper':{'path':str(Path(__file__).relative_to(ROOT)),**meta(Path(__file__))},
          'sealed32_plan':{'path':str(sealed.resolve()),**meta(sealed)},
          'active_public32_plan':{'path':'.second123_recovery/plan.json',**meta(public/'.second123_recovery/plan.json')},
          'public_root':str(public),'canonical_prefix':str(TARGET),'files':files,
          'ancestor_initializers':initializers,'code_import_path_substitutions':changes,
          'geometry_bytes_unchanged':True,'certificate_bytes_changed':False,
          'canonical_parent_receipt':str(PREFIX/'root_opening123/verified.json'),
          'separate_gate_after_existing32':True,'writes_existing32_files':False}
    install(HERE/'plan.json',encoded(plan));return plan

def pinned(public):
    plan=read(HERE/'plan.json');assert plan['public_root']==str(public)
    assert meta(ROOT/plan['helper']['path'])=={k:plan['helper'][k] for k in ('bytes','sha256')}
    sealed=plan['sealed32_plan'];assert sealed['sha256']==SEALED_AUTH
    assert meta(Path(sealed['path']))=={k:sealed[k] for k in ('bytes','sha256')}
    active=plan['active_public32_plan'];assert active['path']=='.second123_recovery/plan.json'
    assert meta(public/active['path'])=={k:active[k] for k in ('bytes','sha256')}
    assert (public/active['path']).read_bytes()==Path(sealed['path']).read_bytes()
    assert namespace(public)==plan['ancestor_initializers']
    for name,pin in plan['files'].items():assert meta(public/name)==pin
    assert meta(RESEARCH/'verified.json')['sha256']==AUTH
    return plan

def release(public):
    plan=pinned(public);research=authority();path=public/TARGET/'verified.json';report=read(path)
    assert report['format']==RECEIPT and report['complete_inventory_union'] is True
    ignored={'proof_inputs','loaded_repository_python_inputs'}
    assert set(report)==set(research)
    assert {k:v for k,v in report.items() if k not in ignored}=={k:v for k,v in research.items() if k not in ignored},'Non-path receipt delta'
    for name,pin in report['proof_inputs'].items():
        p=(public/name).resolve();assert p.is_relative_to(public) and str(p.relative_to(public))==name
        assert not name.startswith('exploration/recovered_second_frontier001/')
        assert meta(p)==pin,('Changed canonical proof input',name)
    assert all(name in report['proof_inputs'] for name in report['loaded_repository_python_inputs'])
    parent=public/PREFIX/'root_opening123/verified.json';parent_report=read(parent)
    assert parent_report['complete_second_position'] is True
    assert report['proof_inputs'][str(parent.relative_to(public))]==meta(parent)
    files={**plan['files'],str(path.relative_to(public)):meta(path)}
    comparison={'format':'SECOND123-INVENTORY-CANONICAL-COMPARISON-V1',
                'unchanged_fields':sorted(set(report)-ignored),
                'changed_fields_allowed':sorted(ignored),
                'research_loaded_python_inputs':research['loaded_repository_python_inputs'],
                'canonical_loaded_python_inputs':report['loaded_repository_python_inputs'],
                'all_canonical_loaded_python_inputs_freshly_bound':True,
                'research_receipt':meta(RESEARCH/'verified.json'),'canonical_receipt':meta(path)}
    install(HERE/'comparison.json',encoded(comparison))
    result={'format':'SECOND123-INVENTORY-CANONICAL-RELEASE-V1','complete_inventory_union':True,
            'thirds':654,'new_thirds':109,'known_second_choices':report['known_second_choices'],
            'source_domain':'fixed first X=1/O=62; fixed-O2 third ledger plus explicit completed second contracts',
            'mixed_source_census_scope':report['geometry']['mixed_second_census_domain'],
            'complete_first_position_claimed':False,'empty_board_claimed':False,
            'files':dict(sorted(files.items())),
            'research_receipt':plan['research_receipt'],'canonical_parent_receipt':{
                'path':str(parent.relative_to(public)),**meta(parent)},
            'canonical_inventory_receipt':{'path':str(path.relative_to(public)),**meta(path)},
            'transitive_proof_inputs':report['proof_inputs'],'ancestor_initializers':plan['ancestor_initializers'],
            'substitution_plan':{'path':str((HERE/'plan.json').relative_to(ROOT)),**meta(HERE/'plan.json')},
            'receipt_comparison':{'path':str((HERE/'comparison.json').relative_to(ROOT)),**meta(HERE/'comparison.json')},
            'existing32_gate_plan_unchanged':True,'separate33rd_gate':True,
            'gate_command':['python3','-B','-u',str(TARGET/'verify.py')]}
    output=public/PREFIX/'inventory_release.json';install(output,encoded(result))
    print(json.dumps({'complete_inventory_union':True,'release':str(output),'release_pin':meta(output),
                      'inventory_receipt_pin':meta(path),'files':len(files)},sort_keys=True),flush=True)

def run(public,wait):
    plan=pinned(public);parent=public/plan['canonical_parent_receipt']
    while not parent.is_file():
        assert wait,'Canonical second123 receipt is not installed'
        time.sleep(5)
    assert read(parent)['complete_second_position'] is True
    parent_pin=meta(parent);pinned(public)
    with (HERE/'canonical_full001.log').open('xb') as stream:
        result=subprocess.run([sys.executable,'-B','-u',str(public/TARGET/'verify.py')],cwd=public,
                              stdout=stream,stderr=subprocess.STDOUT)
    assert result.returncode==0,('Canonical inventory gate failed',result.returncode)
    assert meta(parent)==parent_pin;pinned(public)
    release(public)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action',choices=('prepare','run','release'))
    parser.add_argument('--public-root',type=Path,required=True)
    parser.add_argument('--sealed-plan',type=Path)
    parser.add_argument('--wait',action='store_true')
    args=parser.parse_args();public=args.public_root.resolve();HERE.mkdir(exist_ok=True)
    with (HERE/'writer.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if args.action=='prepare':
            assert args.sealed_plan is not None
            print(json.dumps(prepare(public,args.sealed_plan),sort_keys=True),flush=True)
        elif args.action=='run':run(public,args.wait)
        else:release(public)
