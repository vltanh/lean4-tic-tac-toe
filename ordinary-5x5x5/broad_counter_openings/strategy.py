"""Actual replies for the 120-third broad-guard opening route.

The public constructor requires its completed composition receipt. The
complete earlier source theorems remain explicit, byte-bound premises.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from copy import deepcopy
from importlib import import_module
from pathlib import Path
import hashlib
import json
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
sys.path[:0] = [str(ROOT), str(CASE), str(CASE/"strategy_extensions")]
from three_round import verify as v
from delayed_counter import response
from corner_normal import strategy as transport
from initial0_prefix import strategy as initial
from corner_prefix import strategy as corner
from forced_fifth_face import strategy as face
from general43_guard import strategy as old43
from marker114_guard import openings as previous

BOARD = frozenset(range(125))
LINES = tuple(map(frozenset, v.LINES))
O2 = frozenset((33, 62))
O3 = O2 | {4}
K = O3 | {91}
F = frozenset((0, 1, 91))
D = frozenset((4, 20, 33, 43, 62))
THIRDS = frozenset(frozenset((0, 1, p)) for p in BOARD-{0, 1, 4}-O2)
FORMAT = "BROAD-120-THIRD-OPENINGS-VERIFIED-V1"
DEFAULT_GUARD = "broad_counter_guard.controller"


def cells(raw):
    assert isinstance(raw, (list, tuple, set, frozenset))
    return frozenset(v.cells(list(raw)))


def xy(p):
    return 25*(p//5 % 5)+5*(p//25)+p % 5


MOTION = tuple(xy(p) for p in range(125))


def image(raw, flip):
    return frozenset(xy(p) if flip else p for p in raw)


def meta(path):
    raw = path.read_bytes()
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest()}


def read(path):
    return json.loads(path.read_text(), object_pairs_hook=v.unique_object)


def proof_inputs(guard_name=DEFAULT_GUARD):
    guard = import_module(guard_name)
    complete = guard.completed_receipt()
    assert complete.get("complete_guard", complete.get("complete", False)) is True
    assert guard.F == F and guard.D == D and guard.BOARD == BOARD
    result = dict(previous.proof_inputs())

    def add(path, pin=None):
        actual = meta(path)
        assert pin is None or actual == pin
        name = str(path.relative_to(ROOT))
        assert name not in result or result[name] == actual
        result[name] = actual

    prior = CASE/"marker114_guard/openings_verified.json"
    receipt = read(prior)
    assert receipt["complete"] is True and receipt["proof_inputs"] == previous.proof_inputs()
    add(prior)
    for name, pin in guard.proof_inputs().items():
        add(ROOT/name, pin)
    add(guard.HERE/"verified.json")
    for name, pin in old43.proof_inputs().items():
        add(ROOT/name, pin)
    add(CASE/"general43_guard/verified.json")
    # The published forced-face source is a named prior theorem. Its archive,
    # geometry, strategy and verifier are pinned; this gate does not replay it.
    manifest = read(face.HERE/"manifest.json")
    assert manifest["format"] == face.FORMAT and set(manifest["roots"]) == {"30", "60", "90"}
    for name, pin in manifest["files"].items():
        add(face.HERE/name, pin)
    for name in ("manifest.json", "strategy.py", "verify.py"):
        add(face.HERE/name)
    for name in ("__init__.py", "strategy.py", "verify.py"):
        add(HERE/name)
    for path in tuple(ROOT/name for name in result):
        for parent in path.parents:
            if parent == ROOT:
                break
            initializer = parent/"__init__.py"
            if initializer.is_file():
                add(initializer)
    return dict(sorted(result.items()))


def completed_receipt():
    report = read(HERE/"verified.json")
    assert report["format"] == FORMAT and report["complete"] is True
    assert report["complete_target_thirds"] == 120 and report["outside_route_third"] == [0, 1, 4]
    assert report["proof_inputs"] == proof_inputs(report["guard_module"])
    return report


class Family:
    def __init__(self, *, guard_module=DEFAULT_GUARD, require_receipt=True):
        self.guard_module = guard_module
        if require_receipt:
            report = completed_receipt()
            assert report["guard_module"] == guard_module
        self.inputs = proof_inputs(guard_module)
        self.guard_api = import_module(guard_module)
        self.guard = self.guard_api.Family()
        self.old43 = old43.Family()
        self._initial = self._corner = None
        self._face = {}

    def pin_check(self):
        assert self.inputs == proof_inputs(self.guard_module)

    def start(self, raw):
        x = cells(raw)
        assert x in THIRDS and not x & O3
        return {"kind": "third", "reply": 4, "x": sorted(x), "o": sorted(O3)}

    def adopt(self, source, inner, reply, flip=False):
        x, o = image(cells(inner["x"]), flip), image(cells(inner["o"]), flip)
        kind = inner.get("kind", inner.get("mode"))
        q = xy(reply) if flip and reply is not None else reply
        assert not x & o and not v.won(x)
        assert len(x) == len(o) or (kind == "DRAW" and len(x) == len(o)+1)
        if v.won(o):
            return {"kind": "OWIN", "reply": q, "x": sorted(x), "o": sorted(o)}
        if kind in ("OWIN", "DRAW"):
            assert v.won(o) if kind == "OWIN" else x | o == BOARD
            if kind == "DRAW":
                assert q is None and len(x) == 63 and len(o) == 62
            return {"kind": kind, "reply": q, "x": sorted(x), "o": sorted(o)}
        pure = inner["policy"] if kind == "policy" and inner["policy"]["mode"] == "pure" else inner
        if kind in ("handoff", "permanent") or pure is not inner:
            cert = transport.image_certificate(pure["certificate"], MOTION) if flip else pure["certificate"]
            v.check_cert(set(x), set(o), cert)
            return {"kind": "permanent", "reply": q, "x": sorted(x), "o": sorted(o),
                    "certificate": deepcopy(cert)}
        assert source in ("broad", "general43", "initial", "corner", "face")
        return {"kind": "delegate", "reply": q, "x": sorted(x), "o": sorted(o),
                "source": source, "flip": flip, "inner": deepcopy(inner)}

    def _advance(self, parent, xp):
        x, o = cells(parent["x"]), cells(parent["o"])
        xx, kind = x | {xp}, parent["kind"]
        if kind == "third":
            assert parent == self.start(x)
            if 91 not in xx:
                return {"kind": "old_fourth", "reply": 91, "x": sorted(xx), "o": sorted(K)}
            marker, = xx-F
            flip = marker in (20, 43)
            q = xy(20) if flip else 20
            assert image(xx, flip).isdisjoint(D)
            return {"kind": "broad_fourth", "reply": q, "x": sorted(xx),
                    "o": sorted(o | {q}), "flip": flip}
        if kind == "old_fourth":
            assert o == K and len(x) == 4 and {0, 1} <= x and 91 not in x
            if 120 not in xx:
                assert 120 in BOARD-xx-o and v.won(o | {120})
                return {"kind": "OWIN", "reply": 120, "x": sorted(xx), "o": sorted(o | {120})}
            if 124 in xx:
                q, inner = corner.start(xx, None)
                return self.adopt("corner", inner, q)
            holes = {next(iter(line-xx)) for line in LINES
                     if not line & o and len(line & xx) == 4}
            if holes:
                h, = holes
                assert h in face.HOLES
                q, inner = face.initial(h)
                assert cells(inner["x"]) == xx
                return self.adopt("face", inner, q)
            q, inner = initial.start(xx, None)
            return self.adopt("initial", inner, q)
        if kind == "broad_fourth":
            flip = parent["flip"]
            cx, co = image(xx, flip), image(o, flip)
            assert F <= cx and len(cx) == 5 and co == O3 | {20}
            if 43 in cx:
                inner = self.old43.start(sorted(cx))
                return self.adopt("general43", inner, inner["reply"], flip)
            win, holes, fork = self.guard_api.classify(cx, D)
            assert not win
            if holes:
                h, = holes
                assert h in (31, 61, 121) and not fork
                q = xy(h) if flip else h
                return {"kind": "special_fifth", "reply": q, "x": sorted(xx),
                        "o": sorted(o | {q}), "hole": h, "flip": flip}
            assert not fork
            inner = self.guard.start(sorted(cx))
            assert inner["reply"] == 43 and cells(inner["o"]) == D
            return self.adopt("broad", inner, 43, flip)
        if kind == "special_fifth":
            flip, h = parent["flip"], parent["hole"]
            cx, cxx = image(x, flip), image(xx, flip)
            p = xy(xp) if flip else xp
            assert image(o, flip) == O3 | {20, h}
            a, b = sorted(cx-F)
            if p == 43:
                shadow = self.old43.start(sorted(F | {43, a}))
                assert shadow["reply"] == 104 and b not in cells(shadow["o"])
                inner = self.old43.advance(shadow, b)
                assert inner["reply"] == h and cells(inner["x"]) == cxx
                assert cells(inner["o"]) == (D-{43}) | {h, 104}
                return self.adopt("general43", inner, 104, flip)
            inner = self.guard.after_sixth(sorted(cxx))
            assert inner["reply"] == h and cells(inner["x"]) == cxx
            assert cells(inner["o"]) == D | {h}
            return self.adopt("broad", inner, 43, flip)
        if kind == "delegate":
            source, flip, inner = parent["source"], parent["flip"], parent["inner"]
            assert image(cells(inner["x"]), flip) == x and image(cells(inner["o"]), flip) == o
            p = xy(xp) if flip else xp
            if source in ("broad", "general43"):
                child = (self.guard if source == "broad" else self.old43).advance(inner, p)
                q = child["reply"]
            elif source == "initial":
                assert not flip
                if self._initial is None:
                    self._initial = initial.Family()
                q, child = initial.advance(inner, p, self._initial)
            elif source == "corner":
                assert not flip
                if self._corner is None:
                    self._corner = corner.Family()
                q, child = corner.advance(inner, p, self._corner)
            else:
                assert source == "face" and not flip
                h = inner["hole"]
                if inner["mode"] != "prefix" and h not in self._face:
                    self._face[h] = face.Family(h)
                q, child = face.advance(inner, p, self._face.get(h))
            return self.adopt(source, child, q, flip)
        assert kind == "permanent"
        q, cert = response.defensive_response(xx, o, xp, parent["certificate"])
        if q is None:
            assert cert == "DRAW" and xx | o == BOARD
            return {"kind": "DRAW", "reply": None, "x": sorted(xx), "o": sorted(o)}
        oo = o | {q}
        if v.won(oo):
            return {"kind": "OWIN", "reply": q, "x": sorted(xx), "o": sorted(oo)}
        v.check_cert(set(xx), set(oo), cert)
        return {"kind": "permanent", "reply": q, "x": sorted(xx), "o": sorted(oo), "certificate": cert}

    def advance(self, parent, xp):
        x, o = cells(parent["x"]), cells(parent["o"])
        assert type(xp) is int and xp in BOARD-x-o and len(x) == len(o)
        assert not x & o and not v.won(x) and not v.won(o)
        assert not v.won(x | {xp})
        result = self._advance(parent, xp)
        xx, oo, q = cells(result["x"]), cells(result["o"]), result["reply"]
        assert xx == x | {xp} and not xx & oo and not v.won(xx)
        if q is None:
            assert result["kind"] == "DRAW" and oo == o and xx | oo == BOARD
        else:
            assert type(q) is int and q in BOARD-xx-o and oo == o | {q}
            assert len(xx) == len(oo)
        assert not v.won(oo) or result["kind"] == "OWIN"
        if result["kind"] == "OWIN":
            assert v.won(oo)
        return result
