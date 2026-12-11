"""Freeze explicit earlier-source premises without replaying their archives."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import hashlib
import json
import subprocess
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
import normal_owned124_forced as forced
import normal_owned124_outer as outer
from normal_owned124_fibers import strategy as fibers
from normal_owned124_pair24 import strategy as pair24
from normal_owned124_double import strategy as double
from fourth_24_45 import data as fourth

def read(p):return json.loads(p.read_text())
def meta(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return {'bytes':p.stat().st_size,'sha256':h.hexdigest()}

def main():
    pins={}
    def add(p):
        p=p.resolve();name=str(p.relative_to(ROOT));pin=meta(p)
        assert name not in pins or pins[name]==pin
        pins[name]=pin
    for module,record,count in [(forced,'normal_owned124_forced_replay.json',3),(outer,'normal_owned124_outer_replay.json',4)]:
        path=CASE/'strategy_extensions'/record;j=read(path)
        assert j['complete_fifth_roots']==count and j['completed_source_theorems_are_explicit_premises']
        assert j['proof_inputs']==module.proof_inputs()
        for n,pin in j['proof_inputs'].items():
            p=ROOT/n;assert meta(p)==pin;add(p)
        add(path)
    for module in (fibers,pair24,double):
        j=read(module.HERE/'verified.json')
        current=module.proof_inputs()
        assert j['proof_inputs']==current
        for n,pin in current.items():
            p=ROOT/n;assert meta(p)==pin;add(p)
        add(module.HERE/'verified.json')
    path=CASE/'strategy_extensions/uniform_endpoint_exception_replay.json';j=read(path)
    assert j['complete_exceptional_fifth_roots']==117 and j['X6_ordered_histories']==13340
    for n,digest in j['proof_inputs'].items():
        p=CASE/n;assert meta(p)['sha256']==digest;add(p)
    add(path)
    proof=fourth.Proof()
    assert proof.manifest['scope']['fourth_root_count']==4
    # The literal archive, complete source code, and all selected wrapper
    # dependencies are fixed. No new minimax result is inferred from hashes.
    folders=['strategy_extensions','fourth_24_45','two_round_121','early91_121',
             'forced_fifth_clean','normal_six','delayed_counter','three_round',
             'four_round','matching_reduction','bulk_verify','endpoint0_120',
             'early81_guard','last4_early104_guards','second0_openings',
             'clean_forced_companions','initial0_corner_roots',
             'initial0_normal','normal_seventh']
    names=subprocess.check_output(['git','ls-files',*[str((CASE/n).relative_to(ROOT)) for n in folders]],cwd=ROOT,text=True).splitlines()
    for n in names:
        p=ROOT/n
        # Only the shared runtime is consumed from this newer package.
        if 'last4_early104_guards' in p.parts and p.name not in ('runtime.py','domains.py','__init__.py'):
            continue
        if 'second0_openings' in p.parts and p.name not in ('domains.py','__init__.py'):
            continue
        add(p)
    add(HERE.parent/'inventory.json')
    for name in tuple(pins):
        for parent in (ROOT/name).parents:
            if parent==ROOT:break
            p=parent/'__init__.py'
            if p.is_file():add(p)
    value={'format':'OWNED124-KNOWN-ENTRY-PREMISES-V1',
           'earlier_completed_theorems_are_explicit_premises':True,
           'source_archives_replayed':False,'whole_owned124_family_proved':False,
           'premises':['uniform117','forced3','outer4','compact_fibers8','pair24_4',
                       'double2','fourth24_45_corner2','complete_quiet_after_six_entries',
                       'two_round121_normal_x6_early91'],
           'proof_inputs':dict(sorted(pins.items()))}
    raw=(json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()
    (HERE/'premises.json').write_bytes(raw)
    print(json.dumps({'files':len(pins),'bytes':sum(x['bytes'] for x in pins.values()),'sha256':hashlib.sha256(raw).hexdigest()},sort_keys=True))

if __name__=='__main__':main()
