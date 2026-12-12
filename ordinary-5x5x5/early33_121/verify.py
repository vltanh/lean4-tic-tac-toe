"""Complete independent replay of the early-33 ordinary continuation."""
from argparse import ArgumentParser
import array
import gzip
import hashlib
import json
from math import comb
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from bulk_verify.verify import load_table, require, unique_object, write_normalized
from early33_121 import domains as d
from early33_121 import strategy as strategy
from three_round import verify as v

EXPECTED = {
    'main': {'positions': 246905, 'direct': 246873, 'later_books': 32, 'supports': 5659},
    'midpoint_collision': {'positions': 6441, 'direct': 6441, 'later_books': 0, 'supports': 740},
    'endpoint_collision': {'positions': 113, 'direct': 113, 'later_books': 0, 'supports': 31},
}
ROUTING = {'x5': 117, 'x6_routes': [13338, 115, 2],
           'x7_routes': [1507194, 12995, 226]}


def read_json(path, compressed=False):
    opener = gzip.open if compressed else open
    with opener(path, 'rt') as source:
        return json.load(source, object_pairs_hook=unique_object)


def exercise_strategy():
    roots = six = 0
    representatives = {}
    for a in sorted(v.BOARD - d.BASE - d.O4):
        x = d.BASE | {a}
        q, node = strategy.start(x)
        require(q == d.five_choice(x), 'Incorrect fifth reply')
        roots += 1
        for b in sorted(v.BOARD - x - set(node['o'])):
            reply, child = strategy.advance(node, b)
            require(child['mode'] == 'await_x7', 'Incorrect sixth controller state')
            require(set(child['x']) == x | {b} and
                    set(child['o']) == set(node['o']) | {reply}, 'Incorrect actual sixth state')
            representatives.setdefault((child['frame'], child['motion']), child)
            six += 1
    require(roots == 117 and six == 13455 and len(representatives) == 5,
            'Incomplete adapter route coverage')
    for node in representatives.values():
        empty = sorted(v.BOARD - set(node['x']) - set(node['o']))
        for xp in (empty[0], empty[-1]):
            q, child = strategy.advance(node, xp)
            require(q in set(empty) - {xp} and child['mode'] in ('handoff', 'OWIN', 'late'),
                    'Incorrect seventh response')
    late_checks = 0
    for row in strategy.later_books().values():
        for kind in (0, 1):
            x, o = d.image(kind, row['x']), d.image(kind, row['o'])
            _, node = strategy.seven_reply(x, o, 'main', kind)
            require(node['mode'] == 'late', 'Expected a later response book')
            xp = min(v.BOARD - set(node['x']) - set(node['o']))
            q, child = strategy.advance(node, xp)
            require(child['mode'] in ('handoff', 'OWIN') and
                    q in v.BOARD - x - set(node['o']) - {xp}, 'Incorrect eighth response')
            late_checks += 1
    return {'fifth_roots': roots, 'sixth_histories': six,
            'route_types': len(representatives), 'later_adapter_checks': late_checks}


def verify(compiler='c++'):
    require(__debug__, 'Run Python with assertions enabled')
    require(shutil.which(compiler) is not None, 'A C++20 compiler is required')
    manifest = read_json(HERE / 'manifest.json')
    require(manifest['format'] == 'five-cube-early33-121-v1' and
            manifest['tables'] == EXPECTED and manifest['max_round'] == 8 and
            manifest['root_positions'] == 117 and manifest['histories'] == 1520415,
            'Incorrect manifest scope')
    expected_files = {name + suffix for name in d.FRAMES
                      for suffix in ('.json.gz', '.coverage.gz')} | {'main.late.json.gz'}
    require(set(manifest['files']) == expected_files, 'Unexpected proof files')
    for name, row in manifest['files'].items():
        raw = (HERE / name).read_bytes()
        require(len(raw) == row['bytes'] and hashlib.sha256(raw).hexdigest() == row['sha256'],
                'Proof input hash mismatch: ' + name)
    late = read_json(HERE / 'main.late.json.gz', True)
    require(isinstance(late, dict) and len(late) == 32, 'Wrong later-book count')
    report = {'tables': {}, 'ordinary_maximum_round': 8, 'empty_board_claim': False}
    with tempfile.TemporaryDirectory(prefix='five-cube-early33-121-') as temporary:
        directory = Path(temporary)
        checker = directory / 'check'
        subprocess.run([compiler, '-O3', '-std=c++20', '-DFIVECUBE_BULK_ALLOW_DEFERRED',
                        str(CASE / 'bulk_verify/check.cpp'), '-o', str(checker)], check=True)
        for name, (base, before, degree) in d.FRAMES.items():
            data, total = load_table(HERE / (name + '.json.gz'))
            require(data['base_x'] == sorted(base) and data['base_o'] == sorted(before) and
                    data['degree'] == degree and data['variables'] == sorted(v.BOARD - base - before),
                    'Wrong occupied-set domain: ' + name)
            expected = EXPECTED[name]
            require(total == expected['positions'] and data['covered'] == expected['direct'] and
                    len(data['supports']) == expected['supports'], 'Incorrect table counts')
            require(all(set(e) & before or len(set(e) & base) <= 1 for e in v.LINES),
                    'Fixed-base independence failed')
            # There are at most three variable X cells. Independence therefore
            # excludes every already-winning X set in all three tables.
            require(degree <= 3, 'The winning-exclusion argument needs at most three variables')
            with gzip.open(HERE / (name + '.coverage.gz'), 'rb') as source:
                raw = source.read()
            require(len(raw) == 4 * total, 'Incorrect coverage byte length')
            coverage = array.array('I'); coverage.frombytes(raw)
            if sys.byteorder != 'little':
                coverage.byteswap()
            deferred = {i for i, token in enumerate(coverage) if token == 0xfffffffe}
            require(len(deferred) == expected['later_books'], 'Wrong deferred domain')
            require(all(token == 0xfffffffe or 1 <= token <= len(data['supports'])
                        for token in coverage), 'Unresolved or falsely excluded position')
            if name == 'main':
                require(set(late) == {str(i) for i in deferred}, 'Later books do not bind exact sentinels')
                rank = {p: i for i, p in enumerate(data['variables'])}
                for index in sorted(deferred):
                    row = late[str(index)]
                    points = row['variables']
                    require(isinstance(points, list) and points == sorted(set(points)) and
                            len(points) == 3 and set(points) <= set(rank), 'Malformed book variables')
                    require(sum(comb(rank[p], k) for k, p in enumerate(points, 1)) == index,
                            'Wrong book colex index')
                    x, q = base | set(points), row['reply']
                    require(row['index'] == index and row['x'] == sorted(x) and
                            row['o'] == sorted(before) and type(q) is int and q in v.BOARD - x - before,
                            'Wrong actual later-book parent')
                    holes = {next(iter(set(e) - x)) for e in v.LINES
                             if not set(e) & before and len(set(e) & x) == 4}
                    require(holes == {q}, 'The ordinary seventh reply must block the actual four')
                    node = row['certificate']
                    require(row['unknown'] == [] and node['unknown'] == [] and
                            len(node['book']) == 111, 'Incomplete eighth-round book')
                    require(all(cert == 'OWIN' or isinstance(cert, list)
                                for _, cert in node['book'].values()), 'Only direct O8 leaves are allowed')
                    v.verify_node(node, (set(x), set(before) | {q}))
            normalized, packed = directory / 'table.txt', directory / 'coverage.bin'
            write_normalized(data, normalized); packed.write_bytes(raw)
            subprocess.run([str(checker), str(normalized), str(packed), '--audit-hall'], check=True)
            report['tables'][name] = expected
        routing = directory / 'routing'
        subprocess.run([compiler, '-std=c++20', '-O3', str(HERE / 'routing.cpp'),
                        '-o', str(routing)], check=True)
        output = subprocess.check_output([str(routing)], text=True)
        result = json.loads(output.splitlines()[-1])
        require(result == ROUTING, 'Incorrect exhaustive ordinary routing')
        print(output, end='', flush=True)
        report['routing'] = result
    report['adapter'] = exercise_strategy()
    print('VERIFIED all 117 early-33 roots and 1,520,415 fifth/sixth/seventh-move '
          'histories; 253,427 direct handoffs and 32 complete later books '
          'with 3,552 replies. Permanent defense by O8.', flush=True)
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
    if not __debug__:
        raise SystemExit('Run the verifier with assertions enabled')
    main()
