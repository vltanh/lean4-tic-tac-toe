"""Fresh eight-root transport interfaces, with the old source as a premise."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from copy import deepcopy
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import os
import random
import resource
import sys
import time
if __package__:
    from . import source as s
else:
    import source as s
d = s.d


def emit(phase, **values):
    print(d.encoded({'phase': phase, **values}).decode().strip(), flush=True)


def loaded_inputs():
    result = set()
    for module in tuple(sys.modules.values()):
        raw = getattr(module, '__file__', None)
        if not raw:
            continue
        path = Path(raw).resolve()
        if path.suffix == '.py' and path.is_relative_to(d.ROOT):
            result.add(str(path.relative_to(d.ROOT)))
    return result


def geometry():
    lines = set()
    for a, b in combinations(range(125), 2):
        aa = (a//25, a//5 % 5, a % 5); bb = (b//25, b//5 % 5, b % 5)
        delta = tuple(bb[j]-aa[j] for j in range(3))
        if all(t in (-4, 0, 4) for t in delta):
            lines.add(frozenset(sum((aa[j]+k*delta[j]//4)*(25, 5, 1)[j]
                                    for j in range(3)) for k in range(5)))
    assert len(lines) == 109 and lines == set(d.LINES)
    assert set(d.MOTION) == d.BOARD
    assert all(d.PULL[d.MOTION[p]] == p and d.MOTION[d.PULL[p]] == p for p in d.BOARD)
    assert {d.image(e) for e in lines} == lines
    carriers = [e for e in lines if 30 in e and not e & d.BEFORE and len(e & d.BASE) == 1]
    assert set(carriers) == set(d.CARRIERS)
    roots = {d.BASE | (line-{h}): h for line in carriers for h in line-{30}}
    assert roots == d.ROOTS and len(roots) == 8
    rows = []
    for x, h in sorted(roots.items(), key=lambda item: tuple(sorted(item[0]))):
        cx, ch = d.pull(x), d.PULL[h]
        old_root = s.old.Root(ch)
        assert old_root.x5 == cx and old_root.o5 == d.OLD_BEFORE | {ch}
        assert d.holes(x, d.BEFORE) == {h}
        assert all(e & (d.BEFORE | {h}) or len(e & x) <= 1 for e in lines)
        rows.append({'x5': sorted(x), 'before_o4': sorted(d.BEFORE), 'reply5': h,
                     'source_x5': sorted(cx), 'source_hole': ch})
    assert {row['source_hole'] for row in rows} == {6, 11, 16, 21, 26, 51, 76, 101}
    return {'lines': 109, 'canonical_to_actual': list(d.MOTION), 'actual_to_canonical': list(d.PULL),
            'root_count': len(rows), 'roots': rows, 'motion_preserves_all_109_lines': True,
            'after_block_fixed_live_incidence_at_most_one': True}


def transition(before, xp, q, after):
    x, o = s.shape(before); xx, oo = s.shape(after)
    assert xp in d.BOARD-x-o and xx == x | {xp} and not d.won(xx)
    assert q == after['reply']
    if q is None:
        assert after['mode'] == 'DRAW' and oo == o and xx | oo == d.BOARD
    else:
        assert q in d.BOARD-xx-o and oo == o | {q}
        assert after['mode'] == 'OWIN' or not d.holes(xx, oo)


def prefix_bindings(family):
    counts = Counter(); modes = Counter(); digest = hashlib.sha256()
    for row in geometry()['roots']:
        h = row['source_hole']; old_q, expected5 = s.old.initial(h)
        q5, state5 = family.start(row['x5'], d.BEFORE)
        assert state5 == s.wrap(old_q, expected5) and state5['payload'] == expected5
        assert q5 == row['reply5']; counts['starts'] += 1
        x5, o5 = s.shape(state5)
        for xp in sorted(d.BOARD-x5-o5):
            saved5 = deepcopy(state5)
            oq6, expected6 = s.old.advance(deepcopy(expected5), d.PULL[xp])
            q6, state6 = family.step(state5, xp)
            transition(state5, xp, q6, state6)
            assert state5 == saved5 and state6 == s.wrap(oq6, expected6)
            assert state6['payload'] == expected6 and state6['remaining'] == 4
            counts['X6_bindings'] += 1
            x6, o6 = s.shape(state6)
            for yp in sorted(d.BOARD-x6-o6):
                saved6 = deepcopy(state6)
                oq7, expected7 = s.old.advance(deepcopy(expected6), d.PULL[yp])
                q7, state7 = family.step(state6, yp)
                transition(state6, yp, q7, state7)
                assert state6 == saved6 and state7 == s.wrap(oq7, expected7)
                assert state7['payload'] == expected7 and state7['remaining'] == 3
                mode = expected7['mode']; assert mode in ('main', 'eighth')
                counts['X7_bindings'] += 1; modes[mode] += 1
                digest.update(d.encoded([h, xp, q6, yp, q7, state7]))
        emit('root_prefix',source_hole=h,**counts)
    assert counts == {'starts': 8, 'X6_bindings': 920, 'X7_bindings': 103960}
    assert modes == {'main': 101248, 'eighth': 2712}
    assert family.archive is None and not family.families and family.clean is None
    return {**counts, 'post_O7_modes': dict(sorted(modes.items())),
            'prefix_binding_sha256': digest.hexdigest(), 'prefix_gate_did_not_load_source_archives': True}


def actual_certificate(certificate):
    axis, masks = certificate; v = s.v
    old_planes = [[p for p in d.BOARD if v.ORIENTED[axis][p] % 5 == z] for z in range(5)]
    axes = [a for a in range(3) if all(len({v.ORIENTED[a][d.MOTION[p]] % 5 for p in plane}) == 1
                                     for plane in old_planes)]
    assert len(axes) == 1; other = axes[0]; result = [0]*5
    for p in d.BOARD:
        q = v.ORIENTED[axis][p]
        if masks[q % 5] >> (q//5) & 1:
            out = v.ORIENTED[other][d.MOTION[p]]
            result[out % 5] |= 1 << (out//5)
    return [other, result]


def fixture_prefix(family, hole, kind):
    if kind == 'main':
        return (31, 93)
    rows = family._family(hole).data['frames']
    if kind == 'ninth':
        label, row = next((label, row) for label, row in sorted(rows.items()) if row['late'])
        index = min(map(int, row['late']))
    else:
        label = kind; row = rows[label]
        index = next(i for i, token in enumerate(row['coverage']) if token)
    extra = sorted(s.old.decode(index, row['table']['variables'], row['table']['degree']))
    prefix = ([0, *extra] if label == 'a' else [extra[0], 124, extra[1]] if label == 'b' else
              [0, 31, *extra] if label == 'ac' else [124, 31, *extra])
    assert len(prefix) == 3
    return tuple(prefix)


FIXTURES = ((101, 'main'), (26, 'ninth'), (51, 'b'), (76, 'ac'),
            (21, 'a'), (6, 'bc'), (11, 'main'), (16, 'a'))


def fixtures(family):
    results = []; total_actual_checks = 0
    for number, (hole, kind) in enumerate(FIXTURES):
        prefix = fixture_prefix(family, hole, kind); root = s.old.Root(hole)
        q, state = family.start(d.image(root.x5), d.BEFORE)
        oq, expected = s.old.initial(hole); assert state == s.wrap(oq, expected)
        rng = random.Random(30640+number); steps = 0; modes = set(); digest = hashlib.sha256()
        actual_checks = 0; handoff = None
        while state['mode'] == 'transport':
            cx, co = d.cells(expected['x']), d.cells(expected['o']); free = d.BOARD-cx-co
            if steps < len(prefix):
                move = prefix[steps]; assert move in free
            else:
                move = rng.choice(sorted((d.holes(co, cx) & free) or free))
            saved = deepcopy(state)
            if expected['mode'] == 'handoff':
                oq, child = s.permanent_step(deepcopy(expected), move)
            else:
                provider = None if expected['mode'] == 'prefix' else family._family(hole)
                oq, child = s.old.advance(deepcopy(expected), move, provider)
            q, result = family.step(state, d.MOTION[move])
            transition(state, d.MOTION[move], q, result)
            assert state == saved and result == s.wrap(oq, child) and result['payload'] == child
            modes.add(child['mode'])
            if child['mode'] == 'handoff':
                actual_x, actual_o = s.shape(result)
                s.v.check_cert(set(actual_x), set(actual_o), actual_certificate(child['certificate']))
                actual_checks += 1
                if handoff is None:
                    handoff = len(actual_o); assert handoff <= 10
            digest.update(d.encoded([d.MOTION[move], q, result]))
            steps += 1; assert steps <= 58
            state, expected = result, child
        x, o = s.shape(state)
        assert state['mode'] == 'DRAW' and x | o == d.BOARD or state['mode'] == 'OWIN' and d.won(o)
        assert steps >= len(prefix)
        if kind == 'ninth':
            assert 'ninth' in modes
        if kind == 'main':
            assert 'main' in modes
        row = {'fixture': number, 'source_hole': hole, 'route': kind, 'source_prefix': list(prefix),
               'actual_prefix': [d.MOTION[p] for p in prefix], 'steps': steps,
               'terminal': state['mode'], 'final_X': len(x), 'final_O': len(o),
               'source_modes': sorted(modes), 'first_permanent_handoff_round': handoff,
               'fresh_actual_permanent_checks': actual_checks, 'paired_trace_sha256': digest.hexdigest()}
        results.append(row); total_actual_checks += actual_checks
        emit('ordinary_fixture', **row)
        s.runtime.collect_and_check()
    assert any(row['terminal'] == 'DRAW' for row in results)
    assert {h for h, _ in FIXTURES} == {d.PULL[h] for h in d.ROOTS.values()}
    return results, total_actual_checks


def run():
    started = time.monotonic(); report_geometry = geometry()
    if not (d.HERE/'verified.json').exists():
        try:
            s.Family()
        except s.MissingSourceContract:
            pass
        else:
            raise AssertionError('Missing own completion accepted')
    family = s._PremiseBoundFamily(); pins = dict(family.inputs); saved = s.runtime.state()
    try:
        with s.runtime.bounded_runtime():
            counts = prefix_bindings(family)
            plays, actual_checks = fixtures(family)
            family.pin_check(); loaded = loaded_inputs()
            assert loaded <= pins.keys(), sorted(loaded-pins.keys())
            family.close(); s.runtime.collect_and_check()
    finally:
        family.close(); assert s.runtime.state() == saved
    assert s.input_pins() == pins
    result = {'format': s.FORMAT, 'complete_ordinary_adapter': True,
              'actual_base_X': sorted(d.BASE), 'before_O4': sorted(d.BEFORE),
              'root_count': 8, 'geometry': report_geometry, **counts,
              'motion_preserves_all_109_lines': True, 'opaque_source_payloads_preserved': True,
              'actual_OWIN_only': True, 'full_board_DRAW_only': True, 'full_board_DRAW_played': True,
              'full_ordinary_fixtures': len(plays), 'fixtures': plays,
              'fresh_actual_permanent_checks': actual_checks, 'runtime_restored': True,
              'loaded_repository_python_inputs_bound': True, 'loaded_repository_python_inputs': sorted(loaded),
              'source_contract': s.source_contract(), 'source_archives_replayed_here': False,
              'complete_first30_prefix_claimed': False, 'empty_board_claimed': False,
              'unresolved': [], 'proof_inputs': pins}
    performance = {'seconds': time.monotonic()-started,
                   'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    return result, performance


def install(path, report):
    path = Path(path).resolve(); raw = d.encoded(report)
    assert path not in {(d.ROOT/name).resolve() for name in report.get('proof_inputs', {})}
    if path.exists():
        assert path.read_bytes() == raw, 'Existing receipt differs'
    else:
        path.parent.mkdir(parents=True, exist_ok=True); temporary = path.with_name(path.name+'.next')
        with temporary.open('xb') as stream:
            assert stream.write(raw) == len(raw); stream.flush(); os.fsync(stream.fileno())
        temporary.replace(path)
    return hashlib.sha256(raw).hexdigest()


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--geometry-only', action='store_true')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    if args.geometry_only:
        record = {'format': 'FIRST30-EIGHT-FORCED-FIFTHS-GEOMETRY-V1',
                  'complete_ordinary_adapter': False, 'geometry': geometry()}
        target = args.report or d.HERE/'geometry.json'
        assert target.name != 'verified.json'
        emit('geometry', sha256=install(target, record))
    else:
        record, performance = run(); target = args.report or d.HERE/'verified.json'
        digest = install(target, record)
        if target.resolve() == d.HERE/'verified.json':
            assert s.completed_receipt() == record
        emit('complete', receipt_sha256=digest, **performance)
