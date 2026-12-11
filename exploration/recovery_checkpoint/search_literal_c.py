"""Bounded recovery of the last two C leaves, followed by a fresh complete gate."""
if not __debug__:
    raise RuntimeError("Assertions required")
from functools import lru_cache
from pathlib import Path
import hashlib
import json
import sys
import time

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT/"exploration/recovered_last4_quiet/hall_engine"))
import engine
from early81_guard import proof

def main():
    path = HERE/"literal_C_partial111.json"
    data = json.loads(path.read_text(), object_pairs_hook=proof.v.unique_object)
    assert data["x"] == [0,1,4,93,100,104] and data["o"] == [3,20,24,33,62,91]
    assert data["unknown"] == [52,112] and len(data["book"]) == 111
    before = set(data["o"])
    masks_path = ROOT/"exploration/recovered_opening_global/last4/h7_pilot/rich_masks001.json"
    masks = json.loads(masks_path.read_text())
    candidates = [101,112,52,119,109,43,41,81,83,75,26,25,106,118,120,124,91,100,24]
    tries = []
    with engine.limits(), proof.source_runtime(), engine.Finder(
            masks, seed=991252, local_calls=750000, options=1024) as finder:
        old = proof.v.local_setup
        local = lru_cache(maxsize=512)(getattr(old, "__wrapped__", old))
        proof.v.local_setup = local
        try:
            for p in (52,112):
                x = set(data["x"]) | {p}
                for q in candidates:
                    if q in x | before:
                        continue
                    cert = finder.fixed(x, before | {q}, seconds=3, growth=32,
                                        nodes=2000000, axes=(0,2,1))
                    tries.append({"x7": p, "q": q, "status": "positive" if cert else "UNKNOWN",
                                  "statistics": finder.statistics})
                    if cert is None:
                        continue
                    assert isinstance(cert, list)
                    proof.v.check_cert(x, before | {q}, cert)
                    data["book"][str(p)] = [q,cert]
                    print("LAST4_LITERAL_C_POSITIVE "+json.dumps(
                        {"x7": p, "x": sorted(x), "before_o6": sorted(before),
                         "reply": q, "certificate": cert, "public_checked": True}), flush=True)
                    break
            unknown = sorted(proof.BOARD-set(data["x"])-before-set(map(int,data["book"])))
            book = {"x": data["x"], "o": data["o"], "book": data["book"], "unknown": unknown}
            output = HERE/"literal_C_native.json"
            output.write_text(json.dumps(book, sort_keys=True, indent=2)+"\n")
            if not unknown:
                for q,cert in book["book"].values():
                    assert isinstance(cert, list) and isinstance(cert[1], list)
                proof.v.verify_node(book, (set(book["x"]), before))
                assert proof.v.nodes == 1 and proof.v.terminals == 113 and proof.v.max_round == 7
                print("LAST4_LITERAL_C_COMPLETE "+json.dumps(book, sort_keys=True), flush=True)
            report = {"complete_literal_book": not unknown, "public_replayed": not unknown,
                      "positions": len(book["book"]), "unknown": unknown,
                      "complete_third": False, "candidate_only": bool(unknown),
                      "source_sha256": hashlib.sha256(output.read_bytes()).hexdigest(),
                      "attempts": tries}
            (HERE/"literal_C_native_report.json").write_text(json.dumps(report, sort_keys=True, indent=2)+"\n")
            print("LAST4_LITERAL_C_REPORT "+json.dumps(report, sort_keys=True), flush=True)
        finally:
            local.cache_clear()
            proof.v.local_setup = old

if __name__ == "__main__":
    main()
