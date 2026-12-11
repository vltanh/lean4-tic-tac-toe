"""Bounded candidate finder; the published literal checker is the acceptance gate."""
if not __debug__:
    raise RuntimeError('Assertions are required for independent certificate checks.')

import ctypes as C
from contextlib import contextmanager
import hashlib
import json
from pathlib import Path
import resource
import subprocess
import sys
import time

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE = ROOT/'ordinary-5x5x5'
sys.path[:0] = [str(CASE), str(CASE/'strategy_extensions')]
from three_round import verify as v
from early81_guard.proof import source_runtime


def sha(path):
    digest = hashlib.sha256()
    with Path(path).open('rb') as stream:
        for part in iter(lambda: stream.read(1 << 20), b''):
            digest.update(part)
    return digest.hexdigest()


def meta(path):
    p = Path(path)
    return {'bytes': p.stat().st_size, 'sha256': sha(p)}


def build():
    source = HERE/'native_finder.cpp'
    out = HERE/'build'
    out.mkdir(exist_ok=True)
    library = out/'native_finder.so'
    pin = out/'native_finder.sha256'
    fingerprint = sha(source)
    if not library.is_file() or not pin.is_file() or pin.read_text().strip() != fingerprint:
        temporary = out/'native_finder.next.so'
        subprocess.run(['g++', '-std=c++20', '-O3', '-DNDEBUG', '-shared', '-fPIC',
                        str(source), '-o', str(temporary)], check=True)
        temporary.replace(library)
        pin.write_text(fingerprint+'\n')
    return library


@contextmanager
def limits(address_mib=512):
    old = resource.getrlimit(resource.RLIMIT_AS)
    soft = min(address_mib << 20, old[1]) if old[1] != resource.RLIM_INFINITY else address_mib << 20
    resource.setrlimit(resource.RLIMIT_AS, (soft, old[1]))
    try:
        yield
    finally:
        resource.setrlimit(resource.RLIMIT_AS, old)


def check_certificate(x, o, certificate):
    x, o = set(x), set(o)
    assert len(x) == len(o) and not x & o and not v.won(x)
    assert isinstance(certificate, list), 'Pure certificates only.'
    v.check_cert(x, o, certificate)


class Finder:
    """Use within a published source_runtime() for many independent acceptances.

    fixed(x,o,...) returns a flat certificate or None. None means UNKNOWN only.
    By default every positive receives a fresh actual matching and public local
    minimax check; the native search cache never supplies the acceptance result.
    """
    def __init__(self, masks, seed=1, local_calls=50_000, options=128):
        self.lib = C.CDLL(str(build()))
        self.lib.recovered_new.argtypes = [C.POINTER(C.c_uint32), C.c_int,
                                          C.c_uint32, C.c_int, C.c_int]
        self.lib.recovered_new.restype = C.c_void_p
        self.lib.recovered_delete.argtypes = [C.c_void_p]
        self.lib.recovered_fixed.argtypes = [C.c_void_p, C.POINTER(C.c_int), C.c_int,
            C.POINTER(C.c_int), C.c_int, C.c_int, C.c_int, C.c_int,
            C.POINTER(C.c_int), C.c_int, C.POINTER(C.c_uint32), C.POINTER(C.c_uint64)]
        self.lib.recovered_fixed.restype = C.c_int
        masks = sorted(set(masks))
        assert all(type(m) is int and 0 <= m < 1 << 25 for m in masks)
        data = (C.c_uint32*len(masks))(*masks)
        self.handle = self.lib.recovered_new(data, len(masks), seed, local_calls, options)
        if not self.handle:
            raise RuntimeError('Native finder initialization failed.')
        self.statistics = {}
        self.inputs = {'native_source': meta(HERE/'native_finder.cpp'),
                       'local_calls': local_calls, 'options': options,
                       'seed': seed, 'mask_count': len(masks)}

    def close(self):
        if self.handle:
            self.lib.recovered_delete(self.handle)
            self.handle = None

    def __enter__(self):
        return self

    def __exit__(self, *args):
        self.close()

    def fixed(self, x, o, *, seconds=8, growth=0, nodes=30_000,
              axes=(0, 1, 2), check=True):
        x, o = sorted(x), sorted(o)
        assert len(set(x)) == len(x) and len(set(o)) == len(o)
        assert len(x) == len(o) and set(x).isdisjoint(o)
        assert all(type(p) is int and p in range(125) for p in x+o)
        assert axes and all(type(a) is int and a in range(3) for a in axes)
        xx, oo = (C.c_int*len(x))(*x), (C.c_int*len(o))(*o)
        aa = (C.c_int*len(axes))(*axes)
        result, stats = (C.c_uint32*6)(), (C.c_uint64*7)()
        started = time.monotonic()
        status = self.lib.recovered_fixed(self.handle, xx, len(x), oo, len(o),
            max(1, int(seconds*1000)), growth, nodes, aa, len(axes), result, stats)
        self.statistics = dict(zip(('local_calls_total','memo_states','completed_local_roots',
            'candidate_profiles','solved_local_games','packing_nodes','budget_cutoffs'), map(int, stats)))
        self.statistics.update(status=status, native_seconds=time.monotonic()-started)
        if status == -2:
            raise ValueError('X has already won; no response source applies.')
        if status < 0:
            raise RuntimeError('Invalid native query.')
        if status != 1:
            return None
        certificate = [int(result[0]), list(map(int, result[1:]))]
        if check:
            check_certificate(x, o, certificate)
        return certificate


def atomic_json(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name+'.tmp')
    temporary.write_text(json.dumps(value, sort_keys=True, separators=(',', ':'))+'\n')
    temporary.replace(path)


if __name__ == '__main__':
    print(build())
