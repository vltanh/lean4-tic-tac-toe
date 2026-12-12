"""Complete fresh replay; an uncovered member makes verification fail."""
from argparse import ArgumentParser
from itertools import combinations
import json
from pathlib import Path
import random
import resource
import shutil
import subprocess
import sys
import tempfile
import time

if not __debug__:
    raise RuntimeError('Run the independent verifier with assertions enabled.')

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from normal_companion import proof as p


def check_interface(pool, doubles):
    from normal_companion.strategy import CompanionFamily
    family = CompanionFamily(pool)
    variables = p.BOARD-p.B-p.O
    cases = []
    # Reconstruct forced replies independently of the mask catalog.
    for line in p.LINES:
        if line & p.O or len(line & p.B) != 1:
            continue
        h = min(line-p.B)
        fixed = p.B | (line-{h})
        for extra in combinations(sorted(variables-fixed-{h}), 2):
            x = fixed | set(extra)
            if not p.v.won(x) and p.holes(x) == {h}:
                cases.append((x, h))
                break
        if len(cases) == 4:
            break
    p.require(len(cases) == 4, 'Missing forced-reply interface cases')
    # A quiet fork requires guarding the common empty cell or one arm.
    fork_case = None
    live = [line for line in p.LINES if not line & p.O]
    for a, b in combinations(live, 2):
        common = (a & b)-p.B
        if len(common) != 1:
            continue
        fork, = common
        for aa in combinations(sorted(a-p.B-{fork}), 3-len(a & p.B)):
            for bb in combinations(sorted(b-p.B-{fork}), 3-len(b & p.B)):
                extra = set(aa) | set(bb)
                if len(extra) > 5:
                    continue
                fillers = sorted(variables-extra-{fork})[:5-len(extra)]
                x = p.B | extra | set(fillers)
                if len(x) == 8 and not p.v.won(x) and not p.holes(x) \
                        and len(p.holes(x | {fork})) > 1:
                    fork_case = x
                    break
            if fork_case is not None:
                break
        if fork_case is not None:
            break
    p.require(fork_case is not None, 'Missing quiet-fork interface case')
    cases.append((fork_case, None))
    rng = random.Random(393120)
    while len(cases) < 16:
        x = p.B | frozenset(rng.sample(sorted(variables), 5))
        if not p.v.won(x) and len(p.holes(x)) <= 1:
            cases.append((x, None))
    with p.bounded_games():
        for x, required in cases:
            q, certificate = family.find(x, required)
            p.require(q in p.BOARD-x-p.O, 'Occupied actual reply')
            p.require(required is None or q == required, 'Missed forced block')
            p.v.check_cert(set(x), set(p.O) | {q}, certificate)
        for x in doubles:
            try:
                family.find(x)
            except ValueError:
                pass
            else:
                raise ValueError('The adapter accepted an excluded double four')
    return {'actual_replies': len(cases), 'rejected_double_fours': len(doubles)}


def verify(*, compiler='c++', report=None):
    p.require(__debug__, 'Run Python with assertions enabled')
    p.require(shutil.which(compiler) is not None, 'A C++20 compiler is required')
    previous_limit = resource.getrlimit(resource.RLIMIT_AS)
    soft, hard = previous_limit
    limit = 512 << 20
    if soft != resource.RLIM_INFINITY:
        limit = min(limit, soft)
    if hard != resource.RLIM_INFINITY:
        limit = min(limit, hard)
    resource.setrlimit(resource.RLIMIT_AS, (limit, hard))
    started = time.monotonic()
    try:
        winning, doubles = p.exact_exclusions()
        with tempfile.TemporaryDirectory(prefix='five-cube-companion-') as directory:
            temporary = Path(directory)
            pool = temporary/'supports.bin'
            metadata = p.prepare_pool(pool)
            binary, output = temporary/'check', temporary/'native.json'
            subprocess.run([compiler, '-O3', '-std=c++20', str(p.HERE/'check.cpp'),
                            '-o', str(binary)], check=True)
            subprocess.run([str(binary), str(pool), str(output)], check=True)
            native = json.loads(output.read_text())
            p.require(native['complete'] is True and native['coverage_complete'] is True,
                      'Incomplete companion source')
            p.require(native['total'] == p.TOTAL and native['covered'] == p.TARGET
                      and native['target'] == p.TARGET and native['missing'] == 0,
                      'Wrong exact companion domain')
            p.require(native['winning_exclusions'] == len(winning) == 1164
                      and native['double_four_exclusions'] == len(doubles) == 18,
                      'Independent exclusion counts disagree')
            p.require(native['rows'] == metadata['rows'], 'Mask-pool count disagreement')
            interface = check_interface(pool, doubles)
        result = {'complete': True, 'base_x': sorted(p.B), 'base_o': sorted(p.O),
                  'degree': 5, 'maximum_round': 8, **metadata, **native,
                  'interface': interface, 'seconds': time.monotonic()-started}
        if report is not None:
            Path(report).write_text(json.dumps(result, indent=2)+'\n')
        print('VERIFIED COMPLETE COMPANION: 153474966 positions; 1164 genuine X wins'
              ' and 18 double fours excluded; permanent defense at O8.', flush=True)
        return result
    finally:
        resource.setrlimit(resource.RLIMIT_AS, previous_limit)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--compiler', default='c++')
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    verify(compiler=args.compiler, report=args.report)


if __name__ == '__main__':
    main()
