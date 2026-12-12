"""Compiled exact matcher; generated binaries are checked build caches only."""
from pathlib import Path
import ctypes, fcntl, hashlib, json, os, subprocess
if __package__:
    from . import domains as d
else:
    import domains as d

HERE = d.HERE
FLAGS = ['-O3','-std=c++20']

def meta(path):
    raw=Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}

def dependencies():
    return [HERE/n for n in ('native.py','rows.hpp','lookup.cpp','source_check.cpp')] + [d.CASE/n for n in (
        'normal_universal/hall.hpp','bulk_verify/check.cpp','matching_reduction/hall_components.hpp')]

def build(*,fresh=False):
    folder=HERE/'build';folder.mkdir(exist_ok=True)
    signature={'flags':FLAGS,'inputs':{str(p.relative_to(d.ROOT)):meta(p)for p in dependencies()}}
    with (folder/'compile.lock').open('a')as lock:
        fcntl.flock(lock,fcntl.LOCK_EX)
        stamp=folder/'compiled.json';library=folder/'lookup.so';checker=folder/'source_check'
        old=json.loads(stamp.read_text())if stamp.is_file()else None
        valid=not fresh and old is not None and old.get('signature')==signature
        valid=valid and all(p.is_file()and meta(p)==old.get(p.name)for p in (library,checker))
        if not valid:
            for source,target,extra in (('lookup.cpp',library,['-shared','-fPIC']),('source_check.cpp',checker,[])):
                temp=target.with_suffix(target.suffix+'.next')
                subprocess.run(['g++',*FLAGS,*extra,'-I',str(d.CASE),str(HERE/source),'-o',str(temp)],check=True)
                temp.replace(target)
            assert signature=={'flags':FLAGS,'inputs':{str(p.relative_to(d.ROOT)):meta(p)for p in dependencies()}}
            record={'signature':signature,**{p.name:meta(p)for p in (library,checker)}}
            temp=stamp.with_suffix('.next');temp.write_text(json.dumps(record,sort_keys=True)+'\n');temp.replace(stamp)
        return library,checker

class Lookup:
    def __init__(self,path):
        library,_=build();self.lib=ctypes.CDLL(str(library));self.handle=None
        self.lib.generic_left_error.argtypes=[];self.lib.generic_left_error.restype=ctypes.c_char_p
        self.lib.generic_left_new.argtypes=[ctypes.c_char_p];self.lib.generic_left_new.restype=ctypes.c_void_p
        self.lib.generic_left_delete.argtypes=[ctypes.c_void_p];self.lib.generic_left_delete.restype=None
        self.lib.generic_left_rows.argtypes=[ctypes.c_void_p];self.lib.generic_left_rows.restype=ctypes.c_uint64
        self.lib.generic_left_query.argtypes=[ctypes.c_void_p,ctypes.c_uint64,ctypes.c_uint64,ctypes.POINTER(ctypes.c_uint32)]
        self.lib.generic_left_query.restype=ctypes.c_int
        self.handle=self.lib.generic_left_new(os.fsencode(path))
        if not self.handle:raise ValueError(self.lib.generic_left_error().decode())
        self.rows=self.lib.generic_left_rows(self.handle)
    def close(self):
        if getattr(self,'handle',None):
            self.lib.generic_left_delete(self.handle);self.handle=None
    def __del__(self):self.close()
    def find(self,x):
        assert self.handle
        bits=sum(1<<p for p in x);out=(ctypes.c_uint32*8)()
        result=self.lib.generic_left_query(self.handle,bits&((1<<64)-1),bits>>64,out)
        if result<0:raise ValueError(self.lib.generic_left_error().decode())
        if result==0:raise ValueError('The original masks do not cover this actual source position')
        return int(out[0]),int(out[1]),[int(out[2]),[int(out[j])for j in range(3,8)]]
