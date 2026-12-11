"""Exact occupied-board source scan for the remaining endpoint third.

This is a read-only finite inventory assessment. Completed source theorems
are named premises; no source archive, minimax search, or new continuation
is proved here. The owned124 lift is kept in a separate conditional scan.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
EXT = CASE/'strategy_extensions'
sys.path[:0] = [str(CASE), str(EXT)]
import endpoint0_120_reuse as old
import normal_fiber_openings as fiber
import normal_pair24_openings as pair24
from two_round_121 import domains as second121

BOARD = frozenset(range(125))
TARGET = frozenset((1, 91, 120))
BEFORE = frozenset((33, 62))
STANDARD = BEFORE | {91}


def encode(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'))+'\n').encode()


def read(path):
    return json.loads(path.read_text())


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def image(x, motion):
    return frozenset(motion[p] for p in x)


def main():
    paths = {Path(__file__), Path(old.__file__), Path(fiber.__file__), Path(pair24.__file__),
             Path(second121.__file__), ROOT/'exploration/recovered_next_global/published_fourths.json',
             CASE/'second0_openings/inventory_verified.json', CASE/'last4_controller/controller.py',
             CASE/'last4_controller/verified.json', CASE/'broad_counter_openings/strategy.py',
             CASE/'broad_counter_openings/verified.json', EXT/'endpoint_third_bypass.py',
             EXT/'endpoint_third_bypass_replay.json', CASE/'two_round/verify.py',
             CASE/'two_round_121/strategy.py', CASE/'two_round_121/verify.py',
             EXT/'normal_double_fourth_replay.json', EXT/'normal_fiber_openings_replay.json',
             EXT/'normal_pair24_openings_replay.json', EXT/'normal_fifth_complete.py',
             EXT/'normal_fifth_complete_replay.json'}
    family = old.Family()  # finite selector and pins only; no source replay
    for record in (family.data, family.frontier.data, family.frontier.known.data):
        paths.update(CASE/name for name in record['source_pins'])
    pins = {str(p.relative_to(ROOT)): meta(p) for p in sorted(paths)}
    lines_raw, motions, inverses, _ = old.known.geometry()
    lines = tuple(frozenset(old.known.cells(x)) for x in lines_raw)
    assert len(lines) == 109 and len(motions) == 192
    assert all(image(line, m) in lines for m in motions for line in lines)
    current = read(CASE/'second0_openings/inventory_verified.json')
    assert current['complete_inventory_union'] is True
    assert (current['fourths'], current['thirds']) == (45827, 409)

    fourths = defaultdict(dict)

    def add4(x, o, name, **extra):
        x, o = frozenset(x), frozenset(o)
        assert len(x) == len(o) == 4 and not x & o
        assert not any(line <= x for line in lines)
        assert all(line & o or len(line & x) <= 3 for line in lines)
        fourths[x].setdefault(o, {'source': name, **extra})

    # The exact 45,827 fixed-O3 fourth inventory, with its actual O4 reply.
    fixed_fourths = set()
    for value in family.fourths:
        x = frozenset(old.known.cells(value))
        if value == family.new_fourth:
            q, name = 3, 'endpoint0_120'
        else:
            row = family.frontier.entry_record(value)
            q = row['reply'] if 'reply' in row else row['reply4']
            name = row['source']
        add4(x, STANDARD | {q}, 'fixed_O3_inventory/'+name)
        fixed_fourths.add(x)
    doubled = read(EXT/'normal_double_fourth_replay.json')
    assert doubled['complete_fourth_roots'] == 2
    for x in doubled['roots']:
        add4(x, STANDARD | {0}, 'normal_double_fourth')
        fixed_fourths.add(frozenset(x))
    for module, count in ((fiber, 10), (pair24, 8)):
        entries, mm, _ = module.entries()
        assert len(entries) == count
        for x, (_, mi) in entries.items():
            add4(x, STANDARD | {mm[mi][0]}, module.__name__)
            fixed_fourths.add(x)
    saved = read(ROOT/'exploration/recovered_next_global/published_fourths.json')
    assert fixed_fourths == {frozenset(x) for x in saved['fourths']}
    assert len(fixed_fourths) == 45827

    thirds = []
    counts = Counter(frozenset(row) for x in fixed_fourths
                     for row in combinations(sorted(x), 3) if 1 in row)
    regular = {x for x, n in counts.items() if n == 119}
    assert len(regular) == 289
    thirds.extend((x, STANDARD, 'fixed_O3_fourth_closure') for x in regular)
    extras = {frozenset(old.known.cells(x)) for x in family.thirds} - regular
    assert len(extras) == 8
    thirds.extend((x, BEFORE | {4}, 'early_third_bypass') for x in extras)
    thirds.append((frozenset((1, 4, 120)), BEFORE | {0}, 'endpoint_third_bypass'))
    add4((1, 4, 91, 120), (0, 33, 62, 124), 'endpoint_third_bypass/exception')

    # Complete broad and last4 controllers: their first action is literal and
    # independent of their source archives. Preserve each exact post-O4 board.
    for a in BOARD - {0, 1, 4, 33, 62}:
        x3 = frozenset((0, 1, a))
        o3 = BEFORE | {4}
        thirds.append((x3, o3, 'broad_counter_openings'))
        for p in BOARD - x3 - o3:
            x4 = x3 | {p}
            if 91 not in x4:
                q = 91
            else:
                marker, = x4 - {0, 1, 91}
                q = 100 if marker in (20, 43) else 20
            add4(x4, o3 | {q}, 'broad_counter_openings')
    x3, o3 = frozenset((0, 1, 4)), BEFORE | {3}
    thirds.append((x3, o3, 'last4_controller'))
    for p in BOARD - x3 - o3:
        q = 91 if p == 120 else 100 if p in (20, 104) else 20
        add4(x3 | {p}, o3 | {q}, 'last4_controller')
    assert len({x for x, o, _ in thirds if BEFORE <= o}) == 409

    # Both earlier complete second sources, including their exceptional O3
    # moves. This adds exact post-O3/O4 states outside the fixed-O2 inventory.
    for a in BOARD - {1, 57, 33, 62}:
        x3 = frozenset((1, 57, a))
        q3 = 4 if a == 91 else 91
        o3 = BEFORE | {q3}
        thirds.append((x3, o3, 'two_round'))
        if a == 91:
            for p in BOARD-x3-o3:
                add4(x3 | {p}, o3 | {83 if p == 31 else 31}, 'two_round/early91')
    for a in BOARD-second121.X2-second121.O2:
        x3 = second121.X2 | {a}
        o3 = second121.O2 | {second121.third_reply(a)}
        thirds.append((x3, o3, 'two_round_121'))
        for p in BOARD-x3-o3:
            q, route, kind = second121.fourth_reply(a, p)
            add4(x3 | {p}, o3 | {q}, 'two_round_121/'+route)

    direct = []
    for x, o, name in thirds:
        for mi, m in enumerate(motions):
            if image(x, m) == TARGET and BEFORE <= image(o, m):
                q, = image(o, m)-BEFORE
                assert q in BOARD-TARGET-BEFORE
                direct.append({'reply3': q, 'source': name, 'source_x3': sorted(x),
                               'source_o3': sorted(o), 'motion': mi})

    def scan(catalog):
        answers = {q: {} for q in BOARD-TARGET-BEFORE}
        for mi, (m, inverse) in enumerate(zip(motions, inverses)):
            sx3 = image(TARGET, inverse)
            for p in BOARD-sx3:
                sx4 = sx3 | {p}
                for so4, origin in catalog.get(sx4, {}).items():
                    ao4 = image(so4, m)
                    if not BEFORE <= ao4:
                        continue
                    actual_p = m[p]
                    assert not ao4 & (TARGET | {actual_p})
                    for q3 in ao4-BEFORE:
                        q4, = ao4-BEFORE-{q3}
                        assert actual_p in BOARD-TARGET-BEFORE-{q3}
                        answers[q3].setdefault(actual_p, {
                            'source_x4': sorted(sx4), 'source_o4': sorted(so4),
                            'source': origin['source'], 'motion': mi,
                            'actual_O4': q4, 'conditional': origin.get('conditional', False)})
        return answers

    published = scan(fourths)
    conditional_fourths = defaultdict(dict, {x: dict(entries) for x, entries in fourths.items()})
    normal_o4 = frozenset((0, 33, 62, 91))
    for a, b in combinations(sorted(BOARD-{1, 120}-normal_o4), 2):
        x4 = frozenset((1, 120, a, b))
        conditional_fourths[x4].setdefault(normal_o4, {
            'source': 'conditional_owned124_plus_free124', 'conditional': True})
    conditional = scan(conditional_fourths)

    def summary(answers):
        rows = []
        for q, mapping in answers.items():
            legal = BOARD-TARGET-BEFORE-{q}
            assert len(legal) == 119 and set(mapping) <= legal
            rows.append({'reply3': q, 'covered_fourths': len(mapping),
                         'missing_X4': sorted(legal-set(mapping)),
                         'source_counts': dict(Counter(row['source'] for row in mapping.values()))})
        return sorted(rows, key=lambda row: (-row['covered_fourths'], row['reply3']))

    profile = []
    for q in sorted(BOARD-TARGET-BEFORE):
        o = BEFORE | {q}
        live = [line for line in lines if not line & o]
        rich = [sorted(line) for line in live if len(line & TARGET) >= 2]
        pair_lines = [sorted(line) for line in lines if not line & TARGET and len(line & o) >= 2]
        profile.append({'reply3': q, 'live_X_pair_carriers': rich,
                        'maximum_live_X': max(map(lambda line: len(line & TARGET), live)),
                        'unblocked_O_pair_carriers': pair_lines})
    published_summary, conditional_summary = summary(published), summary(conditional)
    best = {row['reply3'] for row in published_summary if row['covered_fourths'] == published_summary[0]['covered_fourths']}
    best |= {0, 4, 31, 124}
    report = {'format': 'THIRD-1-91-120-EXACT-ENTRY-ASSESSMENT-V1',
              'target_x3': sorted(TARGET), 'before_o2': sorted(BEFORE),
              'published_inventory': {'fourths': 45827, 'thirds': 409},
              'motion_count': 192, 'independent_line_count': 109,
              'direct_post_O3_matches': direct,
              'catalog_distinct_X4': len(fourths),
              'catalog_exact_post_O4_states': sum(map(len, fourths.values())),
              'published_post_O4_transports': published_summary,
              'conditional_owned124_post_O4_transports': conditional_summary,
              'selected_exact_bindings': {str(q): {str(p): row for p, row in sorted(published[q].items())} for q in sorted(best)},
              'O3_geometric_profiles': profile,
              'actual_post_O4_equalities_allow_only_occupied_board_retiming': True,
              'source_archive_replay_performed': False, 'native_search_performed': False,
              'new_complete_third_claimed': False, 'owned124_completion_is_only_conditional': True,
              'scope_limit': 'Only the enumerated complete third/fourth source entries and 192 motions; a missing entry is not a loss or an impossibility result.',
              'proof_inputs': pins}
    family.pin_check()
    assert all(meta(ROOT/name) == pin for name, pin in pins.items())
    out = HERE/'assessment.json'
    assert not out.exists()
    out.write_bytes(encode(report))
    print(json.dumps({'direct_post_O3_matches': len(direct),
                      'published_best': published_summary[:8],
                      'conditional_best': conditional_summary[:8],
                      'report': meta(out)}), flush=True)


if __name__ == '__main__':
    main()
