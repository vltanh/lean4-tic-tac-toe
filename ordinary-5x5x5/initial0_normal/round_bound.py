"""Geometric O10 bound, using the previously proved unchanged source archive.

Three historical four-X carriers require at least ten X marks.  This gate
checks the finite geometric inputs and the actual history validator without
reading the source shards or enumerating full-board X positions.
"""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from itertools import combinations
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from initial0_normal import domains as d

O4 = frozenset((4, 33, 62, 91))
MAIN_B = frozenset((1, 120))
MAX_HISTORY = 2
MAX_ROUND = 10
SOURCE_PROOF_REPORT_SHA256 = '4b3bd0347a11d524b73a2311c5f5ff646552d7324f662041be2b519c0b663b59'
SOURCE_ARCHIVE_SHA256 = '2cfd229a49421b9994e64af6806b13290899a010e756a014391c589b03c38c14'
SOURCE_ARCHIVE_BYTES = 18476792


def xyz(p):
    return p//25, p//5 % 5, p % 5


G = tuple(25*x + 5*(4-z) + 4-y for x, y, z in map(xyz, range(125)))


def image(points):
    return frozenset(G[p] for p in points)


def cross(a, b):
    return (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2],
            a[0]*b[1]-a[1]*b[0])


def geometry():
    assert set(G) == d.BOARD and all(G[G[p]] == p for p in d.BOARD)
    assert {image(line) for line in d.LINES} == set(d.LINES)
    assert image(O4) == O4 and image(MAIN_B) == {19, 120}
    assert image(MAIN_B) <= d.B and O4 <= d.C
    assert all(len(a & b) <= 1 for a, b in combinations(d.LINES, 2))
    directions = set()
    for line in d.LINES:
        a, b = xyz(min(line)), xyz(max(line))
        direction = tuple((v-u)//4 for u, v in zip(a, b))
        assert all(v in (-1, 0, 1) for v in direction) and any(direction)
        directions.add(direction)
    assert len(directions) == 13
    delta = tuple(v-u for u, v in zip(xyz(1), xyz(120)))
    assert delta == (4, 4, -1)
    checked = 0
    for a, b in combinations(directions, 2):
        normal = cross(a, b)
        assert any(normal) and max(map(abs, normal)) <= 2
        if sum(u*v for u, v in zip(normal, delta)) == 0:
            assert normal[2] == 0 and normal[0] == -normal[1] != 0
        checked += 1
    plane = frozenset(p for p in d.BOARD if xyz(p)[0] == xyz(p)[1])
    live = {line for line in d.LINES if line <= plane and not line & O4}
    assert live == {frozenset((0, 30, 60, 90, 120)),
                    frozenset((120, 121, 122, 123, 124))}
    target = image(plane)
    assert target == frozenset(p for p in d.BOARD if xyz(p)[0]+xyz(p)[2] == 4)
    target_live = {line for line in d.LINES if line <= target and not line & O4}
    assert target_live == {image(line) for line in live}
    assert target_live == {frozenset((24, 48, 72, 96, 120)),
                           frozenset((100, 105, 110, 115, 120))}
    assert not any(19 in line for line in target_live)
    return {'direction_pairs_checked': checked,
            'transported_fixed_X': sorted(image(MAIN_B)),
            'live_carriers_in_forced_plane': len(target_live),
            'three_historical_fours_require_at_least_X': 10,
            'maximum_total_outside_blocks': MAX_HISTORY,
            'maximum_additional_common_blocks': 1,
            'quiet_move_by': 'X9', 'counter_move_by': 'O9',
            'maximum_round': MAX_ROUND}


def history_fixture():
    """Exercise two actual fixed24 history blocks and the final counter timing."""
    from initial0_normal import strategy as s

    x7 = frozenset((19, 24, 44, 48, 69, 72, 120))
    assert s.position(x7) == x7 and d.holes(x7, d.C) == {96}
    first = s.outside_line(x7, d.C, 96)
    s.validate_history({'x': sorted(x7), 'o': sorted(d.C | {96}),
                        'blocks': 0, 'history': [first]})
    x8, o8 = x7 | {94}, d.C | {96, 119}
    assert d.holes(x8, d.C | {96}) == {119}
    second = s.outside_line(x8, d.C | {96}, 119)
    s.validate_history({'x': sorted(x8), 'o': sorted(o8),
                        'blocks': 1, 'history': [first, second]})
    moves = d.BOARD-x8-o8
    assert len(moves) == 109
    for p in moves:
        assert not d.won(x8 | {p}) and not d.holes(x8 | {p}, o8)
    xp = min(moves-{31, 93})
    x9, o9 = x8 | {xp}, o8 | {31}
    assert len(x9) == len(o9) == 9 and not d.holes(x9, o9)
    assert not d.won(o9) and d.won(o9 | {93})
    refusals = 0
    for p in d.BOARD-x9-o9:
        assert not d.won(x9 | {p})
        if p != 93:
            assert 93 not in x9 | {p} | o9 and d.won(o9 | {93})
            refusals += 1
        else:
            assert len(x9 | {93}) == 10 and len(o9) == 9
    assert refusals == 106
    return {'literal_history_blocks': 2, 'all_next_X9_moves_quiet': len(moves),
            'actual_counter_refusal_wins': refusals,
            'accepted_counter_awaits_actual_O10': True,
            'source_certificates_replayed_in_fixture': False}


def source_dependency():
    """Bind the unchanged archive and completed full source replay; read no shards."""
    from initial0_normal import sources

    raw = (HERE/'manifest.json').read_bytes()
    data = sources.parse_json(raw)
    assert data['complete'] is True and data['format'] == sources.FORMAT
    assert data['base_x'] == sorted(d.B) and data['base_o'] == sorted(d.C)
    assert data['maximum_round'] == MAX_ROUND
    assert (data['raw_positions'], data['winning_exclusions'],
            data['nonwinning_positions'], data['literal_collisions']) == (7160245, 120, 7160125, 393)
    assert data['archive'] == {'bytes': SOURCE_ARCHIVE_BYTES,
                               'sha256': SOURCE_ARCHIVE_SHA256,
                               'parts': list(sources.PARTS)}
    assert set(data['files']) == sources.FILES and set(data['members']) == sources.MEMBERS
    for name in sources.FILES-set(sources.PARTS):
        content = (HERE/name).read_bytes()
        assert data['files'][name] == {'bytes': len(content),
                                      'sha256': hashlib.sha256(content).hexdigest()}, name
    prior_raw = (HERE/'source_replay.json').read_bytes()
    assert hashlib.sha256(prior_raw).hexdigest() == SOURCE_PROOF_REPORT_SHA256
    prior = sources.parse_json(prior_raw)
    assert prior['complete'] and prior['complete_composition'] and prior['source_coverage_replayed']
    assert prior['sources']['source_coverage_replayed']
    assert prior['sources']['original_supports'] == 89786
    assert prior['sources']['fresh_table_hall_and_matchings'] == 13351949
    assert prior['geometry']['nonwinning_positions'] == 7160125
    for index, name in enumerate(sources.PARTS):
        expected_size = min(sources.PART_BYTES, SOURCE_ARCHIVE_BYTES-index*sources.PART_BYTES)
        assert data['files'][name]['bytes'] == expected_size
        assert data['files'][name]['sha256'] == prior['source_and_code_hashes']['initial0_normal/'+name]
    for name, (base, before, degree, total, wins, rows) in sources.FRAMES.items():
        assert data['sources'][name] == {'base_x': sorted(base), 'base_o': sorted(before),
                                        'degree': degree, 'total': total,
                                        'winning_exclusions': wins, 'supports': rows}
    return {'prior_full_source_replay': 'source_replay.json',
            'prior_full_source_replay_sha256': SOURCE_PROOF_REPORT_SHA256,
            'prior_full_source_matchings': 13351949,
            'unchanged_archive_sha256': SOURCE_ARCHIVE_SHA256,
            'source_coverage_replayed': False, 'archive_parts_read': False}


def verify():
    return {'bound_strengthening_verified': True, 'geometry': geometry(),
            'actual_history_fixture': history_fixture(),
            'source_dependency': source_dependency(),
            'full_source_replay_claimed': False, 'empty_board_solution_claimed': False}


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
