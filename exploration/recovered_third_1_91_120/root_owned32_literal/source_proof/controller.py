"""Ordinary owned32 fifth using completed pure LocalBooks and a real counter."""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import re
if __package__:
    from . import source as s
else:
    import source as s
from last4_controller import counter
d = s.d
HERE,ROOT,CASE,BOARD = d.HERE,d.ROOT,d.CASE,d.BOARD
X5,O4,D,R = d.X5,d.O4,d.D,d.R
VERIFIED = 'OWN32-ORDINARY-CONTROLLER-VERIFIED-V1'


def code_inputs():
    paths = {HERE/'controller.py',HERE/'controller_verify.py',Path(counter.__file__),
             CASE/'FiveCube/CounterDefenseGeneral.lean',CASE/'FiveCube/CounterDefense.lean'}
    # Pin the complete workspace import closure. The concrete external
    # certificates are not asserted to be Lean data proofs.
    pending = [CASE/'FiveCube/CounterDefenseGeneral.lean'];seen = set()
    while pending:
        path = pending.pop()
        if path in seen:
            continue
        assert path.is_file();seen.add(path)
        for module in re.findall(r'^import\s+(\S+)\s*$',path.read_text(),re.M):
            rel = Path(*module.split('.')).with_suffix('.lean')
            target = next((p for p in (CASE/rel,ROOT/rel) if p.is_file()),None)
            if target is not None:
                pending.append(target)
    paths |= seen|{CASE/'lean-toolchain'}
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/'__init__.py'
            if initializer.is_file():
                paths.add(initializer)
    return {str(path.relative_to(ROOT)):s.meta(path) for path in sorted(paths)}


def input_pins(root=None):
    return dict(sorted({**code_inputs(),**s.proof_inputs(root)}.items()))


def completed_receipt(root=None):
    path = s.folder(root)/'controller_verified.json'
    if not path.is_file():
        raise s.MissingSourceContract('The owned32 ordinary controller receipt is missing.')
    report = s.read(path)
    assert report['format'] == VERIFIED and report['complete_fifth'] is True
    assert report['x5'] == sorted(X5) and report['before_o4'] == sorted(O4) and report['reply_o5'] == 24
    assert report['geometry'] == d.setup_census()
    assert report['actual_sixth_interfaces'] == 115 and report['actual_seventh_interfaces'] == 12995
    assert report['all_completed_source_entries_bound'] is True
    assert report['generic_two_LocalBook_nonloss'] is True and report['ordinary_handoff_round_bound'] is None
    assert report['remaining_board_cells_strictly_decrease'] is True
    assert report['actual_OWIN_only'] is True and report['full_board_DRAW_only'] is True
    assert report['runtime_restored_after_normal_and_nested_exception'] is True
    assert report['proof_inputs'] == input_pins(root)
    return report


def proof_inputs(root=None):
    completed_receipt(root);path = s.folder(root)/'controller_verified.json'
    return {**input_pins(root),str(path.relative_to(ROOT)):s.meta(path)}


class _SourceBoundFamily:
    """Used by the composition gate, with mandatory completed source receipts."""
    def __init__(self,root=None):
        self.root = s.folder(root)
        self.sources = {marker:s.Family(marker,self.root) for marker in (43,81,100)}
        self.inputs = input_pins(self.root)
        self.counter = counter.Counter(self._step)

    def pin_check(self):
        for family in self.sources.values():
            family.pin_check()
        assert self.inputs == input_pins(self.root)

    def _step(self,policy,xp):
        if policy.get('mode') == 'pure':
            return s.pure_step(policy,xp)
        assert policy.get('mode') == 'book' and policy['source_marker'] in self.sources
        return self.sources[policy['source_marker']].step(policy,xp)

    def start(self,raw=None):
        x = X5 if raw is None else d.cells(raw)
        assert x == X5 and not d.won(x) and not d.won(D)
        return {'kind':'setup6','reply':24,'x':sorted(x),'o':sorted(D)}

    def after_sixth(self,raw):
        x = d.cells(raw)
        assert len(x) == 6 and X5 <= x and not x&D and not d.won(x)
        xp = next(iter(x-X5))
        if xp not in R:
            left = self.sources[43].lookup(x|{43})
            right = self.sources[81].lookup(x|{81})
            return self.counter.dual(x,D|{100},43,81,left,right,100)
        reply = max(R-{xp})
        assert reply in BOARD-x-D
        if xp == 100:
            return {'kind':'early100','reply':reply,'x':sorted(x),'o':sorted(D|{reply})}
        last = next(iter(R-{xp,reply}))
        return {'kind':'setup7','reply':reply,'x':sorted(x),'o':sorted(D|{reply}),
                'source_marker':xp,'last_endpoint':last}

    def advance(self,state,xp):
        state = deepcopy(state);x,o = d.cells(state['x']),d.cells(state['o'])
        assert len(x) == len(o) and not x&o and not d.won(x) and not d.won(o)
        assert type(xp) is int and xp in BOARD-x-o
        xx = x|{xp};assert not d.won(xx)
        kind = state['kind']
        if kind == 'setup6':
            assert state == self.start(x)
            result = self.after_sixth(xx)
        elif kind == 'early100':
            assert x == X5|{100} and o == D|{81} and state['reply'] == 81
            q,policy = self.sources[100].reply(xx)
            result = self.counter.adopt(q,policy)
        elif kind == 'setup7':
            marker,last = state['source_marker'],state['last_endpoint']
            assert marker in (43,81) and last == next(iter({43,81}-{marker}))
            assert x == X5|{marker} and o == D|{100} and state['reply'] == 100
            if xp == last:
                q,policy = self.sources[43].literal_reply(xx,o)
            else:
                q = last;policy = self.sources[marker].lookup(xx)
            result = self.counter.adopt(q,policy)
        else:
            result = self.counter.advance(state,xp)
        assert d.cells(result['x']) == xx
        q = result['reply']
        if q is None:
            assert result['kind'] == 'DRAW' and d.cells(result['o']) == o and xx|o == BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and d.cells(result['o']) == o|{q}
            assert (result['kind'] == 'OWIN') == d.won(o|{q})
        return result


class Family(_SourceBoundFamily):
    def __init__(self,root=None):
        self.receipt = completed_receipt(root)
        super().__init__(root)
        self.receipt_pin = s.meta(self.root/'controller_verified.json')

    def pin_check(self):
        super().pin_check()
        assert self.receipt_pin == s.meta(self.root/'controller_verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs,str((self.root/'controller_verified.json').relative_to(ROOT)):self.receipt_pin}
