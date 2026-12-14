"""Normalize a complete candidate assignment; no proof is inferred here."""
if not __debug__:
    raise RuntimeError('Assertions required')
from array import array
import argparse
import json
import os
from pathlib import Path
import shutil
import sys
import tempfile
if __package__:
    from . import source as s
else:
    import source as s


def normalize(ghost, table, coverage):
    """Return a complete normalized candidate without writing any source file."""
    frame = s.d.Frame(ghost)
    pins = {str(p.resolve().relative_to(s.ROOT)): s.meta(p)
            for p in (Path(table), Path(coverage))}
    raw = s.read(table)
    assert raw['base_x'] == sorted(frame.base) and raw['final_o7'] == sorted(frame.o)
    assert raw['variables'] == list(frame.variables) and raw['degree'] == 3 and raw['total'] == s.d.TOTAL
    rows = [s.normalize_row(frame, row) for row in raw['supports']]
    tokens, flags = s.binary(coverage), frame.flags()
    assert all(0 <= t <= len(rows) for t in tokens)
    assert all(bool(t) == (flags[i] == 0) for i, t in enumerate(tokens)), 'source still has an unsafe token or a missing safe position'
    used = sorted(set(tokens) - {0})
    canonical, remap, seen = [], {}, {}
    for token in used:
        row = rows[token - 1]
        key = json.dumps(row, separators=(',', ':'))
        if key not in seen:
            canonical.append(row)
            seen[key] = len(canonical)
        remap[token] = seen[key]
    normalized = array('I', (remap[t] if t else 0 for t in tokens))
    data = {'format': s.FORMAT, 'ghost': ghost, 'base_x': sorted(frame.base),
            'final_o7': sorted(frame.o), 'variables': list(frame.variables),
            'degree': 3, 'total': s.d.TOTAL, 'supports': canonical}
    assert all(s.meta(s.ROOT / p) == m for p, m in pins.items())
    if sys.byteorder != 'little':
        normalized.byteswap()
    provenance = {'candidate_only': True, 'complete_source': False, 'ghost': ghost,
                  'candidate_input_pins': pins, 'safe_positions': s.d.SAFE,
                  'retained_originals': len(canonical)}
    return data, normalized.tobytes(), provenance


def main(args):
    out = s.folder(args.ghost)
    assert not out.exists(), 'output source directory already exists'
    data, coverage, provenance = normalize(args.ghost, args.table, args.coverage)
    pending = Path(tempfile.mkdtemp(prefix=f'.ghost{args.ghost}-candidate-', dir=s.HERE))
    def encoded(value):
        return (json.dumps(value, sort_keys=True, separators=(',', ':')) + '\n').encode()
    try:
        files = {'source.json': encoded(data), 'source.coverage': coverage,
                 'provenance.json': encoded(provenance)}
        for name, raw in files.items():
            with (pending / name).open('xb') as stream:
                assert stream.write(raw) == len(raw)
                stream.flush()
                os.fsync(stream.fileno())
        assert not out.exists()
        pending.rename(out)
    finally:
        if pending.exists():
            shutil.rmtree(pending)
    print(json.dumps(provenance, sort_keys=True), flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--ghost', type=int, required=True)
    parser.add_argument('--table', type=Path, required=True)
    parser.add_argument('--coverage', type=Path, required=True)
    main(parser.parse_args())
