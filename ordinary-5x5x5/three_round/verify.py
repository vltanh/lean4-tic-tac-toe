"""Independently replay nested ordinary-game response books.

This checker uses the standard-library exact planar-game solver and
transversal matching checker; it does not import the discovery code,
the C++ detector, or its catalogs or SAT solver.
"""
from pathlib import Path
from functools import lru_cache
import gzip
import json
import sys

ROOT = Path(__file__).resolve().parent
CASE = ROOT.parent
sys.path.insert(0, str(CASE))
from four_round.verify import BOARD, LINES, transform, defender, covers_twice

assert BOARD == set(range(125)) and len(LINES) == 109
assert len({frozenset(line) for line in LINES}) == 109
assert all(len(line) == 5 and set(line) <= BOARD for line in LINES)
ORIENTED = [{p: transform(p, axis) for p in BOARD} for axis in range(3)]
assert all(set(mapped.values()) == BOARD for mapped in ORIENTED)

cache = set()
nodes = terminals = 0
max_round = 0
verified_nodes = {}


def unique_object(pairs):
    obj = dict(pairs)
    assert len(obj) == len(pairs), "Duplicate JSON object key"
    return obj


def load_json(filename):
    return json.loads(Path(filename).read_text(), object_pairs_hook=unique_object)


def won(marks):
    return any(set(line) <= marks for line in LINES)


def cells(value):
    assert isinstance(value, list)
    assert all(type(p) is int and p in BOARD for p in value)
    assert len(value) == len(set(value))
    return set(value)


def indexed_book(value):
    assert isinstance(value, dict)
    assert all(isinstance(k, str) and k.isdecimal() and str(int(k)) == k for k in value)
    result = {int(p): entry for p, entry in value.items()}
    assert len(result) == len(value)
    return result


@lru_cache(maxsize=None)
def local_setup(o, axis, masks):
    """The local games depend on O and the reserved supports, not on X."""
    mapped = ORIENTED[axis]
    local = frozenset(p for p in BOARD if masks[mapped[p] % 5] >> (mapped[p] // 5) & 1)
    planar, cross = [[] for _ in range(5)], []
    for line in LINES:
        if not o.isdisjoint(line):
            continue
        layers = {mapped[p] % 5 for p in line}
        if len(layers) > 1:
            cross.append(line)
        else:
            layer = next(iter(layers))
            planar[layer].append(masks[layer] & sum(1 << (mapped[p] // 5) for p in line))
    assert all(defender(tuple(sorted(set(es)))) for es in planar)
    return local, tuple(cross)


def check_cert(x, o, cert):
    if cert == "OWIN":
        assert won(o)
        return
    assert isinstance(cert, list) and len(cert) == 2
    axis, masks = cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(mask) is int and 0 <= mask < (1 << 25) for mask in masks)
    local, cross = local_setup(frozenset(o), axis, tuple(masks))
    assert not local & (x | o)
    assert covers_twice(cross, BOARD - x - o - local)


def verify_node(data, expected=None):
    global nodes, terminals, max_round
    assert isinstance(data, dict)
    x, o = cells(data["x"]), cells(data["o"])
    assert not x & o
    assert len(x) == len(o) and not won(x) and not won(o)
    if expected is not None:
        assert (x, o) == expected
    if id(data) in verified_nodes:
        assert verified_nodes[id(data)] is data
        return
    assert data.get("unknown", []) == []
    book = indexed_book(data["book"])
    assert set(book) == BOARD - x - o
    nodes += 1
    for xp, entry in book.items():
        assert isinstance(entry, list) and len(entry) == 2
        yp, cert = entry
        assert type(yp) is int and yp in BOARD - x - o - {xp}
        xx, oo = x | {xp}, o | {yp}
        assert not won(xx)
        max_round = max(max_round, len(oo))
        if isinstance(cert, dict):
            verify_node(cert, (xx, oo))
        else:
            terminals += 1
            key = (tuple(sorted(xx)), tuple(sorted(oo)), json.dumps(cert))
            if key not in cache:
                check_cert(xx, oo, cert)
                cache.add(key)
    verified_nodes[id(data)] = data


def verify_families(data, excluded=frozenset(), fixed_reply=None):
    """Check the full F domain and exact ordinary five-round roots."""
    assert isinstance(data, dict) and data.get("unknown", []) == []
    a3, o3 = cells(data["a3"]), cells(data["o3"])
    assert len(a3) == len(o3) == 3 and not a3 & o3
    assert o3 == {33, 62, 91}
    assert 4 not in a3 | o3 and 120 not in a3 | o3
    assert all(len(a3 & set(line)) <= 2 for line in LINES)
    assert any(set(line) == o3 | {4, 120} for line in LINES)
    families = indexed_book(data["families"])
    ordinary_domain = BOARD - a3 - o3 - {4, 120}
    assert excluded <= ordinary_domain
    assert set(families) == ordinary_domain - excluded
    assert len(families) == 117 - len(excluded)
    for a, node in families.items():
        x, o = cells(node["x"]), cells(node["o"])
        assert x == a3 | {a, 120}
        assert o3 | {4} <= o and len(o) == 5
        assert len(o - o3 - {4}) == 1 and not x & o
        if fixed_reply is not None:
            assert o == o3 | {4, fixed_reply}
        verify_node(node, (x, o))
    return a3, o3, families






def verify_three_round_alternate(primary, reflected, exception):
    """Use O4=0 against the early X4=4 endpoint block.

    This needs the117 original F rows,116 reflected rows with fixed
    O5=124 (excluding a=124), and the one exceptional five-round book.
    """
    a3, o3, families = verify_families(primary)
    other_a, other_o, other_families = verify_families(
        reflected, excluded=frozenset({124}), fixed_reply=124)
    symmetry = lambda p: 124 - p
    assert other_a == {symmetry(p) for p in a3} and other_o == o3
    assert {symmetry(p) for p in o3} == o3
    assert {frozenset(symmetry(p) for p in line) for line in LINES} == {
        frozenset(line) for line in LINES}
    assert 0 not in a3 | o3 and 124 not in a3 | o3 | {4, 120}
    verify_node(exception, (a3 | {4, 120}, o3 | {0, 124}))
    branches = reflected_branches = 0
    for x4 in BOARD - a3 - o3:
        o4 = 0 if x4 == 4 else 4
        xx4, oo4 = a3 | {x4}, o3 | {o4}
        assert o4 not in a3 | o3 | {x4}
        for x5 in BOARD - xx4 - oo4:
            xx5 = xx4 | {x5}
            assert not won(xx5)
            branches += 1
            if x4 == 4:
                if x5 == 120:
                    assert 124 in BOARD - xx5 - oo4
                    assert cells(exception["x"]) == xx5
                    assert cells(exception["o"]) == oo4 | {124}
                else:
                    assert 120 in BOARD - xx5 - oo4
                    node = other_families[symmetry(x5)]
                    assert cells(node["x"]) == {symmetry(p) for p in xx5}
                    assert cells(node["o"]) == {symmetry(p) for p in oo4 | {120}}
                    reflected_branches += 1
            elif x4 not in {4, 120} and x5 != 120:
                assert 120 not in xx5 | oo4 and won(oo4 | {120})
            else:
                a = x5 if x4 == 120 else x4
                node = families[a]
                assert cells(node["x"]) == xx5
                extra = cells(node["o"]) - oo4
                assert len(extra) == 1 and next(iter(extra)) in BOARD - xx5 - oo4
    assert branches == 119 * 117 and reflected_branches == 116
    print("Verified alternate-endpoint ordinary strategy from three rounds:",
          sorted(a3), sorted(o3), "X4 choices119, X4/X5 branches", branches,
          "reflected branches", reflected_branches, flush=True)


def load_archive(path):
    """Decode the shared proof without assuming its conclusions."""
    with gzip.open(path, 'rt', encoding='utf-8') as source:
        archive = json.load(source, object_pairs_hook=unique_object)
    assert archive['format'] == 'five-cube-response-book-v1'
    handoffs, encoded = archive['handoffs'], archive['nodes']
    assert isinstance(handoffs, list) and isinstance(encoded, list)
    decoded = []
    for i, node in enumerate(encoded):
        book = {}
        assert isinstance(node['replies'], list)
        for row in node['replies']:
            assert isinstance(row, list) and len(row) == 4
            yp, kind, target, moves = row
            assert type(yp) is int and yp in BOARD
            assert type(target) is int
            if kind == 'node':
                assert 0 <= target < i
                cert = decoded[target]
            elif kind == 'handoff':
                assert 0 <= target < len(handoffs)
                cert = handoffs[target]
            else:
                assert kind == 'win' and target == 0
                cert = 'OWIN'
            assert isinstance(moves, list) and moves
            for xp in moves:
                assert type(xp) is int and xp in BOARD and str(xp) not in book
                book[str(xp)] = [yp, cert]
        decoded.append({'x': node['x'], 'o': node['o'], 'book': book})
    roots = []
    for root in archive['roots']:
        if 'position' in root:
            i = root['position']
            assert type(i) is int and 0 <= i < len(decoded)
            roots.append(decoded[i])
            continue
        families = {}
        for a, i in root['families']:
            assert type(a) is int and a in BOARD and str(a) not in families
            assert type(i) is int and 0 <= i < len(decoded)
            families[str(a)] = decoded[i]
        roots.append({'a3': root['a3'], 'o3': root['o3'], 'families': families})
    return roots


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions required")
    if len(sys.argv) == 1 or (len(sys.argv) == 3 and sys.argv[1] == '--archive'):
        path = ROOT / 'strategy.json.gz' if len(sys.argv) == 1 else Path(sys.argv[2])
        data = load_archive(path)
        assert len(data) == 3 and cells(data[0]['a3']) == {1, 57, 67}
        verify_three_round_alternate(*data)
        assert max_round <= 7
        print('Verified archive:', nodes, 'distinct response positions,', terminals,
              'terminal replies, maximum round', max_round, flush=True)
        sys.exit(0)
    if len(sys.argv) > 2 and sys.argv[1] in {"--families", "--three-round-alternate"}:
        mode, filenames = sys.argv[1], sys.argv[2:]
        data = [load_json(filename) for filename in filenames]
        if mode == "--families":
            for datum in data:
                verify_families(datum)
        else:
            assert len(data) == 3
            verify_three_round_alternate(*data)
        print("Verified", mode, "nodes", nodes, "terminal replies", terminals,
              "unique terminal checks", len(cache), "maximum round", max_round, flush=True)
        sys.exit(0)
    for filename in sys.argv[1:]:
        data = load_json(filename)
        verify_node(data)
        print("Verified", filename, "nodes", nodes, "terminal replies", terminals,
              "unique terminal checks", len(cache), "maximum round", max_round, flush=True)
