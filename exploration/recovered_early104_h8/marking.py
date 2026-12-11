"""Candidate-only Hall propagation; each new original gets a fresh actual check."""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from array import array
import ctypes as C
import hashlib
import json
from pathlib import Path
import signal
import subprocess
import sys

if __package__:
    from . import domains as d
else:
    import domains as d
sys.path[:0] = [str(d.CASE),str(d.CASE/'strategy_extensions')]
from early81_guard import proof


class CandidateRejected(Exception):
    """An actual public certificate check rejected a candidate allocation."""


def meta(path):
    raw = Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def inputs():
    return {str(p.relative_to(d.ROOT)):meta(p) for p in
            [d.HERE/'coverage.cpp',d.CASE/'bulk_verify/check.cpp',
             d.CASE/'matching_reduction/hall_components.hpp']}


def build():
    pins = inputs()
    digest = hashlib.sha256(json.dumps(pins,sort_keys=True).encode()).hexdigest()
    folder=d.HERE/'build';folder.mkdir(exist_ok=True)
    output=folder/'early104_quiet_coverage.so';pin=folder/'early104_quiet_coverage.sha256'
    if not output.exists() or not pin.exists() or pin.read_text().strip()!=digest:
        temp=folder/'early104_quiet_coverage.next.so'
        subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG','-shared','-fPIC',
                        str(d.HERE/'coverage.cpp'),'-o',str(temp)],check=True)
        temp.replace(output);pin.write_text(digest+'\n')
    assert inputs()==pins
    return output


class Cover:
    def __init__(self,ghost):
        self.ghost=ghost
        self.base,self.before,self.variables=d.frame(ghost)
        self.flags=d.classify(ghost)
        self.lib=C.CDLL(str(build()))
        self.lib.early104_new.argtypes=[C.c_int];self.lib.early104_new.restype=C.c_void_p
        self.lib.early104_delete.argtypes=[C.c_void_p]
        self.lib.early104_probe.argtypes=[C.c_void_p,C.c_int,C.c_int,C.POINTER(C.c_uint32),
            C.POINTER(C.c_uint64),C.POINTER(C.c_int),C.POINTER(C.c_uint64)]
        self.lib.early104_probe.restype=C.c_int
        self.lib.early104_commit.argtypes=[C.c_void_p,C.c_uint64,C.c_uint32]
        self.lib.early104_commit.restype=C.c_int
        self.lib.early104_discard.argtypes=[C.c_void_p,C.c_uint64]
        self.lib.early104_discard.restype=C.c_int
        self.lib.early104_copy.argtypes=[C.c_void_p,C.POINTER(C.c_uint32)]
        self.lib.early104_copy.restype=C.c_uint64
        self.lib.early104_flags.argtypes=[C.c_void_p,C.POINTER(C.c_uint8)]
        self.lib.early104_get.argtypes=[C.c_void_p,C.c_int];self.lib.early104_get.restype=C.c_uint32
        self.handle=self.lib.early104_new(ghost)
        if not self.handle:raise RuntimeError('Native early104 initialization failed.')
        native=(C.c_uint8*d.TOTAL)();self.lib.early104_flags(self.handle,native)
        assert bytes(native)==self.flags,'Independent complete-domain classification disagreement.'
        self.rows=[]

    def close(self):
        if self.handle:self.lib.early104_delete(self.handle);self.handle=None
    def __enter__(self):return self
    def __exit__(self,*_):self.close()

    def add(self,row, *, check=True, on_checked=None):
        # check=False is reserved for a hash-bound prefix of this worker's own
        # previously public-checked journal. It never imports saved tokens.
        assert isinstance(row,list) and len(row)==3
        oo,axis,masks=row
        o=frozenset(proof.v.cells(oo));qset=o-self.before
        assert self.before<=o and len(o)==8 and len(qset)==1
        q,=qset
        assert q in d.BOARD-self.base-self.before
        assert type(axis)is int and axis in range(3)
        assert isinstance(masks,list) and len(masks)==5
        assert all(type(m)is int and 0<=m<1<<25 for m in masks)
        lease,witness,stats=C.c_uint64(0),C.c_int(-1),(C.c_uint64*5)()
        gain=self.lib.early104_probe(self.handle,q,axis,(C.c_uint32*5)(*masks),
                                  C.byref(lease),C.byref(witness),stats)
        assert gain>=0,'Native candidate probe failed.'
        if not gain:
            assert witness.value==-1
            assert self.lib.early104_discard(self.handle,lease)==0
            return 0,None
        x=d.decode(self.ghost,witness.value)
        assert q not in x and stats[4]==1
        try:
            if check: proof.v.check_cert(set(x),set(o),[axis,masks])
        except AssertionError as exc:
            assert self.lib.early104_discard(self.handle,lease)==0
            raise CandidateRejected(str(exc)) from exc
        except BaseException:
            assert self.lib.early104_discard(self.handle,lease)==0
            raise
        blocked=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
        try:
            if on_checked is not None:
                assert check
                on_checked(row,witness.value,gain)
            token=len(self.rows)+1
            assert self.lib.early104_commit(self.handle,lease,token)==gain
            self.rows.append(row)
        finally:
            signal.pthread_sigmask(signal.SIG_SETMASK,blocked)
        return gain,witness.value

    def get(self,index):
        assert 0<=index<d.TOTAL
        return int(self.lib.early104_get(self.handle,index))

    def copy(self):
        native=(C.c_uint32*d.TOTAL)()
        count=int(self.lib.early104_copy(self.handle,native))
        values=array('I');values.frombytes(bytes(native))
        assert values.itemsize==4 and len(values)==d.TOTAL
        assert count==sum(bool(token) for token in values)
        assert max(values,default=0)<=len(self.rows)
        return values,count
