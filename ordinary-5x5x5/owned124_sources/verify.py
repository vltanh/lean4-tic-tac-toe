"""Fresh local games, every actual matching, exact scope, and continuation."""
if not __debug__:
    raise RuntimeError('Assertions required')
import argparse
import hashlib
import json
import resource
import subprocess
import tempfile
import time
from pathlib import Path
if __package__:
    from . import source as s
else:
    import source as s


def run(ghost):
    started = time.monotonic()
    before = s.proof_inputs(ghost)
    saved = s.runtime_state()
    continued = 0
    with s.bounded_runtime():
        family = s._CandidateFamily(ghost)
        assert family.inputs == before
        first = {}
        for index, token in enumerate(family.tokens):
            if token and token not in first:
                first[token] = index
        assert set(first) == set(range(1, len(family.rows) + 1))
        for token in sorted(first):
            x = family.frame.decode(first[token])
            raw_o, axis, masks = family.rows[token - 1]
            assert raw_o == sorted(family.o)
            s.v.check_cert(set(x), set(family.o), [axis, masks])
            if token % 200 == 0:
                print(json.dumps({'local_originals': token, 'total': len(family.rows)}, sort_keys=True), flush=True)
        with tempfile.TemporaryDirectory(prefix='owned124-primary-') as temporary:
            tmp = Path(temporary)
            normalized, flags, exe = tmp / 'source.txt', tmp / 'flags.bin', tmp / 'check'
            with normalized.open('w') as stream:
                stream.write(f'{ghost} {len(family.rows)}\n')
                for _, axis, masks in family.rows:
                    stream.write(' '.join(map(str, [axis, *masks])) + '\n')
            subprocess.run(['g++', '-O3', '-std=c++20', '-I', str(s.CASE),
                            str(s.HERE / 'source_check.cpp'), '-o', str(exe)], check=True)
            result = subprocess.run([str(exe), str(normalized),
                                     str(s.folder(ghost) / 'source.coverage'), str(flags)],
                                    check=True, capture_output=True, text=True)
            native = json.loads(result.stdout)
            assert native['complete_matching_gate'] is True and native['safe_positions'] == s.d.SAFE
            assert native['ghost'] == ghost and native['used_originals'] == len(family.rows)
            assert native['fresh_actual_matchings'] == s.d.SAFE
            assert flags.read_bytes() == family.flags

        # Bind the public Python lookup to every actual native-checked token.
        # This loop performs no substitute local-game or matching inference.
        looked_up = rejected = 0
        sample, axes_seen = {}, set()
        binding = hashlib.sha256()
        stride = max(1, s.d.SAFE // 32)
        for index, x in family.frame.positions():
            assert family.frame.index_of(x) == index
            token = family.tokens[index]
            if family.flags[index]:
                try:
                    family.lookup(x)
                except AssertionError:
                    rejected += 1
                else:
                    raise AssertionError('unsafe source lookup accepted')
                continue
            policy = family.policy(x)
            _, axis, masks = family.rows[token - 1]
            assert policy == {'mode': 'pure', 'remaining': 0, 'x': sorted(x),
                              'o': sorted(family.o), 'certificate': [axis, masks]}
            binding.update(index.to_bytes(4, 'little') + token.to_bytes(4, 'little'))
            if (looked_up % stride == 0 and looked_up // stride < 32) or axis not in axes_seen:
                sample[index] = x
                axes_seen.add(axis)
            looked_up += 1
        assert looked_up == s.d.SAFE and rejected == s.d.FOURS + s.d.WINS
        assert axes_seen == {row[1] for row in family.rows}
        assert 32 <= len(sample) <= 35
        for index, x in sorted(sample.items()):
            policy = family.policy(x)
            xp = min(s.BOARD - x - family.o)
            q, child = family.step(policy, xp)
            assert q in s.BOARD - x - family.o - {xp}
            assert child['x'] == sorted(x | {xp}) and child['o'] == sorted(family.o | {q})
            assert child['mode'] == 'pure' and child['remaining'] == 0
            s.v.check_cert(set(child['x']), set(child['o']), child['certificate'])
            continued += 1
        policy = family.policy(sample[min(sample)])
        virtual_owin_steps = 0
        while policy['mode'] == 'pure':
            x, o = frozenset(policy['x']), frozenset(policy['o'])
            xp = min(s.BOARD - x - o)
            q, policy = family.step(policy, xp)
            continued += 1
            assert policy['x'] == sorted(x | {xp})
            if q is not None:
                assert policy['o'] == sorted(o | {q})
                s.v.check_cert(set(policy['x']), set(policy['o']), policy['certificate'])
                virtual_owin_steps += s.v.won(set(policy['o']))
        assert policy['mode'] == 'DRAW' and len(policy['x']) == 63 and len(policy['o']) == 62
        family.pin_check()
    assert s.runtime_state() == saved and s.proof_inputs(ghost) == before
    class Exit(Exception):
        pass
    try:
        with s.bounded_runtime():
            with s.bounded_runtime():
                raise Exit()
    except Exit:
        pass
    assert s.runtime_state() == saved
    report = {'format': s.VERIFIED, 'complete_source': True, 'ghost': ghost,
              'pure_post_O7': True, 'raw_positions': s.d.TOTAL, 'safe_positions': s.d.SAFE,
              'excluded_current_fours': s.d.FOURS, 'excluded_X_wins': s.d.WINS,
              'excluded_quiet_forks': 0, 'maximum_reply_remaining': 0,
              'fresh_all_original_local_games': True, 'fresh_every_actual_matching': True,
              'native_geometry_matches_python': True, 'continued_pure_calls': continued,
              'runtime_safe_lookups': looked_up, 'runtime_unsafe_rejections': rejected,
              'runtime_binding_sha256': binding.hexdigest(),
              'runtime_restored_after_normal_and_nested_exception': True,
              'continuation_sample_indices': sorted(sample),
              'sampled_certificate_axes': sorted(axes_seen),
              'continued_virtual_O_win_steps': virtual_owin_steps,
              'full_board_DRAW_tested': True, 'local_originals': len(first),
              'native': native, 'proof_inputs': before}
    performance = {'seconds': time.monotonic() - started,
                   'peak_rss_kib': resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    return report, performance


def main(args):
    report, performance = run(args.ghost)
    output = (args.report or s.folder(args.ghost) / 'verified.json').resolve()
    assert output not in {(s.ROOT / p).resolve() for p in report['proof_inputs']}
    raw = (json.dumps(report, sort_keys=True, separators=(',', ':')) + '\n').encode()
    if output.exists():
        assert output.read_bytes() == raw, 'Existing receipt is not the identical replay result.'
    else:
        output.parent.mkdir(parents=True, exist_ok=True)
        output.write_bytes(raw)
    if output == (s.folder(args.ghost) / 'verified.json').resolve():
        s.completed_receipt(args.ghost)
    print(json.dumps({'report': str(output),
                      'sha256': hashlib.sha256(raw).hexdigest(),
                      'complete_source': True, 'ghost': args.ghost,
                      **performance}, sort_keys=True), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--ghost', type=int, required=True)
    parser.add_argument('--report', type=Path)
    main(parser.parse_args())
