"""Exact ordinary adapters for 145 earlier owned-124 fifth entries.

Earlier complete source theorems are explicit premises. The local verifier
checks new entry maps and interfaces, not their archives or other fifths.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
import gc
from importlib import import_module
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.path[:0] = [str(CASE), str(CASE/'strategy_extensions')]
from second0_openings import domains as d
import threat_closure_replay as replay

BOARD = d.BOARD
BASE = frozenset((1, 120, 124))
BEFORE = frozenset((0, 33, 62, 91))
UNIFORM = BASE | {4}
UNIFORM_O5 = BEFORE | {20}
FORMAT = 'OWNED124-KNOWN-ENTRIES-VERIFIED-V1'
MODULES = {
    'uniform_endpoint_exception': 'uniform_endpoint_exception',
    'normal_owned124_forced': 'normal_owned124_forced',
    'normal_owned124_outer': 'normal_owned124_outer',
    'normal_owned124_fibers': 'normal_owned124_fibers.strategy',
    'normal_owned124_pair24': 'normal_owned124_pair24.strategy',
    'normal_owned124_double': 'normal_owned124_double.strategy',
    'complete_fourth_entry': 'fourth_24_45.strategy',
    'threat_closure_quiet_setup': 'threat_closure_quiet_setup',
    'two_round_121.normal_x5': 'two_round_121.strategy',
}


def proof_inputs():
    record = d.read(HERE/'premises.json')
    assert record['format'] == 'OWNED124-KNOWN-ENTRY-PREMISES-V1'
    assert record['earlier_completed_theorems_are_explicit_premises'] is True
    assert record['source_archives_replayed'] is False
    assert record['whole_owned124_family_proved'] is False
    result = dict(record['proof_inputs'])
    for relative, pin in result.items():
        path = (ROOT/relative).resolve()
        assert path.is_relative_to(ROOT) and d.meta(path) == pin, relative
    for name in ('__init__.py', 'source.py', 'verify.py', 'prepare_premises.py',
                 'premises.json', 'README.md'):
        path = HERE/name
        result[str(path.relative_to(ROOT))] = d.meta(path)
    for relative in tuple(result):
        for parent in (ROOT/relative).parents:
            if parent == ROOT:
                break
            path = parent/'__init__.py'
            if path.is_file():
                result[str(path.relative_to(ROOT))] = d.meta(path)
    return dict(sorted(result.items()))


def shape(node):
    assert isinstance(node, dict)
    x, o = d.cells(node['x']), d.cells(node['o'])
    assert node['x'] == sorted(x) and node['o'] == sorted(o)
    assert not x & o and not d.won(x)
    kind, q = node['kind'], node['reply']
    if kind == 'DRAW':
        assert q is None and x | o == BOARD and len(x) == 63 and len(o) == 62
        assert not d.won(o)
    else:
        assert len(x) == len(o) and type(q) is int and q in o
        assert (kind == 'OWIN') == d.won(o)
        assert kind in ('known_entry', 'OWIN')
    return x, o


class SourceBoundFamily:
    """Verifier-only entry binding; public consumers must use Family."""

    def __init__(self):
        self.inputs = proof_inputs()
        self.modules = {name: import_module(path) for name, path in MODULES.items()}
        self.motions = d.all_motions()
        self.inverses = tuple(tuple(m.index(p) for p in BOARD) for m in self.motions)
        assert self.motions[0] == tuple(range(125))
        for motion in self.motions:
            assert set(motion) == BOARD
            assert {frozenset(motion[p] for p in line) for line in d.lines()} == d.lines()
        inventory = d.read(HERE.parent/'inventory.json')
        assert inventory['unique_covered_target_roots'] == 145
        self.entries = {}
        for key, alternatives in inventory['covered_roots'].items():
            x = frozenset(map(int, key.split(',')))
            assert len(x) == 5 and BASE <= x and not x & BEFORE and not d.won(x)
            row = alternatives[0]
            if row['source'] == 'complete_fourth_entry':
                row, = [r for r in alternatives if r['motion'] == 0]
                assert row['provider']['entry_record']['source'] == 'fourth_24_45'
                assert d.cells(row['source_x4']) == x - {124}
                assert d.cells(row['source_o4']) == BEFORE
            name = row['source']
            assert name in self.modules
            motion = self.motions[row.get('motion', 0)]
            sx = d.cells(row['source_x4']) | {124} if name == 'complete_fourth_entry' else d.cells(row['source_x5'])
            assert frozenset(motion[p] for p in sx) == x
            so = d.cells(row.get('source_before_o4', row.get('source_o4', sorted(BEFORE))))
            if name == 'two_round_121.normal_x5':
                assert frozenset(motion[p] for p in so | {row['source_O5']}) == BEFORE | {row['actual_O5']}
            else:
                assert frozenset(motion[p] for p in so) == BEFORE
            self.entries[x] = row
        assert len(self.entries) == 145
        self._active_name = None
        self._active_family = None
        self._uniform = None
        self.calls = {}
        self.pin_check()

    def _count(self, name):
        self.calls[name] = self.calls.get(name, 0) + 1

    def _family(self, name):
        if name == 'uniform_endpoint_exception':
            if self._uniform is None:
                self._uniform = self.modules[name].Family()
            return self._uniform
        assert name != 'two_round_121.normal_x5'
        if self._active_name != name:
            self._active_family = None
            gc.collect()
            self._active_family = self.modules[name].Family()
            self._active_name = name
        return self._active_family

    def pin_check(self):
        assert all(d.meta(ROOT/name) == pin for name, pin in self.inputs.items())

    def proof_inputs(self):
        self.pin_check()
        return dict(self.inputs)

    def _wrap(self, name, orientation, q, child):
        assert name in self.modules and type(orientation) is int
        motion = self.motions[orientation]
        x, o = d.cells(child['x']), d.cells(child['o'])
        assert not x & o and not d.won(x)
        physical_x = frozenset(motion[p] for p in x)
        physical_o = frozenset(motion[p] for p in o)
        kind = child.get('kind', child.get('mode'))
        assert kind is not None
        if kind == 'DRAW':
            assert q is None and x | o == BOARD and not d.won(o)
            result_kind = 'DRAW'
        else:
            assert len(x) == len(o) and type(q) is int and q in o
            if kind == 'OWIN':
                assert d.won(o)
            result_kind = 'OWIN' if d.won(o) else 'known_entry'
        # Retain the source state, including its historical reply fields.
        result = {'kind': result_kind, 'reply': None if q is None else motion[q],
                  'x': sorted(physical_x), 'o': sorted(physical_o),
                  'source': name, 'motion': orientation, 'child': child}
        shape(result)
        return result

    def start(self, raw):
        x = d.cells(raw)
        assert x in self.entries
        row = self.entries[x]
        name, orientation = row['source'], row.get('motion', 0)
        module = self.modules[name]
        sx = d.cells(row['source_x4']) | {124} if name == 'complete_fourth_entry' else d.cells(row['source_x5'])
        if name == 'uniform_endpoint_exception':
            a, = sx - UNIFORM
            child = module.initial(a)
            q = child['reply']
        elif name == 'complete_fourth_entry':
            fourth = module.start(sx - {124})
            assert d.cells(fourth['o']) == BEFORE and fourth['reply'] == 0
            child = module.advance(fourth, 124, self._family(name))
            q = child['reply']
        elif name == 'threat_closure_quiet_setup':
            assert orientation == 0 and row['entry'] == 'all_115_actual_X6_source_entries'
            q = 4
            child = {'mode': 'sixth', 'x': sorted(sx), 'o': sorted(BEFORE | {q})}
            assert frozenset(child['o']) == module.O5
        elif name == 'two_round_121.normal_x5':
            child = module.start()
            for xp in (30, 91, 93):
                q, child = module.advance(child, xp)
            assert child == row['source_node'] and q == row['source_O5'] == 33
            # This is equality of the post-O5 occupied sets. The actual
            # fifth reply is 4, already played earlier in the source order.
            q = self.inverses[orientation][row['actual_O5']]
        else:
            child = self._family(name).start(sx)
            q = child['reply']
        result = self._wrap(name, orientation, q, child)
        assert d.cells(result['x']) == x and d.cells(result['o']) == BEFORE | {result['reply']}
        assert result['reply'] in BOARD - x - BEFORE
        self._count('start:' + name)
        return result

    def advance(self, node, xp):
        x, o = shape(node)
        assert node['kind'] == 'known_entry'
        assert type(xp) is int and xp in BOARD - x - o
        xx = x | {xp}
        assert not d.won(xx)
        name, orientation, child = node['source'], node['motion'], node['child']
        assert name in self.modules
        motion, inverse = self.motions[orientation], self.inverses[orientation]
        assert frozenset(motion[p] for p in d.cells(child['x'])) == x
        assert frozenset(motion[p] for p in d.cells(child['o'])) == o
        moved = inverse[xp]
        kind = child.get('kind', child.get('mode'))
        if kind in ('permanent', 'handoff', 'certificate'):
            policy = child if kind == 'permanent' else replay.policy_from_certificate(
                child['x'], child['o'], child['certificate'])
            q, following = replay.policy_reply(policy, moved)
        elif name in ('uniform_endpoint_exception', 'complete_fourth_entry'):
            following = self.modules[name].advance(child, moved, self._family(name))
            q = following['reply']
        elif name == 'threat_closure_quiet_setup':
            q, following = self.modules[name].advance(child, moved, self._family(name))
        elif name == 'two_round_121.normal_x5':
            q, following = self.modules[name].advance(child, moved)
        else:
            following = self._family(name).advance(child, moved)
            q = following['reply']
        result = self._wrap(name, orientation, q, following)
        assert d.cells(result['x']) == xx
        if q is None:
            assert result['kind'] == 'DRAW' and d.cells(result['o']) == o
        else:
            assert result['reply'] in BOARD - xx - o
            assert d.cells(result['o']) == o | {result['reply']}
        self._count('advance:' + name)
        return result

    def uniform_sixth(self, raw):
        x = d.cells(raw)
        assert len(x) == 6 and UNIFORM <= x and not x & UNIFORM_O5
        assert not d.won(x)
        a, b = sorted(x - UNIFORM)
        module = self.modules['uniform_endpoint_exception']
        child = module.initial(a)
        assert child['reply'] == 20 and d.cells(child['o']) == UNIFORM_O5
        following = module.advance(child, b, self._family('uniform_endpoint_exception'))
        result = self._wrap('uniform_endpoint_exception', 0, following['reply'], following)
        assert d.cells(result['x']) == x
        assert result['reply'] in BOARD - x - UNIFORM_O5
        assert d.cells(result['o']) == UNIFORM_O5 | {result['reply']}
        self._count('uniform_sixth')
        return result


class Family(SourceBoundFamily):
    """Public ordinary source; rejects a missing or stale complete gate."""

    def __init__(self):
        super().__init__()
        receipt_path = HERE/'verified.json'
        receipt = d.read(receipt_path)
        assert receipt['format'] == FORMAT and receipt['complete'] is True
        assert receipt['whole_owned124_family_proved'] is False
        assert receipt['complete_fifth_entries'] == 145
        assert receipt['actual_X6_entry_bindings'] == 16675
        assert receipt['uniform_sixth_entries'] == 6670
        assert receipt['loaded_repository_python_inputs_bound'] is True
        assert receipt['proof_inputs'] == self.inputs
        self.inputs[str(receipt_path.relative_to(ROOT))] = d.meta(receipt_path)
