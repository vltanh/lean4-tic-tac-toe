"""Fresh public admission for the two flat literals and the 113-leaf A book."""
if not __debug__:
    raise RuntimeError("Assertions required")
from contextlib import contextmanager
from functools import lru_cache
from pathlib import Path
import hashlib
import json
import resource
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE/"strategy_extensions")]
from early81_guard import proof

def reject(value):
    raise ValueError("Nonfinite JSON")
def read(path):
    return json.loads(path.read_text(), object_pairs_hook=proof.v.unique_object,
                      parse_constant=reject)
def meta(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}
def inputs():
    paths = [HERE/name for name in ("verify_public.py", "literal_pairs.json", "book_A.json")]
    paths += [CASE/"early81_guard/proof.py", CASE/"early81_guard/__init__.py"]
    paths += [CASE/name for name in proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            init = parent/"__init__.py"
            if init.is_file():
                paths.append(init)
    return {str(p.relative_to(ROOT)): meta(p) for p in sorted(set(paths))}

def run():
    start = time.monotonic()
    pins = inputs()
    pair = read(HERE/"literal_pairs.json")
    assert pair["format"] == "LAST4-TWO-H7-LITERAL-CERTIFICATES-V1"
    assert pair["earlier_opening_claimed"] is False
    expected = {
        "both_primary_both_secondary": ({0,1,4,41,63,83,123}, {3,20,33,62,93,104}, 91),
        "early93_both_secondary": ({0,1,4,43,81,93,104}, {3,20,24,33,62,100}, 91),
    }
    book = read(HERE/"book_A.json")
    assert set(book) == {"x", "o", "book", "unknown"} and book["unknown"] == []
    assert book["x"] == [0,1,4,41,83,93]
    assert book["o"] == [3,20,33,62,91,104]
    entries = proof.v.indexed_book(book["book"])
    assert set(entries) == proof.BOARD-set(book["x"])-set(book["o"])
    assert len(entries) == 113
    for xp, (q, cert) in entries.items():
        assert type(q) is int and isinstance(cert, list)
        assert len(cert) == 2 and isinstance(cert[1], list) and len(cert[1]) == 5
    seen = set()
    with proof.source_runtime():
        old = proof.v.local_setup
        local = lru_cache(maxsize=512)(getattr(old, "__wrapped__", old))
        proof.v.local_setup = local
        try:
            for row in pair["positions"]:
                name = row["name"]
                assert name in expected and name not in seen
                seen.add(name)
                x, before, q = expected[name]
                assert row["x"] == sorted(x) and row["before"] == sorted(before)
                assert row["reply"] == q and q not in x | before
                assert not proof.v.won(x) and not proof.v.won(before)
                assert isinstance(row["certificate"], list)
                proof.v.check_cert(x, before | {q}, row["certificate"])
            assert seen == set(expected)
            proof.v.verify_node(book, (set(book["x"]), set(book["o"])))
            assert proof.v.nodes == 1 and proof.v.terminals == 113 and proof.v.max_round == 7
        finally:
            local.cache_clear()
            proof.v.local_setup = old
    assert pins == inputs()
    report = {
        "format": "LAST4-LITERALS-PUBLIC-VERIFIED-V1",
        "complete_literal_positions": True,
        "complete_third": False,
        "empty_board_claimed": False,
        "flat_H7_positions": 2,
        "H6_books": 1,
        "H6_book_flat_H7_leaves": 113,
        "fresh_public_terminal_checks": 115,
        "maximum_source_round": 7,
        "unknown": [],
        "proof_inputs": pins,
    }
    raw = json.dumps(report, sort_keys=True, indent=2)+"\n"
    (HERE/"public_verified.json").write_text(raw)
    print("LAST4_PUBLIC_RECEIPT "+json.dumps(report, sort_keys=True), flush=True)
    print(json.dumps({"sha256": hashlib.sha256(raw.encode()).hexdigest(),
                      "seconds": time.monotonic()-start,
                      "peak_rss_kib": resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}), flush=True)

if __name__ == "__main__":
    run()
