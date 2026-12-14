"""Fresh complete replay of the conditional degree-five eighth-round family."""
from argparse import ArgumentParser
import json
from pathlib import Path
import resource
import random
import shutil
import subprocess
import sys
import tempfile
import time

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from normal_universal.proof import HERE, bounded_exact_games, prepare_pool, require, v


def check_interface(pool):
    from normal_universal.proof import B, BOARD, O
    from normal_universal.strategy import NormalFamily
    family = NormalFamily(pool)
    forced = frozenset((1, 6, 11, 16, 24, 93, 100, 120))
    fork = frozenset((1, 3, 8, 13, 43, 68, 93, 120))
    cases = [(forced, 21), (fork, None)]
    rng = random.Random(593120)
    variables = sorted(BOARD - B - O)
    while len(cases) < 12:
        x = B | frozenset(rng.sample(variables, 5))
        if not v.won(x):
            cases.append((x, None))
    original_defender = bounded_exact_games()
    try:
        for x, required in cases:
            q, certificate = family.find(x, required)
            require(q in BOARD - x - O, 'Interface returned an occupied reply')
            if required is not None:
                require(q == required, 'Interface missed the unique forced block')
            if x == fork:
                require(q in {18, 23, 118}, 'Interface failed to block the fork')
            v.check_cert(set(x), set(O) | {q}, certificate)
    finally:
        v.defender = original_defender
        v.local_setup.cache_clear()
        original_defender.cache_clear()
    print('CHECKED actual-position lookup on', len(cases),
          'positions, including a forced four and a fork.', flush=True)
    return len(cases)


def verify(*, compiler='c++', report=None):
    require(__debug__, 'Run Python with assertions enabled')
    require(shutil.which(compiler) is not None, 'A C++20 compiler is required')
    resource.setrlimit(resource.RLIMIT_AS, (512 << 20, 512 << 20))
    started = time.monotonic()
    with tempfile.TemporaryDirectory(prefix='five-cube-degree5-') as directory:
        temporary = Path(directory)
        pool, binary, result = (temporary / name for name in ('supports.bin', 'check', 'result.json'))
        original_defender = bounded_exact_games()
        try:
            metadata = prepare_pool(HERE / 'repairs.json.gz', pool)
        finally:
            v.defender = original_defender
            v.local_setup.cache_clear()
            original_defender.cache_clear()
        subprocess.run([compiler, '-std=c++20', '-O3', str(HERE / 'check.cpp'),
                        '-o', str(binary)], check=True)
        subprocess.run([str(binary), str(pool), str(result)], check=True)
        native = json.loads(result.read_text())
        require(native['complete'] is True, 'Incomplete universal family')
        require(native['total'] == 153476148 and native['winning_exclusions'] == 1164
                and native['covered_nonwinning'] == 153474984,
                'Wrong universal domain')
        require(native['rows'] == metadata['rows'], 'Pool row count disagreement')
        interface_checks = check_interface(pool)
    result = {'complete': True, 'base_x': [1, 93, 120],
              'base_o': [0, 4, 31, 33, 62, 91, 124], 'degree': 5,
              'maximum_round': 8, 'interface_checks': interface_checks, **metadata, **native,
              'seconds': time.monotonic() - started}
    if report is not None:
        Path(report).write_text(json.dumps(result, indent=2) + '\n')
    print('VERIFIED COMPLETE DEGREE-FIVE FAMILY: 153474984 nonwinning positions;',
          '1164 exact X-winning exclusions; permanent defense at O8.', flush=True)
    return result


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(compiler=args.compiler, report=args.report)


if __name__ == '__main__':
    main()
