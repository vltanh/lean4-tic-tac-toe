"""Group replayable response books; no search or mathematical decisions.

Usage: python3 pack.py --output strategy.json.gz PRIMARY.json REFLECTED.json EXCEPTION.json
Inputs are the 117-entry primary family, the 116-entry reflected family,
and the exceptional five-round position, all accepted by verify.py.
The independent verifier checks the resulting archive from scratch.
"""
import argparse
import gzip
import hashlib
import json
from pathlib import Path


def pack(families):
    handoffs, nodes, roots = [], [], []
    handoff_ids, node_ids = {}, {}

    def node(data):
        x, o = sorted(data['x']), sorted(data['o'])
        assert len(set(x)) == len(x) == len(o) == len(set(o))
        assert not set(x) & set(o) and data.get('unknown', []) == []
        book = {int(p): reply for p, reply in data['book'].items()}
        assert len(book) == len(data['book'])
        assert set(book) == set(range(125)) - set(x) - set(o)
        position = (tuple(x), tuple(o))
        if position in node_ids:
            return node_ids[position]
        grouped = {}
        for xp in sorted(book):
            yp, cert = book[xp]
            if isinstance(cert, dict):
                kind, target = 'node', node(cert)
            elif cert == 'OWIN':
                kind, target = 'win', 0
            else:
                axis, masks = cert
                key = (axis, tuple(masks))
                if key not in handoff_ids:
                    handoff_ids[key] = len(handoffs)
                    handoffs.append([axis, masks])
                kind, target = 'handoff', handoff_ids[key]
            grouped.setdefault((yp, kind, target), []).append(xp)
        i = len(nodes)
        nodes.append({'x': x, 'o': o, 'replies': [
            [yp, kind, target, moves]
            for (yp, kind, target), moves in sorted(grouped.items())]})
        node_ids[position] = i
        return i

    for family in families:
        assert family.get('unknown', []) == []
        if 'book' in family:
            roots.append({'position': node(family)})
            continue
        a3, o3 = set(family['a3']), set(family['o3'])
        domain = set(range(125)) - a3 - o3 - {4, 120}
        assert set(map(int, family['families'])) in (domain, domain - {124})
        roots.append({'a3': sorted(a3), 'o3': sorted(o3), 'families': [
            [int(a), node(data)] for a, data in sorted(
                family['families'].items(), key=lambda item: int(item[0]))]})
    return {'format': 'five-cube-response-book-v1', 'roots': roots,
            'handoffs': handoffs, 'nodes': nodes}


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Assertions required')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', required=True, type=Path)
    parser.add_argument('inputs', nargs='+', type=Path)
    args = parser.parse_args()
    archive = pack([json.loads(path.read_text()) for path in args.inputs])
    raw = json.dumps(archive, separators=(',', ':')).encode()
    compressed = gzip.compress(raw, compresslevel=9, mtime=0)
    args.output.write_bytes(compressed)
    print(len(archive['nodes']), 'response positions;', len(archive['handoffs']),
          'distinct handoffs;', len(compressed), 'compressed bytes')
    print('SHA256', hashlib.sha256(compressed).hexdigest())
