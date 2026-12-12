"""Exhaust the actual ordinary interfaces built from completed source premises.

This gate does not repeat the main source archives and does not prove a whole
fifth family. It checks every ordinary H7 entry, every forced-block insertion,
and every callback of the selected104 finite policies against exact boards.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import json
import resource
import time
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from owned124_controller import providers as p

s, HERE, BOARD = p.s, p.HERE, p.BOARD


def encode(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':')) + '\n').encode()


def run(output):
    assert not output.exists()
    started = time.monotonic()
    before = s.runtime_state()
    counts, digest, checked = Counter(), hashlib.sha256(), set()
    with s.bounded_runtime():
        family = p.Sources()
        inputs = family.proof_inputs()
        inputs[str(Path(__file__).relative_to(s.ROOT))] = s.meta(Path(__file__))

        def bind(kind, x, o, q, child):
            cx, co = p.policy_shape(child)
            assert q in BOARD - x - o and cx == x and co == o | {q}
            assert child['mode'] != 'DRAW'
            digest.update(encode([kind, sorted(x), sorted(o), q, child]))

        def check_pure(policy):
            x, o = p.policy_shape(policy)
            assert policy['mode'] == 'pure' and policy['remaining'] == 0
            cert = policy['certificate']
            key = (s.d.bits(x), s.d.bits(o), cert[0], *cert[1])
            if key not in checked:
                s.v.check_cert(set(x), set(o), cert)
                checked.add(key)
                counts['distinct_actual_pure_certificate_checks'] += 1
            counts['actual_pure_terminal_occurrences'] += 1
            counts['pure_virtual_O_win_occurrences'] += int(s.v.won(set(o)))

        # All nonwinning actual H7 positions in the ordinary interface. Its
        # variables include both4 and the other endpoint, unlike the pure table.
        live6 = tuple(m for m in s.d.LM if not m & s.d.bits(p.O6))
        for ghost in (41, 83):
            mate = 124 - ghost
            base = p.B | {ghost}
            variables = tuple(sorted(BOARD - base - p.O6))
            assert len(variables) == 115
            local = Counter()
            forced = []
            for extra in combinations(variables, 3):
                x = base | frozenset(extra)
                xm = s.d.bits(x)
                if any(xm & line == line for line in s.d.LM):
                    local['excluded_X_wins'] += 1
                    continue
                hs = {((line & ~xm).bit_length() - 1)
                      for line in live6 if (line & xm).bit_count() == 4}
                assert len(hs) <= 1
                q, policy = family.ordinary(ghost, x)
                assert not hs or hs == {q}
                bind(['ordinary', ghost], x, p.O6, q, policy)
                if mate in x:
                    assert policy['mode'] == 'pure'
                    local['published_double'] += 1
                elif 4 in x:
                    assert policy['mode'] == 'pure'
                    local['published_uniform'] += 1
                elif policy['mode'] == 'owned124_primary_block':
                    assert policy['remaining'] == 1 and hs == {q}
                    assert max(len(line & x) for line in s.d.LINES
                               if not line & (p.O6 | {q})) <= 2
                    forced.append(policy)
                    local['forced_primary'] += 1
                else:
                    assert policy['mode'] == 'pure' and q == mate
                    local['main_pure'] += 1
                local['ordinary_entries'] += 1
                if local['ordinary_entries'] % 50000 == 0:
                    print(json.dumps({'stage': 'ordinary', 'ghost': ghost,
                                      'entries': local['ordinary_entries']}), flush=True)
            assert local == {'excluded_X_wins': 1, 'ordinary_entries': 246904,
                             'published_double': 6441, 'published_uniform': 6328,
                             'forced_primary': 371, 'main_pure': 233764}, local
            for key, value in local.items():
                counts[f'ghost{ghost}_{key}'] = value

            # These are new concrete retiming callbacks. Check each returned
            # flat policy at the actual final board, including virtual O wins.
            for number, policy in enumerate(forced, 1):
                x, o = p.policy_shape(policy)
                selectors = BOARD - x - o
                assert len(selectors) == 111
                for xp in sorted(selectors):
                    xx = x | {xp}
                    assert not s.v.won(set(xx)) and not p.holes(xx, o)
                    q, child = family.step(policy, xp)
                    bind(['forced_step', ghost, policy['index'], xp], xx, o, q, child)
                    assert child['remaining'] == 0
                    check_pure(child)
                    counts['forced_X8_callbacks'] += 1
                    if xp == mate:
                        counts['forced_double_callbacks'] += 1
                    else:
                        assert q == mate
                        counts['forced_mate_callbacks'] += 1
                if number % 25 == 0 or number == len(forced):
                    print(json.dumps({'stage': 'forced', 'ghost': ghost,
                                      'parents': number, 'total': len(forced)}), flush=True)

        assert counts['forced_X8_callbacks'] == 742 * 111
        assert counts['forced_double_callbacks'] == 742
        assert counts['forced_mate_callbacks'] == 742 * 110

        def selected(policy):
            x, o = p.policy_shape(policy)
            assert policy['mode'] == 'owned124_special104'
            selectors = BOARD - x - o
            for xp in sorted(selectors):
                xx = x | {xp}
                q, child = family.step(policy, xp)
                bind(['selected104', policy['index'], policy['path'], xp], xx, o, q, child)
                assert child['remaining'] < policy['remaining']
                counts['selected104_callbacks'] += 1
                if child['mode'] == 'pure':
                    check_pure(child)
                    counts['selected104_pure_terminals'] += 1
                else:
                    selected(child)

        for x, index in sorted(family.special_index.items(), key=lambda row: row[1]):
            policy = family.completion(104, x)
            assert policy['index'] == index and 1 <= policy['remaining'] <= 2
            selected(policy)
            counts['selected104_roots'] += 1
        assert counts['selected104_roots'] == 32
        assert counts['selected104_pure_terminals'] == 4848
        family.pin_check()
        assert all(s.meta(s.ROOT / name) == pin for name, pin in inputs.items())
    assert s.runtime_state() == before
    assert all(s.meta(s.ROOT / name) == pin for name, pin in inputs.items())
    report = {'format': 'OWNED124-PROVIDER-INTERFACES-VERIFIED-V1',
              'complete_ordinary_primary_interfaces': True,
              'complete_selected104_callbacks': True,
              'complete_whole_fifth_family': False,
              'completed_source_receipts_are_premises': True,
              'main_source_archives_replayed_again': False,
              'new_forced_outputs_freshly_checked': True,
              'virtual_O_wins_retain_pure_policies': True,
              'runtime_restored': True, 'counts': dict(counts),
              'bindings_sha256': digest.hexdigest(), 'proof_inputs': inputs}
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(encode(report))
    print(json.dumps({'complete_ordinary_primary_interfaces': True,
                      'complete_selected104_callbacks': True,
                      'counts': dict(counts), 'receipt': str(output.relative_to(s.ROOT)),
                      'seconds': time.monotonic() - started,
                      'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, default=HERE / 'providers_verified.json')
    run(parser.parse_args().output)
