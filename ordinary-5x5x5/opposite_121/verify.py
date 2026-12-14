"""Independently replay the complete ordinary opposite-corner defense."""
from argparse import ArgumentParser
import gzip
import hashlib
import json
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from bulk_verify.verify import load_table, require, unique_object, write_normalized
from opposite_121 import domains as d
from opposite_121 import strategy as strategy
from three_round import verify as v

EXPECTED = {
    'endpoint33': {'positions': 6441, 'supports': 584},
    'endpoint91': {'positions': 6441, 'supports': 607},
}
ROUTING = {'x5': 117, 'x6': 13455, 'counter_wins': 13110,
           'endpoint91': 230, 'endpoint33': 115, 'x7': 38985}


def exercise_strategy():
    counts = {'x5': 0, 'x6': 0, 'counter_wins': 0, 'endpoint91': 0, 'endpoint33': 0}
    representatives = {}
    for a in sorted(v.BOARD - d.BASE - d.O4):
        x5 = d.BASE | {a}
        q, node = strategy.start(x5)
        require(q == d.five_choice(x5), 'Wrong actual fifth response')
        counts['x5'] += 1
        for b in sorted(v.BOARD - x5 - set(node['o'])):
            reply, child = strategy.advance(node, b)
            require(reply in v.BOARD - x5 - set(node['o']) - {b}, 'Illegal sixth reply')
            require(set(child['x']) == x5 | {b} and
                    set(child['o']) == set(node['o']) | {reply}, 'Wrong actual sixth state')
            counts['x6'] += 1
            if child['mode'] == 'OWIN':
                require(v.won(set(child['o'])), 'False ordinary win')
                counts['counter_wins'] += 1
            else:
                require(child['mode'] == 'await_x7', 'Wrong seventh continuation')
                counts[child['frame']] += 1
                representatives.setdefault((child['frame'], child['motion']), child)
    require(counts == {k: n for k, n in ROUTING.items() if k != 'x7'},
            'Incomplete adapter routing')
    require(len(representatives) == 4, 'Missing transformed table route')
    checks = 0
    for node in representatives.values():
        # The native census verifies every route; exercise every next move
        # in each distinct table/orientation implementation branch as well.
        for xp in sorted(v.BOARD - set(node['x']) - set(node['o'])):
            q, child = strategy.advance(node, xp)
            require(child['mode'] in ('handoff', 'OWIN') and
                    q in v.BOARD - set(node['x']) - set(node['o']) - {xp},
                    'Incorrect seventh response')
            checks += 1
    return {**counts, 'table_orientation_routes': 4, 'seventh_adapter_checks': checks}


def verify(compiler='c++'):
    require(__debug__, 'Run Python with assertions enabled')
    require(shutil.which(compiler) is not None, 'A C++20 compiler is required')
    with (HERE / 'manifest.json').open() as source:
        manifest = json.load(source, object_pairs_hook=unique_object)
    require(manifest['format'] == 'five-cube-opposite-121-v1' and
            manifest['tables'] == EXPECTED and manifest['max_round'] == 7 and
            manifest['root_x'] == sorted(d.BASE) and manifest['root_o'] == sorted(d.O4),
            'Incorrect proof scope')
    files = {name + suffix for name in d.FRAMES for suffix in ('.json.gz', '.coverage.gz')}
    require(set(manifest['files']) == files, 'Unexpected proof inputs')
    for name, row in manifest['files'].items():
        raw = (HERE / name).read_bytes()
        require(len(raw) == row['bytes'] and hashlib.sha256(raw).hexdigest() == row['sha256'],
                'Proof input hash mismatch: ' + name)
    report = {'tables': {}, 'ordinary_maximum_round': 7, 'empty_board_claim': False}
    with tempfile.TemporaryDirectory(prefix='five-cube-opposite-121-') as temporary:
        directory = Path(temporary)
        checker = directory / 'check'
        subprocess.run([compiler, '-O3', '-std=c++20', str(CASE / 'bulk_verify/check.cpp'),
                        '-o', str(checker)], check=True)
        for name, (base, before, degree) in d.FRAMES.items():
            data, total = load_table(HERE / (name + '.json.gz'))
            require(data['base_x'] == sorted(base) and data['base_o'] == sorted(before) and
                    data['degree'] == degree and data['variables'] == sorted(v.BOARD - base - before),
                    'Incorrect occupied-set domain')
            expected = EXPECTED[name]
            require(total == data['covered'] == expected['positions'] and
                    len(data['supports']) == expected['supports'], 'Wrong table counts')
            require(degree == 2 and all(set(e) & before or len(set(e) & base) <= 1
                                       for e in v.LINES), 'Fixed-base independence failed')
            with gzip.open(HERE / (name + '.coverage.gz'), 'rb') as source:
                raw = source.read()
            require(len(raw) == 4 * total, 'Wrong coverage byte length')
            tokens = struct.unpack('<' + str(total) + 'I', raw)
            require(all(1 <= token <= len(data['supports']) for token in tokens),
                    'Unresolved or falsely excluded position')
            normalized, packed = directory / 'table.txt', directory / 'coverage.bin'
            write_normalized(data, normalized); packed.write_bytes(raw)
            subprocess.run([str(checker), str(normalized), str(packed), '--audit-hall'], check=True)
            report['tables'][name] = expected
        routing = directory / 'routing'
        subprocess.run([compiler, '-O3', '-std=c++20', str(HERE / 'routing.cpp'),
                        '-o', str(routing)], check=True)
        result = json.loads(subprocess.check_output([str(routing)], text=True))
        require(result == ROUTING, 'Incorrect exhaustive opening routing')
        report['routing'] = result
        print(json.dumps(result), flush=True)
    report['adapter'] = exercise_strategy()
    print('VERIFIED the opposite-corner root: all 117 fifth X moves, 13,455 '
          'sixth-move histories, and 38,985 remaining seventh-move histories. '
          'All 12,882 table positions have direct permanent defenses. Bound O7.', flush=True)
    return report


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    report = verify(args.compiler)
    if args.report:
        args.report.write_text(json.dumps(report, indent=2) + '\n')


if __name__ == '__main__':
    main()
