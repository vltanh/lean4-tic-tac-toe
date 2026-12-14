"""Complete permanent defense for the opposite four-anchor counter source.

The archive contains only literal slice supports and colex row-selection
instructions. Construction freshly checks every local game and every one of
the 246,905 actual-position matchings before exposing a source controller.
"""
if not __debug__:
    raise RuntimeError('Run this checker with assertions enabled.')

from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb
from pathlib import Path
import argparse
import gzip
import hashlib
import json
import struct
import subprocess
import tempfile
import time

from endpoint20_opposite_source import (
    BOARD, LINES, cells, won, xyz, prepare, plan, advance, defender,
    local_game, unique_object, reject_constant,
)

HERE = Path(__file__).resolve().parent
STEM = 'opposite_general_source'
FORMAT = 'five-cube-opposite-general-v1'
BASE_X = frozenset({1, 4, 31, 120})
BASE_O = frozenset({0, 33, 62, 91, 93, 124})
VARIABLES = tuple(sorted(BOARD-BASE_X-BASE_O))
RANK = {p: i for i, p in enumerate(VARIABLES)}
TOTAL = comb(115, 3)


def read_json(path, compressed=False, limit=16 << 20):
    opener = gzip.open if compressed else open
    with opener(path, 'rt', encoding='utf-8') as source:
        text = source.read(limit+1)
    assert len(text) <= limit
    return json.loads(text, object_pairs_hook=unique_object,
                      parse_constant=reject_constant)


def proof_inputs(directory=HERE):
    directory = Path(directory)
    paths = [Path(__file__), HERE/(STEM+'.cpp'),
             HERE/'endpoint20_opposite_source.py']
    paths += [directory/(STEM+suffix) for suffix in
              ('.manifest.json', '.json.gz', '.coverage.gz')]
    return {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}


def load(directory=HERE):
    directory = Path(directory)
    data_path = directory/(STEM+'.json.gz')
    coverage_path = directory/(STEM+'.coverage.gz')
    manifest = read_json(directory/(STEM+'.manifest.json'))
    assert set(manifest) == {'format', 'base_x', 'base_o', 'total', 'rows', 'files'}
    assert manifest['format'] == FORMAT
    assert manifest['base_x'] == sorted(BASE_X) and manifest['base_o'] == sorted(BASE_O)
    assert type(manifest['total']) is int and manifest['total'] == TOTAL
    assert set(manifest['files']) == {data_path.name, coverage_path.name}
    for path in (data_path, coverage_path):
        assert hashlib.sha256(path.read_bytes()).hexdigest() == manifest['files'][path.name]
    data = read_json(data_path, True)
    assert set(data) == {'format', 'base_x', 'base_o', 'rows'}
    assert data['format'] == FORMAT
    assert data['base_x'] == sorted(BASE_X) and data['base_o'] == sorted(BASE_O)
    rows = data['rows']
    assert isinstance(rows, list) and 0 < len(rows) <= 10000
    assert type(manifest['rows']) is int and len(rows) == manifest['rows']
    for row in rows:
        assert isinstance(row, list) and len(row) == 3
        q, axis, masks = row
        assert type(q) is int and q in BOARD-BASE_X-BASE_O
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(mask) is int and 0 <= mask < 1 << 25 for mask in masks)
    with gzip.open(coverage_path, 'rb') as source:
        coverage = source.read(4*TOTAL+1)
    assert len(coverage) == 4*TOTAL
    return rows, coverage, manifest


def position(raw):
    x = cells(raw, 7)
    assert BASE_X <= x and not x & BASE_O and not won(x)
    return x


def index(x):
    a, b, c = sorted(RANK[p] for p in x-BASE_X)
    return a+comb(b, 2)+comb(c, 3)


def native_input(rows):
    out = [f'OPPOSITE-GENERAL-V1 {len(rows)} {TOTAL}']
    out += [' '.join(map(str, [0, q, axis, *masks])) for q, axis, masks in rows]
    return '\n'.join(out)+'\n'


def fresh_domain_replay(rows, coverage, compiler='c++'):
    """Rebuild the 109 lines and match actual crossing pairs at every root."""
    with tempfile.TemporaryDirectory(prefix='fivecube-opposite-general-') as temporary:
        folder = Path(temporary)
        binary, normalized, tokens = folder/'check', folder/'rows.txt', folder/'coverage.bin'
        normalized.write_text(native_input(rows))
        tokens.write_bytes(coverage)
        subprocess.run([compiler, '-std=c++20', '-O2', str(HERE/(STEM+'.cpp')),
                        '-o', str(binary)], check=True, capture_output=True, text=True)
        result = subprocess.run([str(binary), str(normalized), str(tokens)],
                                check=True, capture_output=True, text=True)
        checked = json.loads(result.stdout, object_pairs_hook=unique_object)
    assert checked == {'actual_positions': TOTAL, 'forced_roots': 56,
                       'quiet_roots': TOTAL-56, 'slice_positions': TOTAL,
                       'literal_positions': 0, 'used_rows': len(rows)}
    return checked


class Family:
    """A source object exists only after the full independent finite replay."""
    def __init__(self, directory=HERE, *, compiler='c++'):
        before = proof_inputs(directory)
        rows, self.coverage, manifest = load(directory)
        assert len(VARIABLES) == 115 and TOTAL == 246905
        local_game.cache_clear()
        defender.cache_clear()
        self.prepared = tuple(prepare(row, BASE_X, BASE_O) for row in rows)
        self.rows = tuple(entry[0] for entry in self.prepared)
        assert len(set(self.rows)) == len(self.rows), 'Duplicate support allocation'
        self.fresh_local_games = local_game.cache_info().misses
        self.maximum_local_support = max(mask.bit_count() for _, _, masks in self.rows
                                         for mask in masks)
        self.domain_report = fresh_domain_replay(self.rows, self.coverage, compiler)
        assert proof_inputs(directory) == before, 'Proof input changed during replay'
        self.input_hashes = dict(before)

    def respond(self, raw):
        x = position(raw)
        token, = struct.unpack_from('<I', self.coverage, 4*index(x))
        assert 1 <= token <= len(self.prepared)
        result = plan(x, BASE_O, self.prepared[token-1])
        holes = {next(iter(line-x)) for line in LINES
                 if not line & BASE_O and len(line & x) == 4}
        assert not holes or holes == {result['reply']}
        return result


@lru_cache(maxsize=1)
def family():
    return Family()


def respond(x7):
    return family().respond(x7)


def geometry():
    assert len(LINES) == 109 and all(len(line) == 5 for line in LINES)
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    plane = frozenset(p for p in BOARD if xyz(p)[0] == xyz(p)[1])
    assert BASE_X | BASE_O <= plane
    assert all(line & BASE_O or len(line & plane) <= 1 for line in LINES)
    live = tuple(line for line in LINES if not line & BASE_O)
    assert len(live) == 68 and all(len(line & BASE_X) <= 1 for line in live)
    stars = tuple(line for line in live if line & BASE_X)
    assert len(stars) == 14
    assert Counter(next(iter(line & BASE_X)) for line in stars) == {1: 2, 4: 4, 31: 4, 120: 4}
    forced = {}
    for line in stars:
        for triple in combinations(sorted(line-BASE_X), 3):
            x = BASE_X | set(triple)
            h, = line-x
            assert not won(x) and x not in forced
            assert {next(iter(other-x)) for other in live if len(other & x) == 4} == {h}
            assert all(other & (BASE_O | {h}) or len(other & x) <= 2 for other in LINES)
            forced[x] = h
    assert len(forced) == 56
    # A quiet triple uses at least two of the three variable X marks. Two
    # such carriers share a variable X; linearity makes their empty tails
    # disjoint. Thus no quiet fork is possible anywhere in the full domain.
    return forced


def verify(directory=HERE, compiler='c++'):
    started = time.monotonic()
    forced = geometry()
    source = Family(directory, compiler=compiler)
    probes = list(sorted(forced, key=lambda x: tuple(sorted(x))))
    for triple in combinations(VARIABLES, 3):
        x = BASE_X | set(triple)
        if x not in forced:
            probes.append(x)
        if len(probes) == 68:
            break
    later = 0
    for x in probes:
        state = source.respond(x)
        assert cells(state['x']) == x and cells(state['o']) == BASE_O | {state['reply']}
        if x in forced:
            assert state['reply'] == forced[x]
        for xp in sorted(BOARD-x-cells(state['o']))[:2]:
            child = advance(state, xp)
            assert cells(child['x']) == x | {xp}
            assert cells(child['o']) == cells(state['o']) | {child['reply']}
            later += 1
    original = source.respond(probes[0])
    expected = json.dumps(original, sort_keys=True)
    original['components'][0][0].clear()
    assert json.dumps(source.respond(probes[0]), sort_keys=True) == expected
    return {'format': FORMAT, 'complete_source': True, **source.domain_report,
            'live_carriers': 68, 'fixed_point_stars': 14, 'quiet_forks': 0,
            'fresh_local_games': source.fresh_local_games,
            'maximum_local_support': source.maximum_local_support,
            'actual_source_probes': len(probes), 'actual_later_replies': later,
            'isolated_returned_policy_checks': 1, 'missing_roots': 0,
            'proof_inputs': source.input_hashes,
            'ordinary_prefix_claimed_here': False, 'empty_board_solution_claimed': False,
            'seconds': round(time.monotonic()-started, 3)}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--directory', type=Path, default=HERE)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    report = json.dumps(verify(args.directory, args.compiler), indent=2, sort_keys=True)+'\n'
    if args.report:
        args.report.write_text(report)
    print(report, end='')
