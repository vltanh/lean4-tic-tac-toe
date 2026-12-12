"""Fresh exact-domain and actual-board replay for the 72 literal H7 guards."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import argparse
import hashlib
import json
import random
import resource
import sys
import time
if __package__:
    from . import source as s
else:
    import source as s


def loaded_bound(pins):
    loaded = set()
    for module in tuple(sys.modules.values()):
        name = getattr(module, '__file__', None)
        if name:
            p = Path(name).resolve()
            if p.suffix == '.py' and p.is_relative_to(s.ROOT):
                loaded.add(str(p.relative_to(s.ROOT)))
    assert loaded <= set(pins), sorted(loaded-set(pins))
    assert all(s.meta(s.ROOT/n) == pin for n, pin in pins.items())
    return len(loaded)


def main(report):
    began = time.monotonic()
    assert not report.exists()
    pins = s.inputs()
    geometry = s.g.build()
    assert geometry == s.read(s.g.HERE/'guards.json')
    old = s.runtime.state()
    counts = {'forced': 0, 'fresh_roots': 0, 'continued': 0, 'virtual_wins': 0}
    plays = []
    with s.runtime.bounded_runtime():
        family = s._SourceBoundFamily()
        assert len(family.rows) == 72
        for entry in geometry['entries']:
            x = frozenset(entry['x7'])
            q, node = family.reply(x)
            assert q in s.BOARD-x-s.BEFORE and node == s.pure(x, s.BEFORE | {q}, family.rows[x][1])
            holes = s.g.holes(x, s.BEFORE)
            assert not holes or holes == {q}
            counts['forced'] += bool(holes)
            counts['fresh_roots'] += 1
        assert counts['forced'] == 54 and counts['fresh_roots'] == 72
        for invalid in ([], [1, 93], [1, 1, 4, 6, 8, 11, 93], [True, 4, 6, 8, 11, 12, 93]):
            try:
                family.reply(invalid)
            except AssertionError:
                pass
            else:
                raise AssertionError('Out-of-domain guard accepted')
        starts = []
        for owns, kind in ((True, 'quiet_fork'), (True, 'single_four'), (False, 'single_four')):
            starts.append(next(e for e in geometry['entries']
                               if e['owns_endpoint4'] == owns and e['kind'] == kind))
        starts.append(geometry['entries'][-1])
        for game, entry in enumerate(starts):
            q, node = family.reply(entry['x7'])
            trace, turns = [], 0
            rng = random.Random(720021+game)
            while node['mode'] == 'pure':
                x, o = frozenset(node['x']), frozenset(node['o'])
                legal = sorted(s.BOARD-x-o)
                if game == 0:
                    xp = legal[0]
                elif game == 1:
                    xp = legal[-1]
                elif game == 2:
                    xp = max(legal, key=lambda p: (max((len((x | {p}) & line)
                             for line in s.LINES if not line & o), default=0), -p))
                else:
                    xp = legal[rng.randrange(len(legal))]
                counts['virtual_wins'] += s.g.won(o)
                reply, child = family.step(node, xp)
                turns += 1
                assert child['x'] == sorted(x | {xp}) and not s.g.won(x | {xp})
                if reply is None:
                    assert child['mode'] == 'DRAW' and child['o'] == sorted(o) and x | {xp} | o == s.BOARD
                else:
                    assert reply in s.BOARD-x-o-{xp} and child['o'] == sorted(o | {reply})
                    s.v.check_cert(set(child['x']), set(child['o']), child['certificate'])
                    counts['continued'] += 1
                trace.append([xp, reply])
                node = child
            assert turns == 56 and len(node['x']) == 63 and len(node['o']) == 62
            plays.append({'index': entry['index'], 'terminal': 'DRAW', 'turns': turns,
                          'final_X': 63, 'final_O': 62,
                          'trace_sha256': hashlib.sha256(s.encoded(trace)).hexdigest()})
            s.runtime.collect_and_check()
        family.pin_check()
        family.close()
    assert s.runtime.state() == old and counts['virtual_wins'] > 0
    class Sentinel(Exception):
        pass
    try:
        with s.runtime.bounded_runtime():
            with s.runtime.bounded_runtime():
                raise Sentinel()
    except Sentinel:
        pass
    assert s.runtime.state() == old
    loaded = loaded_bound(pins)
    receipt = {'format': s.VERIFIED, 'complete_exact_guard_source': True,
               'guard_count': 72, 'fresh_actual_root_certificates': counts['fresh_roots'],
               'forced_first_replies': counts['forced'], 'max_reply_remaining': 0,
               'geometry': geometry, 'fresh_exact_geometry': True, 'fullplays': plays,
               'continued_actual_certificates': counts['continued'],
               'virtual_O_win_continuations': counts['virtual_wins'],
               'no_virtual_OWIN': True, 'full_board_DRAW_only': True,
               'runtime_restored_after_normal_and_nested_exception': True,
               'all_loaded_repository_python_inputs_bound': True,
               'loaded_repository_python_modules': loaded, 'proof_inputs': pins,
               'whole_normal_family_claimed': False, 'whole_second_claimed': False,
               'empty_board_claimed': False, 'new_Lean_instance': False}
    with report.open('xb') as stream:
        stream.write(s.encoded(receipt))
    print(json.dumps({'passed': True, 'guards': 72, 'forced': 54, 'fullplays': plays,
                      'seconds': time.monotonic()-began,
                      'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                      'receipt': s.meta(report)}, sort_keys=True), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path, default=s.HERE/'verified.json')
    main(parser.parse_args().report)
