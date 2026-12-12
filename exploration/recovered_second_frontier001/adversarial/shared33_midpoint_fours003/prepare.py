#!/usr/bin/env python3
"""Restore private unchanged candidate helpers and an original-only hint pool."""
if not __debug__:
    raise RuntimeError("Assertions required")
import ast
from pathlib import Path
import boundary as b
import geometry as g

def main():
    auth = b.authority()
    originals = {}
    for name, pin in auth["inputs"].items():
        path = (b.ROOT/pin["repository_path"]).resolve()
        assert path.is_relative_to(b.ROOT) and path.is_file()
        raw = path.read_bytes()
        assert b.meta_bytes(raw) == {k: pin[k] for k in ("bytes", "sha256")}
        originals[name] = raw
    domain = b.parse(originals["domain.json"])
    geometry = g.check_manifest(domain)
    b.exact_write(b.HERE/"domain.json", originals["domain.json"])
    seed = b.parse(originals["seed_candidate.json"])
    assert seed["format"] == "SHARED33-MIDPOINT-FORCED-CANDIDATES-V1"
    assert seed["candidate_only"] is True and seed["complete_source"] is False
    assert seed["complete_candidate"] is auth["seed"]["complete_candidate"]
    assert seed["target_indices"] == list(g.ROOTS)
    assert seed["base_x"] == sorted(g.BASE) and seed["before_o6"] == sorted(g.BEFORE)
    b.exact_write(b.HERE/"seed_candidate.json", originals["seed_candidate.json"])
    code = b.parse(originals["candidate_code.json"])
    assert code["candidate_only"] is True and code["complete_source"] is False
    copied = {}
    for name, pin in auth["private_copies"].items():
        item = code["files"]["midpoint/"+name]
        assert item["encoding"] == "utf-8"
        raw = item["content"].encode()
        assert b.meta_bytes(raw) == pin == {k: item[k] for k in ("bytes", "sha256")}
        if name.endswith(".py"):
            ast.parse(raw, filename=name)
        path = b.HERE/"candidate"/name
        b.exact_write(path, raw)
        copied[str(path.relative_to(b.ROOT))] = pin
    union = b.parse(originals["union.json"])
    assert union["format"] == "QUIET33-CANDIDATE-RECOVERY-BUNDLE-V1"
    assert union["candidate_only"] is True and union["complete_source"] is False
    assert union["frame"] == "midpoint" and union["candidate_coverage_reconstruction_required"] is True
    for name, item in union["files"].items():
        assert item["encoding"] == "utf-8"
        assert b.meta_bytes(item["content"].encode()) == {k: item[k] for k in ("bytes", "sha256")}
    raw = union["files"]["positive.jsonl"]["content"].encode()
    assert raw.endswith(b"\n")
    rows, seen = [], set()
    for line in raw.splitlines():
        item = b.parse(line)
        assert item["candidate_only"] is True and item["public_checked"] is True
        x = g.cells(item["witness_x"])
        assert g.index_of(x) == item["witness"]
        row = item["row"]
        assert isinstance(row, list) and len(row) == 3
        o = g.cells(row[0])
        assert row[0] == sorted(o) and len(o) == 7 and g.BEFORE < o and not o & x
        b.flat(row[1:])
        key = b.encoded(row)
        assert key not in seen
        seen.add(key); rows.append(row)
    assert len(rows) == auth["positive_original_records"] == 12353
    pool = {"format": "SHARED33-MIDPOINT-ORIGINAL-HINTS-V1",
            "candidate_only": True, "complete_source": False, "supports": rows,
            "historical_public_checked_flags_adopted_as_proof": False,
            "saved_selectors_or_attempt_history_imported": False}
    assert b.meta_bytes(b.encoded(pool)) == auth["normalized_originals"]
    b.exact_write(b.HERE/"originals.json", b.encoded(pool))
    inputs = b.pins([Path(__file__), b.HERE/"domain.json", b.HERE/"originals.json", b.HERE/"seed_candidate.json",
                     *(b.HERE/"candidate"/name for name in auth["private_copies"])])
    report = {"format": "SHARED33-MIDPOINT-FINITE-PREPARED-V1",
              "candidate_only": True, "complete_source": False,
              "original_rows": len(rows), "private_copies": copied,
              "geometry": geometry, "inputs": inputs,
              "source_validity_or_selector_replay": False}
    b.check_pins(inputs)
    b.exact_write(b.HERE/"prepared.json", b.encoded(report))
    print(b.encoded({"phase": "prepared", "originals": 12353, "forced_roots": 56,
                     "H8_children": 6216, "complete_source": False}).decode(), flush=True)

if __name__ == "__main__":
    main()
