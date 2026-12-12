#!/usr/bin/env python3
"""Fresh relocation and replay of the complete ordinary midpoint continuation."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import ast
import base64
import gzip
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import subprocess
import sys
import traceback

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
PUBLIC = ROOT/"public_checkout_midpoint117001"
CANON = "ordinary-5x5x5/shared_early33_ordinary"
PACKAGE = "shared_early33_ordinary"
AUTHORITY = HERE/"inputs.json"
REPLACED = {"ordinary-5x5x5/CURRENT_FRONTIER.md","ordinary-5x5x5/README.md"}
ADDITIONAL = {CANON+"/README.md",CANON+"/ci.py",".github/workflows/shared33_ordinary.yml"}|REPLACED
GEOMETRY = (
    ("geometry.guards","geometry/guards.json"),
    ("geometry.earlier_fours","geometry/earlier_fours.json"),
    ("literal123.geometry","literal123/geometry001.json"),
)
CHECKS = (
    ("guards.verify","guards/verified.json",()),
    ("collision.verify","collision/complete/collision/verified.json",("--frame","collision")),
    ("literal123.source_proof.verify","literal123/source_proof/verified.json",()),
    ("literal123.controller_proof.verify","literal123/controller_proof/verified.json",()),
    ("midpoint117.verify","midpoint117/verified.json",()),
)
GENERATED = {CANON+"/"+name for _,name in GEOMETRY}|{CANON+"/"+name for _,name,_ in CHECKS}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    path = Path(path)
    assert path.stat().st_size <= 64<<20
    def unique(items):
        value = dict(items)
        assert len(value)==len(items),"Duplicate JSON key"
        return value
    def bad(value): raise ValueError(value)
    return json.loads(path.read_bytes(),object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path = Path(path);assert path.is_file() and not path.is_symlink()
    size,h = 0,hashlib.sha256()
    with path.open("rb") as stream:
        for part in iter(lambda:stream.read(1<<20),b""):
            size += len(part);h.update(part)
    return {"bytes":size,"sha256":h.hexdigest()}

def pin(item):
    return {k:item[k] for k in ("bytes","sha256")}

def safe(root,name,exists=True):
    pure = PurePosixPath(name)
    assert pure.as_posix()==name and not pure.is_absolute() and ".." not in pure.parts
    path = root/name
    assert path.resolve()==path and path.is_relative_to(root)
    for ancestor in (path,*path.parents):
        if ancestor==root: break
        assert not ancestor.is_symlink()
    if exists: assert path.is_file()
    return path

def checked(path,item):
    assert meta(path)==pin(item),str(path)
    if "git_blob" in item:
        raw = Path(path).read_bytes()
        assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==item["git_blob"]
    return path

def paths(cfg,name):
    for old,new in cfg["path_relocations"]:
        if name==old or name.startswith(old+"/"):
            return new+name[len(old):]
    return name

def normalize(cfg,value):
    if isinstance(value,list): return [normalize(cfg,v) for v in value]
    if isinstance(value,dict):
        if set(value)=={"provider","root"} and value["provider"]=="research":
            assert value["root"]==cfg["research_midpoint_root"]
            return {"provider":"canonical","root":None}
        return {k:normalize(cfg,v) for k,v in value.items() if k!="proof_inputs"}
    if isinstance(value,str): return paths(cfg,value)
    return value

def authenticate(expected):
    assert len(expected)==64 and set(expected)<=set("0123456789abcdef")
    assert meta(AUTHORITY)["sha256"]==expected
    cfg = read(AUTHORITY)
    assert cfg["format"]=="MIDPOINT117-PUBLICATION-INPUTS-V1"
    assert cfg["publication_ready"] is False and cfg["empty_board_solved"] is False
    assert meta(__file__)==cfg["driver"]
    assert cfg["public_base"]=="6b2b8493901c94070574e6924c5b435d8520f330"
    assert len(cfg["transfers"])==35 and len(cfg["proof_static_paths"])==30
    assert set(cfg["transfers"])==set(cfg["proof_static_paths"])|ADDITIONAL
    assert set(cfg["generated_paths"])==GENERATED and len(GENERATED)==8
    assert len(cfg["external_proof_inputs"])==27
    assert len(cfg["donor_inputs"])==65
    for name,item in cfg["donor_inputs"].items(): checked(safe(ROOT,name),item)
    for item in cfg["transfers"].values(): checked(safe(ROOT,item["path"]),item)
    checked(safe(ROOT,cfg["public_baseline"]["path"]),cfg["public_baseline"])
    subprocess.run(["git","-C",str(ROOT),"merge-base","--is-ancestor",cfg["research_base"],"HEAD"],
                   check=True,timeout=60)
    head = subprocess.check_output(["git","-C",str(PUBLIC),"rev-parse","HEAD"],timeout=60).decode().strip()
    assert head==cfg["public_base"],"Wrong public checkout"
    baseline = read(ROOT/cfg["public_baseline"]["path"])
    assert baseline["format"]=="MIDPOINT117-PUBLIC-BASELINE-INPUTS-V1"
    assert baseline["public_head"]==cfg["public_base"] and len(baseline["files"])==1940
    assert not set(baseline["files"])&REPLACED
    for name,value in baseline["files"].items(): checked(safe(PUBLIC,name),value)
    for name,value in cfg["external_proof_inputs"].items():
        assert baseline["files"][name]==value
    return cfg

def install(cfg):
    assert not (PUBLIC/CANON).exists()
    status = subprocess.check_output(["git","-C",str(PUBLIC),"status","--porcelain"],timeout=60).decode()
    assert status=="","Public checkout must initially be clean"
    for name,item in cfg["replaced_baseline_files"].items(): checked(safe(PUBLIC,name),item)
    changed_py=[]
    for name,item in sorted(cfg["transfers"].items()):
        raw = safe(ROOT,item["path"]).read_bytes()
        donor = item.get("donor_path")
        if donor:
            old = safe(ROOT,donor).read_bytes()
            if name.endswith(".py"):
                transformed = old.decode("utf-8")
                for a,b in cfg["module_relocations"]: transformed=transformed.replace(a,b)
                for a,b in cfg["literal_path_relocations"]: transformed=transformed.replace(a,b)
                if donor==cfg["geometry_root_delta"]["path"]:
                    edit = cfg["geometry_root_delta"]
                    assert transformed.count(edit["old"])==1
                    transformed = transformed.replace(edit["old"],edit["new"])
                assert transformed.encode()==raw,"Unexpected code change: "+name
                if raw!=old: changed_py.append(name)
            elif name!=CANON+"/midpoint117/README.md":
                assert raw==old,"Certificate/data edits are forbidden"
        if name.endswith(".py"): ast.parse(raw,filename=name)
        target = safe(PUBLIC,name,False)
        assert target.exists()==(name in REPLACED)
        target.parent.mkdir(parents=True,exist_ok=True)
        mode = "wb" if name in REPLACED else "xb"
        with target.open(mode) as stream:
            assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
        checked(target,item)
    assert sorted(changed_py)==sorted(cfg["changed_python_paths"]) and len(changed_py)==5
    assert all(not safe(PUBLIC,name,False).exists() for name in GENERATED)
    print("Installed35 reviewed files; all new receipts and geometry reports are absent.",flush=True)

def command(args,timeout=2700):
    env=dict(os.environ,PYTHONNOUSERSITE="1",PYTHONDONTWRITEBYTECODE="1",
             PYTHONUNBUFFERED="1",PYTHONHASHSEED="0",PYTHONOPTIMIZE="",
             PYTHONPATH=str(PUBLIC/"ordinary-5x5x5"))
    subprocess.run([sys.executable,"-B","-u",*args],cwd=PUBLIC/"ordinary-5x5x5",
                   env=env,check=True,timeout=timeout)

def compare_generated(cfg,name):
    item = cfg["comparison_files"][name]
    old = read(safe(ROOT,item["path"]))
    fresh = read(safe(PUBLIC,name))
    old_normalized = normalize(cfg,old)
    fresh_normalized = normalize(cfg,fresh)
    if name==CANON+"/midpoint117/verified.json":
        key = "loaded_repository_python_modules"
        for report in (old,fresh):
            modules = report[key]
            assert isinstance(modules,list) and all(isinstance(p,str) for p in modules)
            assert modules==sorted(set(modules)) and len(modules)==33
            assert set(modules)<=set(report["proof_inputs"])
        # The verifier sorts file paths before recording them. Relocation can
        # change that lexical order; only this path inventory is re-sorted.
        assert len(set(old_normalized[key]))==len(old_normalized[key])
        assert len(set(fresh_normalized[key]))==len(fresh_normalized[key])
        old_normalized[key] = sorted(old_normalized[key])
        fresh_normalized[key] = sorted(fresh_normalized[key])
    assert old_normalized==fresh_normalized,"Semantic relocation mismatch: "+name
    return fresh

def replay(cfg):
    assert sys.version_info[:2]==(3,11)
    for module,name in GEOMETRY:
        assert not (PUBLIC/CANON/name).exists()
        command(["-m",PACKAGE+"."+module],timeout=300)
        compare_generated(cfg,CANON+"/"+name)
    for module,name,extra in CHECKS:
        assert not (PUBLIC/CANON/name).exists()
        command([str(PUBLIC/CANON/(module.replace(".","/")+".py")),*extra])
        compare_generated(cfg,CANON+"/"+name)
    command(["-c",cfg["default_check"]],timeout=480)
    report = read(PUBLIC/CANON/"midpoint117/verified.json")
    old = read(ROOT/cfg["comparison_files"][CANON+"/midpoint117/verified.json"]["path"])
    assert report["midpoint"]=={"provider":"canonical","root":None}
    expected_names = {paths(cfg,n) for n in old["proof_inputs"]}
    assert set(report["proof_inputs"])==expected_names and len(expected_names)==62
    assert all(n.startswith("ordinary-5x5x5/") for n in expected_names)
    for name,item in report["proof_inputs"].items(): checked(safe(PUBLIC,name),item)
    print("All5 fresh canonical verifiers and the63-pin default contract passed.",flush=True)

def finish(cfg):
    for name,item in cfg["transfers"].items(): checked(safe(PUBLIC,name),item)
    baseline = read(ROOT/cfg["public_baseline"]["path"])
    for name,item in baseline["files"].items(): checked(safe(PUBLIC,name),item)
    for name in GENERATED: compare_generated(cfg,name)
    receipt = read(PUBLIC/CANON/"midpoint117/verified.json")
    assert receipt["complete_ordinary_fourth"] is True
    assert receipt["fifth_roots"]==117 and receipt["sixth_histories"]==13455 and receipt["seventh_histories"]==1520415
    assert receipt["runtime_binding_sha256"]=="076af60928a87e914ebcc4a4bb6afc77bddc22d2f55330362b0130baa8fb3e4f"
    assert receipt["finite_continuations"]=={"finite_actual_callbacks":5106,"finite_nodes_checked":46}
    assert len(receipt["proof_inputs"])==62 and receipt["midpoint"]=={"provider":"canonical","root":None}
    default_path = PUBLIC/CANON/"default_checked.json"
    default = read(default_path)
    assert default["complete_ordinary_fourth"] is True and default["proof_input_count"]==63
    assert default["receipt"]==meta(PUBLIC/CANON/"midpoint117/verified.json")
    files = {name:meta(safe(PUBLIC,name)) for name in set(cfg["proof_static_paths"])|GENERATED}
    assert len(files)==38
    release = {
        "format":"SHARED-EARLY33-ORDINARY-PUBLIC-RELEASE-V1",
        "complete_ordinary_fourth":True,"all_five_fresh_canonical_gates_passed":True,
        "semantic_relocation_preserved":True,"historical_receipts_installed":False,
        "scope":{"X4":[1,33,63,93],"before_O3":[0,31,62],"O4":124,
                 "fifths":117,"sixth_histories":13455,"seventh_histories":1520415,
                 "actual_H7_callbacks":766705,"finite_H8_callbacks":5106},
        "complete_third":False,"complete_second":False,"complete_first_class":False,
        "ordinary_empty_board_solved":False,"new_concrete_Lean_instance":False,
        "canonical_opening_inventory_changed":False,
        "public_base":cfg["public_base"],"research_base":cfg["research_base"],
        "prior_public_proof_inputs_rehashed":1940,"prior_public_proof_inputs_unchanged":True,
        "proof_files":dict(sorted(files.items())),
        "external_proof_inputs":cfg["external_proof_inputs"],
        "canonical_receipt":{"path":CANON+"/midpoint117/verified.json",
                             **meta(PUBLIC/CANON/"midpoint117/verified.json")},
        "canonical_replay_head":os.environ.get("GITHUB_SHA"),
        "canonical_replay_run":os.environ.get("GITHUB_RUN_ID"),
        "comparison_exclusions":["proof_inputs metadata at every level",
                                 "only the exact research midpoint provider configuration, explicitly required canonical"],
        "repository_module_paths_transported_exactly":True,
        "proof_boundary":"External Python/C++ certificate proof of the stated ordinary fourth."
    }
    raw = encoded(release);path=PUBLIC/CANON/"release.json"
    if path.exists(): assert path.read_bytes()==raw
    else:
        with path.open("xb") as stream: stream.write(raw)
    return release

def export(cfg):
    complete,error=False,None
    try:
        finish(cfg);complete=True
    except Exception:
        error=traceback.format_exc()
    wanted = sorted(set(cfg["transfers"])|GENERATED|{CANON+"/release.json"})
    assert len(wanted)==44
    files,total={},0
    for name in wanted:
        path=safe(PUBLIC,name,False)
        if not path.is_file(): continue
        raw=path.read_bytes();total+=len(raw)
        assert len(raw)<=16<<20 and total<=32<<20
        files[name]={**meta(path),"encoding":"base64","content":base64.b64encode(raw).decode()}
    value={"format":"MIDPOINT117-PUBLICATION-EXPORT-V1","publication_ready":complete,
           "complete_ordinary_fourth":complete,"empty_board_solved":False,
           "public_base":cfg["public_base"],"source_head":os.environ.get("GITHUB_SHA"),
           "source_run":os.environ.get("GITHUB_RUN_ID"),"error":error,
           "files":files,"expanded_member_bytes":total,
           "default_checked":read(PUBLIC/CANON/"default_checked.json") if (PUBLIC/CANON/"default_checked.json").is_file() else None}
    raw=encoded(value);packed=gzip.compress(raw,compresslevel=6,mtime=0)
    pin_raw=lambda b:{"bytes":len(b),"sha256":hashlib.sha256(b).hexdigest()}
    text=base64.b64encode(packed).decode()
    chunks=[text[i:i+16384] for i in range(0,len(text),16384)]
    header={"raw":pin_raw(raw),"gzip":pin_raw(packed),"chunks":len(chunks),
            "files":len(files),"publication_ready":complete}
    output=HERE/"exports";output.mkdir(exist_ok=True)
    (output/"bundle.json.gz").write_bytes(packed)
    (output/"summary.json").write_bytes(encoded(header))
    print("MIDPOINT117_PUBLICATION_BEGIN "+encoded(header).decode().strip(),flush=True)
    for i,part in enumerate(chunks):
        print("MIDPOINT117_PUBLICATION_CHUNK "+encoded({"index":i,"total":len(chunks),
              "gzip_sha256":header["gzip"]["sha256"],"base64":part}).decode().strip(),flush=True)
    print("MIDPOINT117_PUBLICATION_END "+encoded(header).decode().strip(),flush=True)
    if error: raise SystemExit("Canonical publication incomplete; exact outputs preserved.")

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=("install","replay","export"))
    parser.add_argument("--authority-sha256",required=True)
    args=parser.parse_args();cfg=authenticate(args.authority_sha256)
    if args.mode=="install":install(cfg)
    elif args.mode=="replay":replay(cfg)
    else:export(cfg)

if __name__=="__main__":main()
