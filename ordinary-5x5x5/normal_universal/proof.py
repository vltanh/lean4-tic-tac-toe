"""Original planar supports and checked transports for one degree-five family.

The seven existing archives supply masks, not coverage conclusions. Every
original local game is replayed, and each transport is checked on all lines
and all coordinate slices before its images are used.
"""
from functools import lru_cache
import gc
import gzip
import hashlib
import json
from pathlib import Path
import struct
import sys
import time

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
from three_round import verify as v

BOARD = frozenset(range(125))
B = frozenset((1, 93, 120))
O = frozenset((0, 4, 31, 33, 62, 91, 124))
SOURCES = (
    'normal_eight/table.json.gz',
    'normal_expansion/pair_1_121.json.gz',
    'normal_expansion/pair_1_122.json.gz',
    'normal_diverse/table.json.gz',
    'normal_seven/pair_7_65.json.gz',
    'normal_seven/pair_7_117.json.gz',
    'normal_transfer/table.json.gz',
)
RECORD = struct.Struct('<BB5I')
MAGIC = b'D5POOL1\0'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_json(path):
    with gzip.open(path, 'rt', encoding='utf-8') as source:
        data = json.load(source, object_pairs_hook=v.unique_object)
    require(isinstance(data, dict), 'Expected an object')
    return data


def bounded_exact_games():
    """Evict memoized answers only; the exact minimax rules are unchanged."""
    raw = v.defender
    cache = {}
    calls = 0

    def defend(edges):
        nonlocal calls
        key = tuple(edges)
        if key not in cache:
            answer = raw(key)
            if len(cache) >= 16384:
                cache.clear()
            cache[key] = answer
            calls += 1
            if calls % 128 == 0:
                raw.cache_clear()
        return cache[key]

    v.defender = defend
    return raw


def transports():
    lines = {frozenset(line) for line in v.LINES}
    require(len(lines) == 109, 'Wrong line count')
    rank = (1, 0, 2, 4, 3)
    group = []
    for relabel in (False, True):
        for swap in (False, True):
            f = []
            for p in range(125):
                x, y, z = p // 25, p // 5 % 5, p % 5
                if relabel:
                    x, y, z = rank[x], rank[y], 4 - rank[z]
                if swap:
                    x, y = y, x
                f.append(25 * x + 5 * y + z)
            require(set(f) == BOARD, 'Transport is not a permutation')
            require({f[p] for p in O} == O, 'Transport changes fixed O')
            require({frozenset(f[p] for p in line) for line in lines} == lines,
                    'Transport changes winning lines')
            group.append(tuple(f))
    require(len(set(group)) == 4, 'Repeated transport')
    inverse = [{value: p for p, value in oriented.items()} for oriented in v.ORIENTED]
    maps = {}
    for fi, f in enumerate(group):
        for axis in range(3):
            first = [f[inverse[axis][5 * i]] for i in range(25)]
            candidates = [a for a in range(3)
                          if len({v.ORIENTED[a][p] % 5 for p in first}) == 1]
            require(len(candidates) == 1, 'Transport does not preserve slicing')
            other, = candidates
            layers = set()
            for layer in range(5):
                positions = [v.ORIENTED[other][f[inverse[axis][5 * i + layer]]]
                             for i in range(25)]
                require(len({p % 5 for p in positions}) == 1, 'Split slice')
                require({p // 5 for p in positions} == set(range(25)),
                        'Transport is not a bijection of the slice')
                new_layer = positions[0] % 5
                layers.add(new_layer)
                maps[fi, axis, layer] = (
                    other, new_layer, tuple(1 << (p // 5) for p in positions))
            require(layers == set(range(5)), 'Transport merges slices')
    return tuple(group), maps


def local_mask(axis, masks):
    return frozenset(p for p in BOARD
                     if masks[v.ORIENTED[axis][p] % 5]
                     >> (v.ORIENTED[axis][p] // 5) & 1)


def rows(path, *, repair=False, validate=True):
    data = read_json(path)
    base = v.cells(data['base_x'])
    require(v.cells(data['base_o']) == O, 'Wrong fixed O set')
    require(not base & O and not v.won(base), 'Invalid source fixed X')
    if repair:
        require(set(data) == {'format', 'base_x', 'base_o', 'degree', 'supports'},
                'Unexpected repair archive fields')
        require(data['format'] == 'five-cube-degree5-supports-v1', 'Wrong repair format')
        require(base == B and type(data['degree']) is int and data['degree'] == 5,
                'Wrong repair family')
    else:
        require(len(base) == 4, 'Wrong original source family')
    require(isinstance(data['supports'], list) and data['supports'], 'No support rows')
    for i, row in enumerate(data['supports'], 1):
        require(isinstance(row, list) and len(row) == 3, 'Invalid support row')
        occupied, axis, masks = row
        final = frozenset(v.cells(occupied))
        require(len(final) == 8 and O < final and not final & base,
                'Invalid source reply')
        require(not v.won(final), 'Unexpected already-winning O row')
        require(type(axis) is int and axis in range(3), 'Invalid slicing axis')
        require(isinstance(masks, list) and len(masks) == 5
                and all(type(m) is int and 0 <= m < (1 << 25) for m in masks),
                'Invalid planar masks')
        local = local_mask(axis, masks)
        require(not local & (base | final), 'Occupied planar support')
        if validate:
            checked, _ = v.local_setup(final, axis, tuple(masks))
            require(checked == local, 'Planar coordinate mismatch')
        q, = final - O
        yield q, axis, tuple(masks)
        if i % 1000 == 0:
            v.local_setup.cache_clear()
            gc.collect()


def prepare_pool(repair_path, destination, *, validate=True):
    require(__debug__, 'Run Python with assertions enabled')
    group, mappings = transports()

    @lru_cache(maxsize=65536)
    def convert(fi, axis, layer, value):
        other, new_layer, positions = mappings[fi, axis, layer]
        result = 0
        while value:
            low = value & -value
            value -= low
            result |= positions[low.bit_length() - 1]
        return other, new_layer, result

    seen = set()
    metadata = []
    started = time.monotonic()
    with destination.open('wb') as output:
        output.write(MAGIC + struct.pack('<Q', 0))
        for path, repair in [(CASE / name, False) for name in SOURCES] + [(repair_path, True)]:
            before = len(seen)
            originals = 0
            source_hash = hashlib.sha256(path.read_bytes()).hexdigest()
            for q, axis, masks in rows(path, repair=repair, validate=validate):
                originals += 1
                for fi, f in enumerate(group):
                    reply = f[q]
                    if reply in B:
                        continue
                    image = [0] * 5
                    new_axis = None
                    for layer, value in enumerate(masks):
                        other, new_layer, new_mask = convert(fi, axis, layer, value)
                        require(new_axis is None or new_axis == other, 'Inconsistent image axis')
                        new_axis = other
                        image[new_layer] = new_mask
                    if any(image[v.ORIENTED[new_axis][p] % 5]
                           >> (v.ORIENTED[new_axis][p] // 5) & 1 for p in B):
                        continue
                    record = RECORD.pack(reply, new_axis, *image)
                    if record not in seen:
                        seen.add(record)
                        output.write(record)
                if originals % 5000 == 0:
                    print('LOCAL SUPPORTS', path.name, originals,
                          'pool', len(seen), 'seconds', round(time.monotonic() - started, 1), flush=True)
            require(hashlib.sha256(path.read_bytes()).hexdigest() == source_hash,
                    'Proof input changed during replay')
            metadata.append({'file': str(path.relative_to(CASE)), 'sha256': source_hash,
                             'original_rows': originals, 'new_images': len(seen) - before})
            print('SOURCE VERIFIED', path.name, originals, 'rows;',
                  len(seen) - before, 'new images', flush=True)
        output.seek(8)
        output.write(struct.pack('<Q', len(seen)))
    return {'rows': len(seen), 'sources': metadata,
            'pool_sha256': hashlib.sha256(destination.read_bytes()).hexdigest()}
