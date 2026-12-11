"""Candidate-only staged matching propagation with fresh actual admission."""
if not __debug__:
    raise RuntimeError("Assertions required.")
import ctypes as C
import hashlib
import json
from pathlib import Path
import subprocess
from common import d, engine, encoded
HERE=Path(__file__).resolve().parent


def inputs():
    paths = (HERE/"coverage_finite.cpp", d.ROOT/"ordinary-5x5x5/bulk_verify/check.cpp",
             d.ROOT/"ordinary-5x5x5/matching_reduction/hall_components.hpp")
    return {str(p.relative_to(d.ROOT)): engine.meta(p) for p in paths}


def build():
    pins = inputs(); fingerprint = hashlib.sha256(encoded(pins)).hexdigest()
    folder = HERE/"build"; folder.mkdir(exist_ok=True)
    library, pin = folder/"compact.so", folder/"compact.sha256"
    if not library.exists() or not pin.exists() or pin.read_text().strip() != fingerprint:
        temporary = folder/"compact.next.so"
        subprocess.run(["g++", "-std=c++20", "-O3", "-DNDEBUG", "-shared", "-fPIC",
                        "-I", str(d.ROOT/"ordinary-5x5x5"), str(HERE/"coverage_finite.cpp"),
                        "-o", str(temporary)], check=True, timeout=35)
        temporary.replace(library); pin.write_text(fingerprint+"\n")
    assert inputs() == pins
    return library


class Coverage:
    def __init__(self, base, before, roots):
        self.base, self.before = frozenset(base), frozenset(before)
        self.roots = tuple(map(frozenset, roots)); self.n = len(self.roots)
        self.nx = len(self.roots[0]); self.no = len(self.before)
        assert all(len(x) == self.nx for x in self.roots)
        assert self.no in (self.nx, self.nx-1)
        self.lib = C.CDLL(str(build())); self.handle = None
        self.lib.compact_new.argtypes = [C.POINTER(C.c_int), C.c_int, C.c_int,
                                        C.POINTER(C.c_int), C.c_int, C.POINTER(C.c_int), C.c_int]
        self.lib.compact_new.restype = C.c_void_p
        self.lib.compact_delete.argtypes = [C.c_void_p]
        self.lib.compact_probe.argtypes = [C.c_void_p, C.c_int, C.c_int, C.POINTER(C.c_uint32),
                                          C.POINTER(C.c_uint64), C.POINTER(C.c_int), C.POINTER(C.c_uint64)]
        self.lib.compact_probe.restype = C.c_int
        self.lib.compact_commit.argtypes = [C.c_void_p, C.c_uint64, C.c_uint32]
        self.lib.compact_commit.restype = C.c_int
        self.lib.compact_discard.argtypes = [C.c_void_p, C.c_uint64]
        self.lib.compact_discard.restype = C.c_int
        self.lib.compact_copy.argtypes = [C.c_void_p, C.POINTER(C.c_uint32)]
        self.lib.compact_copy.restype = C.c_uint64
        self.lib.compact_flags.argtypes = [C.c_void_p, C.POINTER(C.c_uint8)]
        self.lib.compact_get.argtypes = [C.c_void_p, C.c_int]
        self.lib.compact_get.restype = C.c_uint32
        xx = (C.c_int*(self.n*self.nx))(*(p for x in self.roots for p in sorted(x)))
        bb = (C.c_int*len(self.base))(*sorted(self.base))
        oo = (C.c_int*self.no)(*sorted(self.before))
        self.handle = self.lib.compact_new(xx, self.n, self.nx, bb, len(self.base), oo, self.no)
        if not self.handle:
            raise RuntimeError("Native candidate domain rejected.")
        raw = (C.c_uint8*self.n)(); self.lib.compact_flags(self.handle, raw)
        flags = []
        for x in self.roots:
            state = d.status(x, self.before)
            assert not state["win"] and len(state["holes"]) <= 1
            flags.append(1 if state["holes"] else 2 if state["fork"] else 0)
        assert bytes(raw) == bytes(flags), "Native/Python geometry mismatch."
        self.flags = bytes(flags); self.rows = []; self.next_token = 1

    def close(self):
        if self.handle:
            self.lib.compact_delete(self.handle); self.handle = None

    def __enter__(self):
        return self

    def __exit__(self, *args):
        self.close()

    def probe(self, value):
        assert isinstance(value, list) and len(value) == 3
        raw, axis, masks = value
        assert raw == sorted(set(raw)) and all(type(p) is int and p in d.BOARD for p in raw)
        o = frozenset(raw)
        assert len(o) == self.nx and self.before <= o
        assert type(axis) is int and axis in range(3) and isinstance(masks, list) and len(masks) == 5
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        if self.no == self.nx:
            assert o == self.before; q = -1
        else:
            q, = o-self.before
            assert q not in self.base
        row = [list(raw), axis, list(masks)]
        ms = (C.c_uint32*5)(*masks); lease = C.c_uint64(); witness = C.c_int(-1)
        stats = (C.c_uint64*5)()
        gain = self.lib.compact_probe(self.handle, q, axis, ms, C.byref(lease), C.byref(witness), stats)
        assert gain >= 0
        assert (gain and 0 <= witness.value < self.n and stats[4] == 1) or (not gain and witness.value == -1)
        return {"lease": int(lease.value), "gain": gain, "witness": witness.value,
                "row": row, "row_sha256": hashlib.sha256(encoded(row)).hexdigest()}

    def check(self, ticket, extra=None):
        assert ticket["gain"] > 0 and hashlib.sha256(encoded(ticket["row"])).hexdigest() == ticket["row_sha256"]
        o, axis, masks = ticket["row"]
        for index in set([ticket["witness"]]+([] if extra is None else [extra])):
            x = self.roots[index]
            assert not x & set(o)
            holes = d.status(x, self.before)["holes"]
            assert not holes or set(holes) <= set(o)-self.before
            engine.check_certificate(x, o, [axis, masks])
        ticket["checked"] = True

    def commit(self, ticket, restored_original=False):
        # Candidate-only reconstruction may use the caller's exact approved
        # journal prefix. Final proof must freshly replay all retained rows.
        assert ticket.get("checked") is True or restored_original is True
        assert hashlib.sha256(encoded(ticket["row"])).hexdigest() == ticket["row_sha256"]
        assert self.lib.compact_commit(self.handle, ticket["lease"], self.next_token) == ticket["gain"]
        self.rows.append(ticket["row"]); self.next_token += 1

    def discard(self, ticket):
        assert self.lib.compact_discard(self.handle, ticket["lease"]) == 0

    def get(self, index):
        assert 0 <= index < self.n
        return int(self.lib.compact_get(self.handle, index))

    def copy(self):
        raw = (C.c_uint32*self.n)()
        count = int(self.lib.compact_copy(self.handle, raw))
        values = list(raw)
        assert count == sum(bool(t) for t in values) and max(values) < self.next_token
        return values, count
