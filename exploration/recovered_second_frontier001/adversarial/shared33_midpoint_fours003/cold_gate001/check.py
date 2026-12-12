#!/usr/bin/env python3
"""Authenticate and export one exact fresh cold56 receipt; never run discovery."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import hashlib
import json
import os
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
PROOF_PREFIX = "exploration/recovered_second_frontier001/adversarial/shared33_midpoint_fours001/cold_source001/"
MAX_BYTES = 32 << 20
FLAGS_SHA256 = "d11fb5df9d6767a4e2fb3bf659075db8aa78fec15325b5b1853030953d561351"

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def parse(raw):
    def unique(pairs):
        value=dict(pairs)
        assert len(value)==len(pairs), "Duplicate JSON keys"
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta_bytes(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def read_bytes(path):
    path=Path(path)
    assert path.is_file() and not path.is_symlink()
    with path.open("rb") as stream:
        raw=stream.read(MAX_BYTES+1)
    assert len(raw)<=MAX_BYTES
    return raw

def relative(path):
    return str(Path(path).resolve().relative_to(ROOT))

def check_pins(pins):
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        assert isinstance(name,str) and not Path(name).is_absolute()
        path=(ROOT/name).resolve()
        assert path.is_relative_to(ROOT) and meta_bytes(read_bytes(path))==pin, name

def authenticate():
    proposal=parse(read_bytes(HERE/"proposal_manifest.json"))
    assert proposal["format"]=="SHARED33-MIDPOINT-COLD56-LAUNCH-V1"
    assert proposal["complete_source"] is False and proposal["whole_midpoint_complete"] is False
    assert proposal["target_roots"]==56 and proposal["native_game_queries"]==0
    assert proposal["proof_prefix"]==PROOF_PREFIX
    proof=proposal["proof_inputs"]
    assert len(proof)==21
    expected_own={PROOF_PREFIX+n for n in ("domains.py","dependencies.json","verify.py")}
    assert expected_own<=proof.keys()
    catalog_name=relative(HERE/"catalog.json")
    assert proposal["catalog_path"]==catalog_name and catalog_name in proof
    assert all(name.startswith("ordinary-5x5x5/") for name in set(proof)-expected_own-{catalog_name})
    check_pins(proof)
    assert proposal["launcher"]==meta_bytes(read_bytes(Path(__file__)))
    candidate=parse(read_bytes(HERE/"catalog.json"))
    assert candidate["format"]=="SHARED33-MIDPOINT-FORCED-CANDIDATES-V1"
    assert candidate["candidate_only"] is True and candidate["complete_source"] is False
    assert candidate["complete_candidate"] is True
    assert candidate["base_x"]==[1,33,63,93] and candidate["before_o6"]==[0,3,24,31,62,124]
    direct,entries=candidate["direct"],candidate["entries"]
    assert isinstance(direct,dict) and isinstance(entries,dict)
    assert not set(direct)&set(entries)
    assert len(direct)+len(entries)==56
    assert set(direct)|set(entries)=={str(i) for i in candidate["target_indices"]}
    assert len(candidate["target_indices"])==56
    assert {"direct_H7":len(direct),"finite_H7":len(entries)}==proposal["expected_root_partition"]
    return proposal

def validate_receipt(proposal):
    raw=read_bytes(HERE/"verified.json")
    report=parse(raw)
    assert report["format"]=="SHARED33-MIDPOINT-FORCED56-COLD-VERIFIED-V1"
    assert report["complete_exact_subset"] is True
    assert report["whole_midpoint_complete"] is False and report["new_opening_claimed"] is False
    assert report["root_count"]==report["forced_initial_replies_checked"]==56
    direct=proposal["expected_root_partition"]["direct_H7"]
    finite=proposal["expected_root_partition"]["finite_H7"]
    assert (report["direct_H7_roots"],report["finite_H7_roots"])==(direct,finite)
    assert report.get("finite_root_child_bindings",0)==111*finite
    assert report["actual_terminal_occurrences"]==proposal["expected_terminal_occurrences"]==direct+111*finite
    assert report["unknown"]==[]
    assert report["every_actual_terminal_freshly_checked"] is True
    assert report["all_finite_legal_children_exhausted"] is True
    assert report["no_virtual_OWIN_shortcut"] is True
    assert report["runtime_restored_after_normal_and_nested_exception"] is True
    assert report["loaded_repository_python_inputs_bound"] is True
    assert report["candidate_originals_selectors_or_validity_cache_adopted"] is False
    assert report["full_midpoint_and_composition_gates_still_required"] is True
    assert report["source_catalog"]==proposal["catalog_path"]
    assert report["proof_inputs"]==proposal["proof_inputs"]
    assert type(report["max_reply_remaining"]) is int
    assert report["max_reply_remaining"]==proposal["expected_max_reply_remaining"]==1
    plays=report["pure_continuation_fixtures"]
    assert len(plays)==2 and all(p["terminal"]=="DRAW" and p["full_board"] is True for p in plays)
    geometry=report["geometry"]
    assert geometry["classification_sha256"]==FLAGS_SHA256
    assert geometry["single_four_roots"]==56 and geometry["root_child_bindings"]==6216
    assert geometry["distinct_actual_H8_boards"]==6216 and geometry["all_post_block_H8_quiet"] is True
    geo_raw=read_bytes(HERE/"geometry.json")
    geo=parse(geo_raw)
    assert geo["format"]=="SHARED33-MIDPOINT-FORCED56-COLD-GEOMETRY-V1"
    assert geo["geometry_only"] is True and geo["complete_exact_subset"] is False
    assert geo["whole_midpoint_complete"] is False and geo["geometry"]==geometry
    expected=dict(proposal["proof_inputs"]);expected.pop(proposal["catalog_path"])
    assert geo["proof_inputs"]==expected
    check_pins(proposal["proof_inputs"])
    return raw,geo_raw,report

def exact(path,raw):
    path=Path(path)
    assert path.resolve().is_relative_to(HERE) and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert read_bytes(path)==raw
        return
    temporary=path.with_name(path.name+".pending")
    with temporary.open("wb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)

def export():
    proposal=authenticate()
    raw,geo_raw,report=validate_receipt(proposal)
    members={"catalog.json":read_bytes(HERE/"catalog.json"),
             "verified.json":raw,"geometry.json":geo_raw,
             "proposal_manifest.json":read_bytes(HERE/"proposal_manifest.json")}
    value={"format":"SHARED33-MIDPOINT-COLD56-EXACT-EXPORT-V1",
           "complete_exact_subset":True,"whole_midpoint_complete":False,
           "run_id":os.environ.get("GITHUB_RUN_ID"),"run_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
           "run_head":os.environ.get("GITHUB_SHA"),
           "files":{name:{**meta_bytes(data),"encoding":"base64","content":base64.b64encode(data).decode()}
                    for name,data in members.items()}}
    expanded=encoded(value)
    assert len(expanded)<=MAX_BYTES
    packed=gzip.compress(expanded,compresslevel=9,mtime=0)
    pin={"gzip":meta_bytes(packed),"json":meta_bytes(expanded),"file_count":len(members),
         "complete_exact_subset":True,"whole_midpoint_complete":False}
    exact(HERE/"exports/bundle.json.gz",packed)
    exact(HERE/"exports/manifest.json",encoded(pin))
    print("SHARED33_MIDPOINT_COLD56_BEGIN "+encoded(pin).decode().rstrip("\n"),flush=True)
    text=base64.b64encode(packed).decode()
    for start in range(0,len(text),4096):
        print(text[start:start+4096],flush=True)
    print("SHARED33_MIDPOINT_COLD56_END",flush=True)
    exact(HERE/"exports/log_complete.json",encoded(pin))
    return report

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("authenticate","export"))
    args=parser.parse_args()
    if args.mode=="authenticate":
        proposal=authenticate()
        for name in ("verified.json","geometry.json"):
            assert not (HERE/name).exists() and not (HERE/(name+".pending")).exists()
        print("Exact cold56 inputs authenticated; no completed receipt adopted.",flush=True)
    else:
        export()

if __name__=="__main__":
    main()
