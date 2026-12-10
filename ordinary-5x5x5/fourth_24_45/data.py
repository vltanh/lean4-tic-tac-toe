"""Strict bounded loader for the twelve original certificate members."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from array import array
import gzip
import hashlib
import io
import json
from pathlib import Path
import sys
import tarfile
from fourth_24_45 import domains as d

HERE = Path(__file__).resolve().parent
CASE = HERE.parent
FORMAT = "fourth-24-45-v1"
LATE = {31: {1971: 95, 2122: 96, 3673: 70},
        93: {2122: 96, 3673: 70, 3806: 48}}
MEMBERS = frozenset({"inner.json", "corner.json"} | {
    f"main{g}/{name}" for g in LATE
    for name in ("source.json", "source.coverage", *(f"late_{i}.json" for i in LATE[g]))})
CODE = frozenset({"domains.py", "corner_domains.py", "data.py", "strategy.py", "corner.py",
                  "source_verify.py", "corner_verify.py", "composition.py", "verify.py"})
DEPENDENCIES = frozenset({
    "three_round/verify.py", "four_round/verify.py", "bulk_verify/verify.py", "bulk_verify/check.cpp",
    "matching_reduction/hall_components.hpp", "strategy_extensions/global_quiet_double_predecessor.py",
    "strategy_extensions/global_quiet_double_counter_pair.py", "strategy_extensions/global_quiet_double_complete.py",
    "strategy_extensions/opening_transport_double.py", "strategy_extensions/threat_closure_replay.py",
    "strategy_extensions/threat_closure_geometry.py"})
PREMISE_FILES = frozenset({"strategy_extensions/opening_known_sources.py",
                          "strategy_extensions/opening_known_sources.json"})


def metadata(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def strict_json(raw):
    assert len(raw) <= 1 << 20
    def unique(items):
        result = dict(items)
        assert len(result) == len(items), "Duplicate JSON key"
        return result
    def reject(value):
        raise ValueError("Nonfinite JSON value: " + value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=reject)


def cells(value, length):
    assert isinstance(value, list) and len(value) == length
    assert all(type(p) is int and p in d.BOARD for p in value)
    assert value == sorted(set(value))
    return frozenset(value)


def certificate(value):
    assert isinstance(value, list) and len(value) == 2
    axis, masks = value
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)


def flat_book(value, x, o):
    assert set(value) == {"x", "o", "book", "unknown"} and value["unknown"] == []
    assert cells(value["x"], len(x)) == x and cells(value["o"], len(o)) == o
    assert len(x) == len(o) and not x & o
    free = d.BOARD - x - o
    assert isinstance(value["book"], dict) and set(value["book"]) == {str(p) for p in free}
    for p in free:
        entry = value["book"][str(p)]
        assert isinstance(entry, list) and len(entry) == 2
        q, cert = entry
        assert type(q) is int and q in free - {p}
        certificate(cert)


class Proof:
    def __init__(self):
        self.manifest_raw = (HERE / "manifest.json").read_bytes()
        self.manifest = m = strict_json(self.manifest_raw)
        assert set(m) == {"format", "scope", "sources", "archive", "members", "code", "dependencies", "third_premise"}
        assert m["format"] == FORMAT
        assert m["scope"] == {
            "canonical_x4": sorted(d.X4), "before_o3": sorted(d.O3), "canonical_reply4": 0,
            "fourth_roots": [list(x) for x in sorted(d.ROOTS)], "fourth_root_count": 4, "maximum_round": 9,
            "third_roots": [list(x) for x in sorted(d.THIRDS)], "third_root_count": 4,
            "third_before_o2": [33, 62], "third_reply3": 91, "third_maximum_round": 10}
        assert m["sources"] == {"main_positions": 12882, "main_direct": 12876,
                                "main_original_allocations": {"31": 384, "93": 344},
                                "main_H8_books": 6, "main_H8_responses": 666,
                                "both_inner_H7_responses": 113, "corner_certificates": 338}
        assert set(m["code"]) == CODE and set(m["dependencies"]) == DEPENDENCIES
        for base, values in ((HERE, m["code"]), (CASE, m["dependencies"])):
            for name, expected in values.items():
                assert metadata((base / name).read_bytes()) == expected, "Changed proof code: " + name
        premise = m["third_premise"]
        assert set(premise) == {"name", "files", "fourth_roots", "third_roots", "maximum_round", "full_source_replay"}
        assert premise["name"] == "opening_known_sources" and premise["full_source_replay"] is False
        assert (premise["fourth_roots"], premise["third_roots"], premise["maximum_round"]) == (45688, 269, 10)
        assert set(premise["files"]) == PREMISE_FILES
        for name, expected in premise["files"].items():
            assert metadata((CASE / name).read_bytes()) == expected, "Changed third-root premise: " + name
        assert set(m["archive"]) == {"name", "bytes", "sha256"} and m["archive"]["name"] == "proof.tar.gz"
        raw = (HERE / "proof.tar.gz").read_bytes()
        assert len(raw) <= 1 << 20
        assert metadata(raw) == {k: m["archive"][k] for k in ("bytes", "sha256")}
        with gzip.GzipFile(fileobj=io.BytesIO(raw)) as compressed:
            unpacked = compressed.read((4 << 20) + 1)
            assert len(unpacked) <= 4 << 20 and not compressed.read(1)
        assert set(m["members"]) == MEMBERS and len(MEMBERS) == 12
        self.raw = {}
        with tarfile.open(fileobj=io.BytesIO(unpacked), mode="r:") as archive:
            entries = archive.getmembers()
            assert len(entries) == len(MEMBERS) and {item.name for item in entries} == MEMBERS
            for item in entries:
                assert item.isfile() and not item.issym() and not item.islnk()
                assert item.name not in self.raw and item.size <= 1 << 20
                value = archive.extractfile(item).read()
                assert metadata(value) == m["members"][item.name]
                self.raw[item.name] = value
        self.records = {name: strict_json(value) for name, value in self.raw.items() if name.endswith(".json")}
        self.tokens = {}
        for ghost in sorted(LATE):
            prefix = f"main{ghost}/"
            base, before = d.X4 | {ghost}, d.D | (d.PAIR - {ghost})
            variables = tuple(sorted(d.BOARD - base - before))
            pairs = [(variables[i], variables[j]) for j in range(1, len(variables)) for i in range(j)]
            table = self.records[prefix + "source.json"]
            assert set(table) == {"base_x", "base_o", "degree", "variables", "supports", "total", "covered"}
            assert cells(table["base_x"], 5) == base and cells(table["base_o"], 6) == before
            assert type(table["degree"]) is int and table["degree"] == 2
            assert table["variables"] == list(variables) and table["total"] == 6441 and table["covered"] == 6438
            assert len(table["supports"]) == m["sources"]["main_original_allocations"][str(ghost)]
            for row in table["supports"]:
                assert isinstance(row, list) and len(row) == 3
                final = cells(row[0], 7)
                assert before < final and len(final - before) == 1
                certificate(row[1:])
            raw = self.raw[prefix + "source.coverage"]
            assert len(raw) == 4 * 6441
            tokens = array("I"); tokens.frombytes(raw)
            if sys.byteorder != "little":
                tokens.byteswap()
            assert {i for i, token in enumerate(tokens) if not token} == set(LATE[ghost])
            assert all(token == 0 or 1 <= token <= len(table["supports"]) for token in tokens)
            self.tokens[ghost] = tokens
            for index, h in LATE[ghost].items():
                x, o = base | set(pairs[index]), before | {h}
                assert d.holes(x, before) == {h}
                flat_book(self.records[prefix + f"late_{index}.json"], x, o)
        inner = self.records["inner.json"]
        assert set(inner) == {"x", "before", "reply", "o", "book", "unknown", "complete"}
        x, o = d.X4 | d.PAIR, d.D | {4}
        assert inner["before"] == sorted(d.D) and inner["reply"] == 4 and inner["complete"] is True
        flat_book({k: inner[k] for k in ("x", "o", "book", "unknown")}, x, o)
        assert set(self.records["corner.json"]) == {"complete", "virtual", "early104", "inner", "unknowns"}

    def extract(self, destination):
        destination = Path(destination)
        for name in sorted(MEMBERS):
            path = destination / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(self.raw[name])

    def snapshot(self):
        paths = {"manifest.json": HERE / "manifest.json", "proof.tar.gz": HERE / "proof.tar.gz"}
        paths.update({name: HERE / name for name in CODE})
        paths.update({"../" + name: CASE / name for name in DEPENDENCIES | PREMISE_FILES})
        return {name: metadata(path.read_bytes()) for name, path in sorted(paths.items())}
