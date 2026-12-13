"""Authenticate frozen fanout log framing and member bytes; no certificate checks."""
import base64
import hashlib
import json
import os
from pathlib import PurePosixPath
import re
import zlib
TAG="MAIN60_FORCING_FANOUT_BUNDLE"
RUN=49033182951
HEAD="65c3b3f51ff6d101e1ced6532d15b6993b129ddb"
SOURCE="exploration/recovered_second_frontier001/winning_attack/main60_forcing_fanout001"
NEEDED={"targets.json","materialized/candidate.json","materialized/missing.json",
        "materialized/report.json","materialized/inputs.json"}
ROOT_FILES={"bootstrap.json","preflight.json","targets.json","all_zero_fours.json",
            "reconstruction.json","preparation_manifest.json"}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        value=dict(pairs);assert len(value)==len(pairs),"Duplicate JSON key";return value
    def bad(value):raise ValueError("Nonfinite JSON")
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(raw):return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
def pin(value):return {k:value[k] for k in ("bytes","sha256")}
def checked(raw,value,limit):
    assert type(value["bytes"]) is int and 0<=value["bytes"]<=limit
    assert isinstance(value["sha256"],str) and re.fullmatch("[0-9a-f]{64}",value["sha256"])
    assert meta(raw)==pin(value),"Byte/hash mismatch"
    return raw
def b64(text):
    assert isinstance(text,str) and len(text)%4==0
    raw=base64.b64decode(text,validate=True)
    assert base64.b64encode(raw).decode()==text,"Noncanonical base64"
    return raw

def raw_bundle(packed,header):
    checked(packed,header["gzip"],8<<20)
    size=header["json"]["bytes"];assert type(size) is int and 0<size<=136<<20
    dec=zlib.decompressobj(31)
    raw=dec.decompress(packed,size+1)
    assert len(raw)<=size and dec.eof and not dec.unused_data and not dec.unconsumed_tail,"Bounded single gzip"
    return checked(raw,header["json"],136<<20)

def member_name(name):
    assert isinstance(name,str) and name and "\\" not in name
    assert not any(ord(c)<32 or ord(c)==127 for c in name)
    path=PurePosixPath(name)
    assert not path.is_absolute() and str(path)==name and all(p not in (".","..") for p in path.parts)
    assert name in ROOT_FILES or name.startswith(("materialized/","preserved45/")) or (
        name.startswith("diagnostics/") and name.endswith(".log.tail"))

def header_check(h,batch):
    assert h["format"]=="MAIN60-FORCING-FANOUT-LOG-V1"
    assert h["candidate_only"] is True and h["complete_source"] is False
    assert type(h["batch"]) is int and h["batch"]==batch
    for name,limit in (("gzip",8<<20),("json",136<<20)):
        p=h[name];assert type(p["bytes"]) is int and 0<p["bytes"]<=limit
        assert isinstance(p["sha256"],str) and re.fullmatch("[0-9a-f]{64}",p["sha256"])
    assert type(h["members"]) is int and 0<=h["members"]<=4096
    assert type(h["chunks"]) is int and 1<=h["chunks"]<=4096
    assert type(h["cold_checked_roots"]) is int and 0<=h["cold_checked_roots"]<=128
    assert type(h["complete_exact_subset"]) is bool

def decode(log_raw,batch,authority_raw,folder):
    assert len(log_raw)<=16<<20
    text=log_raw.decode("utf-8")
    active=first_header=accepted_packed=selected=export_meta=None
    attempts=[];members=None;accepted_header=None
    authority=read(authority_raw)
    fixed={n:pin(p) for n,p in authority["files"].items()}
    fixed[SOURCE+"/authority.json"]=meta(authority_raw)
    assert len(fixed)==219
    def partial(reason,line):
        nonlocal active
        attempts.append({"complete":False,"reason":reason,"begin_line":active["line"],
                         "last_line":line,"chunks_received":len(active["parts"])})
        active=None
    for number,original in enumerate(text.splitlines()):
        line=re.sub(r"^\ufeff(?=\d{4}-\d{2}-\d{2}T)","",original)
        line=re.sub(r"^\d{4}-\d{2}-\d{2}T\S+\s","",line).strip(" \t")
        if line.startswith(TAG+"_BEGIN "):
            if active is not None:partial("restarted_before_END",number)
            h=read(line[len(TAG+"_BEGIN "):]);header_check(h,batch)
            if first_header is None:first_header=h
            else:assert h==first_header,"Contradictory headers"
            active={"header":h,"parts":[],"line":number};continue
        if line.startswith(TAG+"_CHUNK "):
            assert active is not None,"Orphan chunk"
            body=line[len(TAG+"_CHUNK "):];ordinal,part=body.split(" ",1)
            n=len(active["parts"]);assert ordinal==str(n) and n<active["header"]["chunks"]
            assert 0<len(part)<=4096 and len(part)%4==0 and re.fullmatch(r"[A-Za-z0-9+/]+={0,2}",part)
            if n<active["header"]["chunks"]-1:assert len(part)==4096 and "=" not in part
            active["parts"].append(part);continue
        if line.startswith(TAG+"_END"):
            assert active is not None and line==TAG+"_END "+active["header"]["gzip"]["sha256"]
            h=active["header"];assert len(active["parts"])==h["chunks"]
            packed=b64("".join(active["parts"]));checked(packed,h["gzip"],8<<20)
            if accepted_packed is not None:
                assert packed==accepted_packed and h==accepted_header,"Contradictory repeats"
            else:
                raw=raw_bundle(packed,h);value=read(raw);assert encoded(value)==raw
                assert value["format"]=="MAIN60-FORCING-FANOUT-EXPORT-V1"
                assert value["candidate_only"] is True and value["complete_source"] is False
                assert value["whole_main60_complete"] is False and value["native_game_queries"]==0
                assert value["batch"]==batch and str(value["source_run"])==str(RUN)
                assert str(value["source_attempt"])=="1" and value["source_head"]==HEAD
                expected=SOURCE+"/runs/actions-"+str(RUN)+"-1/batch-"+str(batch).zfill(2)
                assert value["output"]==expected and value["authority"]==meta(authority_raw)
                assert value["inputs"]==fixed
                assert isinstance(value["files"],dict) and len(value["files"])==h["members"]
                selected={};members={};total=0
                for name,entry in value["files"].items():
                    member_name(name);assert entry["encoding"]=="base64"
                    data=checked(b64(entry["content"]),entry,32<<20)
                    total+=len(data);assert total<=96<<20
                    members[name]=meta(data)
                    if name in NEEDED:selected[name]=read(data)
                    del data
                assert NEEDED<=set(selected)
                assert len(value["cold_checked_indices"])==h["cold_checked_roots"]
                assert value["complete_exact_subset"]==h["complete_exact_subset"]
                assert value["preparation_error"]==h["preparation_error"]
                assert value["candidate_validation_error"]==h["candidate_validation_error"]
                export_meta={"source_output":expected,"expanded_bytes":total,
                    "producer_preparation_valid":value["preparation_valid"],
                    "producer_preparation_error":value["preparation_error"],
                    "producer_candidate_validation_error":value["candidate_validation_error"],
                    "producer_cold_checked_indices_unvalidated":value["cold_checked_indices"],
                    "producer_complete_exact_subset_unvalidated":value["complete_exact_subset"]}
                assert export_meta["producer_preparation_valid"] is True
                assert export_meta["producer_preparation_error"] is None
                assert export_meta["producer_candidate_validation_error"] is None
                accepted_packed=packed;accepted_header=h
                with (folder/"source_bundle.json.gz").open("xb") as f:
                    assert f.write(packed)==len(packed);f.flush();os.fsync(f.fileno())
                del raw,value
            attempts.append({"complete":True,"begin_line":active["line"],"end_line":number,
                             "chunks_received":len(active["parts"])})
            active=None;continue
        if line.startswith(TAG+"_"):raise AssertionError("Malformed protocol")
        if active is not None and line:partial("diagnostic_boundary",number)
    if active is not None:partial("log_ended_before_END",len(text.splitlines()))
    assert accepted_packed is not None,"No complete authenticated envelope"
    evidence={"format":"MAIN60-FANOUT-OBSERVER-BATCH-TRANSPORT-V1","batch":batch,
              "source_log":meta(log_raw),"header":accepted_header,"members":members,
              "envelope_attempts":attempts,"complete_envelopes":sum(x["complete"] for x in attempts),
              "all_complete_envelopes_identical":True,**export_meta,
              "certificate_or_policy_validity_adopted":False}
    return selected,evidence
