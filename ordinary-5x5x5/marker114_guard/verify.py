"""Replay every source premise and the complete marker114 ordinary controller."""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
import argparse,json,subprocess,sys,time
HERE=Path(__file__).resolve().parent
if not __package__:
    sys.path.insert(0,str(HERE.parent))
    __package__=HERE.name
from . import sources,actual

FORMAT='MARKER114-GUARD-VERIFIED-V1'

def read(path):
    def reject(_):raise ValueError('Nonfinite JSON')
    return json.loads(path.read_bytes(),object_pairs_hook=sources.v.unique_object,parse_constant=reject)

def completed_receipt():
    data=read(HERE/'verified.json')
    assert data['format']==FORMAT and data['complete'] is True
    assert data['fifth_roots']==116 and data['maximum_round']==9
    assert data['complete_actual_controller_gate'] is True
    assert data['all_source_receipts_complete'] is True
    assert data['proof_inputs']==sources.proof_inputs()
    return data

def verify(reuse_source_receipts=False):
    started=time.monotonic()
    for name in ('ghost41','ghost83','literals','take31'):
        if not reuse_source_receipts:
            subprocess.run([sys.executable,'-B',str(HERE/name/'verify.py')],check=True)
    before=sources.proof_inputs()
    family=sources._SourceFamily()
    assert family.inputs==before
    report=actual.verify()
    assert report['complete'] is True and report['maximum_round']==9
    assert report['counts']['actual_fifth_roots']==116
    assert report['counts']['actual_X5_X6_histories']==13340
    assert report['counts']['actual_guard_X7_replies']==38985
    assert sources.proof_inputs()==before
    receipt={'format':FORMAT,'complete':True,'fifth_roots':116,'maximum_round':9,
        'fixed_x4':sorted(sources.F),'before_o4':sorted(sources.O5-{20}),'reply5':20,
        'all_source_receipts_complete':True,'complete_actual_controller_gate':True,
        'complete_earlier_opening':False,'empty_board_claimed':False,
        'actual':report,'proof_inputs':before}
    raw=json.dumps(receipt,indent=2,sort_keys=True)+'\n';target=HERE/'verified.json'
    if target.exists():assert target.read_text()==raw,'Completed guard receipt changed'
    else:
        temporary=target.with_suffix('.next.json');temporary.write_text(raw);temporary.replace(target)
    completed_receipt()
    print(json.dumps({'complete':True,'fifth_roots':116,'maximum_round':9,
        'verified':sources.meta(target),'reused_complete_source_receipts':reuse_source_receipts,
        'seconds':time.monotonic()-started},sort_keys=True),flush=True)
    return receipt

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--reuse-completed',action='store_true')
    p.add_argument('--reuse-source-receipts',action='store_true');a=p.parse_args()
    if a.reuse_completed:
        completed_receipt();print(json.dumps({'complete':True,'completed_receipt_reused':True}))
    else:verify(a.reuse_source_receipts)
