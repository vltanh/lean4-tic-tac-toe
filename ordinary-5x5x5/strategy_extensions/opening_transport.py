"""Several simultaneous counter pairs: proof checks and geometric bindings.

The mathematical argument is in opening_transport.md.  This check exercises
its actual response policy on small arbitrary hypergraphs, including pending
virtual replies, and verifies four cube-symmetry bindings.  The geometric
application uses the already published complete normal pair-1,121 theorem;
this command deliberately does not claim to replay that large source book.
"""

from functools import lru_cache
from itertools import combinations, product
import json

from forcing_q3 import BOARD, LINES, line_symmetries


def small_hypergraph_check():
    """Check the policy, not just the ordinary outcome, on 1,486 games.

    There are two three-cell counters, one preclaimed mark of each color,
    two ordinary free cells, and zero, one, or two additional three-cell
    winning sets.  The virtual games ignore O wins, as the theorem requires.
    Every legal ordinary X continuation is explored whenever all four
    virtual completions have a Maker--Breaker defense.
    """
    board = frozenset(range(8))
    pairs = ((0, 1), (2, 3))
    mandatory = (frozenset((0, 1, 4)), frozenset((2, 3, 4)))
    optional = [frozenset(c) for c in combinations(board, 3)
                if frozenset(c) not in mandatory]
    checked = admissible = pending_forcings = ordinary_forcings = 0
    virtual_o_win_cases = 0

    for number in range(3):
        for additions in combinations(optional, number):
            checked += 1
            lines = mandatory + additions

            def won(marks):
                return any(line <= marks for line in lines)

            @lru_cache(None)
            def defend(x, o):
                if won(x):
                    return False
                free = board - x - o
                for a in free:
                    xx = x | {a}
                    if won(xx):
                        return False
                    replies = free - {a}
                    if replies and not any(defend(xx, o | {b}) for b in replies):
                        return False
                return True

            def completions(x, o, unresolved):
                for bits in product((0, 1), repeat=len(unresolved)):
                    yield (x | {pair[b] for pair, b in zip(unresolved, bits)},
                           o | {pair[1-b] for pair, b in zip(unresolved, bits)})

            def before_invariant(x, o, unresolved):
                return all(defend(xx, oo) for xx, oo in completions(x, o, unresolved))

            def pending_invariant(x, o, unresolved):
                # All completions await O's response to the SAME real X move.
                for xx, oo in completions(x, o, unresolved):
                    if won(xx):
                        return False
                    free = board - xx - oo
                    if free and not any(defend(xx, oo | {b}) for b in free):
                        return False
                return True

            def pending_reply(x, o, unresolved):
                nonlocal pending_forcings
                assert pending_invariant(x, o, unresolved)
                assert not won(x)
                free = board - x - o
                if not free or won(o):
                    return
                holes = {next(iter(line-x)) for line in lines
                         if not line & o and len(line-x) == 1}
                endpoints = {p for pair in unresolved for p in pair}
                assert not holes & endpoints and len(holes) <= 1
                if holes:
                    h, = holes
                    assert before_invariant(x, o | {h}, unresolved)
                    before_x(x, o | {h}, unresolved)
                elif not unresolved:
                    # One literal virtual position remains; take its reply.
                    assert any(defend(x, o | {b}) for b in free)
                else:
                    pending_forcings += 1
                    r, s = unresolved[0]
                    rest = unresolved[1:]
                    oo = o | {s}
                    assert any(line <= oo | {r} for line in lines)
                    for a in free - {s}:
                        xx = x | {a}
                        assert not won(xx)
                        if a != r:
                            assert r not in xx | oo and won(oo | {r})
                        else:
                            # No virtual reply has been made yet.  In
                            # particular, recurse in the pending phase.
                            pending_reply(xx, oo, rest)

            def before_x(x, o, unresolved):
                nonlocal ordinary_forcings
                assert before_invariant(x, o, unresolved)
                assert not won(x)
                if won(o) or not unresolved:
                    return
                for a in board - x - o:
                    xx = x | {a}
                    assert not won(xx)
                    hit = [pair for pair in unresolved if a in pair]
                    if hit:
                        ordinary_forcings += 1
                        pair, = hit
                        b, = set(pair) - {a}
                        rest = tuple(p for p in unresolved if p != pair)
                        before_x(xx, o | {b}, rest)
                    else:
                        pending_reply(xx, o, unresolved)

            x, o = frozenset((5,)), frozenset((4,))
            if before_invariant(x, o, pairs):
                admissible += 1
                virtual_o_win_cases += any(won(oo) for _, oo in completions(x, o, pairs))
                before_x(x, o, pairs)

    assert checked == 1486
    assert admissible and pending_forcings and ordinary_forcings and virtual_o_win_cases
    return {"small_hypergraphs": checked,
            "all_completions_defensible": admissible,
            "cases_with_virtual_o_win_ignored": virtual_o_win_cases,
            "pending_counter_steps": pending_forcings,
            "voluntary_endpoint_steps": ordinary_forcings}


def geometric_bindings():
    """Four bindings replace the complete continuation tree of 112 roots."""
    o5 = {0, 33, 62, 91, 124}
    anchor = {1, 3, 121, 123}
    pairs = ((4, 120), (31, 93))
    endpoints = set().union(*map(set, pairs))
    source_o = {0, 4, 31, 33, 62, 91, 124}
    source_x = {1, 93, 120, 121}
    assert len(anchor) == 4 and len(o5) == 5
    assert not (anchor & o5 or anchor & endpoints or o5 & endpoints)
    for pair in pairs:
        assert any(set(pair) <= line <= set(pair) | o5 for line in LINES)
    domain = BOARD - anchor - o5 - endpoints
    assert len(domain) == 112
    bindings = []
    for bits in product((0, 1), repeat=2):
        fixed = anchor | {pair[b] for pair, b in zip(pairs, bits)}
        o = o5 | {pair[1-b] for pair, b in zip(pairs, bits)}
        assert len(fixed) == 6 and len(o) == 7
        # This is one incidence check for the WHOLE free-a family, not an
        # enumeration of its later X choices.  Fixed six plus two arbitrary
        # X marks have at most three marks on a live line.
        assert max(len(line & fixed) for line in LINES if not line & o) == 1
        choices = [(m, lm) for m, lm in line_symmetries()
                   if {m[p] for p in o} == source_o
                   and source_x <= {m[p] for p in fixed}]
        assert len(choices) == 2
        mapping, line_mapping = choices[0]
        assert {frozenset(mapping[p] for p in line) for line in LINES} == set(LINES)
        assert len(set(line_mapping)) == 109
        bindings.append({"ghost_x": [pair[b] for pair, b in zip(pairs, bits)],
                         "normalizing_map": list(mapping)})
    return {"actual_o": sorted(o5), "actual_x_anchor": sorted(anchor),
            "free_counter_pairs": [list(p) for p in pairs],
            "arbitrary_fifth_x_choices": len(domain),
            "virtual_completions": len(bindings),
            "latest_permanent_handoff_or_o_win": 8,
            "source_theorem": "normal_expansion/pair 1,121",
            "source_book_replayed_here": False,
            "bindings": bindings}


def universal_bindings():
    """Use normal_universal to cover the exact 1,760-root anchor family.

    The four allowed anchor sets are derived from ALL symmetries taking each
    virtual O7 set to Q.  They are not guessed from selected representatives.
    No claim about fewer anchors or an unrestricted opening follows.
    """
    o5 = {0, 33, 62, 91, 124}
    pairs = ((4, 120), (31, 93))
    endpoints = set().union(*map(set, pairs))
    source_o = {0, 4, 31, 33, 62, 91, 124}
    source_x = {1, 93, 120}
    expected = ({90, 123}, {30, 121}, {3, 94}, {1, 34})
    groups = []
    for bits in product((0, 1), repeat=2):
        xghost = {pair[b] for pair, b in zip(pairs, bits)}
        og = o5 | {pair[1-b] for pair, b in zip(pairs, bits)}
        anchors = set()
        for mapping, _ in line_symmetries():
            if {mapping[p] for p in og} != source_o:
                continue
            inverse = {image: p for p, image in enumerate(mapping)}
            need = {inverse[p] for p in source_x} - xghost
            assert len(need) == 1
            assert not need & (o5 | endpoints)
            anchors.update(need)
        groups.append(anchors)
    assert tuple(groups) == expected
    assert len(set().union(*groups)) == 8
    fixed_bases = tuple(map(set, product(*map(sorted, groups))))
    assert len(fixed_bases) == 16 and all(len(s) == 4 for s in fixed_bases)
    bindings = 0
    for anchor in fixed_bases:
        for bits in product((0, 1), repeat=2):
            fixed = anchor | {pair[b] for pair, b in zip(pairs, bits)}
            o = o5 | {pair[1-b] for pair, b in zip(pairs, bits)}
            assert len(fixed) == 6 and len(o) == 7 and not fixed & o
            assert max(len(line & fixed) for line in LINES if not line & o) == 1
            choices = [mapping for mapping, _ in line_symmetries()
                       if {mapping[p] for p in o} == source_o
                       and source_x <= {mapping[p] for p in fixed}]
            assert len(choices) == 2
            bindings += 1
    ordinary = BOARD - o5 - endpoints - set().union(*groups)
    assert len(ordinary) == 108
    roots = 2**4 * len(ordinary) + 4 * 2**3
    assert roots == 1760
    return {"actual_o": sorted(o5), "free_counter_pairs": list(map(list, pairs)),
            "required_anchor_groups": list(map(sorted, groups)),
            "minimal_four_anchor_bases": len(fixed_bases),
            "symmetry_bindings": bindings, "exact_five_x_roots": roots,
            "latest_permanent_handoff_or_o_win": 8,
            "source_theorem": "normal_universal",
            "source_book_replayed_here": False}


def verify():
    result = {"policy_check": small_hypergraph_check(),
              "cube_application": geometric_bindings(),
              "universal_source_application": universal_bindings()}
    print(json.dumps({"policy_check": result["policy_check"],
                      "cube_application": {k: v for k, v in result["cube_application"].items()
                                           if k != "bindings"},
                      "universal_source_application": result["universal_source_application"]}, indent=2))
    return result


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled.")
    verify()
