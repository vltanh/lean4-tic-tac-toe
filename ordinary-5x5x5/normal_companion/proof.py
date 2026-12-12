"""Independent local-game replay for the second degree-five normal family.

Only original cell masks enter the public verifier. Discovery checkpoints,
saved matchings, and coverage bitmaps are not accepted as proof inputs.
"""
from contextlib import contextmanager
import gc
import gzip
import hashlib
from itertools import combinations
import json
from pathlib import Path
import struct
import sys
import time

if not __debug__:
    raise RuntimeError('Run the independent verifier with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v

BOARD = frozenset(range(125))
B = frozenset((3, 93, 120))
O = frozenset((0, 4, 31, 33, 62, 91, 124))
MAGIC = b'D5POOL1\0'
RECORD = struct.Struct('<BB5I')
TOTAL = 153476148
TARGET = 153474966
LINES = tuple(map(frozenset, v.LINES))


def require(condition, message):
    if not condition:
        raise ValueError(message)


def holes(x, o=O):
    return {next(iter(line-x)) for line in LINES
            if not line & o and len(line & x) == 4}


def exact_exclusions():
    """Enumerate the entire winning and double-four complements geometrically."""
    variables = BOARD-B-O
    live = [line for line in LINES if not line & O]
    require(all(len(line & B) <= 1 for line in live), 'Non-independent base')
    winning = set()
    for line in live:
        need = line-B
        if len(need) == 5:
            winning.add(B | need)
        else:
            require(len(need) == 4, 'Wrong winning completion size')
            winning.update(B | need | {p} for p in variables-need)
    require(len(winning) == 1164 and all(v.won(x) for x in winning),
            'Wrong exact X-winning complement')
    doubles = set()
    for a, b in combinations(live, 2):
        # With only five variable marks, both four-lines must contain a
        # fixed mark: their variable requirements otherwise total at least
        # six, since two distinct cube lines intersect in at most one cell.
        require(len(a & b) <= 1, 'Distinct lines overlap twice')
        if len(a & B) != 1 or len(b & B) != 1:
            continue
        for ha in a-B:
            for hb in b-B:
                x = B | (a-{ha}) | (b-{hb})
                if len(x) != 8 or v.won(x):
                    continue
                require(ha != hb and ha not in x and hb not in x,
                        'Malformed double-four completion')
                doubles.add(x)
    require(len(doubles) == 18 and not winning & doubles
            and all(len(holes(x)) >= 2 for x in doubles),
            'Wrong exact double-four complement')
    return winning, doubles


@contextmanager
def bounded_games():
    """Bound completed memo entries while preserving exact recursive minimax."""
    previous = v.defender
    raw = getattr(previous, 'recursive_solver', previous)
    v.local_setup.cache_clear()
    raw.cache_clear()
    completed = {}
    calls = 0

    def exact(edges):
        nonlocal calls
        if edges not in completed:
            answer = raw(edges)
            if len(completed) >= 16384:
                completed.clear()
            completed[edges] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return completed[edges]

    exact.recursive_solver = raw
    v.defender = exact
    try:
        yield
    finally:
        v.defender = previous
        v.local_setup.cache_clear()
        raw.cache_clear()


def unpack_archive(path):
    with gzip.open(path, 'rb') as source:
        raw = source.read()
    require(len(raw) >= 16 and raw[:8] == MAGIC, 'Invalid mask-pool header')
    count, = struct.unpack_from('<Q', raw, 8)
    require(0 < count <= 5000000 and len(raw) == 16+count*RECORD.size,
            'Wrong mask-pool length')
    return raw


def read_pool(path=None):
    if path is not None:
        return unpack_archive(path)
    manifest = json.loads((HERE/'supports.json').read_text(),
                          object_pairs_hook=v.unique_object)
    require(set(manifest) == {'format', 'rows', 'parts'}
            and manifest['format'] == 'five-cube-companion-masks-v1',
            'Invalid support manifest')
    require(type(manifest['rows']) is int and 0 < manifest['rows'] <= 5000000
            and isinstance(manifest['parts'], list) and manifest['parts'],
            'Invalid support-part counts')
    payloads = []
    count = 0
    for index, part in enumerate(manifest['parts']):
        require(isinstance(part, dict)
                and set(part) == {'file', 'rows', 'bytes', 'sha256'}
                and part['file'] == f'supports_{index:02d}.bin.gz',
                'Invalid support-part name or fields')
        require(type(part['rows']) is int and 0 < part['rows'] <= 30000
                and type(part['bytes']) is int and part['bytes'] > 0,
                'Invalid support-part dimensions')
        path = HERE/part['file']
        compressed = path.read_bytes()
        require(len(compressed) == part['bytes']
                and hashlib.sha256(compressed).hexdigest() == part['sha256'],
                'Support part does not match its manifest')
        raw = unpack_archive(path)
        rows, = struct.unpack_from('<Q', raw, 8)
        require(rows == part['rows'], 'Support-part row count mismatch')
        payloads.append(raw[16:])
        count += rows
    require(count == manifest['rows'], 'Support-manifest total mismatch')
    return MAGIC+struct.pack('<Q', count)+b''.join(payloads)


def prepare_pool(destination, *, archive=None):
    require(__debug__, 'Run Python with assertions enabled')
    raw = read_pool(archive)
    count, = struct.unpack_from('<Q', raw, 8)
    seen = set()
    started = time.monotonic()
    with bounded_games():
        for i, (q, axis, *masks) in enumerate(RECORD.iter_unpack(raw[16:]), 1):
            require(q in BOARD-B-O and axis in range(3)
                    and all(m < 1 << 25 for m in masks), 'Invalid support record')
            key = q, axis, *masks
            require(key not in seen, 'Duplicate support record')
            seen.add(key)
            final = O | {q}
            require(not v.won(final), 'Unexpected already-winning O record')
            local, _ = v.local_setup(final, axis, tuple(masks))
            require(not local & (B | final), 'Occupied local support')
            if i % 1000 == 0:
                v.local_setup.cache_clear()
                gc.collect()
            if i % 10000 == 0:
                print('LOCAL GAMES', i, '/', count, 'seconds',
                      round(time.monotonic()-started, 2), flush=True)
    # Re-read the bound inputs after replay to detect an in-place change.
    require(read_pool(archive) == raw, 'Proof input changed during replay')
    Path(destination).write_bytes(raw)
    return {'rows': count,
            'pool_sha256': hashlib.sha256(raw).hexdigest(),
            'all_local_games_replayed': True}
