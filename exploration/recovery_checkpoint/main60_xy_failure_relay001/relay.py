#!/usr/bin/env python3
"""Relay exact failed XY artifact metadata and a final untouched export; execute no source code."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import io
import re
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import sys
import tempfile
import urllib.parse
import urllib.request
import zipfile

REPO = "vltanh/lean4-tic-tac-toe"
API = "https://api.github.com/repos/" + REPO
RUN = 49012155102
HEAD = "516834451056c011452d2bcf6402ddc59f122d4f"
PROFILES = {"xy": {
    "job":150753762903,"artifact":16634810103,
    "artifact_name":"main60-xy-enrichment001-49012155102-1",
    "zip_bytes":52742635,
    "zip_sha256":"03d488092acf507050e865f328b766187ee7023a553341a5200f324943afa9e8"}}
SOURCE_OUTPUT = "exploration/recovered_second_frontier001/adversarial/main60_xy_enrichment001/runs/actions-49012155102-1"
PRODUCER_DRIVER = "9f7e7c2ee09581065154022b02ae368043604fb5"
PART_MAX = 393216
TRANSPORT_DONOR = "0fd5e5901e10005c2195506ab88d45f295f2c672"

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False,
                       allow_nan=False) + "\n").encode("utf-8")

def read_json(raw):
    def unique(pairs):
        result = dict(pairs)
        assert len(result) == len(pairs), "Duplicate JSON key"
        return result
    def bad(value):
        raise ValueError("Non-finite JSON number")
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)

def meta(raw):
    return {"bytes": len(raw), "sha256": hashlib.sha256(raw).hexdigest(),
            "git_blob": hashlib.sha1(b"blob " + str(len(raw)).encode() + b"\0" + raw).hexdigest()}

def checked(raw, pin):
    value = meta(raw)
    assert "bytes" in pin and "sha256" in pin, "Missing content pin"
    for key in ("bytes", "sha256", "git_blob"):
        if key in pin:
            assert value[key] == pin[key], "Content hash mismatch"
    return raw

def safe_name(name):
    p = PurePosixPath(name)
    assert name and str(p) == name and not p.is_absolute() and ".." not in p.parts
    return name


class HTTPSRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        parsed = urllib.parse.urlsplit(newurl)
        assert parsed.scheme == "https" and parsed.hostname and parsed.username is None
        assert parsed.password is None and parsed.port in (None, 443), "Unsafe redirect"
        result = super().redirect_request(req, fp, code, msg, headers, newurl)
        if result is not None:
            # The token is an unredirected header; strip defensively as well.
            result.remove_header("Authorization")
        return result

def request(url, token):
    assert url.startswith(API + "/"), "Unexpected API origin"
    req = urllib.request.Request(url, headers={
        "Accept": "application/vnd.github+json",
        "X-GitHub-Api-Version": "2022-11-28",
        "User-Agent": "fivecube-readonly-artifact-relay"})
    req.add_unredirected_header("Authorization", "Bearer " + token)
    return req

def api_json(opener, url, token):
    with opener.open(request(url, token), timeout=60) as response:
        raw = response.read((8 << 20) + 1)
    assert len(raw) <= 8 << 20, "Oversized API response"
    return read_json(raw)


def authorities(opener, token, profile):
    p = PROFILES[profile]
    run = api_json(opener, API + "/actions/runs/" + str(RUN), token)
    assert run["id"] == RUN and run["head_sha"] == HEAD and run["run_attempt"] == 1
    assert run["status"] == "completed" and run["conclusion"] == "failure"
    assert run["repository"]["full_name"] == REPO
    job = api_json(opener, API + "/actions/jobs/" + str(p["job"]), token)
    assert job["id"] == p["job"] and job["run_id"] == RUN
    assert job["name"] == "bounded"
    assert job["status"] == "completed" and job["conclusion"] == "failure"
    if "head_sha" in job:
        assert job["head_sha"] == HEAD
    artifact = api_json(opener, API + "/actions/artifacts/" + str(p["artifact"]), token)
    assert artifact["id"] == p["artifact"] and artifact["name"] == p["artifact_name"]
    assert artifact["size_in_bytes"] == p["zip_bytes"] and artifact["expired"] is False
    assert artifact["digest"] == "sha256:" + p["zip_sha256"]
    assert artifact["workflow_run"]["id"] == RUN and artifact["workflow_run"]["head_sha"] == HEAD
    url = API + "/actions/artifacts/" + str(p["artifact"]) + "/zip"
    assert artifact["archive_download_url"] == url
    return url

def download(opener, token, url, path, profile):
    p = PROFILES[profile]
    h = hashlib.sha256()
    count = 0
    with opener.open(request(url, token), timeout=60) as response, path.open("xb") as stream:
        while True:
            chunk = response.read(1 << 20)
            if not chunk:
                break
            count += len(chunk)
            assert count <= p["zip_bytes"], "Artifact exceeds pinned size"
            h.update(chunk)
            stream.write(chunk)
    assert count == p["zip_bytes"] and h.hexdigest() == p["zip_sha256"], "Wrong artifact ZIP"

def member(archive,info,limit,retain=True):
    assert not info.is_dir() and not info.flag_bits & 1
    assert info.file_size <= limit
    h=hashlib.sha256();g=hashlib.sha1(b"blob "+str(info.file_size).encode()+b"\0")
    n=0;parts=[]
    with archive.open(info) as stream:
        while True:
            raw=stream.read(1<<20)
            if not raw:break
            n+=len(raw);assert n<=limit
            h.update(raw);g.update(raw)
            if retain:parts.append(raw)
    assert n==info.file_size
    pin={"bytes":n,"sha256":h.hexdigest(),"git_blob":g.hexdigest()}
    return (b"".join(parts) if retain else None),pin

def directory(archive):
    entries=archive.infolist();assert 0<len(entries)<=8192
    names=[safe_name(i.filename.rstrip("/")) for i in entries]
    assert len(names)==len(set(names))
    assert sum(i.file_size for i in entries)<=512<<20
    assert all(not i.flag_bits & 1 and (i.external_attr>>16)&0o170000!=0o120000 for i in entries)
    return {i.filename:i for i in entries if not i.is_dir()}

def record(raw):
    return {**meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}

def read_bundle(archive,infos,manifest_name):
    manifest_raw,_=member(archive,infos[manifest_name],16384)
    header=read_json(manifest_raw)
    assert header["format"]=="MAIN60-XY-LOG-ENVELOPE-V1"
    assert header["candidate_only"] is True and header["complete_source"] is False
    packed_name=manifest_name.removesuffix("manifest.json")+"bundle.json.gz"
    packed,_=member(archive,infos[packed_name],32<<20)
    checked(packed,header["gzip"])
    assert packed_name.split("/")[-2]==header["gzip"]["sha256"]
    with gzip.GzipFile(fileobj=io.BytesIO(packed),mode="rb") as stream:
        raw=stream.read((64<<20)+1)
        assert len(raw)<=64<<20 and not stream.read(1)
    checked(raw,header["json"])
    value=read_json(raw)
    assert value["format"]=="MAIN60-XY-EXPORT-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert value["source_head"]==HEAD and str(value["source_run"])==str(RUN)
    assert str(value["source_attempt"])=="1" and value["output"]==SOURCE_OUTPUT
    assert value["native_queries"]==0 and value["source_or_opening_completion_claim"] is False
    assert value["all_partial_new_journals_included"] is True
    assert isinstance(value["inputs"],dict) and len(value["inputs"])==92
    assert len(value["files"])==header["members"]
    basic=("preparation.json","seed.json","geometry.json","census.json","run_plan.json",
           "run_result.json","progress.json","last_pass.json","latest.json","work/inputs.json",
           "work/positive.jsonl","work/events.jsonl")
    required={n for n in basic if n in infos}
    required|={n for n in infos if re.fullmatch(r"phase[^/]+/report\.json",n)}
    required|={n for n in infos if n.startswith("work/") and ".torn." in n and n.count("/")==1}
    assert required<=set(value["files"])
    decoded_total=0
    for name,item in value["files"].items():
        safe_name(name);assert item["encoding"]=="base64"
        assert type(item["bytes"]) is int and 0<=item["bytes"]<=16<<20
        payload=base64.b64decode(item["content"],validate=True)
        checked(payload,item);decoded_total+=len(payload);assert decoded_total<=48<<20
        if name.startswith("logs/") and name.endswith(".tail"):
            original=name[5:-5];assert "/" not in original and original in infos
            whole,_=member(archive,infos[original],16<<20)
            assert payload==whole[-65536:]
        else:
            assert name in infos
            _,pin=member(archive,infos[name],32<<20,False)
            assert item["bytes"]==pin["bytes"] and item["sha256"]==pin["sha256"]
    selected={"zip_member":packed_name,"manifest_member":manifest_name,
              "gzip":meta(packed),"json":meta(raw),"members":header["members"],
              "source_payload_format":value["format"],
              "partial_status_preserved":True,"candidate_or_source_validity_inferred":False}
    return selected,packed

def inspect(path):
    p=PROFILES["xy"];files={};metadata={};logs={};exports=[];matches=[];errors=[];artifact_pins={}
    with zipfile.ZipFile(path) as archive:
        infos=directory(archive)
        assert "run_result.json" in infos
        listing={n:{"uncompressed_bytes":i.file_size,"compressed_bytes":i.compress_size}
                 for n,i in sorted(infos.items())}
        small={"run_result.json","preparation.json","seed.json","geometry.json","latest.json",
               "progress.json","last_pass.json","run_plan.json"}
        small|={n for n in infos if re.fullmatch(r"phase[^/]+/report\.json",n)}
        small|={n for n in infos if re.fullmatch(r"check[^/]+/(report|manifest)\.json",n)}
        small|={n for n in infos if re.fullmatch(r"exports/[0-9a-f]{64}/manifest\.json",n)}
        total=0
        for name in sorted(small&set(infos)):
            raw,pin=member(archive,infos[name],1<<20);total+=len(raw);assert total<=4<<20
            files[name]=record(raw);metadata[name]=pin
        result=read_json(base64.b64decode(files["run_result.json"]["content"],validate=True))
        assert result["format"]=="MAIN60-XY-RUN-RESULT-V1"
        assert result["candidate_only"] is True and result["complete_source"] is False
        for name in sorted(n for n in infos if "/" not in n and n.endswith(".log")):
            raw,pin=member(archive,infos[name],16<<20);tail=raw[-65536:]
            files["logs/"+name+".tail"]=record(tail)
            logs[name]={"full":pin,"tail":meta(tail),"truncated":len(raw)>len(tail)}
        for name in ("work/positive.jsonl","work/events.jsonl","census.json"):
            if name in infos:
                raw,pin=member(archive,infos[name],32<<20)
                value={"pin":pin}
                if name.endswith(".jsonl"):
                    end=len(raw) if not raw or raw.endswith(b"\n") else raw.rfind(b"\n")+1
                    value.update(complete_records=raw[:end].count(b"\n"),torn_final_bytes=len(raw)-end)
                metadata[name]=value
        for name in sorted(n for n in infos if re.fullmatch(r"exports/[0-9a-f]{64}/manifest\.json",n)):
            try:
                packed_name=name.removesuffix("manifest.json")+"bundle.json.gz"
                _,pin=member(archive,infos[packed_name],32<<20,False)
                assert packed_name.split("/")[-2]==pin["sha256"]
                artifact_pins[pin["sha256"]]=pin
                selected,packed=read_bundle(archive,infos,name)
                matches.append((selected,packed));exports.append(selected)
            except Exception as exc:
                errors.append({"manifest":name,"error_type":type(exc).__name__})
        unique={v[0]["gzip"]["sha256"]:v for v in matches}
        assert len(matches)==len(unique)
        selected,packed=(next(iter(unique.values())) if len(unique)==1 else (None,None))
        count=0 if packed is None else max(16,(len(packed)+PART_MAX-1)//PART_MAX)
        assert count<=128
        summary={"format":"MAIN60-XY-FAILURE-ARTIFACT-OBSERVATION-V1","repository":REPO,
            "source_run":RUN,"source_head":HEAD,"source_attempt":1,"source_job":p["job"],
            "source_conclusion":"failure","artifact":{"id":p["artifact"],"name":p["artifact_name"],
                "bytes":p["zip_bytes"],"sha256":p["zip_sha256"]},
            "candidate_only":True,"complete_source":False,"whole_zip_authenticated":True,
            "candidate_or_proof_code_executed":False,"failure_cause_inferred":False,
            "producer_driver":PRODUCER_DRIVER,"directory":listing,"metadata":metadata,"files":files,
            "logs":logs,"run_result":result,"available_matching_exports":exports,
            "export_validation_errors":errors,"artifact_export_pins":artifact_pins,"selected_export":selected,
            "relay_ready":packed is not None,"parts":count,
            "new_partial_journals_remain_unproved":True}
        assert len(encoded(summary))<=8<<20
        return summary,packed

def original_log(opener,token,folder,artifact_pins):
    """Fetch original stdout separately; never label an artifact reconstruction as stdout."""
    url=API+"/actions/jobs/"+str(PROFILES["xy"]["job"])+"/logs"
    raw_path=folder/"original_job.log"
    h=hashlib.sha256();size=0
    with opener.open(request(url,token),timeout=60) as response,raw_path.open("xb") as stream:
        while True:
            part=response.read(1<<20)
            if not part:break
            size+=len(part);assert size<=96<<20
            h.update(part);assert stream.write(part)==len(part)
        stream.flush();os.fsync(stream.fileno())
    packed_path=folder/"original_job.log.gz"
    with raw_path.open("rb") as source,packed_path.open("xb") as target:
        with gzip.GzipFile(filename="",mode="wb",fileobj=target,compresslevel=6,mtime=0) as zipped:
            while True:
                part=source.read(1<<20)
                if not part:break
                zipped.write(part)
        target.flush();os.fsync(target.fileno())
    gzip_hash=hashlib.sha256();gzip_size=0
    with packed_path.open("rb") as stream:
        for part in iter(lambda:stream.read(1<<20),b""):
            gzip_hash.update(part);gzip_size+=len(part)
    complete=[];incomplete=0;active=None;protocol_errors=[]
    def reset():
        nonlocal active,incomplete
        if active is not None:incomplete+=1
        active=None
    with raw_path.open("rb") as stream:
        for raw_line in stream:
            assert len(raw_line)<=2<<20
            line=raw_line.decode("utf-8","replace").rstrip("\r\n")
            line=re.sub(r"^\d{4}-\d{2}-\d{2}T[0-9:.]+Z\s+","",line)
            begin="MAIN60_XY_ENRICHMENT001_BEGIN "
            if line.startswith(begin):
                reset()
                try:
                    header=read_json(line[len(begin):])
                    assert header["format"]=="MAIN60-XY-LOG-ENVELOPE-V1"
                    assert header["candidate_only"] is True and header["complete_source"] is False
                    assert 0<=header["gzip"]["bytes"]<=32<<20 and 0<=header["json"]["bytes"]<=64<<20
                    active={"header":header,"chunks":[],"chars":0}
                except Exception as exc:
                    protocol_errors.append(type(exc).__name__);active=None
                continue
            if line=="MAIN60_XY_ENRICHMENT001_END":
                if active is None:
                    protocol_errors.append("OrphanEnd");continue
                try:
                    packed=base64.b64decode("".join(active["chunks"]),validate=True)
                    header=active["header"];checked(packed,header["gzip"])
                    with gzip.GzipFile(fileobj=io.BytesIO(packed),mode="rb") as source:
                        raw=source.read((64<<20)+1)
                        assert len(raw)<=64<<20 and not source.read(1)
                    checked(raw,header["json"])
                    digest=header["gzip"]["sha256"]
                    matched=digest in artifact_pins and artifact_pins[digest]["bytes"]==len(packed)
                    complete.append({"gzip":meta(packed),"json":meta(raw),"members":header["members"],
                                     "byte_identical_artifact_export":matched})
                    assert matched,"Complete stdout export absent from authenticated ZIP"
                except Exception as exc:
                    protocol_errors.append(type(exc).__name__)
                active=None;continue
            if active is not None:
                if re.fullmatch(r"[A-Za-z0-9+/=]{1,4096}",line):
                    active["chars"]+=len(line);assert active["chars"]<=((32<<20)+2)//3*4
                    active["chunks"].append(line)
                else:
                    reset()
    reset()
    with raw_path.open("rb") as stream:
        stream.seek(max(0,size-32768));tail=stream.read()
    result={"source_url_kind":"GitHub Actions original job logs","source_run":RUN,
            "source_job":PROFILES["xy"]["job"],"source_head":HEAD,"source_attempt":1,
            "raw":{"bytes":size,"sha256":h.hexdigest()},
            "gzip":{"bytes":gzip_size,"sha256":gzip_hash.hexdigest()},
            "gzip_artifact_member":"original_job.log.gz",
            "original_stdout_downloaded":True,"artifact_envelopes_relabelled_as_stdout":False,
            "complete_envelopes":complete,"incomplete_attempts":incomplete,
            "protocol_errors":protocol_errors,"tail":record(tail)}
    raw_path.unlink()
    return result

def emit(prefix,packed,details):
    text=base64.b64encode(packed).decode()
    chunks=(len(text)+4095)//4096
    print(prefix+"_BEGIN "+encoded({**details,"chunks":chunks}).decode().strip(),flush=True)
    for i in range(chunks):
        print(prefix+"_CHUNK "+str(i)+" "+text[i*4096:(i+1)*4096],flush=True)
    print(prefix+"_END "+details["payload"]["sha256"],flush=True)

def save(path,raw):
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=("observe","part"))
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--part",type=int)
    parser.add_argument("--selection-sha256")
    args=parser.parse_args();stage="authentication"
    try:
        token=os.environ["GH_TOKEN"]
        assert token and not args.output.exists()
        if args.mode=="part":
            assert args.part is not None and args.selection_sha256
            assert re.fullmatch("[0-9a-f]{64}",args.selection_sha256)
        else:
            assert args.part is None and args.selection_sha256 is None
        args.output.mkdir(parents=True)
        opener=urllib.request.build_opener(HTTPSRedirect())
        url=authorities(opener,token,"xy")
        with tempfile.TemporaryDirectory(prefix="main60-xy-readonly-relay-") as directory:
            path=Path(directory)/"artifact.zip";stage="download"
            download(opener,token,url,path,"xy");stage="inspect"
            observation,packed=inspect(path)
        selection={"format":"MAIN60-XY-EXACT-ARTIFACT-SELECTION-V1",
            "source_run":RUN,"source_job":PROFILES["xy"]["job"],"source_head":HEAD,
            "source_attempt":1,"artifact":observation["artifact"],
            "selected_export":observation["selected_export"],"parts":observation["parts"],
            "candidate_only":True,"complete_source":False,"no_source_execution":True}
        selected_raw=encoded(selection);selection_pin=meta(selected_raw)
        save(args.output/"selection.json",selected_raw)
        if args.mode=="observe":
            stage="original_job_log"
            try:
                observation["original_stdout"]=original_log(opener,token,args.output,
                    observation["artifact_export_pins"])
            except Exception as exc:
                observation["original_stdout"]={"original_stdout_downloaded":False,
                    "error_type":type(exc).__name__,"artifact_envelopes_relabelled_as_stdout":False}
            stage="metadata_export"
            raw=encoded(observation);assert len(raw)<=8<<20
            compressed=gzip.compress(raw,compresslevel=9,mtime=0)
            assert len(compressed)<=1<<20,"Metadata remains available in artifact; log cap exceeded"
            save(args.output/"observation.json",raw)
            save(args.output/"observation.json.gz",compressed)
            if packed is not None:save(args.output/"selected_bundle.json.gz",packed)
            result=observation["run_result"]
            print("MAIN60_XY_FAILURE_SUMMARY "+encoded({
                "source_run":RUN,"source_job":PROFILES["xy"]["job"],"source_head":HEAD,
                "run_result_error":str(result.get("error"))[:2048],
                "fresh_final_reconstruction_passed":result.get("fresh_final_reconstruction_passed"),
                "available_matching_exports":len(observation["available_matching_exports"]),
                "relay_ready":packed is not None,"parts":observation["parts"],
                "selected_export":observation["selected_export"],
                "original_stdout_downloaded":observation["original_stdout"]["original_stdout_downloaded"],
                "failure_cause_inferred":False,"complete_source":False}).decode().strip(),flush=True)
            emit("MAIN60_XY_OBSERVER",compressed,{"format":"MAIN60-XY-OBSERVER-LOG-V1",
                "payload":meta(compressed),"json":meta(raw),"selection":selection_pin,
                "original_stdout_provenance_separate":True,"complete_source":False})
            if "GITHUB_OUTPUT" in os.environ:
                with open(os.environ["GITHUB_OUTPUT"],"a") as stream:
                    stream.write("parts="+json.dumps(list(range(observation["parts"])),separators=(",",":"))+"\n")
                    stream.write("count="+str(observation["parts"])+"\n")
                    stream.write("selection_sha256="+selection_pin["sha256"]+"\n")
        else:
            stage="part_export"
            assert packed is not None and selection_pin["sha256"]==args.selection_sha256
            count=observation["parts"];index=args.part
            assert type(index) is int and 0<=index<count
            start=len(packed)*index//count;end=len(packed)*(index+1)//count
            part=packed[start:end];assert 0<len(part)<=PART_MAX
            details={"format":"MAIN60-XY-EXACT-GZIP-PART-V1","source_run":RUN,
                "source_job":PROFILES["xy"]["job"],"source_head":HEAD,"source_attempt":1,
                "artifact":observation["artifact"],"selection_sha256":selection_pin["sha256"],
                "index":index,"parts":count,"begin":start,"end":end,"payload":meta(part),
                "full_gzip":observation["selected_export"]["gzip"],
                "full_json":observation["selected_export"]["json"],
                "zip_member":observation["selected_export"]["zip_member"],
                "exact_artifact_bytes":True,"original_stdout_reconstruction":False,
                "candidate_only":True,"complete_source":False}
            save(args.output/("part"+str(index).zfill(3)+".bin"),part)
            save(args.output/"part.json",encoded(details))
            emit("MAIN60_XY_RELAY",part,details)
        return 0
    except Exception as exc:
        error={"stage":stage,"error_type":type(exc).__name__,"no_source_execution":True}
        if args.output.is_dir() and not (args.output/"error.json").exists():
            save(args.output/"error.json",encoded(error))
        print("MAIN60_XY_RELAY_ERROR "+encoded(error).decode().strip(),file=sys.stderr,flush=True)
        return 1

if __name__=="__main__":
    raise SystemExit(main())
