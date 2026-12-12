#!/usr/bin/env python3
"""Relocate the complete midpoint source into a pinned disposable public checkout."""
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

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
PUBLIC = ROOT/"public_checkout_midpoint001"
CANON = "ordinary-5x5x5/shared_early33_midpoint"
CODE = ("__init__.py","domains.py","source.py","source_check.cpp","finalize.py","verify.py")
DATA = ("source.json","source.coverage","late.json")
REPLACED = {"ordinary-5x5x5/CURRENT_FRONTIER.md","ordinary-5x5x5/README.md"}
ADDED = {CANON+"/README.md",CANON+"/ci.py",".github/workflows/shared33_midpoint.yml"}
AUTHORITY = HERE/"inputs.json"

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    raw = Path(path).read_bytes()
    assert len(raw) <= 64<<20
    def unique(pairs):
        value = dict(pairs)
        assert len(value) == len(pairs), "Duplicate JSON keys"
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path = Path(path)
    assert path.is_file() and not path.is_symlink()
    h,size = hashlib.sha256(),0
    with path.open("rb") as stream:
        for part in iter(lambda:stream.read(1<<20),b""):
            h.update(part);size += len(part)
    return {"bytes":size,"sha256":h.hexdigest()}

def pin(value):
    return {key:value[key] for key in ("bytes","sha256")}

def safe(root,name,exists=True):
    assert isinstance(name,str) and name
    pure = PurePosixPath(name)
    assert pure.as_posix() == name and not pure.is_absolute() and ".." not in pure.parts
    path = root/name
    assert path.resolve() == path
    if exists:
        assert path.is_file() and not path.is_symlink()
    return path

def authenticate(expected):
    assert len(expected) == 64 and set(expected) <= set("0123456789abcdef")
    assert meta(AUTHORITY)["sha256"] == expected
    cfg = read(AUTHORITY)
    assert cfg["format"] == "MIDPOINT-PUBLICATION-INPUTS-V1"
    assert cfg["publication_ready"] is False and cfg["ordinary_empty_board_solved"] is False
    assert meta(__file__) == cfg["driver"]
    proof_paths = {CANON+"/"+name for name in CODE}|{CANON+"/complete/"+name for name in DATA}
    assert set(cfg["proof_transfers"]) == proof_paths
    assert set(cfg["additional_transfers"]) == REPLACED|ADDED
    assert len(cfg["external_proof_inputs"]) == 17
    assert set(cfg["replaced_baseline_files"]) == REPLACED
    for item in [cfg["research_receipt"],cfg["public_baseline"],
                 *cfg["proof_transfers"].values(),*cfg["additional_transfers"].values()]:
        assert meta(safe(ROOT,item["path"])) == pin(item)
    assert PUBLIC.resolve() == PUBLIC and PUBLIC.is_dir()
    result = subprocess.run(["git","-C",str(PUBLIC),"rev-parse","HEAD"],
                            check=True,capture_output=True,text=True)
    assert result.stdout.strip() == cfg["public_base"], "Wrong public checkout"
    baseline = read(safe(ROOT,cfg["public_baseline"]["path"]))
    assert baseline["format"] == "MIDPOINT-PUBLIC-BASELINE-INPUTS-V1"
    assert baseline["public_head"] == cfg["public_base"] and len(baseline["files"]) == 1930
    assert not set(baseline["files"])&REPLACED
    assert not any(name.startswith(CANON+"/") for name in baseline["files"])
    for name,value in baseline["files"].items():
        assert meta(safe(PUBLIC,name)) == value, name
    for name,value in cfg["external_proof_inputs"].items():
        assert baseline["files"][name] == value and meta(safe(PUBLIC,name)) == value
    research = read(safe(ROOT,cfg["research_receipt"]["path"]))
    assert research["format"] == "SHARED-EARLY33-MIDPOINT-VERIFIED-V1"
    assert research["complete_source"] is True
    assert research["source_only_no_whole_opening_claim"] is True
    expected_research = dict(cfg["external_proof_inputs"])
    for item in cfg["proof_transfers"].values():
        expected_research[item["path"]] = pin(item)
    assert len(expected_research) == 26 and research["proof_inputs"] == expected_research
    for name,value in expected_research.items():
        assert meta(safe(ROOT,name)) == value
    return cfg,research

def put(path,raw,replace=False):
    path.parent.mkdir(parents=True,exist_ok=True)
    if replace:
        temporary = path.with_name(path.name+".midpoint-pending")
        assert not temporary.exists()
    else:
        temporary = path
    with temporary.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush();os.fsync(stream.fileno())
    if replace:
        temporary.replace(path)

def install(cfg):
    assert not (PUBLIC/CANON).exists(), "Fresh canonical source required"
    status = subprocess.run(["git","-C",str(PUBLIC),"status","--porcelain"],
                            check=True,capture_output=True,text=True)
    assert status.stdout == "", "Public baseline must be clean"
    for name,value in cfg["replaced_baseline_files"].items():
        assert meta(safe(PUBLIC,name)) == value
    for name,item in sorted({**cfg["proof_transfers"],**cfg["additional_transfers"]}.items()):
        src = safe(ROOT,item["path"]);target = safe(PUBLIC,name,False)
        raw = src.read_bytes()
        assert meta(src) == pin(item)
        if target.suffix == ".py":
            ast.parse(raw,filename=str(target))
        assert target.exists() == (name in REPLACED)
        put(target,raw,replace=name in REPLACED)
        assert meta(target) == pin(item)
    assert not (PUBLIC/CANON/"complete/verified.json").exists()
    print("Installed 14 exact reviewed public files; no historical receipt installed.",flush=True)

def finish(cfg,research):
    for name,item in {**cfg["proof_transfers"],**cfg["additional_transfers"]}.items():
        assert meta(safe(PUBLIC,name)) == pin(item)
    receipt_name = CANON+"/complete/verified.json"
    receipt_path = safe(PUBLIC,receipt_name)
    actual = read(receipt_path)
    expected_public = dict(cfg["external_proof_inputs"])
    expected_public.update({name:pin(item) for name,item in cfg["proof_transfers"].items()})
    assert len(expected_public) == 26 and actual["proof_inputs"] == expected_public
    assert {k:v for k,v in actual.items() if k != "proof_inputs"} == {
        k:v for k,v in research.items() if k != "proof_inputs"}, "Semantic relocation mismatch"
    assert actual["raw_positions"] == actual["nonwinning_positions"] == 246905
    assert actual["direct_positions"] == 246859 and actual["finite_positions"] == 46
    assert actual["local_originals"] == 7898 and actual["runtime_safe_replies"] == 246905
    assert actual["finite_tree_counts"] == {
        "nodes_after_O7":46,"bindings_to_O8":5106,"pure_O8":5106}
    assert actual["max_reply_remaining"] == 1 and actual["forced_initial_replies_checked"] == 56
    proof_files = {name:meta(safe(PUBLIC,name)) for name in cfg["proof_transfers"]}
    proof_files[receipt_name] = meta(receipt_path)
    assert len(proof_files) == 10
    release = {"format":"SHARED-EARLY33-MIDPOINT-PUBLIC-RELEASE-V1",
        "complete_source":True,"complete_canonical_replay":True,
        "historical_receipt_installed":False,"all_other_semantic_fields_exact":True,
        "scope":{"base_x":[1,33,63,93],"before_o6":[0,3,24,31,62,124],
            "nonwinning_H7_positions":246905,"direct_H7_positions":246859,
            "finite_H7_positions":46,"finite_H8_bindings":5106,"originals":7898,
            "forced_initial_replies":56,"max_reply_remaining":1},
        "ordinary_empty_board_solved":False,"full_first_move_class_closed":False,
        "new_concrete_Lean_instance":False,"earlier_inventory_counts_changed":False,
        "proof_boundary":"External Python/C++ source proof. Earlier ordinary composition is separate.",
        "public_base":cfg["public_base"],"prior_public_proof_inputs_rehashed":1930,
        "prior_public_proof_inputs_unchanged":True,"new_proof_file_count":10,
        "proof_files":dict(sorted(proof_files.items())),
        "external_proof_inputs":cfg["external_proof_inputs"],
        "research_origin":cfg["research_origin"],
        "research_receipt":cfg["research_receipt"],
        "canonical_receipt":{"path":receipt_name,**meta(receipt_path)},
        "canonical_replay_run":os.environ.get("GITHUB_RUN_ID"),
        "canonical_replay_head":os.environ.get("GITHUB_SHA"),
        "only_receipt_metadata_change":"Exact proof-input path relocation"}
    path = PUBLIC/CANON/"release.json";raw = encoded(release)
    if path.exists():
        assert path.read_bytes() == raw
    else:
        put(path,raw)
    return release

def export(cfg,research):
    release = finish(cfg,research)
    names = sorted(set(cfg["proof_transfers"])|set(cfg["additional_transfers"])|{
        CANON+"/complete/verified.json",CANON+"/release.json"})
    assert len(names) == 16
    files,total = {},0
    for name in names:
        path = safe(PUBLIC,name);raw = path.read_bytes();total += len(raw)
        assert len(raw) <= 16<<20 and total <= 32<<20
        files[name] = {**meta(path),"encoding":"base64","content":base64.b64encode(raw).decode()}
    payload = {"format":"MIDPOINT-PUBLICATION-EXPORT-V1","complete_source":True,
        "ordinary_empty_board_solved":False,"public_base":cfg["public_base"],
        "source_head":os.environ.get("GITHUB_SHA"),"source_run":os.environ.get("GITHUB_RUN_ID"),
        "all_1930_prior_public_proof_inputs_unchanged":True,
        "semantic_relocation_exact_except_proof_paths":True,
        "files":files,"expanded_member_bytes":total}
    raw = encoded(payload);packed = gzip.compress(raw,compresslevel=9,mtime=0)
    def raw_meta(value):
        return {"bytes":len(value),"sha256":hashlib.sha256(value).hexdigest()}
    header = {"gzip":raw_meta(packed),"json":raw_meta(raw),"file_count":16,
        "expanded_member_bytes":total,"complete_source":True,"ordinary_empty_board_solved":False}
    folder = HERE/"exports";folder.mkdir(exist_ok=True)
    for name,data in (("bundle.json.gz",packed),("manifest.json",encoded(header))):
        path = folder/name
        if path.exists():
            assert path.read_bytes() == data
        else:
            put(path,data)
    print("MIDPOINT_PUBLICATION_BEGIN "+encoded(header).decode().strip(),flush=True)
    text = base64.b64encode(packed).decode()
    for pos in range(0,len(text),4096):
        print(text[pos:pos+4096],flush=True)
    print("MIDPOINT_PUBLICATION_END",flush=True)
    marker = folder/"log_complete.json"
    if not marker.exists():
        put(marker,encoded(header))

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=("install","export"))
    parser.add_argument("--authority-sha256",required=True)
    args = parser.parse_args()
    cfg,research = authenticate(args.authority_sha256)
    if args.mode == "install":
        install(cfg)
    else:
        export(cfg,research)

if __name__ == "__main__":
    main()
