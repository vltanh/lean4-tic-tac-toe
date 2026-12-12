#!/usr/bin/env python3
"""Assemble exact midpoint candidates, then export only a fresh full-source receipt."""
if not __debug__:
    raise RuntimeError("Assertions required")
from array import array
import argparse
import base64
import gzip
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import sys

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
PROOF = HERE.parent/"source_proof"
AUTHORITY = HERE/"inputs.json"
TOTAL = 246905
QUIET = (218,335,3689,11219,24599,47885,62236,81927,154757,199084)
ROLES = {"forcing","table","coverage","classification","quiet_tail","quiet_tasks","quiet"}
FLAG_SHA = "d11fb5df9d6767a4e2fb3bf659075db8aa78fec15325b5b1853030953d561351"
sys.dont_write_bytecode = True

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
    h,size = hashlib.sha256(),0
    with Path(path).open("rb") as stream:
        for part in iter(lambda:stream.read(1<<20),b""):
            h.update(part);size += len(part)
    return {"bytes":size,"sha256":h.hexdigest()}

def checked_path(name):
    assert isinstance(name,str)
    pure = PurePosixPath(name)
    assert not pure.is_absolute() and pure.as_posix() == name
    assert ".." not in pure.parts and name
    path = ROOT/name
    assert path.resolve() == path and path.is_file() and not path.is_symlink()
    return path

def byte_pin(value):
    return {key:value[key] for key in ("bytes","sha256")}

def authenticate(expected):
    assert isinstance(expected,str) and len(expected) == 64
    assert set(expected) <= set("0123456789abcdef")
    assert meta(AUTHORITY)["sha256"] == expected
    config = read(AUTHORITY)
    assert config["format"] == "MIDPOINT-FULL-ASSEMBLY-INPUTS-V1"
    assert config["candidate_only"] is True and config["complete_source"] is False
    assert config["ordinary_empty_board_solved"] is False
    assert config["assembly"] == meta(__file__)
    assert set(config["candidates"]) == ROLES
    assert len(config["frozen_proof_inputs"]) == 23
    for name,pin in config["frozen_proof_inputs"].items():
        assert meta(checked_path(name)) == pin, name
    for role,pin in config["candidates"].items():
        assert set(pin) == {"path","bytes","sha256"}
        assert meta(checked_path(pin["path"])) == byte_pin(pin), role
    return config

def proof(config):
    sys.path.insert(0,str(PROOF))
    import source as s
    assert s.code_inputs() == config["frozen_proof_inputs"]
    assert sorted(s.BASE) == [1,33,63,93] and sorted(s.BEFORE) == [0,3,24,31,62,124]
    assert s.d.TOTAL == s.d.NONWINNING == TOTAL
    return s

def output_path(raw):
    out = Path(raw).resolve()
    assert out.is_relative_to(HERE/"runs") and out != HERE/"runs"
    assert out == Path(raw).absolute(), "Noncanonical output path"
    return out

def put(path,raw):
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw) == len(raw)
        stream.flush();os.fsync(stream.fileno())

def catalog(value,format_name,indices,s):
    assert isinstance(value,dict)
    keys = {"format","candidate_only","complete_source","base_x","before_o6",
            "target_indices","direct","entries","complete_candidate"}
    if format_name == "SHARED33-MIDPOINT-QUIET-CANDIDATES-V1":
        keys.add("tasks_sha256")
    assert set(value) == keys
    assert value["format"] == format_name
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert value["complete_candidate"] is True
    assert value["base_x"] == sorted(s.BASE) and value["before_o6"] == sorted(s.BEFORE)
    assert value["target_indices"] == list(indices)
    direct,entries = value["direct"],value["entries"]
    assert isinstance(direct,dict) and isinstance(entries,dict)
    assert not set(direct)&set(entries)
    assert set(direct)|set(entries) == {str(i) for i in indices}
    for key,entry in direct.items():
        assert isinstance(entry,list) and len(entry) == 2
        q,cert = entry
        x = s.d.decode(int(key))
        assert type(q) is int and q in s.BOARD-x-s.BEFORE
        forced = s.d.holes(x,s.BEFORE)
        assert len(forced) <= 1 and (not forced or forced == {q})
        s.flat(cert)
    return direct,entries

def prepare(config,out):
    assert not out.exists(), "A fresh assembly destination is required"
    s = proof(config)
    paths = {role:checked_path(pin["path"]) for role,pin in config["candidates"].items()}
    flags = s.d.flags()
    assert hashlib.sha256(flags).hexdigest() == FLAG_SHA
    assert paths["classification"].read_bytes() == flags
    assert tuple(flags.count(k) for k in range(4)) == (246849,0,56,0)
    table = read(paths["table"])
    assert table["format"] == "SHARED33-MIDPOINT-RECONSTRUCTED-CANDIDATES-V1"
    assert table["candidate_only"] is True and table["complete_source"] is False
    assert table["frame"] == s.d.frame()
    rows = [s.normalize_row(row) for row in table["supports"]]
    assert len(rows) == table["retained_rows"] == 7890
    tokens = s.binary(paths["coverage"])
    assert set(tokens)-{0} == set(range(1,len(rows)+1))
    assert sum(bool(token) for token in tokens) == table["covered_candidates"] == 246851
    four_indices = tuple(i for i,flag in enumerate(flags) if flag == 2)
    quiet_gaps = tuple(i for i,flag in enumerate(flags) if flag == 0 and not tokens[i])
    four_gaps = tuple(i for i,flag in enumerate(flags) if flag == 2 and not tokens[i])
    assert quiet_gaps == QUIET and len(four_gaps) == 44
    tail = read(paths["quiet_tail"])
    assert tail["quiet_gap_indices"] == list(QUIET)
    assert tail["uncovered_four_indices"] == list(four_gaps)
    assert tail["quiet_gap_count"] == 10 and tail["complete_source"] is False
    assert len(tail["tasks"]) == 10
    for item,index in zip(tail["tasks"],QUIET):
        assert item == {"index":index,"x7":sorted(s.d.decode(index)),
                        "before_o6":sorted(s.BEFORE),"kind":"quiet"}

    forced = read(paths["forcing"])
    direct_forced,finite_forced = catalog(
        forced,"SHARED33-MIDPOINT-FORCED-CANDIDATES-V1",four_indices,s)
    assert len(direct_forced) == 12 and len(finite_forced) == 44
    assert set(finite_forced) == {str(i) for i in four_gaps}
    assert all(tokens[int(key)] for key in direct_forced)
    # Direct forcing catalog entries are not substituted for original selectors.
    # Every selected original is checked at every actual board by the full gate.
    tasks = read(paths["quiet_tasks"])
    assert tasks["format"] == "SHARED33-MIDPOINT-QUIET-TASKS-V1"
    assert tasks["candidate_only"] is True and tasks["complete_source"] is False
    assert tasks["base_x"] == sorted(s.BASE) and tasks["before_o6"] == sorted(s.BEFORE)
    assert tasks["remaining_quiet_count"] == 10
    assert tasks["classification_sha256"] == FLAG_SHA
    assert tasks["targets"] == [
        {"index":i,"x7":sorted(s.d.decode(i)),"before_o6":sorted(s.BEFORE)} for i in QUIET]
    quiet = read(paths["quiet"])
    direct_quiet,finite_quiet = catalog(
        quiet,"SHARED33-MIDPOINT-QUIET-CANDIDATES-V1",QUIET,s)
    assert quiet["tasks_sha256"] == meta(paths["quiet_tasks"])["sha256"]
    assert not set(finite_forced)&set(finite_quiet)
    entries = {**finite_forced,**finite_quiet}
    for key in sorted(direct_quiet,key=int):
        index = int(key);q,cert = direct_quiet[key]
        assert tokens[index] == 0 and flags[index] == 0
        row = s.normalize_row([sorted(s.BEFORE|{q}),cert[0],cert[1]])
        rows.append(row);tokens[index] = len(rows)
    _,maximum = s.validate_late(entries,tokens,flags)
    assert maximum == 1
    assert all(len(entry["node"]["book"]) == 111 and
               all(not isinstance(child[1],dict) for child in entry["node"]["book"].values())
               for entry in entries.values())
    assert {i for i,t in enumerate(tokens) if not t} == {int(k) for k in entries}
    direct_count = sum(bool(t) for t in tokens)
    assert direct_count == 246851+len(direct_quiet)
    assert len(entries) == 44+len(finite_quiet)
    assert direct_count+len(entries) == TOTAL
    assert all(bool(token)+int(str(i) in entries) == 1 for i,token in enumerate(tokens))
    # Rehash all inputs immediately before writing any assembly output.
    assert all(meta(paths[role]) == byte_pin(pin) for role,pin in config["candidates"].items())
    assert s.code_inputs() == config["frozen_proof_inputs"]
    report = {"format":"MIDPOINT-FULL-ASSEMBLY-CANDIDATE-V1",
        "candidate_only":True,"complete_source":False,"ordinary_empty_board_solved":False,
        "raw_positions":TOTAL,"nonwinning_positions":TOTAL,
        "direct_positions":direct_count,"finite_positions":len(entries),
        "input_original_rows":7890,"assembled_rows_before_normalization":len(rows),
        "forcing_finite_roots":44,"quiet_direct_roots":len(direct_quiet),
        "quiet_finite_roots":len(finite_quiet),"quiet_target_indices":list(QUIET),
        "finite_root_indices":sorted(map(int,entries)),
        "finite_H8_bindings":111*len(entries),"maximum_remaining":maximum,
        "exact_disjoint_domain_partition":True,
        "all_certificate_validity_still_requires_fresh_full_source_gate":True,
        "candidate_inputs":config["candidates"],
        "frozen_proof_inputs":config["frozen_proof_inputs"],
        "input_authority":meta(AUTHORITY)}
    out.mkdir(parents=True,exist_ok=False)
    serial = array("I",tokens)
    if sys.byteorder != "little":
        serial.byteswap()
    put(out/"table.json",encoded({"frame":s.d.frame(),"supports":rows}))
    put(out/"coverage.bin",serial.tobytes())
    put(out/"late.json",encoded({"entries":dict(sorted(entries.items(),key=lambda x:int(x[0])))}))
    put(out/"assembly_report.json",encoded(report))
    put(out/"input_authority.json",AUTHORITY.read_bytes())
    print(encoded(report).decode(),end="",flush=True)

def validate(config,out):
    s = proof(config)
    assert out.is_dir() and (out/"complete/verified.json").is_file()
    assert (out/"input_authority.json").read_bytes() == AUTHORITY.read_bytes()
    assembled = read(out/"assembly_report.json")
    assert assembled["format"] == "MIDPOINT-FULL-ASSEMBLY-CANDIDATE-V1"
    assert assembled["candidate_only"] is True and assembled["complete_source"] is False
    assert assembled["input_authority"] == meta(AUTHORITY)
    assert assembled["candidate_inputs"] == config["candidates"]
    assert assembled["frozen_proof_inputs"] == config["frozen_proof_inputs"]
    report = s.completed_receipt(out/"complete")
    assert report["source_only_no_whole_opening_claim"] is True
    assert report["classification_sha256"] == FLAG_SHA
    assert report["quiet_positions"] == 246849 and report["current_four_positions"] == 56
    assert report["direct_positions"] == assembled["direct_positions"]
    assert report["finite_positions"] == assembled["finite_positions"]
    assert report["max_reply_remaining"] == 1
    finite = report["finite_positions"]
    assert report["finite_tree_counts"] == {
        "bindings_to_O8":111*finite,"nodes_after_O7":finite,"pure_O8":111*finite}
    native = report["native"]
    assert native["complete_matching_binding_gate"] is True and native["geometry_only"] is False
    assert native["fresh_actual_matchings"] == report["direct_positions"]
    assert native["used_originals"] == report["local_originals"]
    assert native["forced_replies_checked"] == 56
    assert len(report["full_board_plays"]) == 2
    assert all(play["result"] == "DRAW" for play in report["full_board_plays"])
    expected = dict(config["frozen_proof_inputs"])
    for name in ("source.json","source.coverage","late.json"):
        path = out/"complete"/name
        expected[str(path.relative_to(ROOT))] = meta(path)
    assert len(expected) == 26 and report["proof_inputs"] == dict(sorted(expected.items()))
    candidate_pins = {
        str((out/name).relative_to(ROOT)):meta(out/name)
        for name in ("table.json","coverage.bin","late.json")}
    provenance = read(out/"complete/provenance.json")
    assert provenance["candidate_only"] is True and provenance["complete_source"] is False
    assert provenance["candidate_input_pins"] == candidate_pins
    assert provenance["direct_positions"] == report["direct_positions"]
    assert provenance["finite_positions"] == finite
    assert provenance["retained_originals"] == report["local_originals"]
    assert s.input_pins(out/"complete") == report["proof_inputs"]
    release = {"format":"MIDPOINT-FULL-SOURCE-RELEASE-V1","complete_source":True,
        "scope":"Exactly the246905 midpoint H7 positions in the fixed frame.",
        "ordinary_empty_board_solved":False,"full_first_move_class_closed":False,
        "new_concrete_lean_instance":False,"source_only_no_whole_opening_claim":True,
        "base_x":sorted(s.BASE),"before_o6":sorted(s.BEFORE),
        "raw_positions":TOTAL,"nonwinning_positions":TOTAL,
        "direct_positions":report["direct_positions"],"finite_positions":finite,
        "finite_H8_bindings":111*finite,"local_originals":report["local_originals"],
        "fresh_full_source_replay":True,"no_discovery_validity_adopted":True,
        "source_checkpoint":os.environ.get("GITHUB_SHA"),
        "source_run":os.environ.get("GITHUB_RUN_ID"),
        "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "proof_inputs":{**report["proof_inputs"],
            str((out/"complete/verified.json").relative_to(ROOT)):meta(out/"complete/verified.json")},
        "assembly_report":meta(out/"assembly_report.json"),
        "input_authority":meta(out/"input_authority.json")}
    destination = out/"release.json"
    raw = encoded(release)
    if destination.exists():
        assert destination.read_bytes() == raw
    else:
        put(destination,raw)
    return release

def export(config,out):
    release = validate(config,out)
    names = ["table.json","coverage.bin","late.json","assembly_report.json",
             "input_authority.json","release.json"]+[
        "complete/"+name for name in
        ("source.json","source.coverage","late.json","provenance.json","verified.json")]
    files,total = {},0
    for name in names:
        path = out/name
        assert path.is_file() and not path.is_symlink()
        raw = path.read_bytes();total += len(raw)
        assert len(raw) <= 16<<20 and total <= 32<<20
        files[name] = {**meta(path),"encoding":"base64","content":base64.b64encode(raw).decode()}
    payload = {"format":"MIDPOINT-FULL-SOURCE-EXPORT-V1","complete_source":True,
        "ordinary_empty_board_solved":False,"source_only_no_whole_opening_claim":True,
        "output":str(out.relative_to(ROOT)),"source_checkpoint":os.environ.get("GITHUB_SHA"),
        "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "files":files,"expanded_member_bytes":total}
    raw = encoded(payload);packed = gzip.compress(raw,compresslevel=9,mtime=0)
    def raw_meta(value):
        return {"bytes":len(value),"sha256":hashlib.sha256(value).hexdigest()}
    header = {"gzip":raw_meta(packed),"json":raw_meta(raw),"file_count":len(files),
        "expanded_member_bytes":total,"complete_source":True,"ordinary_empty_board_solved":False}
    folder = out/"exports";folder.mkdir(exist_ok=True)
    for name,value in (("bundle.json.gz",packed),("manifest.json",encoded(header))):
        path = folder/name
        if path.exists():
            assert path.read_bytes() == value
        else:
            put(path,value)
    print("MIDPOINT_FULL_SOURCE_BEGIN "+encoded(header).decode().strip(),flush=True)
    text = base64.b64encode(packed).decode()
    for pos in range(0,len(text),4096):
        print(text[pos:pos+4096],flush=True)
    print("MIDPOINT_FULL_SOURCE_END",flush=True)
    marker = folder/"log_complete.json"
    if not marker.exists():
        put(marker,encoded(header))

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=("authenticate","prepare","validate","export"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",required=True)
    args = parser.parse_args()
    config = authenticate(args.authority_sha256)
    out = output_path(args.output)
    if args.mode == "authenticate":
        proof(config)
        print("Exact assembly candidates and23 frozen proof inputs authenticated.",flush=True)
    elif args.mode == "prepare":
        prepare(config,out)
    elif args.mode == "validate":
        print(encoded(validate(config,out)).decode(),end="",flush=True)
    else:
        export(config,out)

if __name__ == "__main__":
    main()
