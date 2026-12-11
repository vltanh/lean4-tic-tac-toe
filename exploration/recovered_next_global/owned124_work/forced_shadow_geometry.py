"""Finite deletion-shadow census only; no certificate or source premise."""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter
from pathlib import Path
import hashlib
import json
from peer_early104.source_proof import domains as d

HERE = Path(__file__).resolve().parent


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def main():
    paths = {Path(__file__), Path(d.__file__)}
    for path in tuple(paths):
        for parent in path.parents:
            if parent == d.ROOT:
                break
            initializer = parent / '__init__.py'
            if initializer.is_file():
                paths.add(initializer)
    pins = {str(path.relative_to(d.ROOT)): meta(path) for path in sorted(paths)}
    flags, counts, live = d.flags(), Counter(), {}
    missing, current_fours = [], []
    digest = hashlib.sha256()
    for index, kind in enumerate(flags):
        if kind != 2:
            continue
        x = d.decode(index)
        h, = d.holes(x, d.BEFORE)
        o = d.BEFORE | {h}
        if h not in live:
            live[h] = tuple(e for e in d.MASKS if not e & d.bits(o))
        counts['forced_parents'] += 1
        for xp in sorted(d.BOARD - x - o):
            xx, hs, tails = x | {xp}, set(), []
            xm = d.bits(xx)
            for edge in live[h]:
                n = (edge & xm).bit_count()
                assert n != 5, 'Actual X win after forced O7'
                if n == 4:
                    hs.add((edge & ~xm).bit_length() - 1)
                elif n == 3:
                    tails.append(edge & ~xm)
            assert len(hs) <= 1
            fork = any(a != b and a & b for i, a in enumerate(tails) for b in tails[:i])
            assert hs or not fork, 'Quiet fork after forced O7'
            tactic = 'four' if hs else 'quiet'
            choices = []
            for erased in sorted(xx - d.BASE):
                shadow = xx - {erased}
                source_index = d.index_of(shadow)
                if flags[source_index] in (0, 3):
                    choices.append({'erased': erased, 'source_index': source_index})
            row = {'parent_index': index, 'reply7': h, 'X8': xp,
                   'x8': sorted(xx), 'o7': sorted(o), 'next_holes': sorted(hs)}
            if not choices:
                missing.append(row)
            if hs:
                current_fours.append(row)
            counts['bindings'] += 1
            counts[tactic] += 1
            counts['direct_shadow_choices_' + str(len(choices))] += 1
            digest.update(d.encoded([row, choices]))
    assert counts['forced_parents'] == 1040 and counts['bindings'] == 115440
    assert counts['quiet'] == 115314 and counts['four'] == 126
    assert len(missing) == 108 and counts['direct_shadow_choices_0'] == 108
    report = {'format': 'OWNED124-EARLY104-FORCED-SHADOW-GEOMETRY-V1',
              'complete_source': False, 'source_replay_performed': False,
              'native_queries_performed': False, 'counts': dict(counts),
              'ordinary_X_win_or_quiet_fork_or_double_four_after_forced_reply': False,
              'without_direct_shadow': missing, 'next_current_fours': current_fours,
              'candidate_reply_legality_and_actual_certificates_still_required': True,
              'bindings_sha256': digest.hexdigest(), 'proof_inputs': pins}
    assert all(meta(d.ROOT / name) == pin for name, pin in pins.items())
    output = HERE / 'forced_shadow_geometry_v2.json'
    assert not output.exists()
    output.write_bytes(d.encoded(report))
    print(json.dumps({'path': str(output.relative_to(d.ROOT)), 'counts': dict(counts),
                      **meta(output)}, sort_keys=True))


if __name__ == '__main__':
    main()
