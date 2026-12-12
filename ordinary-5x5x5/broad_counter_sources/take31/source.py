"""Fail-closed take31 source: actual O7, then pure defense by O8."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
from array import array
from contextlib import contextmanager
import copy
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
if __package__:
    from . import domains as d
else:
    sys.path.insert(0, str(HERE))
    import domains as d
ROOT, CASE = d.ROOT, d.CASE
sys.path[:0] = [str(CASE), str(CASE/"strategy_extensions")]
from early81_guard import proof
v = proof.v
response = proof.response
BASE, BEFORE, BOARD = d.BASE, d.BEFORE, d.BOARD
FORMAT = "BROAD-TAKE31-MIXED-SOURCE-V1"
VERIFIED = "BROAD-TAKE31-VERIFIED-V1"

def meta(path):
    digest = hashlib.sha256()
    size = 0
    with Path(path).open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            size += len(block)
            digest.update(block)
    return {"bytes": size, "sha256": digest.hexdigest()}

def read(path):
    with Path(path).open("rb") as stream:
        raw = stream.read((64 << 20)+1)
    assert len(raw) <= 64 << 20
    def reject(value):
        raise ValueError("Nonfinite JSON: "+value)
    return json.loads(raw, object_pairs_hook=v.unique_object, parse_constant=reject)

def cells(raw):
    return frozenset(v.cells(list(raw)))

def flat(certificate):
    assert isinstance(certificate, list) and len(certificate) == 2
    axis, masks = certificate
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks, list) and len(masks) == 5
    assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)

def indexed(raw):
    assert isinstance(raw, dict)
    result = {}
    for key, value in raw.items():
        assert isinstance(key, str)
        index = int(key)
        assert str(index) == key and index >= 0 and index not in result
        result[index] = value
    return result

def binary(path):
    raw = Path(path).read_bytes()
    assert len(raw) == 4*d.TOTAL
    tokens = array("I")
    tokens.frombytes(raw)
    assert tokens.itemsize == 4 and len(tokens) == d.TOTAL
    if sys.byteorder != "little":
        tokens.byteswap()
    return tokens

def normalize_row(row):
    assert isinstance(row, list) and len(row) == 3
    raw, axis, masks = row
    o = cells(raw)
    assert isinstance(raw, list) and raw == sorted(o)
    assert len(o) == 7 and BEFORE < o and not o & BASE
    q, = o-BEFORE
    assert type(q) is int and q in BOARD-BASE-BEFORE
    flat([axis, masks])
    return [sorted(o), axis, list(masks)]

def validate_late(index, record):
    assert type(index) is int and 0 <= index < d.TOTAL and index not in d.EXCLUDED
    assert isinstance(record, dict) and set(record) == {"reply", "node"}
    x = d.decode(index)
    q = record["reply"]
    assert type(q) is int and q in BOARD-x-BEFORE
    holes = d.status(x)["holes"]
    assert not holes or holes == [q]
    o = BEFORE | {q}
    assert not v.won(x) and not v.won(o)
    node = record["node"]
    assert isinstance(node, dict) and set(node) == {"x", "o", "book", "unknown"}
    assert node["x"] == sorted(x) and node["o"] == sorted(o) and node["unknown"] == []
    book = indexed(node["book"])
    assert set(book) == BOARD-x-o and len(book) == 111
    for xp, entry in book.items():
        assert isinstance(entry, list) and len(entry) == 2
        yp, certificate = entry
        assert type(yp) is int and yp in BOARD-x-o-{xp}
        flat(certificate)
    return book

def proof_inputs():
    names = ("__init__.py", "domains.py", "source.py", "controller.py",
             "actual.py", "verify.py", "source_check.cpp",
             "source.json", "source.coverage", "source_late.json")
    paths = [HERE/name for name in names]
    paths += [CASE/"early81_guard/__init__.py", CASE/"early81_guard/proof.py",
              CASE/"bulk_verify/check.cpp", CASE/"matching_reduction/hall_components.hpp"]
    paths += [CASE/name for name in proof.SHARED]
    # Python also executes any real package initializers on the import path.
    for package in ("three_round", "four_round", "delayed_counter",
                    "endpoint0_120", "bulk_verify", "strategy_extensions"):
        path = CASE/package/"__init__.py"
        if path.is_file():
            paths.append(path)
    for parent in HERE.parents:
        if parent == ROOT:
            break
        path = parent/"__init__.py"
        if path.is_file():
            paths.append(path)
    return {str(p.relative_to(ROOT)): meta(p) for p in sorted(set(paths))}

@contextmanager
def bounded_runtime():
    """Unchanged exact recurrences, with fresh bounded and restored caches."""
    with proof.response_runtime():
        old = v.local_setup
        bounded = lru_cache(maxsize=8192)(getattr(old, "__wrapped__", old))
        v.local_setup = bounded
        try:
            yield
        finally:
            bounded.cache_clear()
            v.local_setup = old

def load():
    data = read(HERE/"source.json")
    assert isinstance(data, dict) and set(data) == {
        "format", "base_x", "before_o6", "variables", "degree", "total",
        "required", "excluded", "supports"}
    assert data["format"] == FORMAT
    assert data["base_x"] == sorted(BASE) and data["before_o6"] == sorted(BEFORE)
    assert data["variables"] == list(d.VARIABLES) and data["degree"] == 3
    assert data["total"] == d.TOTAL and data["required"] == d.REQUIRED
    assert data["excluded"] == sorted(d.EXCLUDED)
    assert isinstance(data["supports"], list) and len(data["supports"]) <= 200000
    rows = [normalize_row(row) for row in data["supports"]]
    assert rows == data["supports"]
    tokens = binary(HERE/"source.coverage")
    assert all(token <= len(rows) for token in tokens)
    assert all(tokens[i] == 0 for i in d.EXCLUDED)
    assert set(tokens)-{0} == set(range(1, len(rows)+1))
    late = indexed(read(HERE/"source_late.json"))
    expected = {i for i, token in enumerate(tokens) if not token and i not in d.EXCLUDED}
    assert set(late) == expected, "Every nonwinning zero needs its complete actual H8 book."
    assert sum(bool(token) for token in tokens)+len(late) == d.REQUIRED
    for index, record in late.items():
        validate_late(index, record)
    return data, tokens, late

def completed_receipt():
    report = read(HERE/"verified.json")
    assert report["format"] == VERIFIED and report["complete"] is True
    assert report["source_positions"] == d.REQUIRED
    assert report["maximum_source_round"] == 8
    assert report["fresh_all_original_local_games"] is True
    assert report["fresh_every_direct_matching"] is True
    assert report["fresh_every_book_terminal"] is True
    assert report["complete_actual_controller_gate"] is True
    assert report["initial_quiet_X6"] == 6551
    assert report["actual_X6_X7_histories"] == 740263
    assert report["proof_inputs"] == proof_inputs()
    return report

def pure_policy(x, o, certificate):
    flat(certificate)
    return {"mode": "pure", "remaining": 0, "x": sorted(x), "o": sorted(o),
            "certificate": [certificate[0], list(certificate[1])]}

def pure_step(policy, xp):
    x, o = cells(policy["x"]), cells(policy["o"])
    assert policy["mode"] == "pure" and policy["remaining"] == 0
    assert len(x) == len(o) and not x & o and not v.won(x)
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not v.won(xx)
    q, certificate = response.defensive_response(xx, o, xp, policy["certificate"])
    if q is None:
        assert certificate == "DRAW" and xx | o == BOARD
        assert len(xx) == 63 and len(o) == 62
        return None, {"mode": "DRAW", "remaining": 0, "x": sorted(xx), "o": sorted(o)}
    assert type(q) is int and q in BOARD-xx-o
    return q, pure_policy(xx, o | {q}, certificate)

class _SourceFamily:
    """Unreceipted input reader, used only inside the full verifier."""
    def __init__(self):
        self.inputs = proof_inputs()
        self.data, self.tokens, self.late = load()
        self.rows = self.data["supports"]

    def pin_check(self):
        assert proof_inputs() == self.inputs

    def reply(self, raw_x7):
        x = cells(raw_x7)
        index = d.index_of(x)
        assert index not in d.EXCLUDED and not v.won(x)
        token = self.tokens[index]
        if token:
            raw_o, axis, masks = self.rows[token-1]
            o = frozenset(raw_o)
            q, = o-BEFORE
            assert q in BOARD-x-BEFORE
            return q, pure_policy(x, o, [axis, masks])
        record = self.late[index]
        q = record["reply"]
        assert q in BOARD-x-BEFORE
        return q, {"mode": "book", "remaining": 1,
                   "x": sorted(x), "o": sorted(BEFORE | {q}),
                   "node": copy.deepcopy(record["node"])}

    def step(self, policy, xp):
        if policy["mode"] == "pure":
            return pure_step(policy, xp)
        assert set(policy) == {"mode", "remaining", "x", "o", "node"}
        assert policy["mode"] == "book" and policy["remaining"] == 1
        x, o = cells(policy["x"]), cells(policy["o"])
        index = d.index_of(x)
        assert index in self.late and not self.tokens[index]
        record = self.late[index]
        assert o == BEFORE | {record["reply"]} and policy["node"] == record["node"]
        assert type(xp) is int and xp in BOARD-x-o
        q, certificate = record["node"]["book"][str(xp)]
        xx = x | {xp}
        assert not v.won(xx) and q in BOARD-xx-o
        return q, pure_policy(xx, o | {q}, certificate)

class Family(_SourceFamily):
    def __init__(self):
        completed_receipt()
        super().__init__()
