"""Fresh certificate and ordinary-input binding gate for 270 exact H8 boards."""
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
    assert s.shared.g.build() == s.read(s.shared.g.HERE/'guards.json')
    geometry = s.g.build()
    assert geometry == s.read(s.g.HERE/'normal_guards270.json')
    old = s.runtime.state()
    roots = bindings = continued = virtual_wins = 0
    plays = []
    with s.runtime.bounded_runtime():
        family = s._SourceBoundFamily()
        assert len(family.rows) == 270
        for entry in geometry['entries']:
            x, before = frozenset(entry['x8']), frozenset(entry['before_o7'])
            q, node = family.reply(x, before)
            assert q in s.BOARD-x-before and node == s.pure(x, before | {q}, family.rows[x, before][1])
            roots += 1
            for parent in entry['ordered_predecessors']:
                prior = frozenset(parent['x7'])
                assert len(prior) == 7 and prior | {parent['arrival']} == x
                h = parent['forced_O7']
                assert s.g.holes(prior, s.BEFORE) == {h}
                assert before == s.BEFORE | {h}
                assert parent['arrival'] in s.BOARD-prior-before
                assert parent['owned_endpoint'] in prior and parent['arrival'] != parent['owned_endpoint']
                assert not s.g.won(x) and not s.g.holes(x, before)
                bindings += 1
        assert roots == 270 and bindings == 540
        for x, o in (([], []), ([1,4,93,120], list(s.BEFORE)),
                     (geometry['entries'][0]['x8'], list(s.BEFORE))):
            try:
                family.reply(x, o)
            except AssertionError:
                pass
            else:
                raise AssertionError('Out-of-domain interception accepted')
        for game, index in enumerate((0, 89, 179, 269)):
            entry = geometry['entries'][index]
            q, node = family.reply(entry['x8'], entry['before_o7'])
            trace, turns = [], 0
            rng = random.Random(270031+game)
            while node['mode'] == 'pure':
                x, o = frozenset(node['x']), frozenset(node['o'])
                legal = sorted(s.BOARD-x-o)
                if game == 0:
                    xp = legal[0]
                elif game == 1:
                    xp = legal[-1]
                elif game == 2:
                    xp = max(legal, key=lambda p: (max((len((x | {p}) & line)
                             for line in s.g.LINES if not line & o), default=0), -p))
                else:
                    xp = legal[rng.randrange(len(legal))]
                virtual_wins += s.g.won(o)
                reply, child = family.step(node, xp)
                turns += 1
                assert child['x'] == sorted(x | {xp}) and not s.g.won(x | {xp})
                if reply is None:
                    assert child['mode'] == 'DRAW' and child['o'] == sorted(o) and x | {xp} | o == s.BOARD
                else:
                    assert reply in s.BOARD-x-o-{xp} and child['o'] == sorted(o | {reply})
                    s.v.check_cert(set(child['x']), set(child['o']), child['certificate'])
                    continued += 1
                trace.append([xp, reply])
                node = child
            assert turns == 55 and len(node['x']) == 63 and len(node['o']) == 62
            plays.append({'index': index, 'terminal': 'DRAW', 'turns': turns,
                          'final_X': 63, 'final_O': 62,
                          'trace_sha256': hashlib.sha256(s.encoded(trace)).hexdigest()})
            s.runtime.collect_and_check()
        family.pin_check()
        family.close()
    assert s.runtime.state() == old and virtual_wins > 0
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
    receipt = {'format': s.VERIFIED, 'complete_exact_interception_source': True,
               'guard_count': 270, 'fresh_actual_root_certificates': roots,
               'ordered_predecessor_bindings': bindings, 'max_reply_remaining': 0,
               'geometry': geometry, 'fresh_exact_geometry': True, 'fullplays': plays,
               'continued_actual_certificates': continued,
               'virtual_O_win_continuations': virtual_wins,
               'no_virtual_OWIN': True, 'full_board_DRAW_only': True,
               'runtime_restored_after_normal_and_nested_exception': True,
               'all_loaded_repository_python_inputs_bound': True,
               'loaded_repository_python_modules': loaded, 'proof_inputs': pins,
               'whole_normal_family_claimed': False, 'whole_second_claimed': False,
               'empty_board_claimed': False, 'new_Lean_instance': False}
    with report.open('xb') as stream:
        stream.write(s.encoded(receipt))
    print(json.dumps({'passed': True, 'guards': roots, 'ordered_bindings': bindings,
                      'seconds': time.monotonic()-began,
                      'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                      'receipt': s.meta(report)}, sort_keys=True), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path, default=s.HERE/'verified.json')
    main(parser.parse_args().report)
