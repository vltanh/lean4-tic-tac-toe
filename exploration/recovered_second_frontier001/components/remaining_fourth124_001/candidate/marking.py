"""Candidate propagation adapter. Saved bitmaps are never replay inputs."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
from array import array
import ctypes as C
import hashlib
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent/'source_proof'), str(HERE)]
import domains as d
import common as r

def native_inputs():
    paths = (HERE/"coverage.cpp", d.CASE/"bulk_verify/check.cpp",
             d.CASE/"matching_reduction/hall_components.hpp")
    return {r.relative(p): r.meta(p) for p in paths}

def build():
    pins = native_inputs()
    fingerprint = hashlib.sha256(r.encoded(pins)).hexdigest()
    folder = HERE/"build"
    folder.mkdir(exist_ok=True)
    library, pin = folder/"recovered_early124_coverage.so", folder/"recovered_early124_coverage.sha256"
    if not library.exists() or not pin.exists() or pin.read_text().strip() != fingerprint:
        temporary = folder/"recovered_early124_coverage.next.so"
        subprocess.run(["g++", "-std=c++20", "-O3", "-DNDEBUG", "-shared", "-fPIC",
                        "-I", str(d.CASE), str(HERE/"coverage.cpp"), "-o", str(temporary)], check=True)
        temporary.replace(library)
        pin.write_text(fingerprint+"\n")
    assert native_inputs() == pins
    return library

def independent_flags(frame):
    return d.classify(frame)[0]

class Coverage:
    def __init__(self, frame, flags=None):
        self.frame=frame
        expected = independent_flags(frame) if flags is None else bytes(flags)
        assert len(expected) == self.frame.total
        self.lib = C.CDLL(str(build()))
        self.lib.recovered_early124_new.restype = C.c_void_p
        self.lib.recovered_early124_new.argtypes = [C.c_int,C.POINTER(C.c_int),C.c_int,C.POINTER(C.c_int)]
        self.lib.recovered_early124_delete.argtypes = [C.c_void_p]
        self.lib.recovered_early124_probe.argtypes = [C.c_void_p, C.c_int, C.c_int,
            C.POINTER(C.c_uint32), C.POINTER(C.c_uint64), C.POINTER(C.c_int),
            C.POINTER(C.c_uint64)]
        self.lib.recovered_early124_probe.restype = C.c_int
        self.lib.recovered_early124_commit.argtypes = [C.c_void_p, C.c_uint64, C.c_uint32]
        self.lib.recovered_early124_commit.restype = C.c_int
        self.lib.recovered_early124_discard.argtypes = [C.c_void_p, C.c_uint64]
        self.lib.recovered_early124_discard.restype = C.c_int
        self.lib.recovered_early124_copy.argtypes = [C.c_void_p, C.POINTER(C.c_uint32)]
        self.lib.recovered_early124_copy.restype = C.c_uint64
        self.lib.recovered_early124_flags.argtypes = [C.c_void_p, C.POINTER(C.c_uint8)]
        self.lib.recovered_early124_get.argtypes = [C.c_void_p, C.c_int]
        self.lib.recovered_early124_get.restype = C.c_uint32
        bb=(C.c_int*len(frame.base))(*sorted(frame.base))
        oo=(C.c_int*len(frame.before))(*sorted(frame.before))
        self.handle = self.lib.recovered_early124_new(len(frame.base),bb,len(frame.before),oo)
        if not self.handle:
            raise RuntimeError("Native recovered_early124 initialization failed.")
        native = (C.c_uint8*self.frame.total)()
        self.lib.recovered_early124_flags(self.handle, native)
        self.flags = bytes(native)
        if self.flags != expected:
            self.close()
            raise AssertionError("Independent classification disagreement.")
        self.next_token = 1
        self.statistics = {"probes": 0, "committed_originals": 0, "Hall_rows": 0,
                           "fallback_matchings": 0, "fresh_native_witnesses": 0,
                           "fresh_public_witnesses": 0}

    def close(self):
        if self.handle:
            self.lib.recovered_early124_delete(self.handle)
            self.handle = None

    def __enter__(self):
        return self

    def __exit__(self, *args):
        self.close()

    def probe(self, value):
        row = r.normalize(value,self.frame)
        q, = frozenset(row[0])-self.frame.before
        masks = (C.c_uint32*5)(*row[2])
        lease, witness, stats = C.c_uint64(0), C.c_int(-1), (C.c_uint64*5)()
        gain = self.lib.recovered_early124_probe(self.handle, q, row[1], masks,
                                    C.byref(lease), C.byref(witness), stats)
        assert gain >= 0, "Native candidate probe failed."
        self.statistics["probes"] += 1
        self.statistics["Hall_rows"] += int(stats[1])
        self.statistics["fallback_matchings"] += int(stats[3])
        self.statistics["fresh_native_witnesses"] += int(stats[4])
        if gain:
            assert 0 <= witness.value < self.frame.total and self.flags[witness.value] != 1
            assert stats[4] == 1
            x = self.frame.decode(witness.value)
            assert q in d.BOARD-x-self.frame.before
        else:
            assert witness.value == -1 and not stats[4]
        return {"lease": int(lease.value), "gain": gain, "witness": witness.value,
                "row": row, "row_sha256": r.digest(r.encoded(row))}

    def check(self, ticket):
        assert ticket["gain"] > 0
        row, index = ticket["row"], ticket["witness"]
        assert ticket["row_sha256"] == r.digest(r.encoded(row))
        x = self.frame.decode(index)
        q, = frozenset(row[0])-self.frame.before
        hs = d.status(x,self.frame.before)["holes"]
        assert not hs or hs == [q]
        r.check_certificate(x, frozenset(row[0]), row[1:])
        self.statistics["fresh_public_witnesses"] += 1
        ticket["public_checked"] = True

    def commit(self, ticket, *, reconstruction=False):
        assert ticket["gain"] > 0
        assert reconstruction or ticket.get("public_checked") is True
        assert ticket["row_sha256"] == r.digest(r.encoded(ticket["row"]))
        token = self.next_token
        actual = self.lib.recovered_early124_commit(self.handle, ticket["lease"], token)
        assert actual == ticket["gain"], "Stale or inconsistent probe commit."
        self.next_token += 1
        self.statistics["committed_originals"] += 1
        return token

    def discard(self, ticket):
        assert self.lib.recovered_early124_discard(self.handle, ticket["lease"]) == 0

    def get(self, index):
        assert type(index) is int and 0 <= index < self.frame.total
        return int(self.lib.recovered_early124_get(self.handle, index))

    def copy(self):
        raw = (C.c_uint32*self.frame.total)()
        count = int(self.lib.recovered_early124_copy(self.handle, raw))
        values = array("I")
        values.frombytes(bytes(raw))
        assert values.itemsize == 4 and len(values) == self.frame.total
        assert count == sum(bool(token) for token in values)
        assert all(not token for token, flag in zip(values, self.flags) if flag == 1)
        assert not values or max(values) < self.next_token
        return values, count

    def reconstruct(self, rows, *, fresh=False):
        """Rebuild candidates from original rows, never from old token arrays."""
        retained = []
        for row in rows:
            ticket = self.probe(row)
            if not ticket["gain"]:
                self.discard(ticket)
                continue
            if fresh:
                self.check(ticket)
            token = self.commit(ticket, reconstruction=not fresh)
            retained.append(ticket["row"])
            assert token == len(retained)
        return retained

def little_endian(values):
    result = array("I", values)
    if sys.byteorder != "little":
        result.byteswap()
    return result.tobytes()
