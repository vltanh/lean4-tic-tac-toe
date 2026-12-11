"""Independent cold proof of fourteen exact own100_123 alternate-reply books.

Only actual pure certificates terminate a branch. Each finite node exhausts
every legal next X move, including actual forced replies. The tree determines
its true depth; at most six further replies after O8 are admitted. No native
discovery or saved matching is imported.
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
sys.path.insert(0, str(CASE))
from last4_fibers import fiber_runtime as runtime
proof = runtime.proof
BOARD = frozenset(range(125))
BASE = frozenset((0, 1, 4, 100, 104, 123))
BEFORE = frozenset((3, 20, 33, 62, 63, 91, 93))
ORIGINAL_FOURS = {966: 75, 1056: 78, 1058: 76, 1152: 79, 2231: 50,
          2255: 25, 2301: 52, 2324: 28, 2436: 52, 2461: 26,
          2509: 54, 2533: 29, 4185: 103, 4276: 102, 4277: 101}
REPLIES = {i: (26 if i in (1080,4051) else 52) for i in
           (274,1011,1080,2299,2323,2438,2483,4026,4051,4073,4116,4163,4207,4254)}
ORIGINAL_FORKS = {274,2299,2438,2483}
MAX_REMAINING_AFTER_O8 = 6


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'))+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 32 << 20
    def bad(_):
        raise ValueError('Nonfinite JSON')
    return json.loads(raw, object_pairs_hook=proof.v.unique_object, parse_constant=bad)


def cells(raw):
    assert isinstance(raw, list) and raw == sorted(set(raw))
    assert all(type(p) is int and p in BOARD for p in raw)
    return frozenset(raw)


def independent_lines():
    result = set()
    for step in product((-1, 0, 1), repeat=3):
        if next((v for v in step if v), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*b < 5 for a, b in zip(start, step)):
                result.add(frozenset(sum((start[j]+k*step[j])*(25, 5, 1)[j]
                                         for j in range(3)) for k in range(5)))
    assert len(result) == 109 and result == set(map(frozenset, proof.v.LINES))
    return tuple(result)


def pins(catalog):
    paths = [Path(__file__), catalog, CASE/'last4_fibers/fiber_runtime.py',
             CASE/'last4_fibers/fiber_domains.py', CASE/'early81_guard/proof.py']
    paths += [CASE/name for name in proof.SHARED]
    return {str(p.resolve().relative_to(ROOT)): meta(p) for p in sorted(set(paths))}


def verify(path):
    data = read(path)
    assert set(data) == {'format', 'frame', 'entries', 'unknown'}
    assert data['format'] == 'OWN100-123-ALTERNATE-FINITE-SOURCES-V1'
    assert data['frame'] == 'own100_123' and data['unknown'] == []
    entries = proof.v.indexed_book(data['entries'])
    assert set(entries) == set(REPLIES)
    lines = independent_lines()
    def won(x):
        return any(line <= x for line in lines)
    def holes(x, o):
        return {next(iter(line-x)) for line in lines if not line & o and len(line & x) == 4}
    variables = tuple(sorted(BOARD-BASE-BEFORE))
    assert len(variables) == 112
    roots = tuple(BASE | {variables[i], variables[j]}
                  for j in range(1, 112) for i in range(j))
    assert len(roots) == 6216 and len(set(roots)) == 6216
    regenerated = {}
    forks=set()
    for index, x in enumerate(roots):
        assert not won(x)
        hs = holes(x, BEFORE)
        assert len(hs) <= 1
        if hs:
            regenerated[index], = hs
        else:
            tails=[line-x for line in lines if not line & BEFORE and len(line & x)==3]
            if any(a!=b and a&b for j,a in enumerate(tails) for b in tails[:j]):
                forks.add(index)
    assert regenerated == ORIGINAL_FOURS and forks == ORIGINAL_FORKS
    assert set(REPLIES).isdisjoint(regenerated) and forks <= set(REPLIES)
    inputs, original_state = pins(path), runtime.state()
    counts = Counter()
    nested_entries, depths = [], {}
    digest = hashlib.sha256()
    started = time.monotonic()
    def check_node(index, node, x, o, remaining, path_keys):
        assert type(remaining) is int and 1 <= remaining <= MAX_REMAINING_AFTER_O8
        assert isinstance(node, dict)
        assert set(node) == {'x', 'o', 'book', 'unknown'}
        assert cells(node['x']) == x and cells(node['o']) == o and node['unknown'] == []
        assert len(x) == len(o) and not x & o and not won(x)
        assert len(x) == 8+len(path_keys)
        assert remaining == MAX_REMAINING_AFTER_O8-len(path_keys)
        book = proof.v.indexed_book(node['book'])
        assert set(book) == BOARD-x-o and len(book) == 125-2*len(x)
        counts['source_nodes_after_O'+str(len(x))] += 1
        depth = 1
        for xp in sorted(book):
            entry = book[xp]
            assert isinstance(entry, list) and len(entry) == 2
            q, leaf = entry
            assert type(q) is int and q in BOARD-x-o-{xp}
            xx, oo = x | {xp}, o | {q}
            assert not won(xx)
            hs = holes(xx, o)
            assert len(hs) <= 1 and (not hs or hs == {q})
            counts['actual_H'+str(len(xx))+'_bindings'] += 1
            if isinstance(leaf, list):
                assert len(leaf) == 2
                proof.v.check_cert(set(xx), set(oo), leaf)
                counts['fresh_H'+str(len(xx))+'_pure_leaves'] += 1
            else:
                assert remaining > 1
                child_depth=check_node(index, leaf, xx, oo, remaining-1, path_keys+(xp,))
                nested_entries.append({'parent_index': index, 'path_before': list(path_keys),
                                       'xp': xp, 'reply': q, 'round': len(xx),
                                       'x': sorted(xx), 'o': sorted(oo),
                                       'remaining_after_reply': child_depth})
                depth = max(depth, 1+child_depth)
            digest.update(encoded([index, list(path_keys), xp, q, leaf]))
        return depth
    with runtime.bounded_runtime():
        for index, reply in sorted(REPLIES.items()):
            x = roots[index]
            assert not holes(x, BEFORE) and reply in BOARD-x-BEFORE
            entry = entries[index]
            assert isinstance(entry, dict) and set(entry) == {'reply', 'node'}
            assert entry['reply'] == reply
            depth = check_node(index, entry['node'], x, BEFORE | {reply}, MAX_REMAINING_AFTER_O8, ())
            depths[str(index)] = depth
            counts['complete_alternate_parents'] += 1
            runtime.collect_and_check()
            print(json.dumps({'parent_index': index, 'remaining_after_O8': depth,
                              'checked_pure_leaves': sum(v for k,v in counts.items() if k.endswith('_pure_leaves'))}), flush=True)
    assert runtime.state() == original_state and pins(path) == inputs
    assert counts['complete_alternate_parents'] == 14
    assert counts['actual_H9_bindings'] == 14*109
    maximum = 8+max(depths.values())
    for turn in range(9,maximum+1):
        bindings=counts['actual_H'+str(turn)+'_bindings']
        assert bindings == (125-2*(turn-1))*counts['source_nodes_after_O'+str(turn-1)]
        assert bindings == counts['fresh_H'+str(turn)+'_pure_leaves']+counts['source_nodes_after_O'+str(turn)]
    assert sum(v for k,v in counts.items()if k.startswith('source_nodes_after_')) == 14+len(nested_entries)
    assert counts['source_nodes_after_O'+str(maximum)] == 0
    report = {'format': 'OWN100-123-ALTERNATE-FINITE-VERIFIED-V1',
              'complete_listed_sources': True, 'complete_pair_source': False,
              'complete_early104_source': False, 'frame': 'own100_123',
              'parent_indices': sorted(REPLIES), 'chosen_O8': {str(i): q for i, q in sorted(REPLIES.items())},
              'original_quiet_fork_indices': sorted(ORIGINAL_FORKS),
              'counts': dict(counts), 'nested_entries': nested_entries,
              'remaining_after_O8': depths, 'maximum_round': maximum,
              'virtual_owin_shortcuts': False, 'native_discovery_imported': False,
              'bindings_sha256': digest.hexdigest(), 'proof_inputs': inputs}
    return report, {'seconds': time.monotonic()-started,
                    'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


def main(a):
    report, performance = verify(a.catalog)
    if a.report:
        raw = encoded(report)
        if a.report.exists():
            assert a.report.read_bytes() == raw
        else:
            a.report.write_bytes(raw)
    if a.performance:
        assert not a.performance.exists()
        a.performance.write_bytes(encoded(performance))
    print(json.dumps({'report': report, 'performance': performance}, sort_keys=True), flush=True)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--catalog', type=Path, required=True)
    p.add_argument('--report', type=Path)
    p.add_argument('--performance', type=Path)
    main(p.parse_args())
