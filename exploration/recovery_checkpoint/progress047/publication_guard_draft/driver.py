#!/usr/bin/env python3
"""Validate a complete canonical release and reviewed publication bytes in a disposable checkout."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath
import subprocess
import sys

PUBLIC = "c7c2b073bb0961c805b8a913c720519af96573ab"
PREFIX = "ordinary-5x5x5/recovered_second_1_30/"
DRAFT_PREFIX = "exploration/recovery_checkpoint/second30_canonical/publication004/"
DRAFT_PIN = {"bytes":20354,"sha256":"d4124177a4583e9e2ab0cd61631b63513c11523b3e6eaae73c17a50eb6417ca1","git_blob":"e95549e940250796d945daf4f422d03e4651d3d5"}
VALIDATOR_PIN = {"bytes":9828,"sha256":"b8da63c0492e3312400b32eacbdf1fd86f7ecac4169ddaa154922040eb8d03b1","git_blob":"fbb2e3616890c49333f325ccf05099cc1f8bf9c2"}
DRAFT_BUNDLE_PIN = {"bytes":234421,"sha256":"f1be05d4f11c6cdd1b5cd5fe26f45305da0baef099029bc2c7369d7106e3efcb","git_blob":"0359c1fa7a4f209c10a03716004f1d1e130ce001"}
PENDING = {"early33_controller","early91_controller","normal_prefix","collision_controller","early0_controller","second30","second94","inventory659"}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),ensure_ascii=False,allow_nan=False)+"\n").encode()

def read(raw):
    def unique(items):
        value=dict(items)
        assert len(value)==len(items),"Duplicate JSON keys"
        return value
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
            "git_blob":hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()}

def checked(raw,pin):
    actual=meta(raw)
    assert "bytes" in pin and "sha256" in pin
    for key in ("bytes","sha256","git_blob"):
        if key in pin:assert actual[key]==pin[key],("Input hash mismatch",key)
    return raw

def local(root,name):
    p=PurePosixPath(name)
    assert name and str(p)==name and not p.is_absolute() and ".." not in p.parts
    path=root.joinpath(*p.parts)
    assert path.resolve().is_relative_to(root) and not path.is_symlink()
    for parent in path.parents:
        if parent==root:break
        assert not parent.is_symlink()
    return path

def write_new(path,raw):
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush()
        os.fsync(stream.fileno())

def git(repo,*args):
    return subprocess.check_output(["git","-C",str(repo),*args],timeout=120)

def read_at(repo,commit,name,pin):
    assert len(commit)==40 and set(commit)<=set("0123456789abcdef")
    local(repo,name)
    assert git(repo,"rev-parse",commit+"^{commit}").decode().strip()==commit
    return checked(git(repo,"show",commit+":"+name),pin)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--research",type=Path,required=True)
    ap.add_argument("--public",type=Path,required=True)
    ap.add_argument("--spec",type=Path,required=True)
    ap.add_argument("--spec-sha256",required=True)
    ap.add_argument("--output",type=Path,required=True)
    a=ap.parse_args()
    assert sys.version_info[:2]==(3,11)
    research,public,output=a.research.resolve(),a.public.resolve(),a.output.resolve()
    assert research.is_dir() and public.is_dir() and research!=public
    assert not output.exists() and not output.is_relative_to(research) and not output.is_relative_to(public)
    assert git(public,"rev-parse","HEAD").decode().strip()==PUBLIC
    assert git(public,"status","--porcelain")==b"","Public checkout must start clean"
    spec_raw=a.spec.read_bytes()
    assert hashlib.sha256(spec_raw).hexdigest()==a.spec_sha256
    spec=read(spec_raw)
    assert spec["format"]=="SECOND30-PUBLICATION-GUARD-SPEC-V1"
    assert spec["public_base"]==PUBLIC and spec["canonical_run_conclusion"]=="success"
    assert spec["canonical_run_id"]==48957228457
    packed=read_at(research,spec["canonical_bundle_commit"],spec["canonical_bundle_path"],spec["canonical_bundle_compressed"])
    with gzip.GzipFile(fileobj=io.BytesIO(packed),mode="rb") as stream:
        raw=stream.read((96<<20)+1)
    assert len(raw)<=96<<20
    bundle=read(checked(raw,spec["canonical_bundle_raw"]))
    assert bundle["format"]=="SECOND30-CONTINUATION-TEXT-BUNDLE-V1"
    summary=bundle["summary"]
    assert summary["complete_canonical_replay"] is True and summary["gates_expected"]==39
    assert len(summary["gates_passed"])==len(set(summary["gates_passed"]))==39
    assert summary["gates_failed"]=={} and summary["error"] is None
    assert summary["omitted_changed_or_unavailable_files"]=={}
    assert summary["public_base"]==PUBLIC and summary["prior_fresh_actions_run"]==48951337010
    assert len(summary["prior_fresh_canonical_receipts_revalidated"])==31
    assert set(summary["new_gates_passed_here"])==PENDING
    assert set(summary["new_gates_scheduled_here"])==PENDING
    assert set(summary["prior_fresh_canonical_receipts_revalidated"]).isdisjoint(PENDING)
    assert set(summary["gates_passed"])==set(summary["prior_fresh_canonical_receipts_revalidated"])|PENDING
    assert summary["historical_research_receipts_adopted"] is False
    assert summary["all_39_replayed_in_this_run"] is False
    files={}
    for item in bundle["files"]:
        name=item["path"]
        assert name.startswith(PREFIX) and name not in files
        assert item["encoding"] in ("utf-8","base64")
        content=item["content"].encode() if item["encoding"]=="utf-8" else base64.b64decode(item["content"],validate=True)
        checked(content,item)
        checked(content,summary["files"][name])
        write_new(local(public,name),content)
        files[name]=meta(content)
    assert set(files)==set(summary["files"])
    release_path=PREFIX+"release.json"
    release_raw=checked(local(public,release_path).read_bytes(),spec["release"])
    release=read(release_raw)
    assert set(files)==set(release["proof_files"])|{release_path}
    for name,pin in release["proof_files"].items():
        checked(local(public,name).read_bytes(),pin)
    draft_raw=read_at(research,spec["draft_commit"],DRAFT_PREFIX+"draft_manifest.json",DRAFT_PIN)
    validator_raw=read_at(research,spec["draft_commit"],DRAFT_PREFIX+"validate_publication.py",VALIDATOR_PIN)
    draft_bundle_raw=read_at(research,spec["draft_commit"],DRAFT_PREFIX+"draft_bundle001.json",DRAFT_BUNDLE_PIN)
    draft=read(draft_raw)
    drafts=read(draft_bundle_raw)
    assert len(draft["files"])==7
    # The draft bundle's schema is checked against the exact seven-file manifest.
    assert drafts["format"]=="SECOND30-CONDITIONAL-PUBLICATION-RECOVERY-BUNDLE-V1"
    assert drafts["draft_only"] is True and drafts["canonical_replay_complete_claimed"] is False
    assert drafts["public_base"]==PUBLIC
    assert set(drafts["files"])==set(draft["files"])
    assert drafts["draft_manifest"]["content"].encode()==draft_raw
    assert drafts["validation_helper"]["content"].encode()==validator_raw
    for name,pin in draft["files"].items():
        item=drafts["files"][name]
        assert isinstance(item["content"],str) and "encoding" not in item
        content=checked(item["content"].encode(),pin)
        checked(content,item)
        assert name not in files
        path=local(public,name)
        previous=pin["previous_public_pin"]
        if previous is None:
            assert pin["new_path"] is True
            write_new(path,content)
        else:
            assert pin["new_path"] is False
            checked(path.read_bytes(),previous)
            path.write_bytes(content)
        files[name]=meta(content)
    output.mkdir(parents=True)
    validator=output/"validate_publication.py"
    draft_file=output/"draft_manifest.json"
    write_new(validator,validator_raw)
    write_new(draft_file,draft_raw)
    env=dict(os.environ)
    env.update(PYTHONNOUSERSITE="1",PYTHONDONTWRITEBYTECODE="1",PYTHONHASHSEED="0")
    env.pop("PYTHONOPTIMIZE",None)
    command=[sys.executable,"-B","-u",str(validator),"--target",str(public),
             "--draft",str(draft_file),"--expected-release-sha256",spec["release"]["sha256"]]
    result=subprocess.run(command,check=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=600,env=env)
    guard=read(result.stdout)
    assert guard["all_39_fresh_canonical_receipts_checked"] is True
    assert guard["proof_inputs_untouched_by_draft"] is True
    assert guard["ready_for_root_publication_review"] is True
    assert guard["release"]==meta(release_raw)
    for name,pin in files.items():checked(local(public,name).read_bytes(),pin)
    assert not local(public,PREFIX+"__init__.py").exists()
    record={"format":"SECOND30-PUBLICATION-GUARD-RESULT-V1","public_base":PUBLIC,
            "canonical_run_id":spec["canonical_run_id"],"spec":meta(spec_raw),"validator":VALIDATOR_PIN,
            "guard":guard,"publication_files":files,"publication_file_count":len(files),
            "all_new_canonical_and_seven_reviewed_draft_files_bound":True,
            "git_refs_changed":False,"source_gates_replayed_here":False}
    raw_result=encoded(record)
    write_new(output/"verified.json",raw_result)
    print("SECOND30_PUBLICATION_GUARD "+raw_result.decode().rstrip(),flush=True)

if __name__=="__main__":
    main()
