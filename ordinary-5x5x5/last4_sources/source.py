"""Fail-closed primary pure sources; virtual O wins never terminate play."""
if not __debug__:
    raise RuntimeError("Assertions required.")
from array import array
from contextlib import contextmanager
from functools import lru_cache
from pathlib import Path
import copy
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
if __package__:
    from . import domains as d
else:
    import domains as d
ROOT,CASE,BOARD = d.ROOT,d.CASE,d.BOARD
sys.path[:0] = [str(CASE),str(CASE/"strategy_extensions")]
from early81_guard import proof
v,response = proof.v,proof.response
FORMAT = "LAST4-PRIMARY-MIXED-SOURCE-V1"
VERIFIED = "LAST4-PRIMARY-SOURCE-VERIFIED-V1"

def folder(ghost):
    d.Frame(ghost)
    return HERE/f"ghost{ghost}"

def meta(path):
    raw = Path(path).read_bytes()
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 64<<20
    def reject(value):
        raise ValueError("Nonfinite JSON")
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)

def cells(raw):
    return frozenset(v.cells(list(raw)))

def flat(cert):
    assert isinstance(cert,list) and len(cert) == 2
    axis,masks = cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks) == 5
    assert all(type(m) is int and 0 <= m < 1<<25 for m in masks)

def indexed(raw):
    assert isinstance(raw,dict)
    result = {}
    for key,value in raw.items():
        assert isinstance(key,str)
        index = int(key)
        assert str(index) == key and index >= 0 and index not in result
        result[index] = value
    return result

def binary(path):
    raw = Path(path).read_bytes()
    assert len(raw) == 4*d.TOTAL
    values = array("I")
    values.frombytes(raw)
    assert values.itemsize == 4 and len(values) == d.TOTAL
    if sys.byteorder != "little":
        values.byteswap()
    return values

def normalize_row(frame,row):
    assert isinstance(row,list) and len(row) == 3
    raw,axis,masks = row
    o = cells(raw)
    assert isinstance(raw,list) and raw == sorted(o)
    assert len(o) == 7 and frame.before < o and not o & frame.base
    q, = o-frame.before
    assert type(q) is int and q in BOARD-frame.base-frame.before
    flat([axis,masks])
    return [sorted(o),axis,list(masks)]

def validate_late(frame,index,record):
    assert type(index) is int and 0 <= index < d.TOTAL
    assert isinstance(record,dict) and set(record) == {"reply","node"}
    x,q = frame.decode(index),record["reply"]
    assert type(q) is int and q in BOARD-x-frame.before
    assert d.status(x,frame.before) == {"kind":"four","holes":[q]}
    o = frame.before | {q}
    node = record["node"]
    assert isinstance(node,dict) and set(node) == {"x","o","book","unknown"}
    assert node["x"] == sorted(x) and node["o"] == sorted(o) and node["unknown"] == []
    book = indexed(node["book"])
    assert len(book) == 111 and set(book) == BOARD-x-o
    for xp,entry in book.items():
        assert isinstance(entry,list) and len(entry) == 2
        yp,cert = entry
        assert type(yp) is int and yp in BOARD-x-o-{xp}
        assert not v.won(set(x | {xp}))
        flat(cert)
    return book

def proof_inputs(ghost):
    root = folder(ghost)
    paths = [HERE/name for name in ("__init__.py","domains.py","source.py","actual.py",
                                   "verify.py","source_check.cpp","finalize.py")]
    paths += [root/name for name in ("source.json","source.coverage","source_late.json")]
    paths += [CASE/"early81_guard/__init__.py",CASE/"early81_guard/proof.py",
              CASE/"bulk_verify/check.cpp",CASE/"matching_reduction/hall_components.hpp"]
    paths += [CASE/name for name in proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            init = parent/"__init__.py"
            if init.is_file():
                paths.append(init)
    return {str(p.relative_to(ROOT)):meta(p) for p in sorted(set(paths))}

@contextmanager
def bounded_runtime():
    with proof.response_runtime():
        old = v.local_setup
        local = lru_cache(maxsize=2048)(getattr(old,"__wrapped__",old))
        v.local_setup = local
        try:
            yield
        finally:
            local.cache_clear()
            v.local_setup = old

def load(ghost):
    frame,root = d.Frame(ghost),folder(ghost)
    data = read(root/"source.json")
    assert isinstance(data,dict) and set(data) == {
        "format","ghost","base_x","before_o6","variables","degree","total","supports"}
    assert data["format"] == FORMAT and data["ghost"] == ghost
    assert data["base_x"] == sorted(frame.base) and data["before_o6"] == sorted(frame.before)
    assert data["variables"] == list(frame.variables) and data["degree"] == 3
    assert data["total"] == d.TOTAL
    assert isinstance(data["supports"],list) and len(data["supports"]) <= 200000
    rows = [normalize_row(frame,row) for row in data["supports"]]
    assert rows == data["supports"]
    tokens = binary(root/"source.coverage")
    assert all(t <= len(rows) for t in tokens)
    assert set(tokens)-{0} == set(range(1,len(rows)+1))
    late = indexed(read(root/"source_late.json"))
    assert set(late) == {i for i,t in enumerate(tokens) if not t}
    assert len(late) == d.FORCED and sum(bool(t) for t in tokens) == d.QUIET
    for index,record in late.items():
        validate_late(frame,index,record)
    return frame,data,tokens,late

def completed_receipt(ghost):
    report = read(folder(ghost)/"verified.json")
    assert report["format"] == VERIFIED and report["complete"] is True
    assert report["ghost"] == ghost and report["source_positions"] == d.TOTAL
    assert report["direct_source_positions"] == d.QUIET
    assert report["complete_H8_books"] == d.FORCED and report["fresh_H8_terminals"] == 6216
    assert report["maximum_source_round"] == 8
    assert report["fresh_all_original_local_games"] is True
    assert report["fresh_every_direct_matching"] is True
    assert report["fresh_every_book_terminal"] is True
    assert report["complete_actual_controller_gate"] is True
    assert report["initial_quiet_X6"] == 6555
    assert report["actual_X6_X7_histories"] == 740715
    assert report["proof_inputs"] == proof_inputs(ghost)
    return report

def pure_policy(x,o,cert):
    flat(cert)
    return {"mode":"pure","remaining":0,"x":sorted(x),"o":sorted(o),
            "certificate":[cert[0],list(cert[1])]}

def pure_step(policy,xp):
    x,o = cells(policy["x"]),cells(policy["o"])
    assert policy["mode"] == "pure" and policy["remaining"] == 0
    assert len(x) == len(o) and not x & o and not v.won(set(x))
    assert type(xp) is int and xp in BOARD-x-o
    xx = x | {xp}
    assert not v.won(set(xx))
    q,cert = response.defensive_response(xx,o,xp,policy["certificate"])
    if q is None:
        assert cert == "DRAW" and xx | o == BOARD and len(xx) == 63 and len(o) == 62
        return None,{"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(o)}
    assert type(q) is int and q in BOARD-xx-o
    return q,pure_policy(xx,o | {q},cert)

class _SourceFamily:
    """Only the exhaustive verifier may use the unreceipted reader."""
    def __init__(self,ghost):
        self.ghost = ghost
        self.inputs = proof_inputs(ghost)
        self.frame,self.data,self.tokens,self.late = load(ghost)
        self.base,self.before = self.frame.base,self.frame.before
        self.rows = self.data["supports"]

    def pin_check(self):
        assert proof_inputs(self.ghost) == self.inputs

    def start(self,raw):
        x = cells(raw)
        assert len(x) == 6 and self.base <= x and not x & self.before
        assert d.status(x,self.before)["kind"] == "quiet"
        return {"mode":"dispatch","remaining":2,"ghost":self.ghost,
                "x":sorted(x),"o":sorted(self.before)}

    def reply(self,raw):
        x = cells(raw)
        index = self.frame.index_of(x)
        assert not v.won(set(x))
        token = self.tokens[index]
        if token:
            raw_o,axis,masks = self.rows[token-1]
            o = frozenset(raw_o)
            q, = o-self.before
            assert q in BOARD-x-self.before
            return q,pure_policy(x,o,[axis,masks])
        record = self.late[index]
        q = record["reply"]
        return q,{"mode":"book","remaining":1,"ghost":self.ghost,
                  "x":sorted(x),"o":sorted(self.before | {q}),
                  "node":copy.deepcopy(record["node"])}

    def step(self,policy,xp):
        mode = policy["mode"]
        if mode == "pure":
            return pure_step(policy,xp)
        x,o = cells(policy["x"]),cells(policy["o"])
        assert policy["ghost"] == self.ghost and type(xp) is int and xp in BOARD-x-o
        if mode == "dispatch":
            assert policy == self.start(x)
            return self.reply(x | {xp})
        assert mode == "book" and policy["remaining"] == 1
        assert set(policy) == {"mode","remaining","ghost","x","o","node"}
        index = self.frame.index_of(x)
        assert index in self.late and not self.tokens[index]
        record = self.late[index]
        assert o == self.before | {record["reply"]} and policy["node"] == record["node"]
        q,cert = record["node"]["book"][str(xp)]
        assert q in BOARD-x-o-{xp}
        xx = x | {xp}
        assert not v.won(set(xx))
        return q,pure_policy(xx,o | {q},cert)

class Family(_SourceFamily):
    def __init__(self,ghost):
        completed_receipt(ghost)
        super().__init__(ghost)
        self.receipt_pin = meta(folder(ghost)/"verified.json")

    def pin_check(self):
        super().pin_check()
        assert meta(folder(self.ghost)/"verified.json") == self.receipt_pin

    def proof_inputs(self):
        self.pin_check()
        path = folder(self.ghost)/"verified.json"
        return {**self.inputs,str(path.relative_to(ROOT)):self.receipt_pin}
