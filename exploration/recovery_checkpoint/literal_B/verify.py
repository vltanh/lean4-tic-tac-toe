"""Fresh public-Python admission of the exact last4 literal B book."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
import argparse
import hashlib
import json
from pathlib import Path
import resource
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE/"strategy_extensions")]
from early81_guard import proof

X6 = frozenset({0, 1, 4, 63, 104, 123})
BEFORE = frozenset({3, 20, 33, 62, 93})
O6 = BEFORE | {124}

def meta(path):
    raw = Path(path).read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}

def reject(value):
    raise ValueError("Nonfinite JSON is not a proof input.")

def run(path):
    path = Path(path).resolve()
    paths = [Path(__file__).resolve(), path, CASE/"early81_guard/proof.py"]
    paths += [CASE/name for name in proof.SHARED]
    pins = {str(p.relative_to(ROOT)): meta(p) for p in sorted(set(paths))}
    node = json.loads(path.read_text(), object_pairs_hook=proof.v.unique_object,
                      parse_constant=reject)
    assert set(node) == {"x", "o", "book", "unknown"}
    assert node["x"] == sorted(X6) and node["o"] == sorted(O6)
    assert node["unknown"] == []
    entries = proof.v.indexed_book(node["book"])
    assert set(entries) == proof.BOARD-X6-O6 and len(entries) == 113
    assert 124 in proof.BOARD-X6-BEFORE
    for xp, entry in entries.items():
        assert isinstance(entry, list) and len(entry) == 2
        q, cert = entry
        assert type(q) is int and q in proof.BOARD-X6-O6-{xp}
        assert isinstance(cert, list) and len(cert) == 2
        axis, masks = cert
        assert type(axis) is int and axis in range(3)
        assert isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
    v = proof.v
    old_limit = resource.getrlimit(resource.RLIMIT_AS)
    old = (v.defender, v.local_setup, v.cache, v.verified_nodes,
           v.nodes, v.terminals, v.max_round)
    started = time.monotonic()
    with proof.source_runtime():
        v.verify_node(node, (set(X6), set(O6)))
        assert v.nodes == 1 and v.terminals == 113 and v.max_round == 7
    assert old == (v.defender, v.local_setup, v.cache, v.verified_nodes,
                   v.nodes, v.terminals, v.max_round)
    assert resource.getrlimit(resource.RLIMIT_AS) == old_limit
    assert all(meta(ROOT/name) == pin for name, pin in pins.items())
    return {"format": "LAST4-LITERAL-B-PUBLIC-PYTHON-VERIFIED-V1",
            "complete_book": True, "complete_last4_prefix": False,
            "initial_x6": sorted(X6), "before_o5": sorted(BEFORE),
            "reply6": 124, "actual_o6": sorted(O6),
            "actual_flat_H7_leaves": 113, "maximum_source_handoff_round": 7,
            "fresh_public_local_games_and_actual_matchings": True,
            "virtual_OWIN_accepted": False, "restored_runtime": True,
            "proof_inputs": pins}, {
                "seconds": time.monotonic()-started,
                "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--book", type=Path, default=HERE/"book.json")
    parser.add_argument("--report", type=Path)
    args = parser.parse_args()
    report, performance = run(args.book)
    if args.report:
        assert not args.report.exists()
        args.report.write_text(json.dumps(report, sort_keys=True, indent=2)+"\n")
    print(json.dumps({"report": report, "performance": performance}, sort_keys=True))
