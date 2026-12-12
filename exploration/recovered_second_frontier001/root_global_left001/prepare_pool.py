"""Candidate-only transport of existing masks into the generic left H8 frame.

No local game is replayed here and no source completeness is claimed. The
later proof gate must independently check originals and actual coverage.
"""
from functools import lru_cache
from pathlib import Path
import hashlib
import json
import struct
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
CASE = ROOT / 'ordinary-5x5x5'
sys.path[:0] = [str(ROOT), str(CASE)]
from normal_universal import proof as u
from normal_companion import proof as c
from exploration.recovered_second_frontier001.components.parameterized_second001 import geometry as g

BASE = frozenset((1, 4, 93))
BEFORE = frozenset((0, 31, 33, 62, 91, 120, 124))
RECORD = struct.Struct('<BB5I')


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def main():
    assert __debug__ and not (HERE / 'pool001.bin').exists()
    started = time.monotonic()
    motions = tuple(m for m in g.MOTIONS if g.image(u.O, m) == BEFORE)
    assert len(motions) == 4
    inverse = [{q: p for p, q in oriented.items()} for oriented in u.v.ORIENTED]
    maps = {}
    for mi, motion in enumerate(motions):
        assert {g.image(line, motion) for line in g.LINES} == set(g.LINES)
        for axis in range(3):
            first = [motion[inverse[axis][5 * i]] for i in range(25)]
            other, = [a for a in range(3) if len({u.v.ORIENTED[a][p] % 5 for p in first}) == 1]
            layers = set()
            for layer in range(5):
                positions = [u.v.ORIENTED[other][motion[inverse[axis][5 * i + layer]]]
                             for i in range(25)]
                assert len({p % 5 for p in positions}) == 1
                assert {p // 5 for p in positions} == set(range(25))
                new_layer = positions[0] % 5
                layers.add(new_layer)
                maps[mi, axis, layer] = other, new_layer, tuple(1 << (p // 5) for p in positions)
            assert layers == set(range(5))

    @lru_cache(maxsize=131072)
    def convert(mi, axis, layer, mask):
        other, new_layer, positions = maps[mi, axis, layer]
        result = 0
        while mask:
            low = mask & -mask
            mask -= low
            result |= positions[low.bit_length() - 1]
        return other, new_layer, result

    paths = [CASE / name for name in u.SOURCES] + [CASE / 'normal_universal/repairs.json.gz']
    companion_manifest = json.loads((c.HERE / 'supports.json').read_text())
    inputs = paths + [c.HERE / 'supports.json'] + [c.HERE / p['file'] for p in companion_manifest['parts']]
    inputs += [Path(__file__), Path(u.__file__), Path(c.__file__), Path(g.__file__), Path(u.v.__file__)]
    pins = {str(path.relative_to(ROOT)): meta(path) for path in inputs}
    seen = set()
    summaries = []
    out = HERE / 'pool001.bin'
    with out.open('xb') as stream:
        stream.write(u.MAGIC + struct.pack('<Q', 0))

        def add_rows(label, rows):
            before, originals = len(seen), 0
            for q, axis, masks in rows:
                originals += 1
                assert q in g.BOARD - u.O and axis in range(3)
                assert len(masks) == 5 and all(0 <= m < (1 << 25) for m in masks)
                for mi, motion in enumerate(motions):
                    reply = motion[q]
                    if reply in BASE:
                        continue
                    image = [0] * 5
                    new_axis = None
                    for layer, value in enumerate(masks):
                        a, b, value = convert(mi, axis, layer, value)
                        assert new_axis is None or new_axis == a
                        new_axis = a
                        image[b] = value
                    if any(image[u.v.ORIENTED[new_axis][p] % 5]
                           >> (u.v.ORIENTED[new_axis][p] // 5) & 1 for p in BASE):
                        continue
                    record = RECORD.pack(reply, new_axis, *image)
                    if record not in seen:
                        seen.add(record)
                        stream.write(record)
            summaries.append({'input': label, 'original_rows': originals, 'new_images': len(seen) - before})
            print(json.dumps({'phase': 'candidate_pool', **summaries[-1], 'rows': len(seen),
                              'seconds': time.monotonic() - started}, sort_keys=True), flush=True)

        for path in paths:
            add_rows(str(path.relative_to(ROOT)), u.rows(path, repair=path.name == 'repairs.json.gz', validate=False))
        raw = c.read_pool()
        add_rows('normal_companion/supports.json',
                 ((q, axis, tuple(masks)) for q, axis, *masks in RECORD.iter_unpack(raw[16:])))
        stream.seek(8)
        stream.write(struct.pack('<Q', len(seen)))
    assert all(meta(ROOT / name) == pin for name, pin in pins.items())
    report = {'format': 'COMMON-LEFT-H8-TRANSPORTED-MASK-CANDIDATES-V1',
              'candidate_only': True, 'complete_source': False, 'fresh_local_games_replayed': False,
              'base_x': sorted(BASE), 'before_o7': sorted(BEFORE),
              'all_109_lines_and_slices_preserved': True, 'motions': [list(m) for m in motions],
              'rows': len(seen), 'pool': meta(out), 'sources': summaries, 'inputs': pins,
              'seconds': time.monotonic() - started}
    with (HERE / 'pool001.json').open('x') as stream:
        stream.write(json.dumps(report, sort_keys=True, indent=2) + '\n')
    print(json.dumps({'rows': len(seen), 'seconds': report['seconds'], 'complete_source': False}, sort_keys=True))


if __name__ == '__main__':
    main()
