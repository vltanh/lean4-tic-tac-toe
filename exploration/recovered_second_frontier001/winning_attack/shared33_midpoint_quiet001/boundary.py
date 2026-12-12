"""Exact file authentication and pure public primitives; no candidate validity premise."""
if not __debug__:
    raise RuntimeError("Assertions required")
import hashlib
import importlib
import json
import os
from pathlib import Path
import sys
import geometry as g

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
sys.dont_write_bytecode = True
AUTH_PATH = HERE/"authority.json"
AUTH_SHA256 = "b0f252fc618d7e4ea9fd3ef2372bd2d5b20e54f3ceebc4201ec9671e4a69f1fd"

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)+"\n").encode()

def meta_bytes(raw):
    return {"bytes":len(raw), "sha256":hashlib.sha256(raw).hexdigest()}

def meta(path):
    return meta_bytes(Path(path).read_bytes())

def parse(raw):
    def unique(pairs):
        value = dict(pairs)
        assert len(value) == len(pairs), "Duplicate JSON keys"
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)

def read(path):
    with Path(path).open("rb") as stream:
        raw = stream.read((64 << 20)+1)
    assert len(raw) <= 64 << 20
    return parse(raw)

def authority():
    raw = AUTH_PATH.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == AUTH_SHA256
    obj = parse(raw)
    assert obj["format"] == "SHARED33-MIDPOINT-QUIET-REPAIR-AUTHORITY-V1"
    assert obj["candidate_only"] is True and obj["complete_source"] is False
    assert obj["base_x"] == sorted(g.BASE) and obj["before_o6"] == sorted(g.BEFORE)
    assert obj["max_quiet_targets"] == 15 and obj["original_rows"] == 12353
    assert obj["forcing_roots_owned_elsewhere"] is True
    for name, pin in obj["public_inputs"].items():
        path = (ROOT/name).resolve()
        assert path.is_relative_to(CASE) and path.is_file()
        assert meta(path) == pin
        if path.suffix == ".py":
            for parent in path.parents:
                if parent == ROOT:
                    break
                initial = parent/"__init__.py"
                if initial.is_file():
                    assert str(initial.relative_to(ROOT)) in obj["public_inputs"]
    return obj

AUTH = authority()

def public():
    authority()
    sys.path[:0] = [str(CASE), str(CASE/"strategy_extensions")]
    runtime = importlib.import_module("last4_early104_guards.runtime")
    assert set(g.LINES) == set(map(frozenset, runtime.proof.v.LINES))
    return runtime, runtime.proof.v, runtime.proof.response

def flat(cert):
    assert isinstance(cert, list) and len(cert) == 2
    assert type(cert[0]) is int and cert[0] in range(3)
    assert isinstance(cert[1], list) and len(cert[1]) == 5
    assert all(type(h) is int and 0 <= h < 1 << 25 for h in cert[1])

def exact_write(path, raw):
    path = Path(path)
    assert path.resolve().is_relative_to(HERE)
    path.parent.mkdir(parents=True, exist_ok=True)
    assert not path.is_symlink()
    if path.exists():
        assert path.read_bytes() == raw
        return
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())

def atomic(path, value):
    path = Path(path)
    assert path.resolve().is_relative_to(HERE)
    path.parent.mkdir(parents=True, exist_ok=True)
    raw = encoded(value)
    temporary = path.with_name(path.name+".pending")
    with temporary.open("wb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temporary, path)

def pins(paths):
    out = dict(AUTH["public_inputs"])
    for path in (AUTH_PATH, HERE/"boundary.py", HERE/"geometry.py", *map(Path, paths)):
        path = path.resolve()
        assert path.is_relative_to(ROOT) and path.is_file()
        out[str(path.relative_to(ROOT))] = meta(path)
    return dict(sorted(out.items()))

def check_pins(inputs, loaded=True):
    assert all(meta(ROOT/name) == pin for name, pin in inputs.items())
    if loaded:
        for module in tuple(sys.modules.values()):
            name = getattr(module, "__file__", None)
            if name:
                path = Path(name).resolve()
                if path.suffix == ".py" and path.is_relative_to(ROOT):
                    assert inputs.get(str(path.relative_to(ROOT))) == meta(path), str(path)
