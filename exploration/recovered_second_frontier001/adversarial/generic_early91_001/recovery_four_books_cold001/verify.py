#!/usr/bin/env python3
"""Cold-check exactly 64 shared91 finite parents; no whole-main24 claim."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from collections import Counter
import hashlib
import importlib
from itertools import product
import json
from math import comb
import os
from pathlib import Path
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents
            if (p / "ordinary-5x5x5/FiveCube/Board.lean").is_file())
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT))
DEPENDENCIES = HERE / "dependencies.json"
dependency_raw = DEPENDENCIES.read_bytes()
assert hashlib.sha256(dependency_raw).hexdigest() == "19a62e7bcfed865726472d8d9dd89ab529bbaf3f388bc392b754b29aa59be967"
dependency_data = json.loads(dependency_raw)
assert dependency_data["format"] == "SHARED91-EXACT64-COLD-DEPENDENCIES-V1"
DEPENDENCY_PINS = dependency_data["inputs"]
for name, pin in DEPENDENCY_PINS.items():
    path = (ROOT / name).resolve()
    assert path.is_relative_to(ROOT) and path.is_file()
    raw_dependency = path.read_bytes()
    assert len(raw_dependency) == pin["bytes"]
    assert hashlib.sha256(raw_dependency).hexdigest() == pin["sha256"]
    if path.suffix == ".py":
        for parent in path.parents:
            if parent == ROOT:
                break
            initial = parent / "__init__.py"
            if initial.is_file():
                assert str(initial.relative_to(ROOT)) in DEPENDENCY_PINS
s = importlib.import_module(
    "exploration.recovered_second_frontier001.adversarial.generic_early91_001.source_proof.source")
assert s.code_inputs() == DEPENDENCY_PINS
BOARD = frozenset(range(125))
BASE = frozenset((1, 91, 93))
BEFORE = frozenset((0, 24, 31, 33, 62, 124))
CARRIER = frozenset((90, 92, 94))
VARIABLES = tuple(sorted(BOARD - BASE - BEFORE))
INDICES = (34, 54, 64, 68, 69, 494, 659, 704, 713, 714, 1091, 1092, 1093, 1094, 1099, 1104, 1110, 1117, 1138, 1161, 1206, 1261, 1327, 1495, 1769, 2001, 2224, 2379, 2784, 2939, 3044, 3058, 3197, 3441, 3464, 3471, 3475, 3974, 4246, 4247, 4248, 4249, 4254, 4259, 4265, 4272, 4276, 4277, 4278, 4279, 4281, 4282, 4283, 4284, 4289, 4294, 4299, 4304, 4310, 4315, 4322, 4327, 4426, 4431,)
FORMAT = "SHARED91-EXACT64-FINITE-COLD-VERIFIED-V1"

def read(path):
    with Path(path).open("rb") as stream:
        raw = stream.read((64 << 20) + 1)
    assert len(raw) <= 64 << 20
    def unique(pairs):
        value = dict(pairs)
        assert len(value) == len(pairs), "Duplicate JSON keys"
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"),
                       allow_nan=False) + "\n").encode()

def meta(path):
    raw = Path(path).read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}

def checked(path, pin):
    path = Path(path).resolve()
    assert path.is_relative_to(ROOT) and path.is_file()
    assert meta(path) == {k: pin[k] for k in ("bytes", "sha256")}
    return path

def add_pin(pins, path):
    path = Path(path).resolve()
    assert path.is_relative_to(ROOT) and path.is_file()
    name, pin = str(path.relative_to(ROOT)), meta(path)
    assert name not in pins or pins[name] == pin
    pins[name] = pin

def code_inputs():
    assert s.code_inputs() == DEPENDENCY_PINS
    pins = dict(DEPENDENCY_PINS)
    add_pin(pins, DEPENDENCIES)
    add_pin(pins, Path(__file__))
    for path in (Path(__file__).resolve(), Path(s.__file__).resolve()):
        for parent in path.parents:
            if parent == ROOT:
                break
            initial = parent / "__init__.py"
            if initial.is_file():
                add_pin(pins, initial)
    return dict(sorted(pins.items()))

def check_pins(pins):
    assert all(meta(ROOT / name) == pin for name, pin in pins.items())
    missing = []
    for module in tuple(sys.modules.values()):
        name = getattr(module, "__file__", None)
        if not name:
            continue
        path = Path(name).resolve()
        if path.suffix == ".py" and path.is_relative_to(ROOT):
            if pins.get(str(path.relative_to(ROOT))) != meta(path):
                missing.append(str(path.relative_to(ROOT)))
    assert not missing, ("Unbound loaded repository Python", sorted(set(missing)))

def make_lines():
    lines = set()
    for direction in product((-1, 0, 1), repeat=3):
        if next((x for x in direction if x), 0) != 1:
            continue
        for start in product(range(5), repeat=3):
            if all(0 <= start[j] + 4 * direction[j] < 5 for j in range(3)):
                lines.add(frozenset(
                    25 * (start[0] + k * direction[0])
                    + 5 * (start[1] + k * direction[1])
                    + start[2] + k * direction[2] for k in range(5)))
    assert len(lines) == 109 and all(len(line) == 5 for line in lines)
    return tuple(sorted(lines, key=lambda line: tuple(sorted(line))))

LINES = make_lines()

def won(x):
    return any(line <= x for line in LINES)

def holes(x, o):
    return frozenset(next(iter(line - x)) for line in LINES
                     if not line & o and len(line - x) == 1)

def root_x(index):
    assert type(index) is int and 0 <= index < comb(116, 4)
    left, top, chosen = index, len(VARIABLES) - 1, []
    for size in (4, 3, 2, 1):
        while comb(top, size) > left:
            top -= 1
        assert top >= size - 1
        chosen.append(top)
        left -= comb(top, size)
        top -= 1
    assert left == 0 and len(set(chosen)) == 4
    positions = sorted(chosen)
    assert sum(comb(p, i + 1) for i, p in enumerate(positions)) == index
    return BASE | frozenset(VARIABLES[p] for p in positions)

def geometry():
    assert len(INDICES) == len(set(INDICES)) == 64 and list(INDICES) == sorted(INDICES)
    assert len(VARIABLES) == 116 and comb(116, 4) == 7160245
    assert set(LINES) == set(map(frozenset, s.v.LINES)) == set(s.d.LINES)
    frame = s.d.Frame("main24")
    assert frame.base == BASE and frame.before == BEFORE and frame.total == 7160245
    rows = []
    actual_children = set()
    for index in INDICES:
        x = root_x(index)
        assert x == frame.decode(index) and frame.index_of(x) == index
        assert len(x) == 7 and not x & BEFORE and not won(x)
        assert len(x & CARRIER) <= 1
        h, = holes(x, BEFORE)
        assert h in BOARD - x - BEFORE
        o = BEFORE | {h}
        legal = BOARD - x - o
        assert len(legal) == 111
        for xp in legal:
            xx = x | {xp}
            assert not won(xx) and not holes(xx, o)
            actual_children.add((tuple(sorted(xx)), tuple(sorted(o))))
        rows.append({"index": index, "x7": sorted(x), "forced_O7": h})
    assert len(actual_children) == 6828
    return {"exact_indices": list(INDICES), "roots": rows, "root_count": 64,
            "root_child_bindings": 64 * 111,
            "distinct_actual_H8_boards": len(actual_children),
            "independent_109_lines_and_colex": True}

def load_candidate(report_path, expected, pins):
    assert isinstance(expected, str) and len(expected) == 64
    assert set(expected) <= set("0123456789abcdef")
    report_path = Path(report_path).resolve()
    assert report_path.is_relative_to(ROOT) and not report_path.is_symlink()
    assert meta(report_path)["sha256"] == expected
    report = read(report_path)
    assert report["format"] == "SHARED91-FOUR-BOOK-REPAIR-CANDIDATES-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["selected_indices"] == report["complete_indices"] == list(INDICES)
    assert report["unknown"] == {}
    assert report["unknown_children"] == report["distinct_unknown_actual_boards"] == 0
    assert report["failure"] is None
    assert report["frame"] == s.d.Frame("main24").record()
    assert set(report["root_files"]) == {str(i) for i in INDICES}
    folder = report_path.parent
    catalog_path = checked(folder / "catalog.json", report["catalog"])
    missing_path = checked(folder / "missing.json", report["missing"])
    assert read(missing_path) == []
    raw = read(catalog_path)
    assert set(raw) == {"candidate_only", "complete_source", "entries"}
    assert raw["candidate_only"] is True and raw["complete_source"] is False
    assert isinstance(raw["entries"], dict)
    assert set(raw["entries"]) == {str(i) for i in INDICES}
    add_pin(pins, report_path)
    add_pin(pins, catalog_path)
    add_pin(pins, missing_path)
    for index in INDICES:
        path = checked(folder / "roots" / (str(index) + ".json"),
                       report["root_files"][str(index)])
        assert read(path) == raw["entries"][str(index)]
        add_pin(pins, path)
    return raw["entries"], catalog_path

class Cold:
    def __init__(self):
        self.counts = Counter()
        self.signature = hashlib.sha256()
        self.distinct = set()
        self.first = None
        self.last = None

    def node(self, node, x, o, index, path):
        assert isinstance(node, dict) and set(node) == {"x", "o", "book", "unknown"}
        assert isinstance(node["x"], list) and isinstance(node["o"], list)
        assert all(type(p) is int for p in node["x"] + node["o"])
        assert node["x"] == sorted(x) and node["o"] == sorted(o)
        assert node["unknown"] == [], "UNKNOWN policies cannot pass"
        assert len(x) == len(o) < 62 and not x & o and not won(x)
        legal = BOARD - x - o
        book = node["book"]
        assert isinstance(book, dict) and set(book) == {str(p) for p in legal}
        self.counts["finite_nodes"] += 1
        maximum = 1
        for xp in sorted(legal):
            entry = book[str(xp)]
            assert isinstance(entry, list) and len(entry) == 2
            q, child = entry
            xx = x | {xp}
            assert not won(xx)
            assert type(q) is int and q in BOARD - xx - o
            forced = holes(xx, o)
            assert len(forced) <= 1 and (not forced or forced == {q})
            oo = o | {q}
            self.counts["actual_callbacks"] += 1
            self.counts["forced_child_replies"] += bool(forced)
            if not path:
                self.counts["root_child_bindings"] += 1
            if isinstance(child, dict):
                depth = self.node(child, xx, oo, index, path + [xp])
                maximum = max(maximum, 1 + depth)
            else:
                s.flat(child)
                # Fresh physical-board local games and cross-line matching.
                s.v.check_cert(set(xx), set(oo), child)
                self.counts["actual_terminal_occurrences"] += 1
                leaf = encoded({"x": sorted(xx), "o": sorted(oo), "certificate": child})
                self.signature.update(leaf)
                self.distinct.add(hashlib.sha256(leaf).hexdigest())
                witness = (index, path + [xp], xx, oo, child)
                if self.first is None:
                    self.first = witness
                self.last = witness
            if self.counts["actual_callbacks"] % 256 == 0:
                s.runtime.collect_and_check()
        assert maximum <= 62 - len(o)
        return maximum

def pure_fixture(witness, choose_max):
    index, path, x, o, cert = witness
    policy = s.pure_policy(x, o, cert)
    replies = checks = 0
    while True:
        x, o = frozenset(policy["x"]), frozenset(policy["o"])
        assert policy["mode"] == "pure" and policy["remaining"] == 0
        assert len(x) == len(o) and not x & o and not won(x)
        free = BOARD - x - o
        assert free
        xp = max(free) if choose_max else min(free)
        xx = x | {xp}
        assert not won(xx)
        q, child = s.pure_step(policy, xp)
        if q is None:
            assert child == {"mode": "DRAW", "remaining": 0,
                             "x": sorted(xx), "o": sorted(o)}
            assert xx | o == BOARD and len(xx) == 63 and len(o) == 62
            return {"root_index": index, "path": path,
                    "choice": "max" if choose_max else "min",
                    "O_replies": replies, "fresh_continued_checks": checks,
                    "terminal": "DRAW", "full_board": True}
        assert type(q) is int and q in BOARD - xx - o
        forced = holes(xx, o)
        assert len(forced) <= 1 and (not forced or forced == {q})
        oo = o | {q}
        assert child["x"] == sorted(xx) and child["o"] == sorted(oo)
        assert child["mode"] == "pure" and child["remaining"] == 0
        s.v.check_cert(set(xx), set(oo), child["certificate"])
        replies += 1
        checks += 1
        policy = child

def write_new(path, value):
    path = Path(path).resolve()
    assert path.is_relative_to(ROOT) and not path.exists()
    path.parent.mkdir(parents=True, exist_ok=True)
    raw = encoded(value)
    temporary = path.with_name(path.name + ".pending")
    assert not temporary.exists()
    with temporary.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temporary, path)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--geometry-only", action="store_true")
    parser.add_argument("--candidate-report", type=Path)
    parser.add_argument("--report-sha256")
    parser.add_argument("--report", type=Path, required=True)
    args = parser.parse_args()
    output = args.report.resolve()
    assert output.is_relative_to(ROOT) and not output.exists()
    assert not output.with_name(output.name + ".pending").exists()
    pins = code_inputs()
    geo = geometry()
    check_pins(pins)
    if args.geometry_only:
        assert args.candidate_report is None and args.report_sha256 is None
        write_new(output, {"format": "SHARED91-EXACT64-GEOMETRY-V1", "geometry_only": True,
                          "complete_exact_subset": False, "whole_main24_complete": False,
                          "geometry": geo, "proof_inputs": pins})
        print(json.dumps({"phase": "geometry", "roots": 64,
                          "bindings": 64 * 111, "complete_exact_subset": False}), flush=True)
        return
    assert args.candidate_report is not None and args.report_sha256 is not None
    entries, catalog_path = load_candidate(args.candidate_report, args.report_sha256, pins)
    pins = dict(sorted(pins.items()))
    check_pins(pins)
    before = s.runtime.state()
    started = time.monotonic()
    cold, depths = Cold(), {}
    try:
        with s.runtime.bounded_runtime():
            # Nested exception restoration is tested before any certificate replay.
            nested_before = s.runtime.state()
            class Expected(Exception):
                pass
            try:
                with s.runtime.bounded_runtime():
                    raise Expected()
            except Expected:
                pass
            assert s.runtime.state() == nested_before
            for number, index in enumerate(INDICES, 1):
                entry = entries[str(index)]
                assert isinstance(entry, dict) and set(entry) == {"reply", "node"}
                x = root_x(index)
                h, = holes(x, BEFORE)
                assert type(entry["reply"]) is int and entry["reply"] == h
                o = BEFORE | {h}
                # Compare the public runtime's structural depth with this independent traversal.
                public_depth = s.check_node(entry["node"], x, o, {})
                depths[str(index)] = cold.node(entry["node"], x, o, index, [])
                assert public_depth == depths[str(index)]
                if number % 8 == 0:
                    resource = s.runtime.collect_and_check()
                    print(json.dumps({"phase": "cold64", "roots": number,
                        "terminals": cold.counts["actual_terminal_occurrences"],
                        "callbacks": cold.counts["actual_callbacks"],
                        "elapsed_seconds": time.monotonic() - started, **resource}), flush=True)
            assert cold.counts["root_child_bindings"] == 64 * 111
            assert cold.first is not None and cold.last is not None
            fixtures = [pure_fixture(cold.first, False), pure_fixture(cold.last, True)]
            s.runtime.collect_and_check()
            check_pins(pins)
    finally:
        assert s.runtime.state() == before
    check_pins(pins)
    assert cold.counts["actual_terminal_occurrences"] >= 64 * 111
    result = {
        "format": FORMAT, "complete_exact_subset": True,
        "whole_main24_complete": False, "new_opening_claimed": False,
        "geometry": geo, "root_count": 64, "forced_initial_replies_checked": 64,
        **dict(sorted(cold.counts.items())),
        "distinct_actual_terminal_certificates": len(cold.distinct),
        "terminal_signature_sha256": cold.signature.hexdigest(),
        "remaining_by_root": depths, "max_reply_remaining": max(depths.values()),
        "fresh_every_actual_terminal": True,
        "all_111_root_children_and_all_recursive_children_checked": True,
        "unknown": [], "derived_depth_matches_public_structural_runtime": True,
        "pure_continuation_fixtures": fixtures, "no_virtual_OWIN_shortcut": True,
        "runtime_restored_after_normal_and_nested_exception": True,
        "loaded_repository_python_inputs_bound": True,
        "source_catalog": str(catalog_path.relative_to(ROOT)),
        "old_discovery_validity_or_saved_selectors_adopted": False,
        "full_main24_gate_still_required": True, "proof_inputs": pins}
    write_new(output, result)
    print(json.dumps({"phase": "cold64_passed", "roots": 64,
                      "actual_terminal_occurrences": cold.counts["actual_terminal_occurrences"],
                      "max_reply_remaining": max(depths.values()),
                      "elapsed_seconds": time.monotonic() - started,
                      "whole_main24_complete": False}), flush=True)

if __name__ == "__main__":
    main()
