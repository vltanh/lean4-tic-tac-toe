"""Fresh actual certificates for the explicitly listed prior quiet misses."""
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
    out = HERE/'quiet_targets001'
    assert not out.exists()
    out.mkdir()
    task_path = PEER/'quiet_final_tasks001.json'
    pool_path = PEER/'mask_pool002.json'
    table_path = PEER/'merged003/table.json'
    task = r.read(task_path)
    targets = [row for row in task['rows'] if row['prior_bounded_misses']]
    assert len(targets) == 26
    masks = set(r.read(pool_path)['masks'])
    for row in r.read(table_path)['supports']:
        masks.update(row[2])
    pins = r.inputs()
    for path in (Path(__file__),HERE/'engine.py',HERE/'native_finder.cpp',task_path,pool_path,table_path):
        pins[r.relative(path)] = r.meta(path)
    engine.build()
    started = time.monotonic()
    before = r.runtime.state()
    supports = []
    solved = []
    attempts = []
    stopped = False
    try:
        with r.runtime.bounded_runtime(),r.deadline(170):
            with engine.Finder(sorted(masks),seed=443,local_calls=2000000,options=512) as finder:
                for row in targets:
                    index = row['index'];x = d.decode(index)
                    assert sorted(x) == row['x7'] and d.status(x)['kind'] == 'quiet'
                    old = {a['reply'] for a in row['prior_bounded_misses']}
                    choices = d.replies(x,(101,103,41,83,109,119,44,84,112,24,31,93))
                    q = next(p for p in choices if p not in old)
                    certificate = finder.fixed(x,d.BEFORE|{q},seconds=6,growth=16,
                                               nodes=300000,axes=(1,2,0),check=False)
                    attempt = {'index':index,'x7':sorted(x),'reply':q,'result':'UNKNOWN',
                               'statistics':finder.statistics.copy()}
                    if certificate is not None:
                        r.check_certificate(x,d.BEFORE|{q},certificate)
                        with r.commit_section():
                            positive = [sorted(d.BEFORE|{q}),*certificate]
                            r.append(out/'positive.jsonl',{'index':index,'row':positive,'public_checked':True})
                            supports.append(positive);solved.append(index);attempt['result']='POSITIVE'
                    with r.commit_section():
                        r.append(out/'attempts.jsonl',attempt);attempts.append(attempt)
                    print(json.dumps({'index':index,'reply':q,'result':attempt['result'],'positive':len(solved)}),flush=True)
    except r.BudgetStop:
        stopped = True
    finally:
        assert r.runtime.state() == before
        assert all(r.meta(d.ROOT/n) == pin for n,pin in pins.items())
        result = {'format':'OWNED124-EARLY104-QUIET-TARGETS-V1','candidate_only':True,
                  'complete_source':False,'targets':26,'solved_indices':solved,
                  'remaining_indices':sorted({row['index'] for row in targets}-set(solved)),
                  'supports':supports,'fresh_actual_public_checks':True,'attempts':attempts,
                  'budget_stopped':stopped,'bounded_misses_mean':'UNKNOWN','runtime_restored':True,
                  'proof_inputs':pins,'seconds':time.monotonic()-started}
        r.atomic(out/'report.json',result,immutable=True)
        print(json.dumps({'positive':len(solved),'remaining':len(result['remaining_indices']),
                          'seconds':result['seconds'],'receipt':r.meta(out/'report.json')},sort_keys=True),flush=True)


if __name__ == '__main__':
    main()
