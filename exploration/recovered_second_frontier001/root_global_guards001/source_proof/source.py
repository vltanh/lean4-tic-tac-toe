"""Receipt-gated pure H7 replies for an exact finite set of actual boards."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.path[:0] = [str(ROOT), str(CASE), str(CASE/'strategy_extensions')]
from exploration.recovered_second_frontier001.components.generic_prefix001 import guards as g
from last4_early104_guards import runtime
proof, v, response = runtime.proof, runtime.proof.v, runtime.proof.response
BOARD, BASE, BEFORE, LINES = g.BOARD, g.BASE, g.BEFORE_O6, g.LINES
assert set(LINES) == set(map(frozenset, v.LINES))
FORMAT = 'COMMON-LEFT-72-H7-PURE-ORIGINALS-V1'
VERIFIED = 'COMMON-LEFT-72-H7-PURE-COMPLETE-V1'


class MissingSourceContract(RuntimeError):
    pass


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(',', ':'), allow_nan=False)+'\n').encode()


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 4 << 20
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=bad)


def cells(values):
    assert isinstance(values, (list, tuple, set, frozenset))
    assert all(type(p) is int and p in BOARD for p in values)
    result = frozenset(values)
    assert len(result) == len(values)
    return result


def flat(cert):
    assert isinstance(cert, list) and len(cert) == 2
    assert type(cert[0]) is int and cert[0] in range(3)
    assert isinstance(cert[1], list) and len(cert[1]) == 5
    assert all(type(m) is int and 0 <= m < 1 << 25 for m in cert[1])


def inputs():
    paths = {HERE/n for n in ('__init__.py', 'source.py', 'verify.py', 'originals.json')}
    paths |= {Path(g.__file__).resolve(), g.HERE/'guards.json', Path(runtime.__file__).resolve(),
              Path(proof.__file__).resolve(), CASE/'last4_early104_guards/domains.py'}
    paths |= {CASE/n for n in proof.SHARED}
    for p in tuple(paths):
        for parent in p.parents:
            if parent == ROOT:
                break
            if (parent/'__init__.py').is_file():
                paths.add(parent/'__init__.py')
    return {str(p.relative_to(ROOT)): meta(p) for p in sorted(paths)}


def originals():
    data = read(HERE/'originals.json')
    assert set(data) == {'format', 'base_x', 'before_o6', 'rows'}
    assert data['format'] == FORMAT and data['base_x'] == sorted(BASE)
    assert data['before_o6'] == sorted(BEFORE) and len(data['rows']) == 72
    geometry = read(g.HERE/'guards.json')
    assert geometry['ordinary_H7_guards'] == 72 and geometry['geometry_only'] is True
    result = {}
    for i, (row, target) in enumerate(zip(data['rows'], geometry['entries'])):
        assert set(row) == {'index', 'x7', 'reply', 'certificate'}
        assert type(row['index']) is int and row['index'] == target['index'] == i
        x = cells(row['x7'])
        assert row['x7'] == target['x7'] == sorted(x)
        assert len(x) == 7 and BASE <= x and not x & BEFORE and not g.won(x)
        q = row['reply']
        assert type(q) is int and q in BOARD-x-BEFORE
        holes = g.holes(x, BEFORE)
        assert len(holes) <= 1 and (not holes or holes == {q})
        flat(row['certificate'])
        assert x not in result
        result[x] = (q, row['certificate'])
    assert len(result) == 72
    return result


def completed_receipt():
    path = HERE/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The exact 72-guard cold source receipt is missing')
    report = read(path)
    assert report['format'] == VERIFIED and report['complete_exact_guard_source'] is True
    assert report['guard_count'] == report['fresh_actual_root_certificates'] == 72
    assert report['max_reply_remaining'] == 0 and report['forced_first_replies'] == 54
    assert report['geometry'] == read(g.HERE/'guards.json')
    for key in ('fresh_exact_geometry', 'all_loaded_repository_python_inputs_bound',
                'runtime_restored_after_normal_and_nested_exception', 'full_board_DRAW_only',
                'no_virtual_OWIN'):
        assert report[key] is True
    assert len(report['fullplays']) == 4
    assert all(p['terminal'] == 'DRAW' and p['turns'] == 56 and
               p['final_X'] == 63 and p['final_O'] == 62 for p in report['fullplays'])
    assert report['virtual_O_win_continuations'] > 0
    assert report['whole_normal_family_claimed'] is False and report['whole_second_claimed'] is False
    assert report['proof_inputs'] == inputs()
    return report


def pure(x, o, cert):
    flat(cert)
    return {'mode': 'pure', 'remaining': 0, 'x': sorted(x), 'o': sorted(o),
            'certificate': [cert[0], list(cert[1])]}


def pure_step(node, xp):
    assert set(node) == {'mode', 'remaining', 'x', 'o', 'certificate'}
    assert node['mode'] == 'pure' and node['remaining'] == 0
    x, o = cells(node['x']), cells(node['o'])
    assert len(x) == len(o) and not x & o and not g.won(x)
    assert type(xp) is int and xp in BOARD-x-o
    flat(node['certificate'])
    xx = x | {xp}
    assert not g.won(xx)
    q, cert = response.defensive_response(xx, o, xp, node['certificate'])
    if q is None:
        assert cert == 'DRAW' and xx | o == BOARD and len(xx) == 63 and len(o) == 62
        return None, {'mode': 'DRAW', 'remaining': 0, 'x': sorted(xx), 'o': sorted(o)}
    assert type(q) is int and q in BOARD-xx-o
    holes = g.holes(xx, o)
    assert len(holes) <= 1 and (not holes or holes == {q})
    return q, pure(xx, o | {q}, cert)


class _SourceBoundFamily:
    """Private unreceipted constructor, used only by the cold gate."""
    def __init__(self):
        self.rows = originals()
        self._pins = inputs()
        self.pin_check()

    def pin_check(self):
        assert all(meta(ROOT/name) == pin for name, pin in self._pins.items())

    def proof_inputs(self):
        return dict(self._pins)

    def close(self):
        self.pin_check()

    def reply(self, x7):
        x = cells(x7)
        assert x in self.rows
        q, cert = self.rows[x]
        v.check_cert(set(x), set(BEFORE | {q}), cert)
        return q, pure(x, BEFORE | {q}, cert)

    def step(self, node, xp):
        return pure_step(node, xp)


class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt = completed_receipt()
        super().__init__()
        self._pins[str((HERE/'verified.json').relative_to(ROOT))] = meta(HERE/'verified.json')
        self.pin_check()
