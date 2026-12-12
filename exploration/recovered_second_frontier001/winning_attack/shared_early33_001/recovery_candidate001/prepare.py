#!/usr/bin/env python3
"""Materialize an isolated, candidate-only quiet33 recovery from immutable inputs."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import gzip
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
BASE="5279888b1570ea6da9961609257b2dcfebdc423f"
CODE_PIN={"bytes":150707,"sha256":"a921731567e176e3c36f008488e124f98055c2b2b03036ec5e2ef81933c6fab4"}
SEED_PIN={"bytes":2984,"sha256":"b2996d96ded8fb14703d3b5fb51b474644c7df3eeceee89261c7b270fa9e4df9"}
BASIS_PIN={"bytes":100258,"sha256":"7660d627f4576519837e837c5320899a6b3781d1461d471789b43eb6c25c3f36"}
BASIS_MANIFEST="e7a3fcc5606dd4edb31b07028e14ee9a64638e651cb0ec6465e3482a15f9d320"
MAIN="exploration/recovered_second_frontier001/winning_attack/shared_early33_001/main/source_proof/"
TARGET="exploration/recovered_second_frontier001/root_shared_early0_001/main60/source_proof/"
NAMES={"__init__.py","domains.py","finalize.py","source.py","source_check.cpp","verify.py"}
FRAMES={"main":({"base":[1,33,93],"before":[0,4,31,62,63,124],"degree":4,"total":7160245,"counts":[7154975,11,5223,36]}),
        "midpoint":({"base":[1,33,63,93],"before":[0,3,24,31,62,124],"degree":3,"total":246905,"counts":[246849,0,56,0]})}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()
def meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
def git_blob(raw):
    return hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()
def read(raw):
    def pairs(items):
        out=dict(items);assert len(out)==len(items),"Duplicate JSON keys";return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=pairs,parse_constant=bad)
def local(name):
    p=PurePosixPath(name)
    assert not p.is_absolute() and ".." not in p.parts and str(p)==name
    out=ROOT.joinpath(*p.parts)
    for parent in [out,*out.parents]:
        if parent==ROOT:break
        assert not parent.is_symlink(),("Symlink",str(parent))
    assert out.resolve().is_relative_to(ROOT)
    return out
def exact(path,raw):
    path=Path(path)
    assert path.resolve().is_relative_to(ROOT)
    if path.exists():
        assert path.is_file() and not path.is_symlink() and path.read_bytes()==raw,("Existing output differs",str(path))
        return
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
def checked(path,pin,blob=None):
    raw=Path(path).read_bytes();assert meta(raw)==pin,str(path)
    if blob:assert git_blob(raw)==blob,str(path)
    return raw
def apply(text,record):
    for change in record["patches"]:
        assert text.count(change["old"])==change["count"]
        text=text.replace(change["old"],change["new"])
    return text+record.get("appended","")

def restore_basis(path):
    raw=checked(path,BASIS_PIN)
    bundle=read(raw)
    assert bundle["format"]=="MAIN60-PROOF-EXACT-OFFLINE-RECOVERY-V1"
    assert bundle["complete_source"] is False and bundle["source_receipts_included"] is False
    files=bundle["files"]
    assert set(files)=={p+n for p in (MAIN,TARGET) for n in NAMES}|{TARGET+"bootstrap_delta.py",TARGET+"bootstrap001.json"}
    decoded={}
    for name,item in files.items():
        assert item["encoding"]=="utf-8"
        value=item["content"].encode()
        assert meta(value)=={k:item[k]for k in ("bytes","sha256")}
        decoded[name]=value
    manifest_raw=decoded[TARGET+"bootstrap001.json"]
    assert meta(manifest_raw)=={"bytes":2666,"sha256":BASIS_MANIFEST}
    manifest=read(manifest_raw)
    for name,item in manifest["files"].items():
        assert item["donor"]==MAIN+name
        assert meta(decoded[MAIN+name])==item["donor_pin"]
        assert meta(decoded[TARGET+name])==item["pin"]
    assert meta(decoded[TARGET+"bootstrap_delta.py"])==manifest["bootstrap"]
    for name,value in decoded.items():
        exact(local(name),value)
    return decoded

def flat(value):
    return isinstance(value,list) and len(value)==2 and type(value[0])is int and value[0]in range(3) and isinstance(value[1],list) and len(value[1])==5 and all(type(h)is int and 0<=h<1<<25 for h in value[1])
def crop(axis,masks,occupied):
    out=list(masks)
    for p in occupied:
        c=(p//25,p//5%5,p%5);layer=c[axis]
        rest=[c[i]for i in range(3)if i!=axis]
        out[layer]&=~(1<<(5*rest[0]+rest[1]))
    return out

def prepare(frame,basis):
    assert frame in FRAMES
    decoded=restore_basis(basis)
    code_raw=checked(HERE/"candidate_code.json",CODE_PIN)
    seed_raw=checked(HERE/"seed_inventory.json",SEED_PIN)
    bundle,seeds=read(code_raw),read(seed_raw)
    assert bundle["format"]=="QUIET33-RECOVERY-CANDIDATE-CODE-V1"
    assert bundle["checkpoint"]==seeds["checkpoint"]==BASE
    assert bundle["complete_source"] is seeds["complete_source"] is False
    assert bundle["file_count"]==len(bundle["files"])==14
    donors={}
    for name,entry in bundle["donors"].items():
        donors[name]=checked(local(entry["path"]),entry["pin"],entry["blob"]).decode()
    proof_donor=bundle["proof_basis"]["midpoint_domain_donor"]
    old_midpoint=checked(local(proof_donor["path"]),{k:proof_donor[k]for k in ("bytes","sha256")},proof_donor["blob"]).decode()
    target=HERE/"candidate"/frame
    generated={}
    for relative,item in sorted(bundle["files"].items()):
        if not relative.startswith(frame+"/"):continue
        name=relative[len(frame)+1:]
        assert item["encoding"]=="utf-8"
        code=item["content"]
        assert meta(code.encode())=={k:item[k]for k in ("bytes","sha256")}
        if name=="domains.py":
            original=decoded[MAIN+"domains.py"].decode() if frame=="main" else old_midpoint
            change=bundle["changes"][relative]
            assert meta(original.encode())==change["donor_pin"]
            assert apply(original,change)==code
        elif name in ("coverage.cpp","marking.py","worker.py"):
            change=bundle["changes"][relative]
            key={"coverage.cpp":"native","marking.py":"marking","worker.py":"worker"}[name]
            assert change["donor"]==bundle["donors"][key]
            assert apply(donors[key],change)==code
        else:
            key={"common.py":"common","engine/engine.py":"engine","engine/native_finder.cpp":"finder"}[name]
            assert code==donors[key]
        if name.endswith(".py"):compile(code,name,"exec")
        generated[name]=code.encode()
    assert len(generated)==7
    for name,raw in generated.items():exact(target/name,raw)
    f=FRAMES[frame];before=set(f["before"]);base=set(f["base"])
    rows={};masks=set();row_origins={"same_O6":0,"changed_O6":0};seed_pins={}
    for entry in seeds["inputs"]:
        raw=checked(local(entry["path"]),{k:entry[k]for k in ("bytes","sha256")},entry["blob"])
        seed_pins[entry["path"]]={k:entry[k]for k in ("bytes","sha256")}
        if entry["encoding"]=="gzip-json":
            with gzip.GzipFile(fileobj=io.BytesIO(raw),mode="rb")as zipped:
                raw=zipped.read((32<<20)+1)
            assert len(raw)<=32<<20
        else:assert entry["encoding"]=="json"
        data=read(raw)
        actual_before=data["frame"]["before_o6"]if "frame"in data else data["base_o"]
        assert actual_before==entry["before"]
        assert len(data["supports"])==entry["original_rows"]
        old_before=set(entry["before"])
        for value in data["supports"]:
            assert isinstance(value,list)and len(value)==3 and flat(value[1:])
            oo,axis,local_masks=value
            assert isinstance(oo,list)and oo==sorted(set(oo))and len(oo)==7
            assert all(type(p)is int and 0<=p<125 for p in oo)and old_before<set(oo)
            masks.update(local_masks)
            # Other completed frames supply masks only. The intercepted frame's
            # changed O set is merely a candidate proposal, never a transport.
            if entry["frame"]not in(frame,"intercepted4"):continue
            q,=set(oo)-old_before
            if q in before|base:continue
            final=before|{q};support=crop(axis,local_masks,base|final)
            masks.update(support)
            proposed=[sorted(final),axis,support]
            key=encoded(proposed)
            if key not in rows:
                rows[key]=proposed
                row_origins["same_O6"if old_before==before else"changed_O6"]+=1
    assert rows and masks
    # Frame metadata is obtained from the new independent domain itself.
    import importlib.util,sys
    spec=importlib.util.spec_from_file_location("_quiet33_prepare_domain",target/"domains.py")
    domain=importlib.util.module_from_spec(spec);sys.modules[spec.name]=domain;spec.loader.exec_module(domain)
    assert list(sorted(domain.BASE))==f["base"]and list(sorted(domain.BEFORE))==f["before"]
    assert domain.TOTAL==f["total"]and list(domain.COUNTS)==f["counts"]and domain.DEGREE==f["degree"]
    catalog={"format":"QUIET33-RECOVERY-"+frame.upper()+"-CANDIDATE-HINTS-V1",
             "candidate_only":True,"source_claim":False,"complete_source":False,
             "frame":domain.frame(),"supports":list(rows.values()),"masks":sorted(masks),
             "row_origins":row_origins,"seed_inputs":seed_pins,"old_selectors_read":False,
             "old_finite_policies_adopted":False,"historical_main_or_midpoint_working_snapshot_recovered":False}
    exact(target/"catalog001.json",encoded(catalog))
    provenance={"format":"QUIET33-RECOVERY-PREPARED-CANDIDATE-V1","checkpoint":BASE,
                "frame":frame,"candidate_only":True,"complete_source":False,
                "historical_worker_byte_recovery_claim":False,
                "code_bundle":CODE_PIN,"seed_inventory":SEED_PIN,"proof_basis":BASIS_PIN,
                "prepare":meta(Path(__file__).read_bytes()),"donors":bundle["donors"],
                "generated":{name:meta(raw)for name,raw in generated.items()},
                "catalog":meta(encoded(catalog)),"seed_inputs":seed_pins}
    exact(target/"copied_inputs.json",encoded(provenance))
    print(json.dumps({"candidate_only":True,"complete_source":False,"frame":frame,
        "candidate_directory":str(target.relative_to(ROOT)),"proposal_rows":len(rows),
        "planar_masks":len(masks),"row_origins":row_origins},sort_keys=True),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--frame",choices=tuple(FRAMES),required=True)
    p.add_argument("--proof-bundle",type=Path,required=True)
    a=p.parse_args();prepare(a.frame,a.proof_bundle.resolve())
