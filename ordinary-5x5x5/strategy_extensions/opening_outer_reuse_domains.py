"""Regenerate the exact physical domains for outer and startup source reuse."""
if not __debug__:
    raise RuntimeError('Assertions are required.')

from collections import Counter
from functools import lru_cache
from itertools import combinations, product

BOARD = frozenset(range(125))
K = frozenset((4, 33, 62, 91))
O5 = K | {0}
A = frozenset((1, 120))
B = A | {124}
SOURCE_B = frozenset((19, 100, 120, 124))
SOURCE_O = K | {0, 24}
STARTUP = frozenset((1, 24, 104, 120, 124))
STARTUP_O = O5 | {100}


def make_lines():
    result = set()
    for start in product(range(5), repeat=3):
        for step in product((-1, 0, 1), repeat=3):
            if not any(step):
                continue
            points = [tuple(start[j] + k * step[j] for j in range(3)) for k in range(5)]
            if all(0 <= p < 5 for point in points for p in point):
                result.add(frozenset(25*x+5*y+z for x, y, z in points))
    assert len(result) == 109
    return tuple(sorted(result, key=lambda e: tuple(sorted(e))))


LINES = make_lines()
G = tuple(25*x+5*(4-z)+(4-y)
          for x, y, z in ((p//25, p//5 % 5, p % 5) for p in range(125)))
J = tuple(25*y+5*(4-z)+(4-x)
          for x, y, z in ((p//25, p//5 % 5, p % 5) for p in range(125)))
MAPS = {'G': G, 'J': J}
BACK = {name: tuple(mapping.index(p) for p in range(125)) for name, mapping in MAPS.items()}
CORNERS = {'G': 24, 'J': 104}
MARKERS = {'G': 100, 'J': 20}
IDENTITY = tuple(range(125))
XY = tuple(25*(p//5 % 5)+5*(p//25)+p % 5 for p in range(125))
ALL_MAPS = {**MAPS, 'identity': IDENTITY, 'XY': XY}
ALL_BACK = {name: tuple(mapping.index(p) for p in range(125))
            for name, mapping in ALL_MAPS.items()}


def cells(value):
    assert isinstance(value, (list, tuple, set, frozenset))
    assert all(type(p) is int and p in BOARD for p in value)
    assert len(set(value)) == len(value)
    return frozenset(value)


def image(value, mapping):
    return frozenset(mapping[p] for p in value)


def won(x):
    return any(line <= x for line in LINES)


def holes(x, o):
    return frozenset(next(iter(line-x)) for line in LINES
                     if not line & o and len(line & x) == 4)


def max_live(x, o):
    return max((len(line & x) for line in LINES if not line & o), default=0)


def choose(x):
    if 100 in x and 24 not in x:
        return 'G'
    if 20 in x and 104 not in x:
        return 'J'
    raise AssertionError(('Outside the two outer-source regions', sorted(x)))


@lru_cache(maxsize=1)
def quiet_regions():
    raw, quiet = {}, {}
    for name in MAPS:
        marker, q = MARKERS[name], CORNERS[name]
        raw[name] = {B | {marker} | frozenset(pair)
                     for pair in combinations(sorted(BOARD-B-O5-{marker, q}), 2)}
        assert len(raw[name]) == 6555 and all(not won(x) for x in raw[name])
        quiet[name] = frozenset(x for x in raw[name] if not holes(x, O5))
        assert len(quiet[name]) == 6546
    return raw, quiet


@lru_cache(maxsize=1)
def delayed_domain():
    """Unique-four X6, then actual X7=124, in either outer-source region."""
    result = {}
    for line in LINES:
        if line & O5:
            continue
        for h in line-A-{124}:
            core = A | (line-{h})
            if len(core) > 6 or 124 in core:
                continue
            for extra in combinations(sorted(BOARD-core-O5-{h, 124}), 6-len(core)):
                x6 = core | frozenset(extra)
                x7 = x6 | {124}
                if won(x6) or holes(x6, O5) != {h}:
                    continue
                if not ((100 in x7 and 24 not in x7) or (20 in x7 and 104 not in x7)):
                    continue
                name = choose(x7)
                q = CORNERS[name]
                assert not won(x7) and not x7 & (O5 | {h})
                assert not x7 & (O5 | {q})
                virtual_x7 = image(x7, MAPS[name])
                assert SOURCE_B <= virtual_x7 and not virtual_x7 & SOURCE_O
                assert not won(virtual_x7)
                if q != h:
                    assert holes(x7, O5 | {q}) == {h}
                    assert O5 | {h, q} == (O5 | {q}) | {h}
                key = (x6, h)
                value = (name, q, x7)
                assert key not in result or result[key] == value
                result[key] = value
    return result


def geometry():
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    for name, mapping in MAPS.items():
        assert set(mapping) == BOARD
        assert all(BACK[name][mapping[p]] == p == mapping[BACK[name][p]] for p in BOARD)
        assert {image(line, mapping) for line in LINES} == set(LINES)
        assert image(O5 | {CORNERS[name]}, mapping) == SOURCE_O
        assert image(B | {MARKERS[name]}, mapping) == SOURCE_B
    assert any(J[J[p]] != p for p in BOARD)
    raw, quiet = quiet_regions()
    union = quiet['G'] | quiet['J']
    assert len(quiet['G'] & quiet['J']) == 113 and len(union) == 12979
    assert Counter(choose(x) for x in union) == {'G': 6546, 'J': 6433}
    both_pair = {x for x in union if x & {24, 100} and x & {20, 104}}
    assert len(both_pair) == 341 and len(union-both_pair) == 12638
    for x in union:
        name = choose(x)
        assert len(x) == 6 and B <= x and not x & O5
        assert not won(x) and max_live(x, O5) <= 3
        q = CORNERS[name]
        assert q in BOARD-x-O5 and max_live(x, O5 | {q}) <= 3
        assert SOURCE_B <= image(x, MAPS[name])
    delayed = delayed_domain()
    delayed_routes = Counter()
    for (x6, h), (name, q, x7) in delayed.items():
        delayed_routes['already_corner' if h == q else 'commuted_block'] += 1
        # Each forced sixth position is reachable from at least one quiet X5
        # with the same fixed anchors, although no preceding policy is claimed.
        assert any(not won(x6-{p}) and not holes(x6-{p}, K) for p in x6-A)
    return {'quiet_raw_each': 6555, 'quiet_each': 6546, 'current_four_exclusions_each': 9,
            'quiet_overlap': 113, 'quiet_union': len(union), 'priority_roots': {'G': 6546, 'J': 6433},
            'overlap_with_crossed_outer_scope': 341, 'new_beyond_crossed_outer_scope': 12638,
            'ordered_X7_choices': len(union)*113,
            'delayed_forced_X6_roots': len(delayed), 'delayed_routes': dict(delayed_routes),
            'maximum_round': 8}


@lru_cache(maxsize=1)
def startup_region():
    roots = frozenset(STARTUP | {p} for p in BOARD-STARTUP-O5)
    assert len(roots) == 115
    assert all(not won(x) and not holes(x, O5) for x in roots)
    assert image(STARTUP, XY) == STARTUP and image(O5, XY) == O5
    assert {image(line, XY) for line in LINES} == set(LINES)
    assert XY[100] == 20 and XY[20] == 100
    return roots


def accepts_quiet(x):
    x = cells(x)
    return (len(x) == 6 and B <= x and not x & O5 and not won(x)
            and not holes(x, O5)
            and ((100 in x and 24 not in x) or (20 in x and 104 not in x)
                 or STARTUP <= x))


def quiet_choice(x):
    assert accepts_quiet(x)
    if 100 in x and 24 not in x:
        return 'outer124', 'G', 24
    if 20 in x and 104 not in x:
        return 'outer124', 'J', 104
    assert STARTUP <= x
    return ('startup', 'XY', 20) if 100 in x else ('startup', 'identity', 100)


@lru_cache(maxsize=1)
def quiet_domain():
    _, quiet = quiet_regions()
    startup = startup_region()
    broad = quiet['G'] | quiet['J']
    assert not broad & startup and len(broad | startup) == 13094
    return broad | startup


@lru_cache(maxsize=1)
def literal_domain():
    """Twelve exact delayed roots, regenerated from the four cross-pair lines."""
    result = {}
    for a in (24, 100):
        for b in (20, 104):
            line, = [e for e in LINES if {a, b} <= e]
            assert not line & (A | O5)
            for h in line-{a, b}:
                x6 = A | (line-{h})
                x7 = x6 | {124}
                assert len(x6) == 6 and not x7 & (O5 | {h})
                assert holes(x6, O5) == {h} and not won(x7)
                assert max_live(x6, O5 | {h}) <= 2
                result[x7, h] = x6
    assert len(result) == 12
    return result


@lru_cache(maxsize=1)
def all_delayed_domain():
    result = set(delayed_domain()) | {(x6, h) for (_, h), x6 in literal_domain().items()}
    assert len(result) == 716
    return frozenset(result)


def residual_census():
    """Exact subtraction from the prior quiet-setup obligations, without discovery data."""
    from forced_fifth_clean import strategy as clean
    import opening_transversal_roots as prior

    c = O5 | {124}
    stars = [line for line in LINES if not line & c and line & A]
    nonstars = [line for line in LINES if not line & c and not line & A]
    assert len(stars) == 6 and len(nonstars) == 62
    assert {h for line in stars for h in line-A}-set(clean.HOLES) == {20, 24, 100, 104}
    star_residual = {(A | (line-{h}) | {p}, h)
                     for line in stars for h in line-A if h not in clean.HOLES
                     for p in BOARD-(A | (line-{h}))-c-{h}}
    nonstar_residual = {(A | (line-{h}), h) for line in nonstars for h in line}
    completed = {(A | (line-{h}) | {p}, h)
                 for line in stars for h in line-A if h in clean.HOLES
                 for p in BOARD-(A | (line-{h}))-c-{h}}
    assert len(star_residual) == 452 and len(nonstar_residual) == 310
    assert len(completed) == 2260 and not completed & (star_residual | nonstar_residual)
    delayed = all_delayed_domain()
    assert delayed <= completed | star_residual | nonstar_residual
    new_delayed = delayed & (star_residual | nonstar_residual)
    remaining = (star_residual | nonstar_residual)-new_delayed
    assert len(delayed & completed) == 694 and len(new_delayed) == 22
    assert len(remaining & star_residual) == 446 and len(remaining & nonstar_residual) == 294
    quiet = quiet_domain()
    prior_quiet = {frozenset(x) | {124} for x in prior.book().roots}
    assert len(prior_quiet) == 9 and not quiet & prior_quiet
    assert all(not holes(x-{124}, K) and not holes(x, O5) and not won(x) for x in quiet)
    report = {'quiet_broad': 12979, 'quiet_startup': 115, 'new_quiet_union': 13094,
              'prior_nine_overlap': 0, 'quiet_prior_residual': 259737,
              'quiet_remaining': 246643, 'broad_delayed': 713,
              'literal_delayed': 12, 'delayed_overlap': 9, 'combined_delayed': 716,
              'delayed_previously_complete': 694, 'new_delayed': 22,
              'delayed_remaining': 740, 'remaining_star': 446, 'remaining_nonstar': 294}
    return report, frozenset(new_delayed), frozenset(remaining)

