"""Candidate persistence and actual-board acceptance, independent of discovery."""
if not __debug__:
    raise RuntimeError('Assertions required')
from contextlib import contextmanager
from pathlib import Path
import hashlib
import json
import os
import signal
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
sys.dont_write_bytecode=True
sys.path[:0]=[str(d.CASE),str(d.CASE/'strategy_extensions')]
from last4_early104_guards import runtime
proof,v=runtime.proof,runtime.proof.v
assert set(d.LINES)==set(map(frozenset,v.LINES))


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode()


def digest(raw):return hashlib.sha256(raw).hexdigest()
def relative(path):return str(Path(path).resolve().relative_to(d.ROOT))


def meta(path):
    p=Path(path);h=hashlib.sha256()
    with p.open('rb') as stream:
        for part in iter(lambda:stream.read(1<<20),b''):h.update(part)
    return {'bytes':p.stat().st_size,'sha256':h.hexdigest()}


def read(path):
    path=Path(path);assert path.stat().st_size<=64<<20
    def bad(value):raise ValueError('Nonfinite JSON')
    return json.loads(path.read_text(),object_pairs_hook=v.unique_object,parse_constant=bad)


def flat(value):
    return (isinstance(value,list) and len(value)==2 and type(value[0]) is int
            and value[0] in range(3) and isinstance(value[1],list) and len(value[1])==5
            and all(type(h) is int and 0<=h<1<<25 for h in value[1]))


def normalize(frame,value):
    assert isinstance(value,list) and len(value)==3
    raw,axis,masks=value;o=d.cells(raw)
    assert raw==sorted(o) and len(o)==7 and frame.before==o and not o&frame.base
    assert flat([axis,masks])
    return [list(raw),axis,list(masks)]


def crop(frame,row):
    raw,axis,masks=normalize(frame,row)
    result=list(masks)
    for p in frame.base|frozenset(raw):
        coords=(p//25,p//5%5,p%5)
        other=[coords[i] for i in range(3) if i!=axis]
        result[coords[axis]]&=~(1<<(5*other[0]+other[1]))
    return [raw,axis,result]


def check_certificate(x,o,cert):
    x,o=set(x),set(o)
    assert len(x)==len(o)==7 and not x&o and not v.won(x) and flat(cert)
    v.check_cert(x,o,cert)


def inputs():
    paths={Path(__file__),Path(d.__file__),Path(runtime.__file__),Path(proof.__file__),
           d.CASE/'last4_early104_guards/domains.py'}
    paths|={d.CASE/name for name in proof.SHARED}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==d.ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {relative(p):meta(p) for p in sorted(paths)}


def atomic(path,value,immutable=False):
    path=Path(path);raw=encoded(value);path.parent.mkdir(parents=True,exist_ok=True)
    if immutable and path.exists():assert path.read_bytes()==raw;return
    temp=path.with_name(path.name+'.next')
    with temp.open('wb') as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    temp.replace(path)


def append(path,value):
    with Path(path).open('ab',buffering=0) as stream:
        raw=encoded(value);assert stream.write(raw)==len(raw);os.fsync(stream.fileno())


def journal(path,truncate=False):
    if not Path(path).exists():return []
    rows=[];accepted=0
    for line in Path(path).read_bytes().splitlines(keepends=True):
        if not line.endswith(b'\n'):break
        rows.append(json.loads(line));accepted+=len(line)
    if truncate and Path(path).stat().st_size!=accepted:
        # Only called while holding this output directory's writer lease.
        with Path(path).open('r+b') as stream:
            stream.truncate(accepted);stream.flush();os.fsync(stream.fileno())
    return rows


class BudgetStop(Exception):pass


@contextmanager
def deadline(seconds):
    assert 0<seconds<=180
    old=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*args):raise BudgetStop()
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)


@contextmanager
def commit_section():
    old=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGALRM})
    try:yield
    finally:signal.pthread_sigmask(signal.SIG_SETMASK,old)
