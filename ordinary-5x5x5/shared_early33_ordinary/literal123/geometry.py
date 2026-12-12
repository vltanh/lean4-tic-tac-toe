"""Geometry of the exceptional owned33 fifth with forced block123."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
from math import comb
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0, str(ROOT))
from shared_early33_ordinary.geometry import normal_geometry as g

BOARD = g.BOARD
BASE = frozenset((1,3,33,63,93))
BEFORE_O4 = frozenset((0,31,62,124))
O5 = BEFORE_O4 | {123}
FRAMES = {
    'main': (BASE, O5 | {4}, 2, 6441),
    'intercept4': (BASE | {4}, O5 | {120}, 1, 113),
}


def positions(name):
    base, before, degree, total = FRAMES[name]
    variables = sorted(BOARD-base-before)
    assert comb(len(variables), degree) == total
    if degree == 1:
        for i, p in enumerate(variables):
            yield i, base | {p}
    else:
        for j in range(1, len(variables)):
            for i in range(j):
                yield i+comb(j,2), base | {variables[i],variables[j]}


def build():
    assert len(BASE) == 5 and g.holes(BASE, BEFORE_O4) == {123}
    assert not g.won(BASE) and not g.holes(BASE, O5)
    source = g.HERE/'earlier_fours.json'
    earlier = json.loads(source.read_text())
    roots = [e for e in earlier['fifth_entries'] if e['x5'] == sorted(BASE)]
    assert len(roots) == 1 and roots[0]['forced_o5'] == 123 and roots[0]['after_o5'] == sorted(O5)
    frames = {}
    for name, (base, before, degree, total) in FRAMES.items():
        assert len(before) == 6 and not base & before
        assert max(len(e & base) for e in g.LINES if not e & before) <= 1
        rows = list(positions(name))
        assert len(rows) == total and [i for i,x in rows] == list(range(total))
        for i, x in rows:
            assert len(x) == 7 and not x & before and not g.won(x)
            assert not g.holes(x, before) and not g.fork(x, before)
        frames[name] = {'base_x': sorted(base), 'before_o6': sorted(before), 'degree': degree,
                        'raw_H7': total, 'wins': 0, 'current_fours': 0, 'quiet_forks': 0}
    entries = 0
    for xp in BOARD-BASE-O5:
        x6 = BASE | {xp}
        q, name = (120, 'intercept4') if xp == 4 else (4, 'main')
        assert q in BOARD-x6-O5 and not g.won(x6) and not g.holes(x6, O5)
        b, before, _, _ = FRAMES[name]
        assert b <= x6 and before == O5 | {q}
        for x7p in BOARD-x6-before:
            x7 = x6 | {x7p}
            assert b <= x7 and len(x7) == 7 and not g.won(x7)
            entries += 1
    assert entries == 12995
    return {'format': 'LITERAL-EARLY33-FORCED123-GEOMETRY-V1', 'geometry_only': True,
            'complete_ordinary_fifth_claimed': False, 'root_X5': sorted(BASE),
            'before_O4': sorted(BEFORE_O4), 'forced_O5': 123, 'after_O5': sorted(O5),
            'sixth_replies': {'X6=4': 120, 'otherwise': 4}, 'sixth_entries': 115,
            'ordered_seventh_bindings': entries, 'frames': frames,
            'proof_inputs': {str(p.relative_to(ROOT)): g.meta(p)
                             for p in (Path(__file__), Path(g.__file__), source)}}


if __name__ == '__main__':
    report = build()
    target = HERE/'geometry001.json'
    with target.open('xb') as stream:
        stream.write(g.encoded(report))
    print(json.dumps({'path': str(target.relative_to(ROOT)), **g.meta(target),
                      'frames': report['frames'], 'bindings': report['ordered_seventh_bindings']}))
