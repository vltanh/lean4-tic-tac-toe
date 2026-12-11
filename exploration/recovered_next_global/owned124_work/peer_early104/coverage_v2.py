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
sys.path.insert(0, str(HERE))
import domains as d
import common_v2 as r

def native_inputs():
    paths = (HERE/"coverage.cpp", d.CASE/"bulk_verify/check.cpp",
             d.CASE/"matching_reduction/hall_components.hpp")
    return {r.relative(p): r.meta(p) for p in paths}

def build():
    pins = native_inputs()
    fingerprint = hashlib.sha256(r.encoded(pins)).hexdigest()
    folder = HERE/"build"
    folder.mkdir(exist_ok=True)
    library, pin = folder/"early104_coverage.so", folder/"early104_coverage.sha256"
    if not library.exists() or not pin.exists() or pin.read_text().strip() != fingerprint:
        temporary = folder/"early104_coverage.next.so"
        subprocess.run(["g++", "-std=c++20", "-O3", "-DNDEBUG", "-shared", "-fPIC",
                        str(HERE/"coverage.cpp"), "-o", str(temporary)], check=True)
        temporary.replace(library)
        pin.write_text(fingerprint+"\n")
    assert native_inputs() == pins
    return library

def independent_flags():
    """Python independently regenerates all states; native flags must match."""
    base = sum(1 << p for p in d.BASE)
    before = sum(1 << p for p in d.BEFORE)
    live = tuple(sum(1 << p for p in line) for line in d.LINES if not line & d.BEFORE)
    values = tuple(1 << p for p in d.VARIABLES)
    flags = bytearray(d.TOTAL)
    counts = [0, 0, 0, 0]
    index = 0
    for k in range(2, 115):
        for j in range(1, k):
            for i in range(j):
                x = base | values[i] | values[j] | values[k]
                assert not x & before
                four, kind, tails = False, 0, []
                for line in live:
                    n = (line & x).bit_count()
                    if n == 5:
                        kind = 1
                        break
                    if n == 4:
                        four = True
                    elif n == 3:
                        tails.append(line & ~x)
                if kind != 1:
                    if four:
                        kind = 2
                    elif any(a != b and a & b for pos, a in enumerate(tails) for b in tails[:pos]):
                        kind = 3
                flags[index] = kind
                counts[kind] += 1
                index += 1
    assert index == d.TOTAL and counts == [245856, 3, 1040, 6]
    return bytes(flags)

class Coverage:
    def __init__(self, flags=None):
        expected = independent_flags() if flags is None else bytes(flags)
        assert len(expected) == d.TOTAL
        self.lib = C.CDLL(str(build()))
        self.lib.early104_new.restype = C.c_void_p
        self.lib.early104_delete.argtypes = [C.c_void_p]
        self.lib.early104_probe.argtypes = [C.c_void_p, C.c_int, C.c_int,
            C.POINTER(C.c_uint32), C.POINTER(C.c_uint64), C.POINTER(C.c_int),
            C.POINTER(C.c_uint64)]
        self.lib.early104_probe.restype = C.c_int
        self.lib.early104_commit.argtypes = [C.c_void_p, C.c_uint64, C.c_uint32]
        self.lib.early104_commit.restype = C.c_int
        self.lib.early104_discard.argtypes = [C.c_void_p, C.c_uint64]
        self.lib.early104_discard.restype = C.c_int
        self.lib.early104_copy.argtypes = [C.c_void_p, C.POINTER(C.c_uint32)]
        self.lib.early104_copy.restype = C.c_uint64
        self.lib.early104_flags.argtypes = [C.c_void_p, C.POINTER(C.c_uint8)]
        self.lib.early104_get.argtypes = [C.c_void_p, C.c_int]
        self.lib.early104_get.restype = C.c_uint32
        self.handle = self.lib.early104_new()
        if not self.handle:
            raise RuntimeError("Native early104 initialization failed.")
        native = (C.c_uint8*d.TOTAL)()
        self.lib.early104_flags(self.handle, native)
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
            self.lib.early104_delete(self.handle)
            self.handle = None

    def __enter__(self):
        return self

    def __exit__(self, *args):
        self.close()

    def probe(self, value):
        row = r.normalize(value)
        q, = frozenset(row[0])-d.BEFORE
        masks = (C.c_uint32*5)(*row[2])
        lease, witness, stats = C.c_uint64(0), C.c_int(-1), (C.c_uint64*5)()
        gain = self.lib.early104_probe(self.handle, q, row[1], masks,
                                    C.byref(lease), C.byref(witness), stats)
        assert gain >= 0, "Native candidate probe failed."
        self.statistics["probes"] += 1
        self.statistics["Hall_rows"] += int(stats[1])
        self.statistics["fallback_matchings"] += int(stats[3])
        self.statistics["fresh_native_witnesses"] += int(stats[4])
        if gain:
            assert 0 <= witness.value < d.TOTAL and self.flags[witness.value] != 1
            assert stats[4] == 1
            x = d.decode(witness.value)
            assert q in d.BOARD-x-d.BEFORE
        else:
            assert witness.value == -1 and not stats[4]
        return {"lease": int(lease.value), "gain": gain, "witness": witness.value,
                "row": row, "row_sha256": r.digest(r.encoded(row))}

    def check(self, ticket):
        assert ticket["gain"] > 0
        row, index = ticket["row"], ticket["witness"]
        assert ticket["row_sha256"] == r.digest(r.encoded(row))
        x = d.decode(index)
        q, = frozenset(row[0])-d.BEFORE
        hs = d.status(x)["holes"]
        assert not hs or hs == [q]
        r.check_certificate(x, frozenset(row[0]), row[1:])
        self.statistics["fresh_public_witnesses"] += 1
        ticket["public_checked"] = True

    def commit(self, ticket, *, reconstruction=False):
        assert ticket["gain"] > 0
        assert reconstruction or ticket.get("public_checked") is True
        assert ticket["row_sha256"] == r.digest(r.encoded(ticket["row"]))
        token = self.next_token
        actual = self.lib.early104_commit(self.handle, ticket["lease"], token)
        assert actual == ticket["gain"], "Stale or inconsistent probe commit."
        self.next_token += 1
        self.statistics["committed_originals"] += 1
        return token

    def discard(self, ticket):
        assert self.lib.early104_discard(self.handle, ticket["lease"]) == 0

    def get(self, index):
        assert type(index) is int and 0 <= index < d.TOTAL
        return int(self.lib.early104_get(self.handle, index))

    def copy(self):
        raw = (C.c_uint32*d.TOTAL)()
        count = int(self.lib.early104_copy(self.handle, raw))
        values = array("I")
        values.frombytes(bytes(raw))
        assert values.itemsize == 4 and len(values) == d.TOTAL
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
