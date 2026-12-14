"""Independent geometry, source-contract and occupied-set audit of the selector.

The JavaScript entry point reconstructs the earlier selector and checks every
actual fourth binding. This supplementary gate reconstructs the new root set
without importing that implementation, and executes the public pair121 and
early124 adapters at every new source entry. Complete finite source policies
remain explicit premises; this is not a replay of their large archives.
"""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from itertools import combinations, permutations, product
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
sys.path.insert(0, str(HERE))
from early124_121 import strategy as early124
from two_round_121 import strategy as pair121
import endpoint_third_bypass as endpoint


def verify():
    board = frozenset(range(125))
    o2, old_o3, early_o3 = frozenset({33,62}), frozenset({33,62,91}), frozenset({4,33,62})
    encode = lambda p: 25*p[0]+5*p[1]+p[2]
    lines = set()
    for direction in product((-1,0,1), repeat=3):
        if next((v for v in direction if v),0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= start[i]+4*direction[i] < 5 for i in range(3)):
                lines.add(frozenset(encode(tuple(start[i]+t*direction[i] for i in range(3)))
                                    for t in range(5)))
    assert len(lines) == 109
    motions = set()
    for ranks in permutations(range(5)):
        if any(ranks[4-i] != 4-ranks[i] for i in range(5)):
            continue
        for axes in permutations(range(3)):
            for flips in product((False,True), repeat=3):
                mapping = []
                for p in range(125):
                    xyz = p//25, p//5 % 5, p % 5
                    mapping.append(encode(tuple(4-ranks[xyz[a]] if flips[i] else ranks[xyz[a]]
                                                for i,a in enumerate(axes))))
                motions.add(tuple(mapping))
    assert len(motions) == 192
    image = lambda marks,m: frozenset(m[p] for p in marks)
    for m in motions:
        assert len(set(m)) == 125 and {image(line,m) for line in lines} == lines

    old = json.loads((HERE/'uniform_endpoint_prefix_reuse.json').read_text())
    report = json.loads((HERE/'early_third_bypass.json').read_text())
    prior = {frozenset(x) for x in old['third']['roots']}
    assert len(prior) == 21
    all_pair_sources = set()
    pair121_sources = {}
    image_counts = {}
    for name,base,before in (
            ('two_round',frozenset({1,57}),o2),
            ('two_round_121',frozenset({1,121}),frozenset({31,62}))):
        pairs = set()
        for m in sorted(motions):
            if image(before,m) != o2:
                continue
            mapped = image(base,m)
            pairs.add(mapped)
            for p in board-mapped-o2:
                target = mapped | {p}
                if 1 not in target:
                    continue
                all_pair_sources.add(target)
                if name == 'two_round_121':
                    pair121_sources.setdefault(target,(m,m.index(p)))
        image_counts[name] = len(pairs)
    assert image_counts == {'two_round':12,'two_round_121':3}
    assert len(all_pair_sources) == 248 and len(pair121_sources) == 3

    # This part has a different O2 source frame, so it genuinely uses the
    # O3=4 / O4=91 commutation rather than a transported two-round root.
    early124_sources = {}
    candidates = {frozenset(row['x3']) for row in old['nearest_frontier']['roots']
                  if row['missing'] == [4]}
    assert len(candidates) == 697
    for target in candidates:
        actual = target | {91}
        for m in sorted(motions):
            if image({0,31,62},m) != early_o3:
                continue
            source = frozenset(m.index(p) for p in actual)
            if {1,121,124} <= source and 120 not in source:
                early124_sources.setdefault(target,(m,source))
    assert set(early124_sources) == {frozenset({1,8,16}),frozenset({1,28,76}),frozenset({1,34,94})}
    endpoint_root = frozenset({1,4,120})
    expected = prior | all_pair_sources | set(early124_sources) | {endpoint_root}
    assert len(expected) == 267
    actual_roots = {frozenset(x) for x in report['third']['roots']}
    assert actual_roots == expected and len(report['third']['roots']) == len(expected)
    root_hash = hashlib.sha256('\n'.join(sorted(','.join(map(str,sorted(x))) for x in expected)).encode()).hexdigest()
    assert report['third']['exact_set_sha256'] == root_hash
    assert len([x for x in expected if 37 in x or 57 in x]) == 241

    # Check the three existing Python controllers at every source X4 move.
    fourth_bindings = 0
    for target,(m,source_third) in pair121_sources.items():
        q, node = pair121.advance(pair121.start(),source_third)
        assert image(node['x'],m) == target and image(node['o'],m) == o2 | {m[q]}
        assert m[q] == 4
        for xp in sorted(board-target-image(node['o'],m)):
            source_move = m.index(xp)
            reply, child = pair121.advance(node,source_move)
            assert image(child['x'],m) == target | {xp}
            assert image(child['o'],m) == image(node['o'],m) | {m[reply]}
            assert m[reply] in board-target-image(node['o'],m)-{xp}
            fourth_bindings += 1
    assert fourth_bindings == 357
    early_bindings = 0
    for target,(m,source) in early124_sources.items():
        reply, node = early124.start(source)
        assert reply == 120 and image(node['x'],m) == target | {91}
        assert image(node['o'],m) == early_o3 | {m[reply]}
        for xp in sorted(board-image(node['x'],m)-image(node['o'],m)):
            source_move = m.index(xp)
            q, child = early124.advance(node,source_move)
            assert image(child['x'],m) == target | {91,xp}
            assert image(child['o'],m) == image(node['o'],m) | {m[q]}
            assert m[q] in board-image(node['x'],m)-image(node['o'],m)-{xp}
            early_bindings += 1
    assert early_bindings == 351
    endpoint_geometry = endpoint.geometry()
    assert endpoint.BASE == endpoint_root and endpoint.O2 == o2
    assert endpoint.initial() == {'kind':'endpoint_third_start','reply':0,
                                  'x':[1,4,120],'o':[0,33,62]}
    assert endpoint_geometry['legal_X4_moves'] == 119
    endpoint_replay = json.loads((HERE/'endpoint_third_bypass_replay.json').read_text())
    assert endpoint_replay['complete_third_continuation']
    assert endpoint_replay['retimed_fifth_bindings'] == 13806
    assert endpoint_replay['actual_source_X7_handoffs'] == 25990
    for name, digest in endpoint_replay['proof_inputs'].items():
        assert hashlib.sha256((HERE/name).read_bytes()).hexdigest() == digest
    return {'format':'early-third-bypass-independent-v1','carriers':109,'motions':192,
            'independent_third_roots':len(expected),'exact_set_sha256':root_hash,
            'complete_source_pair_frames':image_counts,
            'actual_pair121_fourth_adapter_bindings':fourth_bindings,
            'actual_early124_fifth_adapter_bindings':early_bindings,
            'new_endpoint_third_geometry':endpoint_geometry,
            'complete_source_policies_are_explicit_premises':True,
            'source_archives_replayed_here':False,'empty_board_solution_claimed':False}


if __name__ == '__main__':
    print(json.dumps(verify(),indent=2)+'\n',end='')
