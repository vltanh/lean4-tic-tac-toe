"""Exact finite source tables; completed receipts gate the public interface."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
sys.path.insert(0, str(ROOT))
from exploration.recovered_second_frontier001.root_earlier_fours001.literal123 import geometry as d
from exploration.recovered_second_frontier001.root_global_guards001.source_proof import source as shared

BOARD, FRAMES = d.BOARD, d.FRAMES
runtime, v, response = shared.runtime, shared.v, shared.response
meta, read, encoded, cells, flat = shared.meta, shared.read, shared.encoded, shared.cells, shared.flat
pure, pure_step = shared.pure, shared.pure_step
FORMAT = 'LITERAL-FORCED123-H7-ORIGINALS-V1'
VERIFIED = 'LITERAL-FORCED123-H7-COMPLETE-V1'
assert set(d.g.LINES) == set(shared.LINES) == set(map(frozenset, v.LINES))


class MissingSourceContract(RuntimeError):
    pass


def input_pins():
    pins = shared.inputs()
    paths = {HERE/n for n in ('__init__.py','source.py','verify.py','originals.json')}
    paths |= {Path(d.__file__).resolve(), d.HERE/'geometry001.json', Path(d.g.__file__).resolve(),
              d.g.HERE/'earlier_fours.json'}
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


def source_data():
    data = read(HERE/'originals.json')
    assert set(data) == {'format','frames'} and data['format'] == FORMAT
    assert set(data['frames']) == set(FRAMES)
    for name, (base,before,degree,total) in FRAMES.items():
        frame = data['frames'][name]
        assert set(frame) == {'base_x','before_o6','degree','positions','rows','index_to_row'}
        assert frame['base_x'] == sorted(base) and frame['before_o6'] == sorted(before)
        assert frame['degree'] == degree and frame['positions'] == total
        assert isinstance(frame['rows'],list) and frame['rows']
        assert len(frame['index_to_row']) == total
        assert all(type(i) is int and 0 <= i < len(frame['rows']) for i in frame['index_to_row'])
        assert set(frame['index_to_row']) == set(range(len(frame['rows'])))
        keys = set()
        for row in frame['rows']:
            assert isinstance(row,list) and len(row) == 2
            q, cert = row
            assert type(q) is int and q in BOARD-base-before
            flat(cert)
            key = (q,cert[0],*cert[1])
            assert key not in keys
            keys.add(key)
    return data


def completed_receipt():
    path = HERE/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The complete literal forced123 H7 source receipt is missing')
    report = read(path)
    assert report['format'] == VERIFIED and report['complete_both_H7_sources'] is True
    assert report['positions'] == {'main':6441,'intercept4':113}
    assert report['fresh_actual_root_certificates'] == 6554 and report['max_reply_remaining'] == 0
    assert report['geometry'] == read(d.HERE/'geometry001.json')
    data = source_data()
    assert report['original_rows'] == {n:len(f['rows']) for n,f in data['frames'].items()}
    for key in ('fresh_exact_geometry','all_loaded_repository_python_inputs_bound',
                'runtime_restored_after_normal_and_nested_exception','no_virtual_OWIN','full_board_DRAW_only'):
        assert report[key] is True
    assert len(report['fullplays']) == 4
    assert all(p['terminal']=='DRAW' and p['turns']==56 and p['final_X']==63 and p['final_O']==62
               for p in report['fullplays'])
    assert report['virtual_O_win_continuations'] > 0
    assert report['complete_ordinary_fifth_claimed'] is False and report['empty_board_claimed'] is False
    assert report['proof_inputs'] == input_pins()
    return report


def proof_inputs():
    completed_receipt()
    return {**input_pins(),str((HERE/'verified.json').relative_to(ROOT)):meta(HERE/'verified.json')}


class _SourceBoundFamily:
    """Private unreceipted table reader for the independent cold verifier."""
    def __init__(self, name):
        assert name in FRAMES
        self.name = name
        self.BASE, self.BEFORE, self.degree, self.total = FRAMES[name]
        self.frame = source_data()['frames'][name]
        self.variables = sorted(BOARD-self.BASE-self.BEFORE)
        self.rank = {p:i for i,p in enumerate(self.variables)}
        self._pins = input_pins()
        self.pin_check()

    def pin_check(self):
        assert all(meta(ROOT/n) == pin for n,pin in self._pins.items())

    def proof_inputs(self):
        return dict(self._pins)

    def close(self):
        self.pin_check()

    def index(self, raw):
        x = cells(raw)
        assert len(x)==7 and self.BASE<=x and not x&self.BEFORE
        ranks = sorted(self.rank[p] for p in x-self.BASE)
        assert len(ranks) == self.degree
        index = ranks[0] if self.degree==1 else ranks[0]+ranks[1]*(ranks[1]-1)//2
        assert 0 <= index < self.total
        return x,index

    def reply(self, x7):
        x,index = self.index(x7)
        q,cert = self.frame['rows'][self.frame['index_to_row'][index]]
        assert q in BOARD-x-self.BEFORE and not d.g.won(x)
        v.check_cert(set(x),set(self.BEFORE | {q}),cert)
        return q,pure(x,self.BEFORE | {q},cert)

    def step(self, node, xp):
        return pure_step(node,xp)


class Family(_SourceBoundFamily):
    def __init__(self, name):
        self.receipt = completed_receipt()
        super().__init__(name)
        self._pins[str((HERE/'verified.json').relative_to(ROOT))] = meta(HERE/'verified.json')
        self.pin_check()
