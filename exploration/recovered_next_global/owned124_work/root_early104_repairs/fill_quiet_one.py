"""Bounded alternate replies for the final explicit quiet H7 root."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import json
import sys
import time
HERE = Path(__file__).resolve().parent
PEER = HERE.parent/'peer_early104'
sys.path.insert(0,str(PEER))
import common_v2 as r
sys.path.insert(0,str(HERE))
import engine
d = r.d


def main():
    out = HERE/'quiet165896_001'
    assert not out.exists()
    out.mkdir()
    paths = [Path(__file__),HERE/'engine.py',HERE/'native_finder.cpp',
             PEER/'mask_pool002.json',PEER/'merged004/table.json']
    pins = r.inputs()
    pins.update({r.relative(p):r.meta(p) for p in paths})
    masks = set(r.read(PEER/'mask_pool002.json')['masks'])
    for row in r.read(PEER/'merged004/table.json')['supports']:
        masks.update(row[2])
    x = d.decode(165896)
    assert sorted(x) == [1,13,99,104,108,120,124] and d.status(x)['kind'] == 'quiet'
    choices = [q for q in d.replies(x,(101,103,41,83,109,119,44,84,112,24,31,93)) if q not in (101,103)][:10]
    engine.build()
    before = r.runtime.state(); started = time.monotonic()
    attempts = [];supports = [];stopped = False
    try:
        with r.runtime.bounded_runtime(),r.deadline(120):
            with engine.Finder(sorted(masks),seed=683,local_calls=2000000,options=512) as finder:
                for q in choices:
                    cert = finder.fixed(x,d.BEFORE|{q},seconds=8,growth=24,
                                        nodes=600000,axes=(2,1,0),check=False)
                    row = {'reply':q,'result':'UNKNOWN','statistics':finder.statistics.copy()}
                    if cert is not None:
                        r.check_certificate(x,d.BEFORE|{q},cert)
                        with r.commit_section():
                            support = [sorted(d.BEFORE|{q}),*cert]
                            r.append(out/'positive.jsonl',{'row':support,'public_checked':True})
                            supports.append(support);row['result']='POSITIVE'
                    attempts.append(row)
                    r.append(out/'attempts.jsonl',row)
                    print(json.dumps(row,sort_keys=True),flush=True)
                    if supports:break
    except r.BudgetStop:stopped = True
    finally:
        assert r.runtime.state() == before
        assert all(r.meta(d.ROOT/n) == pin for n,pin in pins.items())
        report = {'format':'OWNED124-EARLY104-FINAL-QUIET-CANDIDATE-V1',
                  'candidate_only':True,'complete_source':False,'index':165896,'x7':sorted(x),
                  'before_o6':sorted(d.BEFORE),'supports':supports,'attempts':attempts,
                  'unresolved':not bool(supports),'budget_stopped':stopped,
                  'bounded_misses_mean':'UNKNOWN','fresh_public_actual_checks':True,
                  'runtime_restored':True,'proof_inputs':pins,'seconds':time.monotonic()-started}
        r.atomic(out/'report.json',report,immutable=True)
        print(json.dumps({'unresolved':report['unresolved'],'seconds':report['seconds'],
                          'receipt':r.meta(out/'report.json')},sort_keys=True),flush=True)


if __name__ == '__main__':main()
