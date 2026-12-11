"""Bounded actual H8 tail search; every positive receives a fresh public check."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import argparse
import fcntl
import json
import sys
import time

HERE = Path(__file__).resolve().parent
PEER = HERE.parent/'peer_early104'
sys.path.insert(0, str(PEER))
import common_v2 as r
sys.path.insert(0, str(HERE))
import engine
d = r.d


def key(x, h):
    return str(h) + ':' + ','.join(map(str, sorted(x)))


def check(x, o, certificate):
    assert len(x) == len(o) == 8 and r.flat(certificate)
    engine.check_certificate(x, o, certificate)


def read_journal(path):
    if not path.is_file():
        return []
    return [json.loads(line) for line in path.read_text().splitlines() if line]


def replies(x, o):
    live = [line for line in d.LINES if not line & o]
    assert not any(line <= x for line in live)
    holes = {next(iter(line-x)) for line in live if len(line & x) == 4}
    if holes:
        assert len(holes) == 1
        return sorted(holes)
    tails = [line-x for line in live if len(line & x) == 3]
    conflicts = [a | b for i, a in enumerate(tails) for b in tails[:i] if a != b and a & b]
    preferred = (41, 83, 112, 24, 101, 103, 109, 119, 44, 84, 31, 93)
    rank = {p: i for i, p in enumerate(preferred)}
    return sorted(d.BOARD-x-o, key=lambda q: (
        sum(q not in cells for cells in conflicts),
        -sum((len(line & x)+1)**3 for line in live if q in line),
        rank.get(q, len(rank)), q))


def run(a):
    started = time.monotonic()
    census = r.read(a.targets)
    assert census['candidate_only'] is True and census['complete_source'] is False
    targets = {key(row['x8'], row['forced_O7']): row for row in census['uncovered_actual_H8']}
    assert len(targets) == census['distinct_uncovered_H8']
    pins = r.inputs()
    for p in (Path(__file__), HERE/'engine.py', HERE/'native_finder.cpp', a.targets, *a.masks):
        pins[r.relative(p)] = r.meta(p)
    masks = set()
    for p in a.masks:
        value = r.read(p)
        if 'masks' in value:
            masks.update(value['masks'])
        for row in value.get('supports', []):
            r.flat(row[1:])
            masks.update(row[2])
    positives = {row['key']: row for row in read_journal(a.output/'positive.jsonl')}
    attempts = Counter(row['key'] for row in read_journal(a.output/'attempts.jsonl'))
    assert set(positives) <= set(targets)
    engine.build()
    before_runtime = r.runtime.state()
    queries = new = 0
    stopped = False
    try:
        with r.runtime.bounded_runtime(), r.deadline(a.seconds):
            for row in positives.values():
                x = frozenset(row['x8']); o = frozenset(row['before_o7'])
                assert row['reply'] in d.BOARD-x-o
                check(x, o | {row['reply']}, row['certificate'])
            with engine.Finder(sorted(masks), seed=a.seed, local_calls=a.local_calls, options=a.options) as finder:
                agenda = sorted(set(targets)-set(positives), key=lambda k: (attempts[k], k))
                for name in agenda:
                    if queries >= a.queries:
                        break
                    target = targets[name]
                    x = frozenset(target['x8']); h = target['forced_O7']; o = d.BEFORE | {h}
                    assert len(x) == 8 and len(o) == 7 and not x & o
                    choices = replies(x, o)
                    count = attempts[name]
                    q = choices[count % min(8, len(choices))]
                    certificate = finder.fixed(x, o | {q}, seconds=a.per_query,
                        growth=a.growth, nodes=300000, axes=(1,2,0), check=False)
                    attempt = {'key':name, 'x8':sorted(x), 'before_o7':sorted(o),
                               'reply':q, 'result':'UNKNOWN', 'statistics':finder.statistics.copy()}
                    if certificate is not None:
                        check(x, o | {q}, certificate)
                        positive = {'key':name, 'x8':sorted(x), 'before_o7':sorted(o),
                                    'reply':q, 'certificate':certificate, 'fresh_public_check':True}
                        with r.commit_section():
                            r.append(a.output/'positive.jsonl', positive)
                            positives[name] = positive
                            attempt['result'] = 'POSITIVE'
                            new += 1
                    with r.commit_section():
                        r.append(a.output/'attempts.jsonl', attempt)
                        queries += 1
                    if queries % 8 == 0:
                        print(json.dumps({'queries':queries, 'new':new, 'total_positive':len(positives)}), flush=True)
                        r.runtime.collect_and_check()
    except r.BudgetStop:
        stopped = True
    finally:
        assert r.runtime.state() == before_runtime
        assert all(r.meta(d.ROOT/n) == pin for n, pin in pins.items())
        report = {'format':'OWNED124-EARLY104-H8-TAIL-CANDIDATES-V1',
                  'candidate_only':True, 'complete_source':False, 'complete_parent_books':False,
                  'targets':len(targets), 'positive_actual_H8':len(positives),
                  'remaining_actual_H8':len(targets)-len(positives),
                  'entries':sorted(positives.values(), key=lambda z:z['key']),
                  'fresh_public_actual_certificates':True, 'bounded_misses_mean':'UNKNOWN',
                  'queries_this_pass':queries, 'new_this_pass':new, 'budget_stopped':stopped,
                  'parameters':{'seed':a.seed,'local_calls':a.local_calls,'options':a.options,
                                'per_query':a.per_query,'growth':a.growth,'mask_count':len(masks)},
                  'proof_inputs':pins, 'runtime_restored':True, 'seconds':time.monotonic()-started}
        i = 1
        while (a.output/f'report{i:03d}.json').exists():
            i += 1
        path = a.output/f'report{i:03d}.json'
        r.atomic(path, report, immutable=True)
        print(json.dumps({k:v for k,v in report.items() if k not in ('entries','proof_inputs')}, sort_keys=True), flush=True)
        print(json.dumps({'report':r.relative(path),'pin':r.meta(path)},sort_keys=True),flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--targets',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--masks',type=Path,action='append',required=True)
    p.add_argument('--seconds',type=float,default=170)
    p.add_argument('--queries',type=int,default=64)
    p.add_argument('--per-query',type=float,default=3)
    p.add_argument('--seed',type=int,default=251)
    p.add_argument('--growth',type=int,default=0)
    p.add_argument('--local-calls',type=int,default=1000000)
    p.add_argument('--options',type=int,default=384)
    a = p.parse_args()
    assert 0 < a.seconds <= 170 and 0 < a.per_query <= 8 and 0 < a.queries <= 256
    a.output = a.output.resolve(); a.output.relative_to(HERE); a.output.mkdir(exist_ok=True)
    a.targets = a.targets.resolve(); a.masks = [z.resolve() for z in a.masks]
    with (a.output/'writer.lock').open('a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        run(a)
