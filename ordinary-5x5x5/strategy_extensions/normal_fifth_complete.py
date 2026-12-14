"""All two-anchor fifth roots with 124 free in the O4=0 frame.

The normal and clean source theorems are explicit completed premises.
The default gate freshly replays both new corner books, then checks the
new first-block exchanges and their actual controller interfaces.
"""
if not __debug__:
    raise RuntimeError('Assertions must remain enabled.')

from collections import Counter
from copy import deepcopy
from itertools import combinations, product
from math import comb
from pathlib import Path
import argparse
import hashlib
import json
import resource
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
ROOT = CASE.parent
sys.path[:0] = [str(HERE), str(CASE)]
import general_normal_prefix as normal
import threat_closure_replay as replay
from forced_fifth_clean import strategy as clean
from forced_fifth_clean import verify as clean_check
from clean_forced_companions import verify as companion_check
from normal_fifth_guards.h20 import strategy as h20
from normal_fifth_guards.h24 import strategy as h24
from endpoint0_120.proof import bounded_runtime

BOARD, LINES = normal.BOARD, normal.LINES
C, A, D = normal.C, normal.A, normal.D
cells, won, holes = normal.cells, normal.won, normal.holes
CORNERS = frozenset({20, 24, 100, 104})


def adopt(child, engine, reply=None):
    """Retain the original policy at exactly its real occupied sets."""
    x, o = cells(child['x']), cells(child['o'])
    assert not x & o and not won(x)
    q = child.get('reply') if reply is None else reply
    leaf = child
    while leaf.get('kind') == 'delegate':
        next_leaf = leaf['delegate']
        assert cells(next_leaf['x']) == x and cells(next_leaf['o']) == o
        leaf = next_leaf
    if leaf.get('kind') in ('permanent', 'OWIN', 'DRAW'):
        assert leaf['kind'] != 'OWIN' or won(o)
        assert leaf['kind'] != 'DRAW' or (q is None and x | o == BOARD)
        result = deepcopy(leaf)
        result['reply'] = q
        return result
    assert type(q) is int and q in o and len(x) == len(o)
    return {'kind': engine, 'reply': q, 'x': sorted(x), 'o': sorted(o),
            'source': deepcopy(child)}


def adopt_clean(q, child):
    x, o = cells(child['x']), cells(child['o'])
    assert len(x) == len(o) and not x & o and not won(x) and q in o
    if child['mode'] == 'OWIN':
        assert won(o)
        return {'kind': 'OWIN', 'reply': q, 'x': sorted(x), 'o': sorted(o)}
    if child['mode'] == 'handoff':
        policy = replay.policy_from_certificate(x, o, child['certificate'])
        return dict(policy, reply=q)
    return {'kind': 'clean', 'reply': q, 'x': sorted(x), 'o': sorted(o),
            'source': deepcopy(child)}


class Family:
    def __init__(self):
        self.normal = normal.Family()
        self.h20 = h20.Family()
        self.h24 = h24.Family()
        self.clean_archive = None
        self.clean_families = {}

    def clean_family(self, hole):
        if hole not in self.clean_families:
            if self.clean_archive is None:
                self.clean_archive = clean.load_archive()
            self.clean_families[hole] = clean.Family(hole, archive=self.clean_archive)
        return self.clean_families[hole]

    def start(self, raw):
        x = cells(raw, 5)
        assert C <= x and not x & D and not won(x)
        hs = holes(x, A)
        assert len(hs) <= 1
        if hs <= {124}:
            return adopt(self.normal.start(x), 'normal')
        h, = hs
        return {'kind': 'first_block', 'reply': h, 'x': sorted(x),
                'o': sorted(A | {h}), 'hole': h}

    def advance(self, state, xp):
        x, o = cells(state['x']), cells(state['o'])
        assert len(x) == len(o) and not x & o and not won(x) and not won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}
        assert not won(xx)
        kind = state['kind']
        if kind == 'permanent':
            q, child = replay.actual_policy_result(*replay.policy_reply(state, xp))
            return dict(child, reply=q)
        if kind == 'normal':
            return adopt(self.normal.advance(state['source'], xp), 'normal')
        if kind == 'h20':
            return adopt(h20.advance(state['source'], xp, self.h20), 'h20')
        if kind == 'h24':
            return adopt(h24.advance(state['source'], xp, self.h24), 'h24')
        if kind == 'clean':
            source = state['source']
            family = None if source['mode'] == 'prefix' else self.clean_family(source['hole'])
            q, child = clean.advance(source, xp, family)
            return adopt_clean(q, child)
        assert kind == 'first_block' and len(x) == 5
        h = state['hole']
        assert state == self.start(x) and o == A | {h}
        assert holes(x, A) == {h} and not holes(xx, o)
        if xp != 124:
            # The completed normal source must answer the same four at h.
            # Exchanging O5 and O6 then gives exactly its post-O6 state.
            child = self.normal.sixth(xx)
            assert child['reply'] == h and cells(child['o']) == D | {h}
            return adopt(child, 'normal', 124)
        if h in CORNERS:
            module, engine = (h20, 'h20') if h in {20, 100} else (h24, 'h24')
            child = module.start(xx)
            assert cells(child['x']) == xx and cells(child['o']) == o | {child['reply']}
            return adopt(child, engine)
        _, source = clean.initial(h)
        assert cells(source['x']) == x and cells(source['o']) == (A-{0}) | {4, h}
        q, child = clean.advance(source, 124)
        assert q == 0 and cells(child['x']) == xx and cells(child['o']) == o | {4}
        return adopt_clean(4, child)


def forced_roots():
    roots = {}
    for line in LINES:
        if line & A:
            continue
        for h in line-C:
            x = C | (line-{h})
            if len(x) == 5 and not x & D:
                assert x not in roots and holes(x, A) == {h}
                roots[x] = h
    assert len(roots) == 25 and set(roots.values()) == set(clean.HOLES) | CORNERS | {124}
    return roots


def geometry():
    lines = set()
    for step in product((-1, 0, 1), repeat=3):
        if next((v for v in step if v), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= a+4*b < 5 for a, b in zip(start, step)):
                lines.add(frozenset(sum((start[j]+t*step[j])*(25, 5, 1)[j]
                                        for j in range(3)) for t in range(5)))
    assert len(lines) == 109 and lines == set(LINES)
    assert all(len(a & b) <= 1 for a, b in combinations(lines, 2))
    assert all(len(line & C) <= 1 for line in lines)
    # Three nonfixed X marks cannot complete a line, and every four
    # must be one of the explicitly reconstructed star roots.
    roots = forced_roots()
    assert len(BOARD-C-D) == 118
    bindings = 0
    for x, h in roots.items():
        if h == 124:
            continue
        assert all(line & (A | {h}) or len(line & x) <= 1 for line in lines)
        for p in BOARD-x-A-{h}:
            xx = x | {p}
            assert not won(xx) and not holes(xx, A | {h})
            if p != 124:
                assert C <= xx and not xx & D and holes(xx, D) == {h}
            bindings += 1
    assert bindings == 24*115
    return {'fifth_roots': comb(118, 3), 'current_fours': 25,
            'safe_O5_124_roots': comb(118, 3)-24,
            'new_forced_O5_roots': 24, 'forced_root_X6_bindings': bindings,
            'post_first_block_fixed_incidence': 1,
            'maximum_handoff_round': 10}


def proof_inputs():
    result = normal.proof_inputs()
    result['strategy_extensions/general_normal_prefix.py'] = result.pop('new_controller')
    result.update(clean_check.source_snapshot())
    result.update(companion_check.source_snapshot())
    names = ['strategy_extensions/normal_fifth_complete.py',
             'strategy_extensions/general_normal_prefix_replay.json']
    for directory in ('forced_fifth_clean', 'clean_forced_companions'):
        manifest = json.loads((CASE/directory/'manifest.json').read_text())
        names.extend(directory+'/'+name for name in manifest['files'])
        names.append(directory+'/manifest.json')
    for directory in ('h20', 'h24'):
        names.extend(str(p.relative_to(CASE)) for p in (CASE/'normal_fifth_guards'/directory).iterdir()
                     if p.is_file() and p.name != 'README.md' and p.suffix in ('.py', '.json'))
    result.update({name: hashlib.sha256((CASE/name).read_bytes()).hexdigest() for name in names})
    return result


def check_step(state, xp, child):
    x, o = cells(state['x']), cells(state['o'])
    assert type(xp) is int and xp in BOARD-x-o
    xx, oo, q = cells(child['x']), cells(child['o']), child['reply']
    assert xx == x | {xp} and not won(xx)
    if q is None:
        assert child['kind'] == 'DRAW' and oo == o and xx | oo == BOARD
    else:
        assert type(q) is int and q in BOARD-xx-o and oo == o | {q}
        assert len(xx) == len(oo) <= 10
        assert child['kind'] != 'OWIN' or won(oo)
    return child


def verify():
    begun = time.monotonic()
    # Freshly replay new leaves in isolated processes: their common local
    # module name and verifier counters cannot contaminate one another.
    for name in ('h20', 'h24'):
        script = CASE/'normal_fifth_guards'/name/'verify.py'
        subprocess.run([sys.executable, '-B', str(script)], check=True, capture_output=True, text=True)
        print('Fresh corner source passed:', name, flush=True)
    inputs = proof_inputs()
    prior = json.loads((HERE/'general_normal_prefix_replay.json').read_text())
    assert prior['complete_ordinary_composition'] is True
    assert prior['proof_inputs'] == normal.proof_inputs()
    clean_check.check_manifest(CASE/'forced_fifth_clean')
    companion_check.check_manifest(CASE/'clean_forced_companions')
    geo = geometry()
    counts = Counter()
    with bounded_runtime():
        family = Family()
        roots = forced_roots()
        for extra in combinations(sorted(BOARD-C-D), 3):
            x = C | frozenset(extra)
            state = family.start(x)
            expected = roots.get(x, 124)
            assert state['reply'] == expected and cells(state['x']) == x
            assert cells(state['o']) == A | {expected}
            counts['actual_O5_calls'] += 1
        print('Every fifth start passed:', counts['actual_O5_calls'], flush=True)
        for x, h in roots.items():
            if h == 124:
                continue
            state = family.start(x)
            for p in sorted(BOARD-x-cells(state['o'])):
                child = check_step(state, p, family.advance(state, p))
                counts['forced_O6_calls'] += 1
                if p != 124:
                    assert child['kind'] == 'normal' and child['reply'] == 124
                    assert child['source'] == family.normal.sixth(x | {p})
                    counts['normal_exchanges'] += 1
                    continue
                if h not in CORNERS:
                    assert child['kind'] == 'clean' and child['reply'] == 4
                    for q in BOARD-cells(child['x'])-cells(child['o']):
                        later = check_step(child, q, family.advance(child, q))
                        _, old = clean.advance(child['source'], q)
                        assert later['source'] == old
                        counts['clean_actual_O7_calls'] += 1
                    # Exercise one literal complete continuing policy in
                    # each retimed root without repeating its large archive.
                    current = child
                    while current['kind'] not in ('permanent', 'OWIN', 'DRAW'):
                        q = min(BOARD-cells(current['x'])-cells(current['o']))
                        current = check_step(current, q, family.advance(current, q))
                        counts['clean_continuation_calls'] += 1
                    counts['clean_terminal_traces'] += 1
                    continue
                for q in BOARD-cells(child['x'])-cells(child['o']):
                    later = check_step(child, q, family.advance(child, q))
                    counts['corner_actual_O7_calls'] += 1
                    if later['kind'] in ('permanent', 'OWIN'):
                        counts['corner_handoffs'] += 1
                        continue
                    for r in BOARD-cells(later['x'])-cells(later['o']):
                        last = check_step(later, r, family.advance(later, r))
                        assert last['kind'] in ('permanent', 'OWIN')
                        counts['corner_actual_O8_calls'] += 1
                        counts['corner_handoffs'] += 1
        assert counts['actual_O5_calls'] == 266916
        assert counts['forced_O6_calls'] == 2760 and counts['normal_exchanges'] == 2736
        assert counts['clean_actual_O7_calls'] == 2260 and counts['clean_terminal_traces'] == 20
        assert counts['corner_actual_O7_calls'] == 452 and counts['corner_actual_O8_calls'] == 25086
        assert proof_inputs() == inputs
    return {'format': 'five-cube-normal-fifth-complete-v1',
            'complete_ordinary_composition': True, 'geometry': geo,
            'actual_interface_checks': dict(counts),
            'fresh_new_corner_source_replays': True,
            'completed_source_theorem_dependencies': ['general_normal_prefix', 'forced_fifth_clean'],
            'older_large_source_coverage_replayed_here': False,
            'X5_already_owning_124_included': False,
            'complete_fourth_or_third_root_claimed': False,
            'empty_board_solution_claimed': False,
            'proof_inputs': inputs, 'seconds': round(time.monotonic()-begun, 3),
            'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--geometry-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    report = ({'partial_geometry_only': True, 'complete_ordinary_composition': False,
               'geometry': geometry()} if args.geometry_only else verify())
    output = json.dumps(report, indent=2, sort_keys=True)+'\n'
    if args.report:
        args.report.write_text(output)
    print(output, end='')
