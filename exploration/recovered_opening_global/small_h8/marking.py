"""Staged candidate propagation; no saved bitmap is a replay input."""
if not __debug__: raise RuntimeError("Assertions are required.")
from array import array
import ctypes as C
import hashlib, json, subprocess, sys
from pathlib import Path
import domains as d
sys.path.insert(0,str(d.ROOT/"exploration/recovered_source_tools"))
import engine
HERE=Path(__file__).resolve().parent

def flat(cert):
    return (isinstance(cert,list) and len(cert)==2 and type(cert[0])is int
            and cert[0]in range(3) and isinstance(cert[1],list) and len(cert[1])==5
            and all(type(m)is int and 0<=m<1<<25 for m in cert[1]))

def normalize(row,before):
    assert isinstance(row,list) and len(row)==3 and flat(row[1:])
    o,axis,masks=row
    assert isinstance(o,list) and o==sorted(set(o))
    assert all(type(p)is int and p in d.BOARD for p in o)
    assert len(o)==8 and frozenset(before)<frozenset(o)
    return [list(o),axis,list(masks)]

def inputs():
    return {str(p.relative_to(d.ROOT)):engine.meta(p) for p in
            (HERE/"coverage.cpp",d.CASE/"bulk_verify/check.cpp",
             d.CASE/"matching_reduction/hall_components.hpp")}

def build():
    pins=inputs();fingerprint=hashlib.sha256(d.encoded(pins)).hexdigest()
    folder=HERE/"build";folder.mkdir(exist_ok=True)
    library,pin=folder/"small_h8.so",folder/"small_h8.sha256"
    if not library.exists() or not pin.exists() or pin.read_text().strip()!=fingerprint:
        temporary=folder/"small_h8.next.so"
        subprocess.run(["g++","-std=c++20","-O3","-DNDEBUG","-shared","-fPIC",
                        "-I",str(d.CASE),str(HERE/"coverage.cpp"),"-o",str(temporary)],
                       check=True,timeout=35)
        temporary.replace(library);pin.write_text(fingerprint+"\n")
    assert inputs()==pins
    return library

class Coverage:
    def __init__(self,group):
        self.group=group;self.roots=tuple(map(frozenset,group["roots"]))
        self.before=frozenset(group["before"]);self.n=len(self.roots)
        self.lib=C.CDLL(str(build()));self.handle=None
        self.lib.h8_new.argtypes=[C.POINTER(C.c_int),C.c_int,C.POINTER(C.c_int),C.c_int,
                                  C.POINTER(C.c_int),C.c_int]
        self.lib.h8_new.restype=C.c_void_p
        self.lib.h8_delete.argtypes=[C.c_void_p]
        self.lib.h8_probe.argtypes=[C.c_void_p,C.c_int,C.c_int,C.POINTER(C.c_uint32),
             C.POINTER(C.c_uint64),C.POINTER(C.c_int),C.POINTER(C.c_uint64)]
        self.lib.h8_probe.restype=C.c_int
        self.lib.h8_commit.argtypes=[C.c_void_p,C.c_uint64,C.c_uint32]
        self.lib.h8_commit.restype=C.c_int
        self.lib.h8_discard.argtypes=[C.c_void_p,C.c_uint64];self.lib.h8_discard.restype=C.c_int
        self.lib.h8_shadow.argtypes=[C.c_void_p,C.c_int,C.c_int,C.POINTER(C.c_uint32),C.POINTER(C.c_int)]
        self.lib.h8_shadow.restype=C.c_int
        self.lib.h8_copy.argtypes=[C.c_void_p,C.POINTER(C.c_uint32)]
        self.lib.h8_copy.restype=C.c_uint64
        self.lib.h8_flags.argtypes=[C.c_void_p,C.POINTER(C.c_uint8)]
        self.lib.h8_get.argtypes=[C.c_void_p,C.c_int];self.lib.h8_get.restype=C.c_uint32
        cells=(C.c_int*(8*self.n))(*(p for x in group["roots"] for p in x))
        base=(C.c_int*len(group["base"]))(*group["base"])
        before=(C.c_int*7)(*group["before"])
        self.handle=self.lib.h8_new(cells,self.n,base,len(base),before,7)
        if not self.handle: raise RuntimeError("Native H8 initialization failed.")
        flags=(C.c_uint8*self.n)();self.lib.h8_flags(self.handle,flags)
        expected=bytes(int(d.classify(x,self.before)[0]=="four") for x in self.roots)
        assert bytes(flags)==expected,"Independent native/Python domain disagreement."
        self.flags=expected;self.next_token=1
        self.stats={"probes":0,"fresh_native_witnesses":0,"fresh_public_witnesses":0,
                    "fallback_matchings":0,"Hall_rows":0,"committed_originals":0}
    def close(self):
        if self.handle:self.lib.h8_delete(self.handle);self.handle=None
    def __enter__(self):return self
    def __exit__(self,*args):self.close()
    def probe(self,value):
        row=normalize(value,self.before);q,=frozenset(row[0])-self.before
        assert q not in self.group["base"]
        ms=(C.c_uint32*5)(*row[2]);lease=C.c_uint64();w=C.c_int(-1);st=(C.c_uint64*5)()
        gain=self.lib.h8_probe(self.handle,q,row[1],ms,C.byref(lease),C.byref(w),st)
        assert gain>=0,"Native staging failed."
        self.stats["probes"]+=1;self.stats["Hall_rows"]+=int(st[1])
        self.stats["fresh_native_witnesses"]+=int(st[4])
        self.stats["fallback_matchings"]+=int(st[3])
        assert (gain>0 and 0<=w.value<self.n and st[4]==1) or (gain==0 and w.value==-1 and not st[4])
        return {"lease":int(lease.value),"gain":gain,"witness":w.value,"row":row,
                "row_sha256":hashlib.sha256(d.encoded(row)).hexdigest()}
    def check(self,ticket,index=None):
        assert ticket["gain"]>0
        row=ticket["row"]
        assert hashlib.sha256(d.encoded(row)).hexdigest()==ticket["row_sha256"]
        for i in set([ticket["witness"]]+([] if index is None else [index])):
            x=self.roots[i];q,=frozenset(row[0])-self.before
            kind,holes=d.classify(x,self.before)
            assert q in d.BOARD-x-self.before and (not holes or holes==(q,))
            engine.check_certificate(x,frozenset(row[0]),row[1:])
            self.stats["fresh_public_witnesses"]+=1
        ticket["checked"]=True
    def commit(self,ticket,prior_original=False):
        assert ticket["gain"]>0 and (prior_original or ticket.get("checked")is True)
        assert hashlib.sha256(d.encoded(ticket["row"])).hexdigest()==ticket["row_sha256"]
        token=self.next_token
        assert self.lib.h8_commit(self.handle,ticket["lease"],token)==ticket["gain"]
        self.next_token+=1;self.stats["committed_originals"]+=1
        return token
    def discard(self,ticket):
        assert self.lib.h8_discard(self.handle,ticket["lease"])==0
    def shadow_candidates(self,index,cert):
        assert flat(cert) and 0<=index<self.n
        ms=(C.c_uint32*5)(*cert[1]);out=(C.c_int*8)()
        n=self.lib.h8_shadow(self.handle,index,cert[0],ms,out)
        assert 0<=n<=8
        return list(out[:n])
    def get(self,index):
        assert 0<=index<self.n
        return int(self.lib.h8_get(self.handle,index))
    def copy(self):
        raw=(C.c_uint32*self.n)();count=int(self.lib.h8_copy(self.handle,raw))
        values=list(raw)
        assert count==sum(bool(t) for t in values)
        assert all(0<=t<self.next_token for t in values)
        return values,count
