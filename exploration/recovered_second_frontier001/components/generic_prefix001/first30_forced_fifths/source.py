"""Thin ordinary adapter with a pinned published source theorem as premise.

Canonical forced_fifth_clean states remain unchanged inside the wrapper. The
adapter plays no extra move at adoption and follows permanent certificates
after the published finite controller hands off.
"""
if not __debug__:
    raise RuntimeError('Assertions required')
from copy import deepcopy
from pathlib import Path
import contextlib
import gc
import io
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
HERE, ROOT, CASE, BOARD, BASE, BEFORE = d.HERE, d.ROOT, d.CASE, d.BOARD, d.BASE, d.BEFORE
sys.dont_write_bytecode = True
sys.path[:0] = [str(ROOT), str(CASE), str(CASE/'strategy_extensions')]
from forced_fifth_clean import strategy as old
from last4_early104_guards import runtime
proof, v = runtime.proof, runtime.proof.v
assert old.v is v and set(map(frozenset, v.LINES)) == set(d.LINES)
FORMAT = 'FIRST30-EIGHT-FORCED-FIFTHS-VERIFIED-V1'
PREMISE = CASE/'strategy_extensions/normal_fifth_complete_replay.json'
PREMISE_AUTH = {'bytes': 10975, 'sha256': '8a28c652d2de4c7cbf70971b0c8e6722ba86193119bdbaaf4c6026469346c9f0'}


class MissingSourceContract(RuntimeError):
    pass


def checked(pins):
    assert isinstance(pins, dict) and pins
    for name, pin in pins.items():
        path = (ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and str(path.relative_to(ROOT)) == name
        assert d.meta(path) == pin, ('Changed proof input', name)
    return pins


def source_contract():
    assert d.meta(PREMISE) == PREMISE_AUTH, 'Changed published premise authority'
    receipt = d.read(PREMISE)
    assert receipt['format'] == 'five-cube-normal-fifth-complete-v1'
    assert receipt['complete_ordinary_composition'] is True
    assert 'forced_fifth_clean' in receipt['completed_source_theorem_dependencies']
    assert receipt['older_large_source_coverage_replayed_here'] is False
    for name, digest in receipt['proof_inputs'].items():
        path = (CASE/name).resolve()
        assert path.is_relative_to(CASE) and str(path.relative_to(CASE)) == name
        assert d.meta(path)['sha256'] == digest, ('Changed published premise', name)
    manifest = d.read(CASE/'forced_fifth_clean/manifest.json')
    assert manifest['format'] == old.FORMAT and manifest['maximum_round'] == 10
    assert manifest['source_dependency'] == 'clean_forced_companions'
    assert set(manifest['roots']) == set(map(str, old.HOLES)) and len(old.HOLES) == 20
    assert set(manifest['files']) == {'README.md', 'domains.py', 'strategy.py', 'verify.py', 'strategy.json.gz'}
    for name, pin in manifest['files'].items():
        assert d.meta(CASE/'forced_fifth_clean'/name) == pin
    assert old.d.A == d.OLD_BASE and old.d.O4 == d.OLD_BEFORE
    assert set(old.d.clean.LINES) == set(d.LINES)
    assert d.image(d.OLD_BASE) == BASE and d.image(d.OLD_BEFORE) == BEFORE
    for x, h in d.ROOTS.items():
        root = old.Root(d.PULL[h])
        assert d.image(root.x5) == x and d.image(root.o5) == BEFORE | {h}
    return {
        'named_completed_source_theorem': 'forced_fifth_clean',
        'published_completion_record': str(PREMISE.relative_to(ROOT)),
        'published_completion_record_pin': PREMISE_AUTH,
        'published_domain_roots': 20, 'adopted_domain_roots': 8,
        'ordinary_handoff_by_O10': True,
        'boundary': 'Published Python/C++ ordinary source theorem, used as an explicit premise; no new Lean source theorem.',
        'source_archives_replayed_here': False,
    }


def input_pins():
    source_contract()
    receipt = d.read(PREMISE)
    paths = {HERE/name for name in ('__init__.py', 'domains.py', 'source.py', 'verify.py', 'README.md')}
    paths |= {CASE/name for name in receipt['proof_inputs']}
    paths |= {PREMISE, Path(runtime.__file__), Path(runtime.d.__file__), Path(proof.__file__)}
    paths |= {CASE/name for name in proof.SHARED}
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            init = parent/'__init__.py'
            if init.is_file():
                paths.add(init)
    return {str(path.relative_to(ROOT)): d.meta(path) for path in sorted(paths)}


def completed_receipt():
    path = HERE/'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The completed eight-root ordinary transport receipt is missing.')
    r = d.read(path)
    assert r['format'] == FORMAT and r['complete_ordinary_adapter'] is True
    assert r['actual_base_X'] == sorted(BASE) and r['before_O4'] == sorted(BEFORE)
    assert r['root_count'] == 8 and r['X6_bindings'] == 920 and r['X7_bindings'] == 103960
    assert r['post_O7_modes'] == {'eighth': 2712, 'main': 101248}
    assert r['motion_preserves_all_109_lines'] is True and r['opaque_source_payloads_preserved'] is True
    assert r['actual_OWIN_only'] is True and r['full_board_DRAW_only'] is True
    assert r['full_ordinary_fixtures'] == 8 and len(r['fixtures']) == 8
    assert r['full_board_DRAW_played'] is True and r['runtime_restored'] is True
    assert r['loaded_repository_python_inputs_bound'] is True and r['unresolved'] == []
    assert r['source_contract'] == source_contract() and r['proof_inputs'] == input_pins()
    assert r['source_archives_replayed_here'] is False
    assert r['complete_first30_prefix_claimed'] is False and r['empty_board_claimed'] is False
    return r


def proof_inputs():
    r = completed_receipt()
    return {**r['proof_inputs'], str((HERE/'verified.json').relative_to(ROOT)): d.meta(HERE/'verified.json')}


def shape(state):
    assert isinstance(state, dict) and set(state) == {'mode', 'remaining', 'reply', 'x', 'o', 'payload'}
    inner = state['payload']
    assert isinstance(inner, dict) and type(inner['hole']) is int
    h = inner['hole']; root = old.Root(h)
    assert d.image(root.x5) in d.ROOTS
    cx, co = d.cells(inner['x']), d.cells(inner['o'])
    x, o = d.cells(state['x']), d.cells(state['o'])
    assert x == d.image(cx) and o == d.image(co)
    assert root.x5 <= cx and root.o5 <= co and not cx & co and not d.won(cx)
    assert inner['mode'] in ('prefix', 'main', 'eighth', 'ninth', 'clean', 'handoff', 'OWIN', 'DRAW')
    if inner['mode'] == 'DRAW':
        assert state['mode'] == 'DRAW' and state['reply'] is None and state['remaining'] == 0
        assert x | o == BOARD and len(x) == 63 and len(o) == 62 and not d.won(o)
    else:
        assert len(x) == len(o) and type(state['reply']) is int and state['reply'] in o
        assert (inner['mode'] == 'OWIN') == d.won(co)
        expected = 'OWIN' if inner['mode'] == 'OWIN' else 'transport'
        assert state['mode'] == expected
        remaining = 0 if inner['mode'] in ('handoff', 'OWIN') else 10-len(co)
        assert state['remaining'] == remaining and 0 <= remaining <= 5
        if inner['mode'] == 'handoff':
            assert 'certificate' in inner
        elif inner['mode'] not in ('OWIN',):
            assert len(co) < 10
    return x, o


def wrap(q, inner):
    result = {'mode': inner['mode'] if inner['mode'] in ('OWIN', 'DRAW') else 'transport',
              'remaining': 0 if inner['mode'] in ('handoff', 'OWIN', 'DRAW') else 10-len(inner['o']),
              'reply': None if q is None else d.MOTION[q],
              'x': sorted(d.image(inner['x'])), 'o': sorted(d.image(inner['o'])),
              'payload': deepcopy(inner)}
    shape(result)
    return result


def permanent_step(inner, xp):
    assert inner['mode'] == 'handoff'
    x, o = d.cells(inner['x']), d.cells(inner['o']); xx = x | {xp}
    q, certificate = old.defensive_response(xx, o, xp, inner['certificate'])
    if q is None:
        assert certificate == 'DRAW' and xx | o == BOARD and len(xx) == 63 and len(o) == 62
        return None, {'mode': 'DRAW', 'hole': inner['hole'], 'x': sorted(xx), 'o': sorted(o)}
    assert type(q) is int and q in BOARD-xx-o
    return q, old.terminal(xx, o | {q}, certificate, inner['hole'])


class _PremiseBoundFamily:
    """Gate-only entry: the published theorem is always authenticated."""
    def __init__(self):
        self.inputs = input_pins(); self.archive = None; self.families = {}; self.clean = None; self.closed = False
    def pin_check(self):
        checked(self.inputs)
        if hasattr(self, 'receipt_pin'):
            assert d.meta(HERE/'verified.json') == self.receipt_pin
    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs, **({str((HERE/'verified.json').relative_to(ROOT)): self.receipt_pin}
                                if hasattr(self, 'receipt_pin') else {})}
    def close(self):
        self.families.clear(); self.archive = None; self.clean = None; self.closed = True
        old.clean.Family.primary.cache_clear(); old.clean.Family.both_certificate.cache_clear(); gc.collect()
    def _family(self, h):
        assert not self.closed
        if h not in self.families:
            with contextlib.redirect_stdout(io.StringIO()):
                if self.archive is None:
                    self.archive = old.load_archive()
                if self.clean is None:
                    self.clean = old.clean.Family()
                self.families[h] = old.Family(h, archive=self.archive, clean_family=self.clean)
        return self.families[h]
    def start(self, x5, before_o4=BEFORE):
        assert not self.closed
        x, h = d.entry(x5, before_o4)
        q, inner = old.initial(d.PULL[h])
        result = wrap(q, inner)
        assert shape(result) == (x, BEFORE | {h}) and result['reply'] == h
        return h, result
    def step(self, state, xp):
        assert not self.closed
        x, o = shape(state)
        assert state['mode'] == 'transport' and type(xp) is int and xp in BOARD-x-o
        xx = x | {xp}; assert not d.won(xx)
        inner = deepcopy(state['payload']); move = d.PULL[xp]
        if inner['mode'] == 'handoff':
            q, child = permanent_step(inner, move)
        else:
            family = None if inner['mode'] == 'prefix' else self._family(inner['hole'])
            with contextlib.redirect_stdout(io.StringIO()):
                q, child = old.advance(inner, move, family)
        result = wrap(q, child); xxx, oo = shape(result)
        actual = result['reply']
        assert xxx == xx
        if actual is None:
            assert result['mode'] == 'DRAW' and oo == o and xx | oo == BOARD
        else:
            assert actual in BOARD-xx-o and oo == o | {actual}
            assert result['mode'] == 'OWIN' or not d.holes(xx, oo)
        if state['remaining']:
            assert result['remaining'] < state['remaining']
        return actual, result


class Family(_PremiseBoundFamily):
    def __init__(self):
        self.receipt = completed_receipt()
        super().__init__()
        assert self.receipt['proof_inputs'] == self.inputs
        self.receipt_pin = d.meta(HERE/'verified.json')
