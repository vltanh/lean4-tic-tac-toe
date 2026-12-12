"""Receipt-gated replies for literal eight-X/seven-O interception boards."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0, str(ROOT))
from exploration.recovered_second_frontier001.root_global_guards001.source_proof import source as shared
from exploration.recovered_second_frontier001.components.generic_prefix001 import normal_geometry as g

BOARD, BASE, BEFORE = g.BOARD, g.DOUBLE_BASE, g.BEFORE_O6
runtime, v, response = shared.runtime, shared.v, shared.response
meta, read, encoded, cells, flat = shared.meta, shared.read, shared.encoded, shared.cells, shared.flat
pure, pure_step = shared.pure, shared.pure_step
assert set(g.LINES) == set(shared.LINES) == set(map(frozenset, v.LINES))
FORMAT = 'COMMON-NORMAL-270-H8-PURE-ORIGINALS-V1'
VERIFIED = 'COMMON-NORMAL-270-H8-PURE-COMPLETE-V1'


class MissingSourceContract(RuntimeError):
    pass


def inputs():
    pins = shared.inputs()
    paths = {HERE/n for n in ('__init__.py', 'source.py', 'verify.py', 'originals.json')}
    paths |= {Path(g.__file__).resolve(), g.HERE/'normal_guards270.json'}
    for p in tuple(paths):
        for parent in p.parents:
            if parent == ROOT:
                break
            if (parent/'__init__.py').is_file():
                paths.add(parent/'__init__.py')
    for p in paths:
        name, pin = str(p.relative_to(ROOT)), meta(p)
        assert name not in pins or pins[name] == pin
        pins[name] = pin
    return dict(sorted(pins.items()))


def originals():
    data = read(HERE/'originals.json')
    assert set(data) == {'format', 'base_x', 'fixed_before_o6', 'rows'}
    assert data['format'] == FORMAT and data['base_x'] == sorted(BASE)
    assert data['fixed_before_o6'] == sorted(BEFORE) and len(data['rows']) == 270
    geometry = read(g.HERE/'normal_guards270.json')
    assert geometry['remaining_H8_guards'] == 270 and geometry['geometry_only'] is True
    result = {}
    for i, (row, target) in enumerate(zip(data['rows'], geometry['entries'])):
        assert set(row) == {'index', 'x8', 'before_o7', 'reply', 'certificate'}
        assert type(row['index']) is int and row['index'] == target['index'] == i
        x, before = cells(row['x8']), cells(row['before_o7'])
        assert row['x8'] == target['x8'] == sorted(x)
        assert row['before_o7'] == target['before_o7'] == sorted(before)
        assert len(x) == 8 and len(before) == 7 and BASE <= x and BEFORE < before
        assert not x & before and not g.won(x) and not g.holes(x, before)
        q = row['reply']
        assert type(q) is int and q in BOARD-x-before
        flat(row['certificate'])
        assert (x, before) not in result
        result[x, before] = (q, row['certificate'])
    assert len(result) == 270
    return result


def completed_receipt():
    path = HERE/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The exact 270-intercept cold source receipt is missing')
    report = read(path)
    assert report['format'] == VERIFIED and report['complete_exact_interception_source'] is True
    assert report['guard_count'] == report['fresh_actual_root_certificates'] == 270
    assert report['max_reply_remaining'] == 0 and report['ordered_predecessor_bindings'] == 540
    assert report['geometry'] == read(g.HERE/'normal_guards270.json')
    for key in ('fresh_exact_geometry', 'all_loaded_repository_python_inputs_bound',
                'runtime_restored_after_normal_and_nested_exception', 'full_board_DRAW_only',
                'no_virtual_OWIN'):
        assert report[key] is True
    assert len(report['fullplays']) == 4
    assert all(p['terminal'] == 'DRAW' and p['turns'] == 55 and
               p['final_X'] == 63 and p['final_O'] == 62 for p in report['fullplays'])
    assert report['virtual_O_win_continuations'] > 0
    assert report['whole_normal_family_claimed'] is False and report['whole_second_claimed'] is False
    assert report['proof_inputs'] == inputs()
    return report


def proof_inputs():
    completed_receipt()
    return {**inputs(), str((HERE/'verified.json').relative_to(ROOT)): meta(HERE/'verified.json')}


class _SourceBoundFamily:
    """Private unreceipted constructor used by the cold gate."""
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

    def reply(self, x8, before_o7):
        x, before = cells(x8), cells(before_o7)
        assert (x, before) in self.rows
        q, cert = self.rows[x, before]
        v.check_cert(set(x), set(before | {q}), cert)
        return q, pure(x, before | {q}, cert)

    def step(self, node, xp):
        return pure_step(node, xp)


class Family(_SourceBoundFamily):
    def __init__(self):
        self.receipt = completed_receipt()
        super().__init__()
        self._pins[str((HERE/'verified.json').relative_to(ROOT))] = meta(HERE/'verified.json')
        self.pin_check()
