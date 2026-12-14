"""Exact geometry for the 117 ordinary both-corner fifth-move positions."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb

BOARD = frozenset(range(125))
O4 = frozenset((4, 33, 62, 91))
PHYSICAL = frozenset((0, 1, 120, 124))
H = frozenset((19, 24, 100, 120))
B = H | {124}
O5 = O4 | {0}
C = O5 | {124}
E6 = O5 | {31}
E7 = E6 | {93}
D1 = frozenset((0, 31, 93, 124))
D2 = frozenset((24, 43, 81, 100))
D3 = frozenset((20, 41, 83, 104))
PAIR_LINES = (frozenset((24, 48, 72, 96, 120)),
              frozenset((100, 105, 110, 115, 120)))
G = tuple(25*(p//25)+5*(4-p % 5)+(4-p//5 % 5) for p in range(125))
XYH = tuple(25*(p//5 % 5)+5*(4-p % 5)+(4-p//25) for p in range(125))
MAPS = {'G': G, 'XYH': XYH}
INVERSES = {name: tuple(f.index(p) for p in range(125)) for name, f in MAPS.items()}


def make_lines():
    result = set()
    for start in product(range(5), repeat=3):
        for direction in product((-1, 0, 1), repeat=3):
            if next((q for q in direction if q), 0) != 1:
                continue
            points = [tuple(start[j]+i*direction[j] for j in range(3)) for i in range(5)]
            if all(0 <= q < 5 for p in points for q in p):
                result.add(frozenset(25*x+5*y+z for x, y, z in points))
    assert len(result) == 109
    assert all(len(a & b) <= 1 for a, b in combinations(result, 2))
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = make_lines()


def cells(value):
    assert isinstance(value, (list, tuple, set, frozenset))
    assert all(type(p) is int and p in BOARD for p in value)
    assert len(value) == len(set(value))
    return frozenset(value)


def image(points, mapping):
    return frozenset(mapping[p] for p in points)


def won(x):
    return any(e <= x for e in LINES)


def holes(x, o):
    return frozenset(next(iter(e-x)) for e in LINES if not e & o and len(e & x) == 4)


def max_live(x, o):
    return max((len(e & x) for e in LINES if not e & o), default=0)


def fork_points(x, o):
    counts = Counter(p for e in LINES if not e & o and len(e & x) == 3 for p in e-x)
    return frozenset(p for p, n in counts.items() if n > 1)


def normalized_root(x5):
    x = cells(x5)
    assert len(x) == 5 and PHYSICAL <= x and not x & O4 and not won(x)
    name = 'G' if not x & D2 else 'XYH'
    assert not x & (D2 if name == 'G' else D3)
    xx = image(x, MAPS[name])
    assert H <= xx and not xx & (O4 | D1)
    assert image(O4, MAPS[name]) == O4
    return xx, INVERSES[name][0], name


@lru_cache(maxsize=1)
def early_fours():
    result = {}
    for line in PAIR_LINES:
        for pair in combinations(sorted(line-H), 2):
            x = H | frozenset(pair)
            h, = line-x
            assert holes(x, O5) == {h}
            result[x] = h
    assert len(result) == 6
    return result


@lru_cache(maxsize=1)
def interception_fours():
    result = {}
    for pair in combinations(sorted(BOARD-B-E6), 2):
        x = B | frozenset(pair)
        hs = holes(x, E6)
        assert not won(x) and len(hs) <= 1
        if hs:
            h, = hs
            result[x] = h
    assert len(result) == 15
    return result


def literal_domain():
    return {(x | {93}, E6 | {h}): h for x, h in interception_fours().items()}


@lru_cache(maxsize=1)
def later_domains():
    """All main X8 fours, with exact shared H9 source domains."""
    variables = tuple(sorted(BOARD-B-E7))
    rank = {p: i for i, p in enumerate(variables)}
    frames, parents = {}, {}
    kinds = Counter()
    for line_number, line in enumerate(LINES):
        if line & E7 or not line & B:
            continue
        assert len(line & B) <= 2
        for h in sorted(line-B):
            core = B | (line-{h})
            if len(core) == 7:
                label = 'pair_'+str(line_number)+'_'+str(h)
                degree, total = 2, 5995
                roots = (core | {p} for p in sorted(BOARD-core-E7-{h}))
                kinds['pair_frames'] += 1
            else:
                assert len(core) == 8
                index = sum(comb(rank[p], k) for k, p in enumerate(sorted(core-B), 1))
                label = 'single_'+str(index)
                degree, total = 1, 109
                roots = (core,)
                kinds['single_frames'] += 1
            before = E7 | {h}
            assert label not in frames and not core & before
            assert len(core)+degree == len(before)+1 == 9
            assert comb(len(BOARD-core-before), degree) == total
            assert max_live(core, before)+degree <= 4
            frames[label] = (core, before, degree, total, 0)
            for x8 in roots:
                assert len(x8) == 8 and not won(x8) and holes(x8, E7) == {h}
                assert x8 not in parents
                parents[x8] = (label, h)
                kinds['pair_parents' if degree == 2 else 'single_parents'] += 1
    assert kinds == {'pair_frames': 15, 'single_frames': 40,
                     'pair_parents': 1650, 'single_parents': 40}
    assert len(frames) == 55 and len(parents) == 1690
    return frames, parents


def census():
    for name, f in MAPS.items():
        assert set(f) == BOARD
        assert {image(e, f) for e in LINES} == set(LINES)
        assert all(INVERSES[name][f[p]] == p for p in BOARD)
    roots = {PHYSICAL | {p} for p in BOARD-PHYSICAL-O4}
    normalized = Counter()
    for x in roots:
        xx, q, name = normalized_root(x)
        assert q in BOARD-x-O4 and image(O4 | {q}, MAPS[name]) == O5
        assert not holes(x, O4) and max_live(x, O4) <= 3
        normalized[xx] += 1
    initial = BOARD-H-O4-D1
    assert len(roots) == 117 and len(initial) == len(normalized) == 113
    assert set(normalized) == {H | {p} for p in initial}
    assert Counter(normalized.values()) == {1: 109, 2: 4}
    assert {e for e in LINES if not e & O5 and len(e & H) == 2} == set(PAIR_LINES)
    assert max_live(H, O5) == 2

    sixth, reached_six = Counter(), set()
    for t in initial:
        x5 = H | {t}
        for p in BOARD-x5-O5:
            x6 = x5 | {p}
            assert not won(x6)
            hs = holes(x6, O5)
            assert len(hs) <= 1
            reached_six.add(x6)
            if hs:
                assert x6 in early_fours() and hs == {early_fours()[x6]}
                sixth['forced_four'] += 1
            elif p == 124:
                assert B <= x6 and not x6 & {31, 93}
                sixth['interception124'] += 1
            else:
                assert 124 in BOARD-x6-O5
                assert not holes(x6, C) and max_live(x6, C) <= 3
                # Every following X7 is nonwinning and lies in corner_normal.
                assert H <= x6 and not x6 & C
                sixth['normal124'] += 1
    assert len(reached_six) == 6667
    assert sixth == {'forced_four': 12, 'interception124': 113, 'normal124': 12870}

    early_retimings = 0
    for x6, h in early_fours().items():
        actual_o6 = O5 | {h}
        assert max_live(x6, actual_o6) <= 2
        for p in BOARD-x6-actual_o6-{124}:
            x7 = x6 | {p}
            assert not won(x7) and H <= x7 and not x7 & C
            assert holes(x7, C) == {h} and C | {h} == actual_o6 | {124}
            early_retimings += 1
        x7 = x6 | {124}
        assert not won(x7) and holes(x7, E6) == {h}
        assert E6 | {h} == actual_o6 | {31}
    assert early_retimings == 672

    prefixes, reached_seven = Counter(), set()
    for t in initial:
        x6 = B | {t}
        assert not won(x6) and not holes(x6, O5) and 31 in BOARD-x6-O5
        for p in BOARD-x6-E6:
            x7 = x6 | {p}
            reached_seven.add(x7)
            assert not won(x7) and len(holes(x7, E6)) <= 1
            assert not fork_points(x7, E6)
            hs = holes(x7, E6)
            if hs:
                assert x7 in interception_fours() and 93 not in x7
                prefixes['forced'] += 1
            elif p == 93:
                prefixes['guard118' if t == 112 else 'guard112'] += 1
            else:
                assert 93 in BOARD-x7-E6 and not holes(x7, E7)
                prefixes['main'] += 1
    expected = {B | frozenset(pair) for pair in combinations(sorted(BOARD-B-E6), 2)}
    assert reached_seven == expected and len(expected) == 6441
    assert prefixes == {'forced': 30, 'guard112': 112, 'guard118': 1, 'main': 12626}
    assert sum(prefixes.values()) == 12769
    commutations = 0
    for x7, h in interception_fours().items():
        actual_o7 = E6 | {h}
        assert not holes(x7, actual_o7) and 93 in BOARD-x7-actual_o7
        for p in BOARD-x7-actual_o7:
            x8 = x7 | {p}
            assert not won(x8)
            if p != 93:
                assert holes(x8, E7) == {h} and E7 | {h} == actual_o7 | {93}
                assert B <= x8 and len(x8-B) == 3 and not x8 & E7
                commutations += 1
    assert commutations == 1650 and len(literal_domain()) == 15
    later_frames, later_parents = later_domains()
    return {
        'physical_initial_roots': 117, 'canonical_initial_roots': 113,
        'normalization_multiplicities': dict(Counter(normalized.values())),
        'canonical_sixth_histories': dict(sixth), 'canonical_sixth_sets': 6667,
        'early124_seventh_histories': dict(prefixes), 'early124_histories': 12769,
        'early124_seventh_sets': 6441, 'early_four_retimings': 672,
        'early_four_double_retimings': 6, 'forced_interception_parents': 15,
        'forced_interception_retimings': 1650, 'literal_guards': 15,
        'main_forced_parents': len(later_parents), 'shared_ninth_round_frames': 15,
        'individual_ninth_round_frames': 40,
        'ninth_round_source_positions': sum(spec[3] for spec in later_frames.values()),
    }
