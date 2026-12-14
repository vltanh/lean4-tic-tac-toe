"""Check the conditional route from O5 into the complete endpoint modules."""
from itertools import combinations
import math
from verify_early import BASE_X, BASE_O, domain, v


def verify():
    assert __debug__
    b, o5 = set(BASE_X), set(BASE_O)
    core_x, core_o = b | {93}, o5 | {31}
    assert core_x == {1, 4, 57, 93}
    assert core_o == {0, 31, 33, 62, 91, 124}
    core_variables = v.BOARD - core_x - core_o
    variables = sorted(v.BOARD - b - o5 - {31})
    assert len(variables) == 116 and len(core_variables) == 115
    lines = tuple(map(frozenset, v.LINES))
    assert frozenset({0, 31, 62, 93, 124}) in lines
    assert not v.won(o5) and not v.won(core_o)
    # These incidence bounds quantify every next X move. In particular, the
    # six-X root cannot already contain five, and early93 roots cannot win at
    # X7 before the core can respond.
    assert all(len(line & b) <= 1 for line in lines if not line & o5)
    assert all(len(line & core_x) <= 1 for line in lines if not line & core_o)
    early = {frozenset(triple): (q, x, o) for triple, q, x, o in domain().values()}
    bad = set()
    for line in lines:
        if line & core_o or len(line & b) != 1:
            continue
        for triple in combinations(sorted(line - b), 3):
            bad.add(frozenset(triple))
    # This is the exact domain where default O6=31 would leave an X four.
    assert bad == set(early) and len(bad) == 32
    forced = already93 = preempted = 0
    for raw in combinations(variables, 3):
        triple = frozenset(raw)
        x6 = b | triple
        assert len(x6) == 6 and not x6 & o5 and 31 not in x6 | o5
        if triple in bad:
            q, expected_x, expected_o = early[triple]
            assert x6 == expected_x and expected_o == o5 | {q}
            assert q in v.BOARD - x6 - o5
            preempted += 1
        elif 93 in triple:
            pair = triple - {93}
            assert len(pair) == 2 and pair <= core_variables
            assert v.BOARD - x6 - core_o == core_variables - pair
            # Every legal X7 adds the third variable of a verified core state.
            already93 += 1
        else:
            assert triple <= core_variables
            assert x6 | {93} == core_x | triple
            assert 93 in v.BOARD - x6 - core_o
            assert v.won(core_o | {93})
            # No X four remains (triple not in bad). Thus X7 cannot win; X7=93
            # enters the core, and every other X7 permits the actual O7 win93.
            forced += 1
    assert preempted == 32 and already93 == 6555 and forced == 246873
    assert preempted + already93 + forced == math.comb(116, 3) == 253460
    # The earlier default O4/O5 moves are also safe when available: after O4=0
    # every live line contains at most one of the three fixed X marks.
    o4 = {0, 33, 62, 91}
    assert all(len(line & b) <= 1 for line in lines if not line & o4)
    print("Verified conditional O5 route: 253460 six-X predecessors;",
          preempted, "early-four interventions,", already93,
          "already93 cases,", forced, "forced93 cases; maximum round8.", flush=True)
    print("Earlier cases still outside this package: X already owns0 before O4,",
          "124 before O5, or31 before O6. Earlier X93 is covered.", flush=True)


if __name__ == "__main__":
    raise SystemExit("Run verify.py so the core and early-four modules are checked first.")
