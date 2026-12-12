"""Independent original-book and actual identity/XY replay; no discovery imports."""
if not __debug__:
    raise RuntimeError("Assertions required")

import hashlib
from itertools import product
import json
from pathlib import Path
import resource
import sys
from time import monotonic

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
CASE = ROOT / "ordinary-5x5x5"
sys.path.insert(0, str(CASE))
from endpoint0_120.proof import bounded_runtime
from three_round import verify as v
import strategy as s


def meta(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def lines():
    found = set()
    for start in product(range(5), repeat=3):
        for step in product((-1, 0, 1), repeat=3):
            if step == (0, 0, 0):
                continue
            points = [tuple(start[j] + t * step[j] for j in range(3)) for t in range(5)]
            if all(all(0 <= p < 5 for p in point) for point in points):
                found.add(frozenset(25 * a + 5 * b + c for a, b, c in points))
    assert len(found) == 109 and found == set(map(frozenset, v.LINES))
    return found


def verify():
    begun = monotonic()
    geometry = lines()
    assert {s.xy(p) for p in s.BOARD} == set(s.BOARD)
    assert all(s.xy(s.xy(p)) == p for p in s.BOARD)
    assert {frozenset(s.xy(p) for p in line) for line in geometry} == geometry
    assert max(len(line & s.BASE) for line in geometry if not line & s.BEFORE) == 2
    assert {s.xy(p) for p in s.BEFORE} == {0, 33, 62, 91, 100}
    assert {s.xy(p) for p in s.BASE} == {1, 105, 110, 115, 120, 124}
    paths = [HERE / name for name in ("strategy.py", "verify.py", "manifest.json", "guard4.json")]
    paths += [CASE / name for name in ("endpoint0_120/proof.py", "endpoint0_120/domains.py",
              "three_round/verify.py", "four_round/verify.py", "bulk_verify/verify.py",
              "strategy_extensions/threat_closure_replay.py", "strategy_extensions/threat_closure_geometry.py")]
    def pins():
        return {str(path.relative_to(ROOT)): meta(path) for path in paths}
    frozen = pins()
    old_limit = resource.getrlimit(resource.RLIMIT_AS)
    calls = basis = 0
    with bounded_runtime():
        family = s.Family()
        book = family.book
        assert len(book["book"]) == 113
        for p, entry in book["book"].items():
            assert isinstance(entry, list) and len(entry) == 2
            q, cert = entry
            assert isinstance(cert, list) and len(cert) == 2
            assert type(cert[0]) is int and cert[0] in range(3)
            assert isinstance(cert[1], list) and len(cert[1]) == 5
            assert all(type(m) is int and 0 <= m < 1 << 25 for m in cert[1])
            assert type(q) is int and q in s.BOARD - s.BASE - s.AFTER - {int(p)}
            x = s.BASE | {int(p)}
            assert not v.won(x)
            assert max(len(line & x) for line in geometry if not line & s.AFTER) <= 3
        v.cache.clear(); v.verified_nodes.clear()
        v.nodes = v.terminals = v.max_round = 0
        v.verify_node(book, (set(s.BASE), set(s.AFTER)))
        assert (v.nodes, v.terminals, v.max_round) == (1, 113, 7)
        for swap in (False, True):
            motion = s.xy if swap else lambda p: p
            for axis in range(3):
                for p in s.BOARD:
                    masks = [0] * 5
                    z = v.ORIENTED[axis][p]
                    masks[z % 5] = 1 << (z // 5)
                    aa, mm = s.transform_certificate([axis, masks], swap)
                    support = {q for q in s.BOARD if mm[v.ORIENTED[aa][q] % 5]
                               >> (v.ORIENTED[aa][q] // 5) & 1}
                    assert support == {motion(p)}
                    basis += 1
            actual_x = {motion(p) for p in s.BASE}
            before = {motion(p) for p in s.BEFORE}
            state = s.start(actual_x)
            assert state["reply"] == 4 and state["x"] == sorted(actual_x)
            assert state["o"] == sorted(before | {4})
            for p in s.BOARD - actual_x - before - {4}:
                child = s.advance(state, p, family)
                q = child["reply"]
                assert type(q) is int and q in s.BOARD - actual_x - before - {4, p}
                assert child["x"] == sorted(actual_x | {p})
                assert child["o"] == sorted(before | {4, q})
                assert child["kind"] == "permanent" and not v.won(actual_x | {p})
                s.replay.check_policy(child)
                calls += 1
        assert calls == 226 and basis == 750
    assert resource.getrlimit(resource.RLIMIT_AS) == old_limit
    assert frozen == pins()
    report = {"complete": True, "empty_board_complete": False,
              "canonical_x6": sorted(s.BASE), "canonical_before_o5": sorted(s.BEFORE),
              "reply6": 4, "maximum_round": 7, "physical_guards": 2,
              "canonical_x7_replies": 113, "complete_book_nodes": 1,
              "direct_h7_certificates": 113, "actual_identity_xy_replies": calls,
              "support_basis_checks": basis, "files": frozen,
              "seconds": round(monotonic() - begun, 3),
              "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}
    (HERE / "verified.json").write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2), flush=True)
    return report


if __name__ == "__main__":
    verify()
