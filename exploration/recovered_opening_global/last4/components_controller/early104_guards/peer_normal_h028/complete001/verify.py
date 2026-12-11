"""Independent cold gate of the 72 delegated pure h028 H10 repairs.

The 53 explicitly listed H9 markers define the finite 4,293-position frame.
This checker proves only the 72 listed residuals, not the other frame entries
or any earlier source/controller. Every terminal is an actual pure certificate.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
from collections import Counter
import hashlib
from itertools import product
import json
from pathlib import Path
import resource
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.path.insert(0,str(CASE))
from last4_fibers import fiber_runtime as runtime
proof = runtime.proof
BOARD = frozenset(range(125))
BASE = frozenset((0,1,4,52,76,100,104,123))
BEFORE = frozenset((3,20,28,33,62,63,91,93,124))
MARKERS = (2,6,9,12,14,15,16,17,18,19,21,22,23,24,25,27,29,30,31,34,36,39,40,42,
           46,47,50,53,54,59,61,64,69,71,74,75,77,79,80,82,86,89,90,92,94,97,98,
           107,108,111,117,121,122)
TARGETS = (39,64,67,83,144,287,299,503,770,773,789,1030,1055,1058,1074,1287,1331,1396,
           1598,1601,1730,1734,1735,1737,1740,1743,1750,1755,1764,1808,1809,1873,2231,
           2282,2496,2682,2688,2690,2820,2846,2988,2990,3026,3161,3169,3185,3267,3368,
           3371,3425,3500,3566,3585,3708,3709,3726,3733,3749,3750,3793,3801,3804,3805,
           3815,3819,3820,3842,3848,3934,3991,4016,4071)


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 1<<20
    def bad(_):
        raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=proof.v.unique_object,parse_constant=bad)


def independent_lines():
    result = set()
    for step in product((-1,0,1),repeat=3):
        if next((v for v in step if v),0) != 1:
            continue
        for start in product(range(5),repeat=3):
            if all(0 <= a+4*b < 5 for a,b in zip(start,step)):
                result.add(frozenset(sum((start[j]+k*step[j])*(25,5,1)[j]
                                         for j in range(3)) for k in range(5)))
    assert len(result) == 109 and result == set(map(frozenset,proof.v.LINES))
    return tuple(result)


def pins(catalog):
    paths = [Path(__file__),catalog,CASE/'last4_fibers/fiber_runtime.py',
             CASE/'last4_fibers/fiber_domains.py',CASE/'early81_guard/proof.py']
    paths += [CASE/name for name in proof.SHARED]
    return {str(p.resolve().relative_to(ROOT)):meta(p) for p in sorted(set(paths))}


def verify(catalog):
    data = read(catalog)
    assert set(data) == {'format','frame','base_x8','before_o9','parent_markers','positions','entries','unknown'}
    assert data['format'] == 'H028-72-PURE-REPAIRS-V1' and data['frame'] == 'h028'
    assert data['base_x8'] == sorted(BASE) and data['before_o9'] == sorted(BEFORE)
    assert data['parent_markers'] == list(MARKERS) and data['unknown'] == []
    entries,positions = proof.v.indexed_book(data['entries']),proof.v.indexed_book(data['positions'])
    assert set(entries) == set(positions) == set(TARGETS)
    lines = independent_lines()
    variables = BOARD-BASE-BEFORE
    assert len(variables) == 108 and len(MARKERS) == len(set(MARKERS)) == 53
    assert set(MARKERS) <= variables
    roots = tuple(sorted({BASE|{p,q} for p in MARKERS for q in variables-{p}},key=lambda x:tuple(sorted(x))))
    assert len(roots) == 4293
    def status(x,o):
        live = [line for line in lines if not line&o]
        assert not any(line <= x for line in live)
        holes = {next(iter(line-x)) for line in live if len(line&x) == 4}
        assert len(holes) <= 1
        tails = [line-x for line in live if len(line&x) == 3]
        fork = any(a != b and a&b for j,a in enumerate(tails) for b in tails[:j])
        return holes, 'four' if holes else 'fork' if fork else 'quiet'
    geometry = Counter(status(x,BEFORE)[1] for x in roots)
    assert geometry == {'quiet':4072,'four':112,'fork':109}
    selected = Counter(status(roots[i],BEFORE)[1] for i in TARGETS)
    assert selected == {'quiet':58,'four':11,'fork':3}
    inputs,old_state = pins(catalog),runtime.state()
    digest = hashlib.sha256()
    replies,forced = {},{}
    started = time.monotonic()
    with runtime.bounded_runtime():
        for index in TARGETS:
            x = roots[index]
            assert positions[index] == sorted(x) and len(x) == 10 and not x&BEFORE
            row = entries[index]
            assert isinstance(row,list) and len(row) == 2
            q,certificate = row
            assert type(q) is int and q in BOARD-x-BEFORE
            hs,_ = status(x,BEFORE)
            assert not hs or hs == {q}
            if hs:
                forced[str(index)] = q
            o = BEFORE|{q}
            assert len(o) == 10 and not x&o
            assert isinstance(certificate,list) and len(certificate) == 2
            proof.v.check_cert(set(x),set(o),certificate)
            replies[str(index)] = q
            digest.update(encoded([index,sorted(x),sorted(o),certificate]))
    assert runtime.state() == old_state and pins(catalog) == inputs
    assert len(replies) == 72 and len(forced) == 11
    report = {'format':'H028-72-PURE-VERIFIED-V1','complete_listed_sources':True,
              'complete_h028_source':False,'complete_pair_source':False,'complete_early104_source':False,
              'frame':'h028','base_x8':sorted(BASE),'before_o9':sorted(BEFORE),
              'parent_markers':list(MARKERS),'frame_roots':4293,'parent_count':53,
              'frame_geometry':dict(geometry),'selected_geometry':dict(selected),
              'indices':list(TARGETS),'chosen_O10':replies,'forced_replies':forced,
              'fresh_H10_pure_leaves':72,'maximum_round':10,'remaining_after_O10':0,
              'virtual_owin_shortcuts':False,'native_discovery_imported':False,
              'bindings_sha256':digest.hexdigest(),'proof_inputs':inputs}
    return report,{'seconds':time.monotonic()-started,
                   'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def main(a):
    report,performance = verify(a.catalog)
    if a.report:
        raw = encoded(report)
        if a.report.exists():
            assert a.report.read_bytes() == raw
        else:
            a.report.write_bytes(raw)
    if a.performance:
        assert not a.performance.exists()
        a.performance.write_bytes(encoded(performance))
    print(json.dumps({'report':report,'performance':performance},sort_keys=True),flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--catalog',type=Path,required=True)
    p.add_argument('--report',type=Path)
    p.add_argument('--performance',type=Path)
    main(p.parse_args())
