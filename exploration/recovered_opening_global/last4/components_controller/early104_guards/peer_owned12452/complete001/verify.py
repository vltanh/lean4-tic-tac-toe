"""Cold proof of the 24 listed own124/O8=52 H9 repairs.

The gate independently reconstructs the exact colex indices and every finite
legal child. All terminal local games and crossing matchings are freshly
checked by public primitives. Discovery selectors and virtual O wins are not
proof premises. No full own124, pair, early104, or opening claim is made.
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
BASE = frozenset((0,1,4,100,104,123,124))
BEFORE = frozenset((3,20,33,52,62,63,91,93))
TARGETS = (181,319,966,1100,1105,1504,1513,2099,2165,2189,2439,2462,
           3431,3458,4094,4184,4185,5069,5146,5661,5666,5885,5993,5994)
MAX_AFTER_O9 = 5


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 32<<20
    def bad(_):
        raise ValueError('Nonfinite JSON')
    return json.loads(raw,object_pairs_hook=proof.v.unique_object,parse_constant=bad)


def cells(value):
    assert isinstance(value,list) and value == sorted(set(value))
    assert all(type(p) is int and p in BOARD for p in value)
    return frozenset(value)


def lines():
    out = set()
    for delta in product((-1,0,1),repeat=3):
        if next((v for v in delta if v),0) != 1:
            continue
        for start in product(range(5),repeat=3):
            if all(0 <= a+4*b < 5 for a,b in zip(start,delta)):
                out.add(frozenset(sum((start[j]+k*delta[j])*(25,5,1)[j]
                                      for j in range(3)) for k in range(5)))
    assert len(out) == 109 and out == set(map(frozenset,proof.v.LINES))
    return tuple(out)


def pins(catalog):
    paths = [Path(__file__),catalog,CASE/'last4_fibers/fiber_runtime.py',
             CASE/'last4_fibers/fiber_domains.py',CASE/'early81_guard/proof.py']
    paths += [CASE/name for name in proof.SHARED]
    return {str(p.resolve().relative_to(ROOT)):meta(p) for p in sorted(set(paths))}


def verify(catalog):
    payload = read(catalog)
    assert set(payload) == {'format','frame','base_x7','before_o8','entries','unknown'}
    assert payload['format'] == 'OWN12452-24-FINITE-REPAIRS-V1'
    assert payload['frame'] == 'own12452' and payload['unknown'] == []
    assert cells(payload['base_x7']) == BASE and cells(payload['before_o8']) == BEFORE
    entries = proof.v.indexed_book(payload['entries'])
    assert set(entries) == set(TARGETS)
    live_lines = lines()
    def won(x):
        return any(line <= x for line in live_lines)
    def holes(x,o):
        return {next(iter(line-x)) for line in live_lines if not line&o and len(line&x) == 4}
    variables = tuple(sorted(BOARD-BASE-BEFORE))
    assert len(variables) == 110
    roots = tuple(BASE|{variables[i],variables[j]} for j in range(1,110) for i in range(j))
    assert len(roots) == len(set(roots)) == 5995
    forced = {}
    for i in TARGETS:
        x = roots[i]
        assert 112 not in x and len(x) == 9 and not won(x)
        hs = holes(x,BEFORE)
        assert len(hs) <= 1
        if hs:
            forced[i], = hs
    assert len(forced) == 18 and len(TARGETS)-len(forced) == 6
    inputs,old_state = pins(catalog),runtime.state()
    counts = Counter()
    depths,chosen,nested = {},{},[]
    digest = hashlib.sha256()
    started = time.monotonic()
    def node_check(index,node,x,o,path=()):
        assert isinstance(node,dict) and set(node) == {'x','o','book','unknown'}
        assert cells(node['x']) == x and cells(node['o']) == o and node['unknown'] == []
        assert len(x) == len(o) == 9+len(path) and not x&o and not won(x)
        assert len(path) < MAX_AFTER_O9
        book = proof.v.indexed_book(node['book'])
        assert set(book) == BOARD-x-o and len(book) == 125-2*len(x)
        counts['source_nodes_after_O'+str(len(x))] += 1
        depth = 1
        for xp in sorted(book):
            row = book[xp]
            assert isinstance(row,list) and len(row) == 2
            q,child = row
            assert type(q) is int and q in BOARD-x-o-{xp}
            xx,oo = x|{xp},o|{q}
            assert not won(xx)
            hs = holes(xx,o)
            assert len(hs) <= 1 and (not hs or hs == {q})
            counts['actual_H'+str(len(xx))+'_bindings'] += 1
            if isinstance(child,list):
                proof.v.check_cert(set(xx),set(oo),child)
                counts['fresh_H'+str(len(xx))+'_pure_leaves'] += 1
            else:
                child_depth = node_check(index,child,xx,oo,path+(xp,))
                depth = max(depth,1+child_depth)
                nested.append({'index':index,'path_before':list(path),'xp':xp,'reply':q,
                               'round':len(xx),'remaining_after_reply':child_depth,
                               'x':sorted(xx),'o':sorted(oo)})
            digest.update(encoded([index,list(path),xp,q,child]))
        assert depth <= MAX_AFTER_O9-len(path)
        return depth
    with runtime.bounded_runtime():
        for index in TARGETS:
            x = roots[index]
            row = entries[index]
            assert isinstance(row,list) and len(row) == 2
            q,child = row
            assert type(q) is int and q in BOARD-x-BEFORE
            assert index not in forced or forced[index] == q
            o = BEFORE|{q}
            assert len(o) == len(x) == 9 and not x&o
            if isinstance(child,list):
                proof.v.check_cert(set(x),set(o),child)
                counts['fresh_H9_pure_leaves'] += 1
                depth = 0
            else:
                depth = node_check(index,child,x,o)
            counts['listed_H9_entries'] += 1
            chosen[str(index)],depths[str(index)] = q,depth
            digest.update(encoded([index,q,child]))
            runtime.collect_and_check()
            print(json.dumps({'index':index,'remaining_after_O9':depth,
                              'checked_pure_leaves':sum(v for k,v in counts.items() if k.endswith('_pure_leaves'))}),flush=True)
    assert runtime.state() == old_state and pins(catalog) == inputs
    assert counts['listed_H9_entries'] == 24
    assert counts['fresh_H9_pure_leaves']+counts['source_nodes_after_O9'] == 24
    maximum = 9+max(depths.values())
    for turn in range(10,maximum+1):
        expected = (125-2*(turn-1))*counts['source_nodes_after_O'+str(turn-1)]
        assert counts['actual_H'+str(turn)+'_bindings'] == expected
        assert expected == counts['fresh_H'+str(turn)+'_pure_leaves']+counts['source_nodes_after_O'+str(turn)]
    assert counts['source_nodes_after_O'+str(maximum)] == 0
    report = {'format':'OWN12452-24-FINITE-VERIFIED-V1','complete_listed_sources':True,
              'complete_own124_source':False,'complete_pair_source':False,'complete_early104_source':False,
              'frame':'own12452','indices':list(TARGETS),'base_x7':sorted(BASE),'before_o8':sorted(BEFORE),
              'forced_replies':{str(i):q for i,q in sorted(forced.items())},'chosen_O9':chosen,
              'remaining_after_O9':depths,'maximum_round':maximum,'counts':dict(counts),
              'nested_entries':nested,'virtual_owin_shortcuts':False,'native_discovery_imported':False,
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
