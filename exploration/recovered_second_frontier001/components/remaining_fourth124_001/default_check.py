"""Fresh default-constructor check after the independent full source replay."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from pathlib import Path
import sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE/'source_proof'))
import source as s

def run(report):
    family=s.Family()
    receipt=family.receipt
    assert receipt==s.completed_receipt()
    pins=family.proof_inputs()
    assert pins==s.proof_inputs()
    checks=[]
    before=s.runtime.state()
    try:
        with s.runtime.bounded_runtime():
            for index in (0,6327,6439,6440):
                x=family.frame.decode(index);q,policy=family.reply(x)
                assert q in s.BOARD-x-family.BEFORE
                assert policy['x']==sorted(x) and policy['o']==sorted(family.BEFORE|{q})
                forced=s.d.holes(x,family.BEFORE)
                assert not forced or forced=={q}
                xp=min(s.BOARD-x-family.BEFORE-{q})
                later,child=family.step(policy,xp)
                assert later in s.BOARD-x-family.BEFORE-{q,xp}
                assert child['x']==sorted(x|{xp})
                assert child['o']==sorted(family.BEFORE|{q,later})
                if child['mode']=='pure':
                    s.v.check_cert(set(child['x']),set(child['o']),child['certificate'])
                else:
                    assert child['mode']=='book' and child['remaining']<policy['remaining']
                checks.append({'index':index,'reply':q,'mode':policy['mode'],
                               'remaining':policy['remaining'],'continued_reply':later})
            s.runtime.collect_and_check()
    finally:
        assert s.runtime.state()==before
    family.pin_check()
    assert pins==family.proof_inputs()
    result={'format':'REMAINING-FOURTH124-DEFAULT-CHECK-V1','complete_source':True,
            'ordinary_fourth_complete':False,'ordinary_third_complete':False,
            'receipt':s.meta(family.root/'verified.json'),'proof_inputs':pins,
            'checked_actual_continuations':checks,'runtime_restored':True}
    s.atomic(report,result)
    print(s.encoded({k:v for k,v in result.items() if k!='proof_inputs'}).decode(),end='')
    return result

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--report',required=True,type=Path)
    run(p.parse_args().report)
