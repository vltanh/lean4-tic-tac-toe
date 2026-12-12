"""Normalize symbolic support domains and run a capped exact ZDD complement.

No four-subset enumeration is performed except the C++ small-graph self-test.
Every row is a set-containment condition and a list of Hall quotas. The ZDD
keeps precisely the nonwinning four-subsets not accepted by any processed row.
"""
from pathlib import Path
import argparse
import json
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT))
from four_round.verify import BOARD, LINES


def prepare(a, domain_paths, output):
    base = {1, a, 93, 120}
    o = {0, 4, 31, 33, 62, 91, 124}
    variables = sorted(BOARD - base - o)
    rank = {p: i for i, p in enumerate(variables)}
    wins = [sorted(set(line) - base) for line in LINES
            if not set(line) & o and len(set(line) - base) <= 4]
    rows = [json.loads(line) for path in domain_paths
            for line in path.read_text().splitlines() if line.strip()]
    with output.open('w') as f:
        print('TRANSFER-ZDD-V1', len(variables), 4, len(wins), len(rows), file=f)
        print(*variables, file=f)
        for win in wins:
            print(len(win), *(rank[p] for p in win), file=f)
        for i, row in enumerate(rows):
            allowed = sorted(set(row['allowed']))
            cuts = row['cuts']
            print(i, len(allowed), len(cuts), *(rank[p] for p in allowed), file=f)
            for q, cells in cuts:
                print(q, len(cells), *(rank[p] for p in cells), file=f)
    return variables, rows, wins


def run(a=32, cap=2_000_000, extra_paths=(), report_path=None):
    exe = HERE / 'transfer_zdd_bin'
    subprocess.run(['c++', '-O3', '-std=c++20', str(HERE / 'transfer_zdd.cpp'),
                    '-o', str(exe)], check=True)
    subprocess.run([str(exe), '--selftest'], check=True)
    paths = [HERE / f'transfer_pool_{a}.jsonl', *map(Path, extra_paths)]
    normalized = HERE / f'transfer_zdd_{a}.txt'
    _, rows, wins = prepare(a, paths, normalized)
    result = subprocess.run([str(exe), str(normalized), str(cap)],
                            text=True, stdout=subprocess.PIPE)
    if result.returncode not in (0, 3):
        result.check_returncode()
    report = json.loads(result.stdout)
    base = {1, a, 93, 120}
    for witness in report['witnesses']:
        chosen = set(witness)
        assert len(chosen) == 4
        assert not any(set(win) <= chosen for win in wins)
        assert not any(chosen <= set(row['allowed']) and
                       all(len(chosen & set(cells)) <= q for q, cells in row['cuts'])
                       for row in rows[:report['processed']])
    report['a'] = a
    report['inputs'] = [path.name for path in paths]
    report['x8_witnesses'] = [sorted(base | set(w)) for w in report['witnesses']]
    output = Path(report_path) if report_path else HERE / f'transfer_zdd_{a}_result.json'
    output.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report), flush=True)
    return report


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('a', type=int, nargs='?', default=32)
    p.add_argument('--cap', type=int, default=2_000_000)
    p.add_argument('--extra', action='append', default=[])
    p.add_argument('--report', type=Path)
    args = p.parse_args()
    run(args.a, args.cap, args.extra, args.report)
