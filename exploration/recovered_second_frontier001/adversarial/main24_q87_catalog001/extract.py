"""Extract ordered main24 reply-87 allocation hints from immutable inputs.

Standard library only. No project import, native execution, certificate check,
coverage calculation, source receipt, or change to historical inputs.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import hashlib
import json
import math
import os
from pathlib import Path
import signal
import tarfile
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
BASE=[1,91,93]
BEFORE=[0,24,31,33,62,124]
FRAME="e278f73476f432d708c948d1b33772a37ff96e585672c65baaadc56df8b9fb2c"
VARS=[p for p in range(125) if p not in BASE+BEFORE]

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(items):
        result=dict(items)
        assert len(result)==len(items),"Duplicate JSON key"
        return result
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def safe(name):
    path=Path(name)
    assert name and not path.is_absolute() and str(path)==name and ".." not in path.parts
    target=ROOT/path
    assert target.is_file() and target.resolve()==target and not target.is_symlink()
    return target

def meta(path,git=False):
    assert path.is_file() and not path.is_symlink()
    size=path.stat().st_size
    h=hashlib.sha256()
    g=hashlib.sha1(b"blob "+str(size).encode()+b"\0")
    count=0
    with path.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            count+=len(block);h.update(block)
            if git:g.update(block)
    assert count==size
    result={"bytes":size,"sha256":h.hexdigest()}
    if git:result["git_blob"]=g.hexdigest()
    return result

def exact(path,value):
    raw=encoded(value)
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush();os.fsync(stream.fileno())

def rss():
    rows=Path("/proc/self/status").read_text().splitlines()
    value=int(next(line for line in rows if line.startswith("VmRSS:")).split()[1])
    assert 0<value<=245760,("RSS limit",value)
    return value

def authenticate(expected):
    path=HERE/"authority.json"
    assert meta(path)["sha256"]==expected
    spec=read(path.read_bytes())
    assert spec["format"]=="MAIN24-Q87-CATALOG-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["source_checkpoint"]=="12a41752e3cb5d1d96acf943a3686fe8bae5d62b"
    assert spec["base_x"]==BASE and spec["before_o6"]==BEFORE and spec["reply"]==87
    assert spec["source_counts"]==[17283,16005,3051]
    assert spec["limits"]=={"seconds":180,"rss_kib":245760,"native_queries":0}
    for name,pin in spec["files"].items():
        assert set(pin) in ({"bytes","sha256"},{"bytes","sha256","git_blob"})
        assert meta(safe(name),"git_blob" in pin)==pin,name
    return spec

def normalize(row):
    assert isinstance(row,list) and len(row)==3
    o,axis,masks=row
    assert isinstance(o,list) and len(o)==7
    assert all(type(p) is int and p in range(125) for p in o)
    assert o==sorted(set(o)) and set(BEFORE)<set(o) and not set(BASE)&set(o)
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(m) is int and 0<=m<1<<25 for m in masks)
    return [o,axis,masks]

def witness(index):
    assert type(index) is int and 0<=index<7160245
    rest=index;last=115;extra=[]
    for degree in range(4,0,-1):
        while math.comb(last,degree)>rest:last-=1
        assert last>=degree-1
        extra.append(VARS[last]);rest-=math.comb(last,degree);last-=1
    assert rest==0
    return sorted(BASE+extra)

def extract(spec,out):
    assert not out.exists()
    out.mkdir(parents=True)
    started=time.monotonic();error=None;complete=False;report=None
    previous=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def timeout(*_):
        raise TimeoutError("Reply-87 extraction deadline")
    signal.signal(signal.SIGALRM,timeout);signal.setitimer(signal.ITIMER_REAL,180)
    try:
        source=read(safe(spec["source_authority"]).read_bytes())
        manifest=read(safe(spec["archive_manifest"]).read_bytes())
        assert source["format"]=="MAIN24-OUTSIDE-FOUR-AUTHORITY-V1"
        assert source["base_x"]==BASE and source["before_o6"]==BEFORE
        assert source["baseline"]["originals"]==17283
        assert source["baseline"]["table_path"]==spec["table_path"]
        assert source["baseline"]["table_pin"]==spec["table_pin"]
        assert source["baseline"]["archive"]==manifest["archive"]
        assert manifest["archive"]["path"]==spec["archive"]
        assert manifest["files"][spec["table_path"]]==spec["table_pin"]
        assert manifest["candidate_only"] is True and manifest["complete_source"] is False
        assert [r["path"] for r in source["journals"]]==spec["journals"]
        assert [r["records"] for r in source["journals"]]==[16005,3051]
        table_raw=None;matches=0;members=0
        with tarfile.open(safe(spec["archive"]),"r|gz") as archive:
            for member in archive:
                members+=1;assert members<=256
                if member.name!=spec["table_path"]:continue
                assert member.isfile() and member.size==spec["table_pin"]["bytes"]
                matches+=1;assert matches==1
                stream=archive.extractfile(member)
                assert stream is not None
                table_raw=stream.read(member.size+1)
                assert len(table_raw)==member.size
        assert matches==1 and table_raw is not None
        assert {"bytes":len(table_raw),"sha256":hashlib.sha256(table_raw).hexdigest()}==spec["table_pin"]
        table=read(table_raw);del table_raw
        assert table["candidate_only"] is True and table["complete_source"] is False
        assert table["covered"]==6555318
        assert hashlib.sha256(encoded(table["frame"])).hexdigest()==FRAME
        assert isinstance(table["supports"],list) and len(table["supports"])==17283
        seen=set();rows=[];provenance=[];counts=[];reply_counts=[];duplicates=0;total=0
        samples=[rss()]
        def accept(raw,piece,ordinal,origin):
            nonlocal duplicates,total
            row=normalize(raw);key=encoded(row);q,=set(row[0])-set(BEFORE)
            total+=1
            if key in seen:
                duplicates+=1
            else:
                seen.add(key)
                if q==87:
                    rows.append(row)
                    provenance.append({"piece":piece,"record":ordinal,**origin})
            if total%512==0:samples.append(rss())
            return q
        freq={}
        for index,row in enumerate(table["supports"]):
            q=accept(row,0,index,{"kind":"immutable_baseline_original"})
            freq[str(q)]=freq.get(str(q),0)+1
        counts.append(17283);reply_counts.append(freq)
        del table
        for piece,name in enumerate(spec["journals"],1):
            count=0;freq={}
            with safe(name).open("rb") as stream:
                for line in stream:
                    assert line.endswith(b"\n") and 0<len(line)<=65536
                    item=read(line)
                    assert item["frame_sha256"]==FRAME
                    assert item["candidate_only"] is True and item["public_checked"] is True
                    x=witness(item["witness"]);assert item["witness_x"]==x
                    row=normalize(item["row"])
                    assert not set(x)&set(row[0])
                    q=accept(row,piece,count,{"kind":"immutable_candidate_journal","witness":item["witness"]})
                    freq[str(q)]=freq.get(str(q),0)+1;count+=1
            assert count==spec["source_counts"][piece]
            counts.append(count);reply_counts.append(freq)
        assert counts==[17283,16005,3051] and total==36339
        assert len(rows)==len(provenance) and len({encoded(row) for row in rows})==len(rows)
        assert all(set(row[0])==set(BEFORE)|{87} for row in rows)
        assert reply_counts[1].get("87",0)==reply_counts[2].get("87",0)==0
        inputs={**spec["files"],str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json",True)}
        catalog={"format":"MAIN24-Q87-ORDERED-CATALOG-V1","candidate_only":True,"complete_source":False,
            "base_x":BASE,"before_o6":BEFORE,"reply":87,"frame_sha256":FRAME,
            "source_counts":counts,"input_records":total,"distinct_originals":len(seen),
            "duplicate_records":duplicates,"rows":rows,"provenance":provenance,
            "row_count":len(rows),"ordered_rows_sha256":hashlib.sha256(encoded(rows)).hexdigest(),
            "inputs":inputs,"actual_certificate_replay":False,"native_execution":False,
            "new_coverage_claim":False,"source_or_opening_completion_claim":False}
        samples.append(rss())
        authenticate(meta(HERE/"authority.json")["sha256"])
        exact(out/"catalog.json",catalog)
        report={"format":"MAIN24-Q87-CATALOG-EXTRACTION-V1","complete_catalog":True,
            "candidate_only":True,"complete_source":False,"inputs":inputs,"source_counts":counts,
            "input_records":total,"distinct_originals":len(seen),"duplicate_records":duplicates,
            "reply_counts":reply_counts,"q87_rows":len(rows),"table_pin":spec["table_pin"],
            "catalog":meta(out/"catalog.json",True),"ordered_rows_sha256":catalog["ordered_rows_sha256"],
            "live_rss_samples_kib":samples,"rss_ceiling_kib":245760,"seconds":time.monotonic()-started,
            "actual_certificate_replay":False,"native_execution":False,"native_queries":0,
            "new_coverage_claim":False}
        exact(out/"report.json",report);complete=True
    except BaseException as exc:
        error=type(exc).__name__+": "+str(exc)
        raise
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,previous)
        exact(out/"run_result.json",{"format":"MAIN24-Q87-EXTRACTION-RUN-V1","candidate_only":True,
            "complete_source":False,"complete_catalog":complete,"error":error,
            "seconds":time.monotonic()-started,"native_queries":0})
    print(encoded({"complete_catalog":True,"q87_rows":report["q87_rows"],
        "input_records":36339,"native_queries":0}).decode(),end="",flush=True)

def export(spec,out):
    files={}
    for name in ("catalog.json","report.json","run_result.json"):
        path=out/name
        if not path.exists():continue
        assert path.is_file() and not path.is_symlink() and path.stat().st_size<=8<<20
        raw=path.read_bytes()
        files[name]={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
            "encoding":"base64","content":base64.b64encode(raw).decode()}
    complete=False;validation_error=None
    try:
        if all(n in files for n in ("catalog.json","report.json","run_result.json")):
            report=read((out/"report.json").read_bytes());result=read((out/"run_result.json").read_bytes())
            complete=result["complete_catalog"] is True and result["error"] is None and report["complete_catalog"] is True
            assert report["catalog"]==meta(out/"catalog.json",True)
    except (AssertionError,KeyError,ValueError,OSError) as exc:
        complete=False;validation_error=type(exc).__name__+": "+str(exc)
    bundle={"format":"MAIN24-Q87-CATALOG-EXPORT-V1","candidate_only":True,"complete_source":False,
        "output":str(out.relative_to(ROOT)),"source_run":os.environ.get("GITHUB_RUN_ID"),
        "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),"source_head":os.environ.get("GITHUB_SHA"),
        "complete_catalog":complete,"files":files,"validation_error":validation_error,
        "authority":meta(HERE/"authority.json",True),
        "inputs":spec["files"],"native_execution":False,
        "actual_certificate_replay":False,"new_coverage_claim":False}
    raw=encoded(bundle);assert len(raw)<=16<<20
    packed=gzip.compress(raw,compresslevel=9,mtime=0);rss()
    header={"format":"MAIN24-Q87-CATALOG-ENVELOPE-V1",
        "json":{"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()},
        "gzip":{"bytes":len(packed),"sha256":hashlib.sha256(packed).hexdigest()},
        "members":len(files),"complete_catalog":complete,"candidate_only":True,"complete_source":False}
    folder=out/"exports"/header["gzip"]["sha256"];folder.mkdir(parents=True,exist_ok=True)
    for name,data in (("bundle.json.gz",packed),("manifest.json",encoded(header))):
        path=folder/name
        if path.exists():assert path.read_bytes()==data
        else:
            with path.open("xb") as stream:
                assert stream.write(data)==len(data);stream.flush();os.fsync(stream.fileno())
    print("MAIN24_Q87_BEGIN "+encoded(header).decode().strip(),flush=True)
    text=base64.b64encode(packed).decode()
    for at in range(0,len(text),4096):
        print("MAIN24_Q87_CHUNK "+str(at//4096)+" "+text[at:at+4096],flush=True)
    print("MAIN24_Q87_END "+header["gzip"]["sha256"],flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("extract","export"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",required=True,type=Path)
    args=parser.parse_args()
    spec=authenticate(args.authority_sha256)
    out=args.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    if args.mode=="extract":extract(spec,out)
    else:
        assert out.is_dir()
        export(spec,out)

if __name__=="__main__":
    main()
