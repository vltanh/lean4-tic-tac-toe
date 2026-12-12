"""Candidate I/O and actual public acceptance; no discovery truth is a proof."""
if not __debug__:
    raise RuntimeError('Assertions required')
from contextlib import contextmanager
from pathlib import Path
import hashlib
import json
import os
import signal
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'source_proof'))
import domains as d

sys.dont_write_bytecode=True
sys.path[:0]=[str(d.CASE),str(d.CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof=runtime.proof
v=proof.v
assert set(d.LINES)==set(map(frozenset,v.LINES))


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def digest(raw):return hashlib.sha256(raw).hexdigest()


def meta(path):
    p=Path(path);h=hashlib.sha256()
    with p.open('rb') as stream:
        for block in iter(lambda:stream.read(1<<20),b''):h.update(block)
    return {'bytes':p.stat().st_size,'sha256':h.hexdigest()}


def relative(path):return str(Path(path).resolve().relative_to(d.ROOT))


def read(path):
    path=Path(path);assert path.stat().st_size<=32<<20
    def bad(value):raise ValueError('Nonfinite JSON')
    return json.loads(path.read_text(),object_pairs_hook=v.unique_object,parse_constant=bad)


def flat(value):
    return (isinstance(value,list) and len(value)==2 and type(value[0])is int and value[0] in range(3)
            and isinstance(value[1],list) and len(value[1])==5
            and all(type(h)is int and 0<=h<1<<25 for h in value[1]))


def normalize(value, frame):
    assert isinstance(value,list) and len(value)==3 and isinstance(value[0],list)
    o,axis,masks=value
    assert all(type(p)is int and p in d.BOARD for p in o) and o==sorted(set(o))
    oo=frozenset(o);assert len(oo)==frame.nx and frame.before<oo and not oo&frame.base
    assert flat([axis,masks])
    return [list(o),axis,list(masks)]


def check_certificate(x,o,certificate):
    x,o=set(x),set(o)
    assert len(x)==len(o) and 1<=len(x)<=62 and not x&o and not v.won(x) and flat(certificate)
    v.check_cert(x,o,certificate)


def inputs():
    paths=[Path(__file__),Path(d.__file__),
           Path(runtime.__file__),d.CASE/'last4_early104_guards/__init__.py',
           d.CASE/'last4_early104_guards/domains.py',Path(proof.__file__),
           d.CASE/'early81_guard/__init__.py']
    paths += [d.CASE/name for name in proof.SHARED]
    # Existing package initializers are executable imported dependencies too.
    for path in tuple(paths):
        for parent in path.parents:
            if parent==d.CASE:
                break
            if parent.is_relative_to(d.CASE):
                initializer=parent/'__init__.py'
                if initializer.is_file():paths.append(initializer)
    return {relative(p):meta(p) for p in sorted(set(paths))}


def atomic(path,value,immutable=False):
    path=Path(path);raw=encoded(value);path.parent.mkdir(parents=True,exist_ok=True)
    if immutable and path.exists():
        assert path.read_bytes()==raw
        return
    temporary=path.with_name(path.name+'.next')
    with temporary.open('wb') as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temporary.replace(path)


def append(path,value):
    with Path(path).open('ab',buffering=0) as stream:
        raw=encoded(value);assert stream.write(raw)==len(raw);os.fsync(stream.fileno())


class BudgetStop(Exception):pass


@contextmanager
def deadline(seconds):
    assert 0<seconds<=180
    old=signal.getsignal(signal.SIGALRM);timer=signal.getitimer(signal.ITIMER_REAL)
    assert timer==(0.0,0.0)
    def stop(*args):raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)


@contextmanager
def commit_section():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)
