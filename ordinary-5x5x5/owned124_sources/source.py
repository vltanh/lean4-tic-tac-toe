"""Fail-closed pure post-O7 source. A virtual O win never ends its policy."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
from contextlib import contextmanager
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import resource
import sys

if __package__:
    from . import domains as d
else:
    import domains as d
HERE, ROOT, CASE, BOARD = d.HERE, d.ROOT, d.CASE, d.BOARD
sys.path[:0] = [str(CASE), str(CASE / 'strategy_extensions')]
from early81_guard import proof
from four_round import verify as four
import threat_closure_replay as replay
v, response = proof.v, proof.response
assert set(map(frozenset, v.LINES)) == set(d.LINES)
FORMAT = 'OWNED124-PRIMARY-PURE-SOURCE-V1'
VERIFIED = 'OWNED124-PRIMARY-PURE-VERIFIED-V1'


class MissingSourceContract(RuntimeError):
    pass


def folder(ghost):
    d.Frame(ghost)
    return HERE / f'ghost{ghost}'


def meta(path):
    digest, size = hashlib.sha256(), 0
    with Path(path).open('rb') as incoming:
        for chunk in iter(lambda: incoming.read(1 << 20), b''):
            size += len(chunk)
            digest.update(chunk)
    return {'bytes': size, 'sha256': digest.hexdigest()}


def read(path):
    with Path(path).open('rb') as incoming:
        raw = incoming.read((32 << 20) + 1)
    assert len(raw) <= 32 << 20
    def reject(value):
        raise ValueError('Nonfinite JSON')
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject)


def cells(raw):
    return frozenset(v.cells(list(raw)))


def flat(cert):
    assert isinstance(cert, list) and len(cert) == 2
    axis, masks = cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)


def normalize_row(frame, row):
    assert isinstance(row, list) and len(row) == 3
    raw_o, axis, masks = row
    assert raw_o == sorted(frame.o)
    flat([axis, masks])
    return [list(raw_o), axis, list(masks)]


def binary(path):
    raw = Path(path).read_bytes()
    assert len(raw) == 4 * d.TOTAL
    result = array('I')
    result.frombytes(raw)
    assert result.itemsize == 4 and len(result) == d.TOTAL
    if sys.byteorder != 'little':
        result.byteswap()
    return result


def code_inputs():
    paths = [HERE / n for n in ('__init__.py', 'domains.py', 'source.py',
                               'source_check.cpp', 'finalize.py', 'verify.py')]
    paths += [CASE / 'early81_guard/__init__.py', CASE / 'early81_guard/proof.py',
              CASE / 'bulk_verify/check.cpp', CASE / 'matching_reduction/hall_components.hpp']
    paths += [CASE / n for n in proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            init = parent / '__init__.py'
            if init.is_file():
                paths.append(init)
    return {str(p.relative_to(ROOT)): meta(p) for p in sorted(set(paths))}


def proof_inputs(ghost):
    paths = [folder(ghost) / n for n in ('source.json', 'source.coverage')]
    return dict(sorted({**code_inputs(),
                        **{str(p.relative_to(ROOT)): meta(p) for p in paths}}.items()))


def runtime_state():
    lift = proof.lift_response
    return (v.defender, v.local_setup, four.defender, replay.defender,
            replay.local_setup, lift.defender, response.defender,
            lift.setup, response.setup, id(v.cache), id(v.verified_nodes),
            v.nodes, v.terminals, v.max_round,
            resource.getrlimit(resource.RLIMIT_AS))


@contextmanager
def bounded_runtime():
    before = runtime_state()
    try:
        with proof.response_runtime():
            old = v.local_setup, replay.local_setup
            local = lru_cache(maxsize=2048)(getattr(old[0], '__wrapped__', old[0]))
            v.local_setup = replay.local_setup = local
            try:
                yield
            finally:
                local.cache_clear()
                v.local_setup, replay.local_setup = old
    finally:
        assert runtime_state() == before


def load(ghost):
    frame, root = d.Frame(ghost), folder(ghost)
    raw = read(root / 'source.json')
    assert isinstance(raw, dict) and set(raw) == {
        'format', 'ghost', 'base_x', 'final_o7', 'variables', 'degree', 'total', 'supports'}
    assert raw['format'] == FORMAT and raw['ghost'] == ghost
    assert raw['base_x'] == sorted(frame.base) and raw['final_o7'] == sorted(frame.o)
    assert raw['variables'] == list(frame.variables) and raw['degree'] == 3 and raw['total'] == d.TOTAL
    assert isinstance(raw['supports'], list) and 0 < len(raw['supports']) <= d.SAFE
    rows = [normalize_row(frame, row) for row in raw['supports']]
    assert rows == raw['supports']
    assert len({json.dumps(r, separators=(',', ':')) for r in rows}) == len(rows)
    tokens, flags = binary(root / 'source.coverage'), frame.flags()
    assert all(0 <= t <= len(rows) for t in tokens)
    assert set(tokens) - {0} == set(range(1, len(rows) + 1))
    assert all(bool(t) == (flags[i] == 0) for i, t in enumerate(tokens))
    assert sum(bool(t) for t in tokens) == d.SAFE
    return frame, raw, tokens, flags


def completed_receipt(ghost):
    path = folder(ghost) / 'verified.json'
    if not path.is_file():
        raise MissingSourceContract('The complete pure primary source receipt is missing.')
    report = read(path)
    assert report['format'] == VERIFIED and report['complete_source'] is True
    assert report['ghost'] == ghost and report['pure_post_O7'] is True
    assert report['raw_positions'] == d.TOTAL and report['safe_positions'] == d.SAFE
    assert report['excluded_current_fours'] == d.FOURS and report['excluded_X_wins'] == d.WINS
    assert report['excluded_quiet_forks'] == 0 and report['maximum_reply_remaining'] == 0
    assert report['fresh_all_original_local_games'] is True
    assert report['fresh_every_actual_matching'] is True
    assert report['native_geometry_matches_python'] is True
    assert report['runtime_safe_lookups'] == d.SAFE
    assert report['runtime_unsafe_rejections'] == d.FOURS + d.WINS
    assert report['runtime_restored_after_normal_and_nested_exception'] is True
    assert report['continued_pure_calls'] >= 32 and report['full_board_DRAW_tested'] is True
    assert report['proof_inputs'] == proof_inputs(ghost)
    return report


def pure_policy(x, o, cert):
    flat(cert)
    return {'mode': 'pure', 'remaining': 0, 'x': sorted(x), 'o': sorted(o),
            'certificate': [cert[0], list(cert[1])]}


def pure_step(policy, xp):
    assert set(policy) == {'mode', 'remaining', 'x', 'o', 'certificate'}
    x, o = cells(policy['x']), cells(policy['o'])
    assert policy['mode'] == 'pure' and policy['remaining'] == 0
    assert len(x) == len(o) and not x & o and not v.won(set(x))
    flat(policy['certificate'])
    assert type(xp) is int and xp in BOARD - x - o
    xx = x | {xp}
    assert not v.won(set(xx))
    q, cert = response.defensive_response(xx, o, xp, policy['certificate'])
    if q is None:
        assert cert == 'DRAW' and xx | o == BOARD and len(xx) == 63 and len(o) == 62
        return None, {'mode': 'DRAW', 'remaining': 0, 'x': sorted(xx), 'o': sorted(o)}
    assert type(q) is int and q in BOARD - xx - o
    return q, pure_policy(xx, o | {q}, cert)


class _CandidateFamily:
    """Unreceipted data is used only by the independent exhaustive gate."""
    def __init__(self, ghost):
        self.ghost = ghost
        self.inputs = proof_inputs(ghost)
        self.frame, self.data, self.tokens, self.flags = load(ghost)
        self.rows = self.data['supports']
        self.base, self.o = self.frame.base, self.frame.o

    def pin_check(self):
        assert self.inputs == proof_inputs(self.ghost)

    def lookup(self, raw):
        index = self.frame.index_of(cells(raw))
        assert self.flags[index] == 0 and self.tokens[index] > 0
        _, axis, masks = self.rows[self.tokens[index] - 1]
        return [axis, list(masks)]

    def policy(self, raw):
        x = cells(raw)
        return pure_policy(x, self.o, self.lookup(x))

    def step(self, policy, xp):
        return pure_step(policy, xp)


class Family(_CandidateFamily):
    def __init__(self, ghost):
        self.receipt = completed_receipt(ghost)
        super().__init__(ghost)
        self.receipt_pin = meta(folder(ghost) / 'verified.json')

    def pin_check(self):
        super().pin_check()
        assert self.receipt_pin == meta(folder(self.ghost) / 'verified.json')

    def proof_inputs(self):
        self.pin_check()
        return {**self.inputs, str((folder(self.ghost) / 'verified.json').relative_to(ROOT)): self.receipt_pin}
