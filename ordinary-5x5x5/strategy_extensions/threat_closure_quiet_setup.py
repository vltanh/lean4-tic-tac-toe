"""Move-order reductions for the main quiet fifth-move setup.

This is a partial opening adapter with two explicit unresolved domains, not
a complete strategy from X5.  Its closed branches use the published
normal_six and forced_fifth_clean theorems, without a new response table.
"""
from itertools import combinations, product
import json
from math import comb
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
sys.path.insert(0, str(CASE))
sys.path.insert(0, str(HERE))
from three_round.verify import check_cert
from normal_six import strategy as normal
from forced_fifth_clean import strategy as clean
from forced_fifth121 import strategy as row121
from forced_fifth_neighbors import strategy as neighbors
import threat_closure_early124_nonstar as early_nonstar
import opening_transversal_roots as quiet_roots
import opening_outer_reuse as outer_reuse

BOARD = frozenset(range(125))
B = frozenset((1, 120))
O4 = frozenset((4, 33, 62, 91))
O5 = O4 | {0}
C = O5 | {124}
TERMINAL = frozenset(('handoff', 'OWIN', 'DRAW'))


def geometry():
    result = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((n for n in direction if n), 0) != 1:
            continue
        for origin in product(range(5), repeat=3):
            if all(0 <= a + 4*b < 5 for a, b in zip(origin, direction)):
                result.add(frozenset(sum((origin[j] + t*direction[j]) * (25, 5, 1)[j]
                                         for j in range(3)) for t in range(5)))
    assert len(result) == 109
    assert result == set(normal.d.LINES)
    return tuple(sorted(result, key=lambda line: tuple(sorted(line))))


LINES = geometry()


def won(x):
    return any(line <= x for line in LINES)


def fours(x, o):
    return [(next(iter(line-x)), line) for line in LINES
            if not line & o and len(line & x) == 4]


def cells(values, size):
    raw = tuple(values)
    assert all(type(p) is int and p in BOARD for p in raw)
    answer = frozenset(raw)
    assert len(answer) == len(raw) == size
    return answer


class OpenBranch(Exception):
    """An explicit pending O turn outside this partial adapter's theorem."""
    def __init__(self, label, x, o):
        self.state = {'mode': 'unresolved', 'label': label,
                      'x': sorted(x), 'o': sorted(o)}
        super().__init__(label)


class Family:
    def __init__(self, normal_family=None):
        self._normal = normal_family
        self.clean = {}
        self.rows = {}
        self._early_nonstar = None
        self._outer_reuse = None

    @property
    def early_nonstar(self):
        if self._early_nonstar is None:
            self._early_nonstar = early_nonstar.Family()
        return self._early_nonstar

    @property
    def normal(self):
        if self._normal is None:
            self._normal = normal.Family()
        return self._normal

    @property
    def outer_reuse(self):
        if self._outer_reuse is None:
            self._outer_reuse = outer_reuse.Family()
        return self._outer_reuse

    def clean_family(self, h):
        if h not in self.clean:
            self.clean[h] = clean.Family(h)
        return self.clean[h]

    def row_family(self, h):
        if h not in self.rows:
            self.rows[h] = row121.Family() if h == 121 else neighbors.Family(h)
        return self.rows[h]


def wrap(source, child):
    if source in ('early124_nonstar', 'quiet_fifth_roots'):
        if child['kind'] in ('OWIN', 'DRAW'):
            return {'mode': child['kind'], 'x': child['x'], 'o': child['o']}
        return {'mode': 'delegated', 'source': source, 'state': child,
                'x': child['x'], 'o': child['o'],
                'permanent_defense': child['kind'] == 'permanent'}
    if child['mode'] in TERMINAL:
        return child
    return {'mode': 'delegated', 'source': source, 'state': child,
            'x': child['x'], 'o': child['o']}


def start(x5):
    """Play O5=0 at a quiet main root with both 0 and124 free."""
    x = cells(x5, 5)
    assert B <= x and not x & C and not won(x) and not fours(x, O4)
    return 0, {'mode': 'sixth', 'x': sorted(x), 'o': sorted(O5)}


def retime_star(x6, h):
    """Exchange preplayed O5=0 with the forced O6=h, at all20 clean roots."""
    x = cells(x6, 6)
    root = clean.Root(h)
    assert not x & O5 and root.x5 < x and h not in x
    extra, = x-root.x5
    virtual_h, virtual = clean.initial(h)
    assert virtual_h == h
    virtual_zero, child = clean.advance(virtual, extra)
    assert virtual_zero == 0
    assert child['x'] == sorted(x) and child['o'] == sorted(O5 | {h})
    return h, wrap('forced_fifth_clean', child)


def retime_row(x6, h):
    """The same exchange closes all342 early124 current-star-fours."""
    x = cells(x6, 6)
    assert h in (121, 122, 123) and not x & O5 and h not in x
    fixed = B | (frozenset((120, 121, 122, 123, 124)) - {h})
    assert fixed < x
    extra, = x-fixed
    if h == 121:
        virtual_h, virtual = row121.initial()
        virtual_zero, child = row121.advance(virtual, extra, None)
        source = 'forced_fifth121'
    else:
        virtual_h, virtual = neighbors.initial(h)
        virtual_zero, child = neighbors.advance(virtual, extra)
        source = 'forced_fifth_neighbors'
    assert virtual_h == h and virtual_zero == 0
    assert child['x'] == sorted(x) and child['o'] == sorted(O5 | {h})
    return h, wrap(source, child)


def after_six(x6):
    """Reply after actual O5=0.  Early X6=124 remains explicit."""
    x = cells(x6, 6)
    assert B <= x and not x & O5 and not won(x)
    current = fours(x, O5)
    assert len(current) <= 1
    if current and current[0][0] in clean.HOLES and current[0][1] & B:
        return retime_star(x, current[0][0])
    if current and current[0][0] in (121, 122, 123) and current[0][1] & B:
        return retime_row(x, current[0][0])
    if 124 in x:
        if current:
            assert not current[0][1] & B
            reply, child = early_nonstar.start(x)
            return reply, wrap('early124_nonstar', child)
        if x-{124} in quiet_roots.book().roots:
            reply, child = quiet_roots.book().policy(x-{124})
            return reply, wrap('quiet_fifth_roots', child)
        if outer_reuse.accepts_quiet(x):
            reply, child = outer_reuse.start(x)
            return reply, wrap('outer_reuse', child)
        raise OpenBranch('early_124', x, O5)
    if not current or current[0][0] == 124:
        assert not fours(x, C)
        return 124, {'mode': 'normal_wait', 'x': sorted(x), 'o': sorted(C)}
    h, line = current[0]
    assert line.isdisjoint(C)
    assert all(other == line or other & O5 or len(other & x) <= 2 for other in LINES)
    return h, {'mode': 'postponed', 'hole': h,
               'x': sorted(x), 'o': sorted(O5 | {h})}


def advance(node, xp, family=None):
    family = Family() if family is None else family
    x, o = frozenset(node['x']), frozenset(node['o'])
    assert len(x) == len(o) and not x & o and not won(x) and not won(o)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not won(xx)
    mode = node['mode']
    if mode == 'sixth':
        assert len(x) == 5 and o == O5
        reply, child = after_six(xx)
    elif mode == 'normal_wait':
        assert len(x) == 6 and o == C and not fours(x, o)
        reply, source = normal.start(xx, family.normal)
        child = wrap('normal_six', source)
    elif mode == 'postponed':
        h = node['hole']
        assert len(x) == 6 and o == O5 | {h} and h != 124
        if xp == 124:
            if not outer_reuse.accepts_delayed(x, h):
                raise OpenBranch('delayed_124', xx, o)
            reply, source = outer_reuse.delayed_start(x, h, family.outer_reuse)
            child = wrap('outer_reuse', source)
        else:
            assert normal.d.position(xx) == xx
            assert {q for q, _ in fours(xx, C)} == {h}
            virtual_reply, source = normal.start(xx, family.normal)
            assert virtual_reply == h
            assert source['x'] == sorted(xx) and source['o'] == sorted(C | {h})
            reply, child = 124, wrap('normal_six', source)
    else:
        assert mode == 'delegated'
        source = node['state']
        assert source['x'] == sorted(x) and source['o'] == sorted(o)
        if node['source'] == 'normal_six':
            reply, source = normal.advance(source, xp, family.normal)
        elif node['source'] == 'forced_fifth_clean':
            ff = family.clean_family(source['hole']) if len(x) >= 7 else None
            reply, source = clean.advance(source, xp, ff)
        elif node['source'] == 'early124_nonstar':
            reply, source = early_nonstar.advance(source, xp, family.early_nonstar)
        elif node['source'] == 'quiet_fifth_roots':
            reply, source = quiet_roots.advance(source, xp)
        elif node['source'] == 'outer_reuse':
            reply, source = outer_reuse.advance(source, xp, family.outer_reuse)
        else:
            name = node['source']
            assert name in ('forced_fifth121', 'forced_fifth_neighbors')
            h = 121 if name == 'forced_fifth121' else source['hole']
            ff = family.row_family(h) if len(x) >= 7 else None
            reply, source = (row121.advance(source, xp, ff) if h == 121 else
                             neighbors.advance(source, xp, ff))
        child = wrap(node['source'], source)
    assert reply is None or type(reply) is int and reply in BOARD-xx-o
    actual_o = o if reply is None else o | {reply}
    assert child['x'] == sorted(xx) and child['o'] == sorted(actual_o)
    if child['mode'] == 'OWIN':
        assert won(actual_o)
    if child['mode'] == 'handoff':
        check_cert(set(xx), set(actual_o), child['certificate'])
    return reply, child


FIXTURES = (
    (frozenset((1, 2, 3, 5, 6, 32, 93, 120)), 104,
     [0, [6765440, 22758421, 10027899, 20994013, 522592]]),
    (frozenset((1, 32, 45, 57, 70, 93, 95, 120)), 20,
     [0, [1014080, 7001109, 11043707, 12597181, 212335]]),
    (frozenset((1, 2, 27, 32, 52, 77, 93, 120)), 102,
     [0, [7027136, 21912595, 3933051, 13653945, 113017]]),
)


def _verify():
    assert all(len(line & B) <= 1 for line in LINES if not line & O4)
    assert all(len(a & b) <= 1 for a, b in combinations(LINES, 2))
    live = [line for line in LINES if not line & O5]
    two_four_minimum = min(len(B | (a-{h}) | (b-{k}))
                          for a, b in combinations(live, 2)
                          for h in a-B for k in b-B
                          if h not in (B | (a-{h}) | (b-{k}))
                          and k not in (B | (a-{h}) | (b-{k})))
    assert two_four_minimum == 8
    assert [(line, next(iter(line-C))) for line in LINES if len(line & C) == 4] == [
        (frozenset((4, 33, 62, 91, 120)), 120)]
    # Thus no legal O7 can win immediately from C, since120 is already X.
    stars = [line for line in LINES if not line & C and line & B]
    nonstars = [line for line in LINES if not line & C and not line & B]
    assert len(stars) == 6 and len(nonstars) == 62
    star_holes = {h for line in stars for h in line-B}
    assert star_holes-set(clean.HOLES) == {20, 24, 100, 104}
    assert set(clean.HOLES) <= star_holes and len(clean.HOLES) == 20
    retimed = 0
    for h in clean.HOLES:
        root = clean.Root(h)
        for q in BOARD-root.x5-O5-{h}:
            x = root.x5 | {q}
            assert {a for a, _ in fours(x, O5)} == {h} and not won(x)
            reply, child = retime_star(x, h)
            assert reply == h and set(child['o']) == O5 | {h}
            retimed += 1
    assert retimed == 2280
    row_retimed = 0
    for h in (121, 122, 123):
        fixed = B | (frozenset((120, 121, 122, 123, 124)) - {h})
        for q in BOARD-fixed-O5-{h}:
            x = fixed | {q}
            assert not fours(x-{124}, O4) and not won(x)
            reply, child = retime_row(x, h)
            assert reply == h and set(child['o']) == O5 | {h}
            row_retimed += 1
    assert row_retimed == 342
    residual = set()
    for line in stars:
        for h in line-B:
            core = B | (line-{h})
            # All other live lines have at most one fixed X; two future X
            # marks cannot create a second four, even if h is only virtual O.
            assert all(other == line or other & O5 or len(other & core) <= 1
                       for other in LINES)
            if h not in clean.HOLES:
                extras = BOARD-core-C-{h}
                assert len(extras) == 113
                residual.update((core | {q, 124}, h) for q in extras)
    assert len(residual) == 452
    prior_star_residual = set(residual)
    for line in nonstars:
        for h in line:
            core = B | (line-{h})
            assert len(core) == 6
            assert all(other == line or other & O5 or len(other & core) <= 2
                       for other in LINES)
            residual.add((core | {124}, h))
    assert len(residual) == 762 and len({x for x, h in residual}) == 762
    for x, h in residual:
        assert len(x) == 7 and not x & (O5 | {h}) and not won(x)
        assert {a for a, _ in fours(x, O5)} == {h}
        reply, child = after_six(x-{124})
        assert reply == h and child['mode'] == 'postponed'

    # Exact initial domain count from the32 literal four roots, not from an
    # enumeration of all three-variable quiet positions or their move orders.
    initial_fours = {B | (line-{h}) for line in LINES if not line & O4
                     and line & B for h in line-B}
    initial_fours = {x for x in initial_fours if not x & {0, 124}}
    assert len(initial_fours) == 26
    initial_quiet = comb(117, 3)-26
    assert initial_quiet == 260104
    nonstar_roots = {B | (line-{h}) for line in live if 124 in line and not line & B
                     for h in line-{124}}
    assert len(nonstar_roots) == 16
    assert all(len(x) == 6 and not fours(x-{124}, O4) and not won(x)
               for x in nonstar_roots)
    assert nonstar_roots == {x for x, _, _ in early_nonstar.ROOTS.values()}
    early_quiet = initial_quiet-row_retimed-len(nonstar_roots)
    assert early_quiet == 259746

    # Both other body diagonals transport a both-corner X base to corner_normal.
    for swap in (False, True):
        def mapped(p):
            a, b, c = p//25, p//5 % 5, p % 5
            return 25*(b if swap else a) + 5*(4-c) + 4-(a if swap else b)
        assert {mapped(p) for p in BOARD} == BOARD
        assert {frozenset(mapped(p) for p in line) for line in LINES} == set(LINES)
        source_corners = {20, 104} if swap else {24, 100}
        assert {mapped(p) for p in O4 | source_corners} == C
        assert {mapped(p) for p in B | {0, 124}} == {19, 24, 100, 120}

    class FixtureNormal:
        normal_collisions = None
        def __init__(self):
            self.normal = self
        def find(self, x, required=None):
            x = frozenset(x)
            q, certificate = [(q, cert) for points, q, cert in FIXTURES if points == x][0]
            assert required is None or required == q
            check_cert(set(x), set(C | {31, q}), certificate)
            return q, certificate

    family = Family(FixtureNormal())
    routes = (
        ({1, 2, 3, 5, 120}, (6, 32, 93), (124, 31, 104), 'handoff'),
        ({1, 2, 3, 5, 120}, (6, 32, 7), (124, 31, 93), 'OWIN'),
        ({1, 32, 70, 95, 120}, (45, 93, 57), (20, 124, 31), 'handoff'),
        ({1, 2, 27, 52, 120}, (77, 93, 32), (102, 124, 31), 'handoff'),
    )
    actual_replies = 0
    for root, moves, expected, final_mode in routes:
        q5, node = start(root)
        assert q5 == 0
        replies = []
        for xp in moves:
            q, node = advance(node, xp, family)
            replies.append(q)
            actual_replies += 1
        assert tuple(replies) == expected and node['mode'] == final_mode
    _, node = start({1, 11, 16, 57, 120})
    for xp, expected in ((21, 6), (124, 31)):
        q, node = advance(node, xp, family)
        assert q == expected
        actual_replies += 1
    q, node = advance(node, 2, family)
    actual_replies += 1
    if node['mode'] == 'delegated':
        assert node['state']['mode'] == 'ninth'
        xp = min(BOARD-set(node['x'])-set(node['o']))
        q, node = advance(node, xp, family)
        actual_replies += 1
    assert node['mode'] in TERMINAL
    for h in (121, 122, 123):
        fixed = B | (frozenset((120, 121, 122, 123, 124)) - {h})
        _, node = start((fixed-{124}) | {2})
        q, node = advance(node, 124, family)
        assert q == h
        q, node = advance(node, 3, family)
        assert q == 31 and set(node['x']) == fixed | {2, 3}
        assert set(node['o']) == O5 | {h, 31}
        actual_replies += 2
    nonstar_bindings = 0
    for x6 in sorted(nonstar_roots, key=lambda x: tuple(sorted(x))):
        _, node = start(x6-{124})
        h, node = advance(node, 124, family)
        assert node['source'] == 'early124_nonstar'
        assert node['state']['hole'] == h and not node['permanent_defense']
        xp = min(BOARD-set(node['x'])-set(node['o']))
        reply, node = advance(node, xp, family)
        assert node['permanent_defense'] and node['state']['kind'] == 'permanent'
        early_nonstar.check_policy(node['state'])
        q = min(BOARD-set(node['x'])-set(node['o']))
        reply, node = advance(node, q, family)
        assert node['mode'] == 'OWIN' or node['permanent_defense']
        actual_replies += 3
        nonstar_bindings += 1
    assert nonstar_bindings == 16
    quiet_bindings = 0
    for x5 in quiet_roots.book().roots:
        assert not x5 & {0, 124} and quiet_roots.max_live(x5, O4) <= 2
        _, node = start(x5)
        q, node = advance(node, 124, family)
        assert q in (20, 100) and node['source'] == 'quiet_fifth_roots'
        assert node['permanent_defense'] and node['state']['kind'] == 'permanent'
        early_nonstar.check_policy(node['state'])
        xp = min(BOARD-set(node['x'])-set(node['o']))
        _, node = advance(node, xp, family)
        assert node['mode'] == 'OWIN' or node['permanent_defense']
        actual_replies += 2
        quiet_bindings += 1
    assert quiet_bindings == 9 and early_quiet-quiet_bindings == 259737

    # The new quiet regions and delayed blocks adopt the exact published
    # outer/startup sources. Their complete logical source replay is the
    # separate opening_outer_reuse gate; these calls check this dispatcher.
    reuse_counts, new_delayed, remaining = outer_reuse.d.residual_census()
    reused_quiet = outer_reuse.d.quiet_domain()
    reuse_modes, reuse_samples = {}, {}
    for x6 in sorted(reused_quiet, key=lambda x: tuple(sorted(x))):
        assert not fours(x6-{124}, O4) and not fours(x6, O5)
        _, node = start(x6-{124})
        q, node = advance(node, 124, family)
        assert node['mode'] == 'delegated' and node['source'] == 'outer_reuse'
        assert set(node['x']) == x6 and set(node['o']) == O5 | {q}
        orientation = node['state']['orientation']
        reuse_modes[orientation] = reuse_modes.get(orientation, 0)+1
        reuse_samples.setdefault(orientation, node)
        actual_replies += 1
    assert reuse_modes == {'G': 6546, 'J': 6433, 'identity': 114, 'XY': 1}
    for node in reuse_samples.values():
        xp = min(BOARD-set(node['x'])-set(node['o']))
        _, child = advance(node, xp, family)
        assert child['mode'] == 'handoff'
        actual_replies += 1
    newly_closed = {(x6 | {124}, h) for x6, h in new_delayed}
    assert len(newly_closed) == 22 and newly_closed <= residual
    new_late_replies = 0
    for x6, h in sorted(new_delayed, key=lambda row: (tuple(sorted(row[0])), row[1])):
        last = next(p for p in sorted(x6-B) if not fours(x6-{p}, O4))
        _, node = start(x6-{last})
        q, node = advance(node, last, family)
        assert q == h and node['mode'] == 'postponed'
        q, node = advance(node, 124, family)
        assert set(node['x']) == x6 | {124} and set(node['o']) == O5 | {h, q}
        actual_replies += 2
        if node['mode'] != 'handoff':
            assert node['mode'] == 'delegated' and node['source'] == 'outer_reuse'
            assert node['state']['mode'] == 'outer_reuse_later'
            for p in BOARD-set(node['x'])-set(node['o']):
                _, child = advance(node, p, family)
                assert child['mode'] == 'handoff' and len(child['o']) == 8
                new_late_replies += 1
                actual_replies += 1
    residual -= newly_closed
    assert residual == {(x6 | {124}, h) for x6, h in remaining}
    assert len(residual) == 740 and len(residual & prior_star_residual) == 446
    assert len(residual-prior_star_residual) == 294
    assert early_quiet-quiet_bindings-len(reused_quiet) == 246643
    for root, moves, label in (({1, 2, 3, 5, 120}, (124,), 'early_124'),
                               ({1, 32, 70, 95, 120}, (45, 124), 'delayed_124')):
        _, node = start(root)
        try:
            for xp in moves:
                _, node = advance(node, xp, family)
        except OpenBranch as error:
            assert error.state['label'] == label
        else:
            raise AssertionError('An unresolved branch was silently accepted.')
    return {'complete_reduction': True, 'complete_opening_strategy': False,
            'quiet_fifth_roots_with_both_corners_free': initial_quiet,
            'two_four_minimum_X_marks': two_four_minimum,
            'retimed_clean_sixth_roots': retimed,
            'retimed_early124_star_roots': row_retimed,
            'closed_early124_quiet_roots': quiet_bindings+len(reused_quiet),
            'prior_nine_quiet_roots_preserved': quiet_bindings,
            'new_early124_outer_roots': 12979,
            'new_early124_startup_roots': 115,
            'remaining_early124_quiet_roots': early_quiet-quiet_bindings-len(reused_quiet),
            'closed_early124_nonstar_roots': nonstar_bindings,
            'remaining_early124_nonstar_roots': 0,
            'new_delayed_positions': len(newly_closed),
            'new_delayed_actual_later_replies': new_late_replies,
            'remaining_delayed_star_positions': 446,
            'remaining_delayed_nonstar_positions': 294,
            'remaining_delayed_positions': len(residual),
            'actual_source_adapter_replies': actual_replies,
            'normal_literal_fixture_handoffs': 3,
            'normal_actual_win_fixtures': 1,
            'new_response_tables': 0,
            'prior_complete_sources': ['normal_six', 'forced_fifth_clean',
                                       'forced_fifth121', 'forced_fifth_neighbors',
                                       'threat_closure_early124_nonstar',
                                       'opening_transversal_roots', 'opening_outer_reuse'],
            'full_source_gates_replayed': False,
            'corner_normal_transport_identities': 2,
            'empty_board_solution_claimed': False}


def verify():
    from corner_normal.tables import bounded_runtime
    with bounded_runtime():
        return _verify()


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
