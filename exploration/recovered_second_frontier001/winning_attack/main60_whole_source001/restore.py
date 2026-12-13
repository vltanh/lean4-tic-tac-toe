"""Restore byte-pinned candidate inputs; artifact downloads are bootstrap only."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gc
import hashlib
import os
from pathlib import Path,PurePosixPath
import signal
import stat
import time
from urllib.parse import urlsplit
import zipfile
import zlib
if __package__:
    from . import common as b
    from . import transport as t
    from . import restore_pilot
else:
    import common as b
    import transport as t
    import restore_pilot

BASELINE={"id":16645149134,"name":"main60-literal4-propagation001-49042136468-1",
    "size_in_bytes":50328250,"digest":"sha256:51758fa34a57c4b3e1a76ff36d1bd4dc55257bacab506f72d3d0000ff8aa3595",
    "run":49042136468,"head":"621380271e4b2177dceab1d61e220ba083f1cfb1"}

def obtain(record,token,path,deadline):
    suffix="/actions/artifacts/"+str(record["id"])
    response=t.open_request(t.API+t.REPO+suffix,token,deadline,api=True)
    try:
        assert response.status==200
        metadata_raw=t.read_response(response,1<<20,deadline)[0]
    finally:response.close()
    metadata=b.read(metadata_raw)
    for key in ("id","name","size_in_bytes","digest"):assert metadata[key]==record[key]
    assert metadata["expired"] is False
    assert metadata["workflow_run"]["id"]==record["run"]
    assert metadata["workflow_run"]["head_sha"]==record["head"]
    response=t.open_request(t.API+t.REPO+suffix+"/zip",token,deadline,api=True);hosts=[]
    try:
        for _ in range(5):
            if response.status==200:break
            assert response.status in (301,302,303,307,308)
            location=response.headers.get("Location");assert isinstance(location,str)
            response.close();response=t.open_request(location,None,deadline,api=False)
            hosts.append(urlsplit(location).hostname)
        else:raise AssertionError("Artifact redirect limit")
        with path.open("xb") as stream:
            _,pin=t.read_response(response,record["size_in_bytes"],deadline,destination=stream)
            stream.flush();os.fsync(stream.fileno())
    finally:response.close()
    assert pin=={"bytes":record["size_in_bytes"],"sha256":record["digest"].removeprefix("sha256:")}
    return {"metadata":metadata,"zip":pin,"signed_hosts":hosts,"credential_forwarded":False}

def member(archive,suffix,pin):
    matches=[];names=set()
    assert len(archive.infolist())<=4096
    for info in archive.infolist():
        name=info.filename;path=PurePosixPath(name)
        assert name and "\\" not in name and not path.is_absolute()
        assert not any(ord(c)<32 or ord(c)==127 for c in name)
        assert all(v not in (".","..") for v in path.parts)
        assert (info.external_attr>>16)&0o170000!=stat.S_IFLNK
        assert name not in names;names.add(name)
        if not info.is_dir() and (name==suffix or name.endswith("/"+suffix)):matches.append(info)
    assert len(matches)==1,("Unique artifact member",suffix)
    info=matches[0]
    assert info.file_size==pin["bytes"] and not info.flag_bits&1
    with archive.open(info) as stream:
        raw=stream.read(pin["bytes"]+1)
        assert stream.read(1)==b""
    b.check_raw(raw,pin)
    return raw

def decode64(text):
    assert isinstance(text,str) and len(text)%4==0
    raw=base64.b64decode(text,validate=True)
    assert base64.b64encode(raw).decode()==text
    return raw

def baseline(plan,out,token,deadline):
    folder=out/"artifact";folder.mkdir(exist_ok=True)
    record=obtain(BASELINE,token,folder/"literal4.zip",deadline)
    restored={}
    with zipfile.ZipFile(folder/"literal4.zip") as archive:
        for name,item in plan["baseline"].items():
            assert name in ("selector.bin","retained.json","classification.bin")
            assert b.part(plan["bootstrap_inputs"][item["path"]])==b.part(item)
            raw=member(archive,"check/"+name,item)
            b.exact(b.relative(item["path"]),raw,allowed=plan["bootstrap_inputs"])
            restored[item["path"]]=b.raw_meta(raw)
            del raw;gc.collect();b.rss()
    assert len(restored)==3
    return {"transport":record,"files":restored}

def forcing(plan,out,token,deadline):
    recipe=plan["forcing_restoration"]
    mapping=b.load(b.safe(recipe["map"]),2<<20)
    source=b.load(b.safe(recipe["source_map"]),2<<20)
    assert mapping["format"]=="MAIN60-FORCING-COMPOSITION-ARTIFACT-ONLY-INPUTS-V1"
    assert source["format"]=="MAIN60-FORCING-COMPOSITION-SOURCE-MAP-V1"
    assert mapping["file_count"]==48 and mapping["total_bytes"]==20260805
    assert mapping["source_map"]["path"]==recipe["source_map"]
    assert b.meta(b.safe(recipe["source_map"]))==b.part(mapping["source_map"])
    assert len(mapping["batches"])==len(source["batches"])==24
    for name,pin in mapping["files"].items():
        assert b.part(plan["bootstrap_inputs"][name])==b.part(pin)
    artifact=source["artifact"]
    assert artifact["id"]==mapping["artifact"]["id"]==16644876436
    assert artifact["size_in_bytes"]==mapping["artifact"]["bytes"]==110453370
    assert artifact["digest"]=="sha256:"+mapping["artifact"]["sha256"]
    item={key:artifact[key] for key in ("id","name","size_in_bytes","digest")}
    item.update(run=source["observer_run"],head=source["observer_head"])
    record=obtain(item,token,out/"artifact"/"observer.zip",deadline)
    restored={};bundles=[]
    with zipfile.ZipFile(out/"artifact"/"observer.zip") as archive:
        for batch,(selection,original) in enumerate(zip(mapping["batches"],source["batches"])):
            assert time.monotonic()<deadline
            assert selection["batch"]==original["batch"]==batch
            assert selection["gzip"]==original["gzip"] and selection["json"]==original["json"]
            assert selection["source_output"]==original["source_output"]
            assert original["gzip"]["bytes"]<=4<<20 and original["json"]["bytes"]<=32<<20
            packed=member(archive,selection["archive_member_suffix"],original["gzip"])
            dec=zlib.decompressobj(31)
            raw=dec.decompress(packed,original["json"]["bytes"]+1)
            assert dec.eof and not dec.unused_data and not dec.unconsumed_tail
            b.check_raw(raw,original["json"])
            value=b.read(raw);assert b.encoded(value)==raw
            assert value["format"]=="MAIN60-FORCING-FANOUT-EXPORT-V1"
            assert value["batch"]==batch and str(value["source_run"])==str(source["source_run"])
            assert str(value["source_attempt"])==str(source["source_attempt"])=="1"
            assert value["source_head"]==source["source_head"]=="65c3b3f51ff6d101e1ced6532d15b6993b129ddb"
            assert value["output"]==original["source_output"]
            assert value["candidate_only"] is True and value["complete_source"] is False
            assert value["whole_main60_complete"] is False and value["native_game_queries"]==0
            assert value["preparation_valid"] is True and value["preparation_error"] is None
            assert value["candidate_validation_error"] is None
            assert {name:b.part(pin) for name,pin in value["files"].items()}==original["members"]
            assert len(selection["selected_members"])==2
            for selected in selection["selected_members"]:
                name=selected["destination"];origin=selected["bundle_member"]
                assert name not in restored and origin in ("materialized/candidate.json","targets.json")
                assert selected["pin"]==mapping["files"][name]==original["members"][origin]
                member0=value["files"][origin];assert member0["encoding"]=="base64"
                data=decode64(member0["content"]);b.check_raw(data,selected["pin"])
                assert len(data)<=2<<20
                b.exact(b.relative(name),data,allowed=plan["bootstrap_inputs"])
                restored[name]=b.raw_meta(data)
            bundles.append({"batch":batch,"gzip":original["gzip"],"json":original["json"]})
            del value,raw,packed,data;gc.collect();b.rss()
    assert restored==mapping["files"] and sum(v["bytes"] for v in restored.values())==20260805
    return {"transport":record,"files":restored,"bundles":bundles,
            "old_source_validity_adopted":False}

def run(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    assert not out.exists();out.mkdir(parents=True)
    plan=b.premises(spec);static=b.static_inputs(spec,plan)
    started=time.monotonic();deadline=started+b.LIMITS["restore_seconds"]
    token=os.environ["GH_TOKEN"];assert token
    direct=baseline(plan,out,token,deadline)
    finite=forcing(plan,out,token,deadline)
    del token
    pilot=restore_pilot.restore(plan)
    assert time.monotonic()<deadline
    prepared=b.prepared_inputs(spec,plan)
    record={"format":"MAIN60-WHOLE-BOOTSTRAP-V1","candidate_only":True,"complete_source":False,
        "local_H7_only":True,"ordinary_opening_complete":False,"static_inputs":static,
        "restored_inputs":{name:b.meta(b.safe(name)) for name in plan["bootstrap_inputs"]},
        "baseline":direct,"forcing":finite,"pilot":pilot,"new_search_queries":0,
        "certificate_validity_adopted":False,"all_prepared_input_pins_checked":True,
        "loaded_repository_python":b.loaded_bound(prepared)}
    b.exact(out/"bootstrap.json",b.encoded(record))
    print(b.encoded({"phase":"restore","files":len(plan["bootstrap_inputs"]),
        "seconds":time.monotonic()-started,"rss_kib":b.rss()}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    with b.deadline(b.LIMITS["restore_seconds"]):run(spec,args.output.resolve())

if __name__=="__main__":main()
