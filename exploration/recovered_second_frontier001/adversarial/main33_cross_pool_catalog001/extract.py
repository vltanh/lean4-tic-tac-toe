"""Extract an exact ordered main33 allocation catalog; no game code is imported."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gc
import gzip
import hashlib
import io
import json
import os
from pathlib import Path
import signal
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
BASE=frozenset((1,33,93))
BEFORE=frozenset((0,4,31,62,63,124))
FRAME="cb7e2837136c4213543ac2afeae091401f7b0bf9c361538e5cd697e3a51634b9"
V=tuple(p for p in range(125) if p not in BASE|BEFORE)
TOTAL=7160245

def encode(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(items):
        r=dict(items);assert len(r)==len(items),"Duplicate JSON key";return r
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    rel=Path(name);assert str(rel)==name and ".." not in rel.parts
    path=ROOT/rel;assert path.resolve()==path
    return path

def meta(path):
    assert path.is_file() and not path.is_symlink()
    size=path.stat().st_size
    h=hashlib.sha256();g=hashlib.sha1(b"blob "+str(size).encode()+b"\0");n=0
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            h.update(block);g.update(block);n+=len(block)
    assert n==size==path.stat().st_size
    return {"bytes":n,"sha256":h.hexdigest(),"git_blob":g.hexdigest()}

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
        "git_blob":hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()}

def exact(path,raw):
    assert path.resolve()==path and path.is_relative_to(HERE/"runs")
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert meta(path)==raw_meta(raw);return
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def authenticate(expected):
    path=HERE/"authority.json";raw=path.read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN33-ORDERED-ALLOCATION-CATALOG-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["expected_rows"]==26020 and spec["expected_seed_rows"]==23586 and spec["expected_suffix_rows"]==2434
    assert spec["frame"]=={"base_x":sorted(BASE),"before_o6":sorted(BEFORE),"frame_sha256":FRAME}
    assert spec["limits"]=={"seconds":180,"rss_kib":245760,"native_queries":0,"source_replay":False}
    for name,pin in spec["files"].items():assert meta(safe(name))==pin,name
    return spec

def pins(spec):
    return {**spec["files"],str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}

def rss():
    for row in Path("/proc/self/status").read_text().splitlines():
        if row.startswith("VmRSS:"):
            result=int(row.split()[1]);assert result<=245760,("RSS ceiling",result);return result
    raise AssertionError("Missing live RSS")

def choose(n,k):
    if n<k:return 0
    value=1
    for j in range(1,k+1):value=value*(n-k+j)//j
    return value

def decode(index):
    assert type(index)is int and 0<=index<TOTAL
    n=index;maximum=115;x=set(BASE)
    for k in range(4,0,-1):
        while choose(maximum,k)>n:maximum-=1
        assert maximum>=k-1
        x.add(V[maximum]);n-=choose(maximum,k);maximum-=1
    assert n==0 and len(x)==7
    return sorted(x)

def lines():
    result=set()
    for a in range(125):
        A=(a//25,a//5%5,a%5)
        for b in range(a+1,125):
            B=(b//25,b//5%5,b%5)
            delta=tuple(B[k]-A[k] for k in range(3))
            if any(v%4 or abs(v)>4 for v in delta):continue
            d=tuple(v//4 for v in delta)
            result.add(frozenset(25*(A[0]+t*d[0])+5*(A[1]+t*d[1])+A[2]+t*d[2] for t in range(5)))
    assert len(result)==109
    return tuple(result)

def original(raw,live):
    assert raw.endswith(b"\n") and len(raw)<=65536
    item=read(raw)
    assert item["candidate_only"] is True and item["public_checked"] is True
    assert item["frame_sha256"]==FRAME
    x=decode(item["witness"]);assert item["witness_x"]==x
    row=item["row"]
    assert isinstance(row,list) and len(row)==3
    o,axis,masks=row
    assert isinstance(o,list) and all(type(p)is int and 0<=p<125 for p in o)
    assert o==sorted(set(o)) and len(o)==7 and BEFORE<frozenset(o) and not set(o)&set(x)
    assert type(axis)is int and 0<=axis<3
    assert isinstance(masks,list) and len(masks)==5 and all(type(m)is int and 0<=m<1<<25 for m in masks)
    q,=set(o)-BEFORE
    hs=set()
    for line in live:
        rest=line-set(x)
        assert rest,"Actual witness X win"
        if len(rest)==1:hs.update(rest)
    assert not hs or hs=={q}
    for p in range(125):
        xyz=(p//25,p//5%5,p%5);remaining=[xyz[k] for k in range(3) if k!=axis]
        if masks[xyz[axis]]&(1<<(5*remaining[0]+remaining[1])):
            assert p not in set(x)|set(o),"Occupied allocation support"
    return row,item["witness"]

def extract(spec,out):
    assert not out.exists();out.mkdir(parents=True)
    fixed=pins(spec);all_lines=lines();live=[line for line in all_lines if not line&BEFORE]
    rows=[];seen=set();witnesses=[];checks=[];samples=[rss()]
    try:
        seed_path=safe(spec["seed_bundle"]);assert seed_path.stat().st_size<=16<<20
        bundle=read(seed_path.read_bytes())
        assert bundle["frame"]=="main" and bundle["checkpoint"]=="5279888b1570ea6da9961609257b2dcfebdc423f"
        assert set(bundle["files"])=={"inputs.json","positive.jsonl","attempts.jsonl","restart.json"}
        member=bundle["files"]["positive.jsonl"]
        assert member["encoding"]=="utf-8" and isinstance(member["content"],str)
        content=member["content"];seed_pin=spec["seed_positive"]
        assert {k:member[k] for k in ("bytes","sha256")}==seed_pin
        raw=content.encode("utf-8")
        assert len(raw)==seed_pin["bytes"] and hashlib.sha256(raw).hexdigest()==seed_pin["sha256"]
        del raw,bundle,member;gc.collect();samples.append(rss())
        streams=((io.StringIO(content),23586,"seed_positive",seed_pin),
                 (safe(spec["suffix"]).open("r",encoding="utf-8",newline=""),2434,"suffix",
                  {k:spec["files"][spec["suffix"]][k] for k in ("bytes","sha256")}))
        for stream,wanted,label,pin in streams:
            start=len(rows);count=0;size=0;h=hashlib.sha256()
            with stream:
                for line in stream:
                    raw=line.encode("utf-8");h.update(raw);size+=len(raw);count+=1
                    row,witness=original(raw,live);key=encode(row)
                    assert key not in seen,"Duplicate allocation"
                    seen.add(key);rows.append(row);witnesses.append(witness)
                    if count%1024==0:samples.append(rss())
            assert count==wanted and {"bytes":size,"sha256":h.hexdigest()}==pin
            checks.append({"role":label,"begin":start,"end":len(rows),"records":count,**pin})
        del content,streams;seen.clear();gc.collect();samples.append(rss())
        assert len(rows)==26020 and len(witnesses)==26020
        for name,pin in fixed.items():assert meta(safe(name))==pin
        row_raw=encode(rows)
        result={"format":"MAIN33-ORDERED-ALLOCATION-CATALOG-V1","candidate_only":True,"complete_source":False,
            "row_schema":["sorted_final_o7","axis_0_1_2","five_25_bit_masks"],
            "base_x":sorted(BASE),"before_o6":sorted(BEFORE),"frame_sha256":FRAME,
            "rows":rows,"row_count":26020,"distinct_rows":26020,"exact_source_order":checks,
            "ordered_rows_sha256":hashlib.sha256(row_raw).hexdigest(),
            "source_witness_indices_sha256":hashlib.sha256(encode(witnesses)).hexdigest(),
            "source_witness_shape_checked":True,"independent_lines":109,
            "public_checked_is_source_record_field_only":True,"actual_certificate_replay":False,
            "native_execution":False,"native_queries":0,"saved_selector_or_restart_used":False,
            "new_coverage_claim":False,"source_or_opening_completion_claim":False,"inputs":fixed}
        raw=encode(result);assert len(raw)<=3<<20
        exact(out/"catalog.json",raw)
        report={"format":"MAIN33-ORDERED-ALLOCATION-CATALOG-EXTRACTION-V1","complete_catalog":True,
            "candidate_only":True,"complete_source":False,"inputs":fixed,"catalog":meta(out/"catalog.json"),
            "rows":26020,"source_counts":[23586,2434],"ordered_rows_sha256":result["ordered_rows_sha256"],
            "live_rss_samples_kib":samples,"rss_ceiling_kib":245760,"actual_certificate_replay":False,
            "native_execution":False,"native_queries":0,"new_coverage_claim":False}
        exact(out/"report.json",encode(report))
        print(encode({k:report[k] for k in ("format","complete_catalog","catalog","rows","source_counts","actual_certificate_replay")}).decode(),end="",flush=True)
    except BaseException as error:
        exact(out/"failure.json",encode({"format":"MAIN33-ORDERED-CATALOG-FAILURE-V1",
            "candidate_only":True,"complete_source":False,"complete_catalog":False,
            "error":type(error).__name__+": "+str(error),"rows_parsed":len(rows),"inputs":fixed}))
        raise

def export(spec,out):
    fixed=pins(spec)
    for name,pin in fixed.items():assert meta(safe(name))==pin
    files={}
    for name in ("catalog.json","report.json","failure.json"):
        p=out/name
        if p.is_file():
            assert p.stat().st_size<=3<<20;raw=p.read_bytes()
            files[name]={**raw_meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
    complete="catalog.json" in files and "report.json" in files and "failure.json" not in files
    if complete:
        r=read((out/"report.json").read_bytes())
        assert r["complete_catalog"] is True and r["inputs"]==fixed and r["rows"]==26020
        assert r["catalog"]==meta(out/"catalog.json") and r["actual_certificate_replay"] is False
    value={"format":"MAIN33-ORDERED-CATALOG-EXPORT-V1","candidate_only":True,"complete_source":False,
        "complete_catalog":complete,"source_run":os.environ.get("GITHUB_RUN_ID"),
        "source_head":os.environ.get("GITHUB_SHA"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "output":str(out.relative_to(ROOT)),"files":files,"inputs":fixed,
        "native_execution":False,"actual_certificate_replay":False,"new_coverage_claim":False}
    raw=encode(value);assert len(raw)<=5<<20
    packed=gzip.compress(raw,compresslevel=9,mtime=0);assert len(packed)<=1<<20
    header={"format":"MAIN33-ORDERED-CATALOG-ENVELOPE-V1","gzip":raw_meta(packed),"json":raw_meta(raw),
        "members":len(files),"complete_catalog":complete,"candidate_only":True,"complete_source":False}
    folder=out/"exports"/header["gzip"]["sha256"]
    exact(folder/"bundle.json.gz",packed);exact(folder/"manifest.json",encode(header))
    text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
    print("MAIN33_ORDERED_CATALOG_BEGIN "+encode({**header,"chunks":chunks}).decode().strip(),flush=True)
    for n in range(chunks):print("MAIN33_ORDERED_CATALOG_CHUNK "+str(n)+" "+text[n*4096:(n+1)*4096],flush=True)
    print("MAIN33_ORDERED_CATALOG_END "+header["gzip"]["sha256"],flush=True)
    exact(folder/"log_complete.json",encode(header))

class Stopped(Exception):pass

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("extract","export"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=authenticate(args.authority_sha256);out=args.output.resolve()
    assert out==args.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    out.parent.mkdir(parents=True,exist_ok=True)
    lock=Path(str(out)+".lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    handlers={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    def stop(*_):raise Stopped()
    for s in handlers:signal.signal(s,stop)
    try:
        if args.mode=="extract":extract(spec,out)
        else:out.mkdir(parents=True,exist_ok=True);export(spec,out)
    finally:
        for s,handler in handlers.items():signal.signal(s,handler)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

if __name__=="__main__":
    sys.dont_write_bytecode=True
    main()
