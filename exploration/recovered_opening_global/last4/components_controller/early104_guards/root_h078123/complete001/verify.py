"""Independent cold replay of four exact h078 continuations through pure O11."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import hashlib
import json
import resource
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.path[:0] = [str(CASE), str(CASE/'strategy_extensions')]
from early81_guard import proof
v = proof.v
BOARD = frozenset(range(125))
BASE = frozenset((0,1,4,26,52,100,104,123))
BEFORE = frozenset((3,20,33,62,63,78,91,93,124))
EXTRAS = {394:(25,29),439:(25,79),565:(28,29),1168:(50,79)}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()

def meta(path):
    raw = path.read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def cells(raw):
    assert isinstance(raw,list) and raw == sorted(set(raw))
    assert all(type(p) is int and p in BOARD for p in raw)
    return frozenset(raw)

def flat(cert):
    assert isinstance(cert,list) and len(cert) == 2
    assert type(cert[0]) is int and cert[0] in range(3)
    assert isinstance(cert[1],list) and len(cert[1]) == 5
    assert all(type(m) is int and 0 <= m < 1<<25 for m in cert[1])

def main():
    paths = {Path(__file__),HERE/'catalog.json',CASE/'early81_guard/proof.py'}
    paths.update(CASE/n for n in proof.SHARED)
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/'__init__.py'
            if initializer.is_file():
                paths.add(initializer)
    pins = {str(p.relative_to(ROOT)):meta(p) for p in sorted(paths)}
    raw = (HERE/'catalog.json').read_bytes()
    assert len(raw) < 1<<20
    def bad(_):
        raise ValueError('Nonfinite JSON')
    data = json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=bad)
    assert set(data) == {'format','before_o9','positions','entries','unknown'}
    assert data['format'] == 'H078-FOUR-FINITE-REPAIRS-V1'
    assert cells(data['before_o9']) == BEFORE and data['unknown'] == []
    entries = v.indexed_book(data['entries'])
    positions = v.indexed_book(data['positions'])
    assert set(entries) == set(positions) == set(EXTRAS)
    counts = Counter()
    distinct = set()
    digest = hashlib.sha256()
    started = time.monotonic()
    with proof.response_runtime():
        for index, extra in sorted(EXTRAS.items()):
            x = BASE|frozenset(extra)
            assert cells(positions[index]) == x and len(x) == 10 and not x&BEFORE
            assert not v.won(set(x))
            entry = entries[index]
            assert isinstance(entry,list) and len(entry) == 2
            q,node = entry
            assert type(q) is int and q == 76 and q in BOARD-x-BEFORE
            o = BEFORE|{q}
            assert isinstance(node,dict) and set(node) == {'x','o','book'}
            assert cells(node['x']) == x and cells(node['o']) == o and len(o) == 10
            book = v.indexed_book(node['book'])
            assert set(book) == BOARD-x-o and len(book) == 105
            counts['nodes'] += 1
            for xp,leaf in sorted(book.items()):
                xx = x|{xp}
                assert not v.won(set(xx))
                assert isinstance(leaf,list) and len(leaf) == 2
                reply,cert = leaf
                assert type(reply) is int and reply in BOARD-xx-o
                oo = o|{reply}
                assert len(xx) == len(oo) == 11 and not xx&oo
                flat(cert)
                v.check_cert(set(xx),set(oo),cert)
                counts['responses'] += 1
                counts['pure_O11'] += 1
                distinct.add(tuple(sorted(xx)))
                digest.update(encoded([index,xp,reply,cert]))
    assert counts == {'nodes':4,'responses':420,'pure_O11':420}
    assert len(distinct) == 417
    assert all(meta(ROOT/name) == pin for name,pin in pins.items())
    report = {'format':'H078-FOUR-FINITE-VERIFIED-V1',
        'complete_listed_sources':True,'complete_guard_source':False,
        'indices':sorted(EXTRAS),'before_o9':sorted(BEFORE),'O10':76,
        'remaining_after_O10':1,'maximum_round':11,'counts':dict(counts),
        'distinct_X11_positions':417,'all_legal_domains_exact':True,
        'all_actual_terminals_freshly_checked':True,'virtual_OWIN_shortcuts':False,
        'discovery_imports':False,'unknown':[],
        'response_binding_sha256':digest.hexdigest(),'proof_inputs':pins}
    receipt = HERE/'verified.json'
    data = encoded(report)
    if receipt.exists():
        assert receipt.read_bytes() == data
    else:
        receipt.write_bytes(data)
    performance = {'seconds':time.monotonic()-started,
        'peak_rss_kib':resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (HERE/'performance.json').write_bytes(encoded(performance))
    print(json.dumps({'complete_listed_sources':True,'receipt':meta(receipt),**performance}),flush=True)

if __name__ == '__main__':
    main()
