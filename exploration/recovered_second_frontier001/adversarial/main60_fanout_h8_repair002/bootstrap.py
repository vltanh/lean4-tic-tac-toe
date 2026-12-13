"""Read-only authenticated artifact restoration for the exact96 residual parents.

Only source candidate/target bytes are materialized. Historical certificates
remain proposals and will be checked on every actual selected board.
"""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import gc
import hashlib
import os
from pathlib import Path,PurePosixPath
import signal
import stat
import time
import zipfile
from urllib.parse import urlsplit
import boundary as b
import transport as t
import source_protocol as p

def rss():
    value=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert value<=245760,("Bootstrap RSS cap",value)
    return value

def fetch_metadata(token,deadline):
    response=t.open_request(t.API+t.REPO+"/actions/artifacts/16644876436",token,deadline,api=True)
    try:
        assert response.status==200
        return t.read_response(response,1<<20,deadline)[0]
    finally:response.close()

def download(token,path,deadline):
    response=t.open_request(t.API+t.REPO+"/actions/artifacts/16644876436/zip",token,deadline,api=True)
    hosts=[]
    try:
        for _ in range(5):
            if response.status==200:break
            assert response.status in (301,302,303,307,308)
            location=response.headers.get("Location");assert isinstance(location,str)
            response.close()
            response=t.open_request(location,None,deadline,api=False)
            hosts.append(urlsplit(location).hostname)
        else:raise AssertionError("Artifact redirect limit")
        with path.open("xb") as stream:
            _,pin=t.read_response(response,110453370,deadline,destination=stream)
            stream.flush();os.fsync(stream.fileno())
        assert pin=={"bytes":110453370,"sha256":"121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"}
        return {"zip":pin,"signed_hosts":hosts,"credential_forwarded":False}
    finally:response.close()

def member(archive,suffix,expected):
    matches=[]
    for info in archive.infolist():
        name=info.filename;path=PurePosixPath(name)
        assert name and "\\" not in name and not path.is_absolute()
        assert all(part not in (".","..") for part in path.parts)
        assert (info.external_attr>>16)&0o170000!=stat.S_IFLNK
        if not info.is_dir() and (name==suffix or name.endswith("/"+suffix)):matches.append(info)
    assert len(matches)==1,("Unique artifact member",suffix)
    info=matches[0];assert info.file_size==expected["bytes"] and not info.flag_bits&1
    with archive.open(info) as stream:raw=stream.read(expected["bytes"]+1)
    assert p.meta(raw)==expected
    return raw

def restore(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    assert not out.exists();out.mkdir(parents=True)
    static=b.inputs(spec);b.recheck(static)
    source=b.load(b.safe(spec["source_map"]));began=time.monotonic();peak=rss()
    token=os.environ["GH_TOKEN"];assert token
    folder=out/"artifact";folder.mkdir()
    deadline=time.monotonic()+600
    api_raw=fetch_metadata(token,deadline);api=p.read(api_raw)
    expected=source["artifact"]
    for name in ("id","name","size_in_bytes","digest"):assert api[name]==expected[name]
    assert api["expired"] is False
    assert api["workflow_run"]["id"]==49039922485
    assert api["workflow_run"]["head_sha"]=="b04dbd8a40d8cd0ee7794fdf3e9a97d891ce2ffa"
    b.exact(out/"artifact_api.json",api_raw)
    transfer=download(token,folder/"observer.zip",deadline)
    del token
    source_files={};bundle_pins=[]
    with zipfile.ZipFile(folder/"observer.zip") as archive:
        assert len(archive.infolist())<=2048
        for record in source["batches"]:
            assert time.monotonic()<deadline
            batch=record["batch"];name="batch-"+str(batch).zfill(2)
            assert record["json"]["bytes"]<=32<<20 and record["gzip"]["bytes"]<=4<<20
            packed=member(archive,name+"/source_bundle.json.gz",record["gzip"])
            raw=p.raw_bundle(packed,{"gzip":record["gzip"],"json":record["json"]})
            value=p.read(raw);assert p.encoded(value)==raw
            peak=max(peak,rss())
            assert value["format"]=="MAIN60-FORCING-FANOUT-EXPORT-V1"
            assert value["batch"]==batch and str(value["source_run"])=="49033182951"
            assert str(value["source_attempt"])=="1" and value["source_head"]==spec["source_head"]
            assert value["output"]==record["source_output"]
            assert value["candidate_only"] is True and value["complete_source"] is False
            assert value["whole_main60_complete"] is False and value["native_game_queries"]==0
            assert value["preparation_valid"] is True and value["preparation_error"] is None
            assert value["candidate_validation_error"] is None
            assert {n:p.pin(v) for n,v in value["files"].items()}==record["members"]
            for target,origin in (("candidate.json","materialized/candidate.json"),("targets.json","targets.json")):
                item=value["files"][origin];assert item["encoding"]=="base64"
                data=p.checked(p.b64(item["content"]),record["members"][origin],2<<20)
                relative="source/"+name+"/"+target
                b.exact(out/relative,data);source_files[relative]=p.meta(data)
            bundle_pins.append({"batch":batch,"gzip":record["gzip"],"json":record["json"]})
            del value,raw,packed,data;gc.collect();peak=max(peak,rss())
    seed,groups,known=b.project(spec,out)
    assert len(known)==10526 and len(groups)==74
    b.exact(out/"seed.json",b.encoded(seed))
    b.exact(out/"targets.json",b.encoded(b.targets(spec,seed,groups)))
    proposal_hints=b.hint_rows(spec,groups)
    assert len(proposal_hints)==4
    record={"format":"MAIN60-ALL-RESIDUAL-H8-BOOTSTRAP-V1","candidate_only":True,
        "complete_source":False,"certificate_validity_adopted":False,"native_queries":0,
        "static_inputs":static,"artifact":{"id":16644876436,**transfer["zip"]},
        "transport":transfer,"artifact_api":b.meta(out/"artifact_api.json"),
        "source_files":source_files,"source_bundles":bundle_pins,
        "projected_files":{n:b.meta(out/n) for n in ("seed.json","targets.json")},
        "selected_parent_indices":list(b.REPAIR_PARENTS),"expected":b.EXPECTED,
        "all130_aliases_preserved":True,"four_old_hints_unchecked":True,
        "source_old_receipts_adopted":False,"seconds":time.monotonic()-began,
        "maximum_observed_rss_kib":max(peak,rss())}
    b.exact(out/"bootstrap.json",b.encoded(record))
    pins=b.inputs(spec,out);b.loaded_bound(pins);b.recheck(pins)
    print(b.encoded({"format":record["format"],"parents":96,"known":10526,"unknown":130,
        "actual_boards":74,"source_candidate_files":20,"native_queries":0,
        "seconds":record["seconds"],"rss_kib":record["maximum_observed_rss_kib"]}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authenticate(args.authority_sha256)
    handlers={sig:signal.getsignal(sig) for sig in (signal.SIGTERM,signal.SIGINT)}
    def stop(*_):raise b.RequestedStop()
    for sig in handlers:signal.signal(sig,stop)
    try:
        with b.deadline(600):restore(spec,args.output.resolve())
    finally:
        for sig,old in handlers.items():signal.signal(sig,old)

if __name__=="__main__":main()
