"""Lossless per-file gzip parts, authenticated without an Actions artifact."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gzip
import hashlib
import io
import os
from pathlib import Path
import re
import sys
import time
if __package__:
    from . import common as b
else:
    import common as b

TAG="MAIN60_WHOLE_DURABLE"
PART=b.LIMITS["gzip_part_bytes"]

def framing(kind,pin,extra):
    length=4*((pin["bytes"]+2)//3);chunks=(length+4095)//4096
    header={"format":"MAIN60-WHOLE-DURABLE-LOG-V1","kind":kind,**pin,"chunks":chunks,**extra}
    begin=TAG+"_BEGIN "+b.encoded(header).decode().strip()
    finish=TAG+"_END "+pin["sha256"]
    size=len(begin.encode())+1+len(finish.encode())+1
    for index in range(chunks):
        count=min(4096,length-4096*index)
        size+=len(TAG+"_CHUNK "+str(index)+" ")+count+1
    return header,size

def envelope(kind,raw,extra,budget):
    pin=b.raw_meta(raw);header,size=framing(kind,pin,extra)
    assert budget["stdout_bytes"]+size<=b.LIMITS["max_export_stdout_bytes"]
    if kind=="gzip-part":
        budget["gzip_bytes"]+=len(raw)
        assert budget["gzip_bytes"]<=b.LIMITS["max_export_gzip_bytes"]
    budget["stdout_bytes"]+=size
    text=base64.b64encode(raw).decode()
    print(TAG+"_BEGIN "+b.encoded(header).decode().strip(),flush=True)
    for index in range(header["chunks"]):
        print(TAG+"_CHUNK "+str(index)+" "+text[4096*index:4096*(index+1)],flush=True)
    print(TAG+"_END "+pin["sha256"],flush=True)

def output_paths(out):
    names=set(b.DATA)|{"verified.json","default_contract.json","bootstrap.json","driver_report.json",
        "failure.txt","termination_preflight.json"}
    result=[]
    for path in sorted(out.rglob("*")):
        assert not path.is_symlink()
        if not path.is_file():continue
        relative=path.relative_to(out)
        if relative.parts[0] in ("artifact","exports","staged"):continue
        if len(relative.parts)==1 and (path.name in names or path.suffix==".log"):
            result.append(path)
        elif len(relative.parts)==2 and relative.parts[0]=="checks" and path.suffix==".json":
            result.append(path)
    return result

def export(spec,out):
    plan=b.premises(spec);b.recheck(b.static_inputs(spec,plan))
    assert out.is_dir() and out.is_relative_to(b.HERE/"runs")
    stopped=b.load(out/"driver_report.json")
    assert stopped["all_managed_children_stopped_before_export"] is True
    assert stopped.get("unreaped_children",[])==[]
    lock=(out/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        folder=out/"exports"/"durable"
        if (folder/"log_complete.json").exists():return
        folder.mkdir(parents=True,exist_ok=True);objects=folder/"objects";objects.mkdir(exist_ok=True)
        paths={};missing=[]
        for name,pin in plan["bootstrap_inputs"].items():
            path=b.relative(name)
            if path.is_file() and b.meta(path)==b.part(pin):paths[name]=path
            else:missing.append(name)
        for path in output_paths(out):paths[str(path.relative_to(b.ROOT))]=path
        complete=False;validation_error=None
        try:
            assert not missing
            b.prepared_inputs(spec,plan)
            receipt=b.load(out/"verified.json",16<<20)
            assert receipt["format"]=="MAIN60-WHOLE-COMPLETE-V1" and receipt["complete_source"] is True
            assert receipt["proof_inputs"]==b.receipt_inputs(spec,plan,out)
            b.recheck(receipt["proof_inputs"])
            contract=b.load(out/"default_contract.json")
            assert contract["verified"]==b.meta(out/"verified.json")
            assert contract["fresh_default_contract_passed"] is True
            assert contract["no_argument_default_passed"] is True
            assert contract["descriptor"]==b.meta(b.HERE/"complete.json")
            descriptor=b.load(b.HERE/"complete.json")
            assert descriptor=={"format":"MAIN60-WHOLE-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
                "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
            driver=b.load(out/"driver_report.json")
            assert driver["failed"] is False and driver["all_managed_children_stopped_before_export"] is True
            complete=True
        except Exception as error:
            validation_error=type(error).__name__+": "+str(error)
        if complete:
            paths[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.HERE/"complete.json"
        assert len(paths)<=b.LIMITS["max_export_files"]
        assert sum(b.meta(path)["bytes"] for path in paths.values())<=b.LIMITS["max_export_raw_bytes"]
        emitted=set();files={};total=0;budget={"stdout_bytes":0,"gzip_bytes":0}
        for name,path in sorted(paths.items()):
            pin=b.meta(path);assert pin["bytes"]<=b.LIMITS["max_source_bytes"]
            parts=[];digest=hashlib.sha256();offset=0
            with path.open("rb") as stream:
                for ordinal,raw in enumerate(iter(lambda:stream.read(PART),b"")):
                    digest.update(raw)
                    packed=gzip.compress(raw,compresslevel=9,mtime=0)
                    assert len(raw)<=PART and len(packed)<=PART+4096
                    raw_pin=b.raw_meta(raw);packed_pin=b.raw_meta(packed)
                    object_name=packed_pin["sha256"]+".gz"
                    b.exact(objects/object_name,packed)
                    parts.append({"number":ordinal,"offset":offset,"raw":raw_pin,
                                  "gzip":packed_pin,"file":"objects/"+object_name})
                    if object_name not in emitted:
                        envelope("gzip-part",packed,{"raw":raw_pin,"file":"objects/"+object_name},budget)
                        emitted.add(object_name)
                        assert len(emitted)<=b.LIMITS["max_export_objects"]
                    offset+=len(raw);b.rss()
            assert {"bytes":offset,"sha256":digest.hexdigest()}==pin==b.meta(path)
            if not parts:assert pin==b.raw_meta(b"")
            files[name]={"raw":pin,"parts":parts};total+=offset
        if complete:b.recheck(receipt["proof_inputs"])
        manifest={"format":"MAIN60-WHOLE-DURABLE-RESTORE-V1","authority":b.meta(b.HERE/"authority.json"),
            "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
            "source_head":os.environ.get("GITHUB_SHA"),"output":str(out.relative_to(b.ROOT)),
            "raw_file_count":len(files),"total_raw_bytes":total,"objects":len(emitted),
            "files":files,"missing_bootstrap_paths":sorted(missing),"complete_source":complete,
            "validation_error":validation_error,"local_H7_only":True,"ordinary_opening_complete":False,
            "artifact_required_for_restoration":False,
            "restore_recipe":{"module":str((b.HERE/"durable.py").relative_to(b.ROOT)),
                "module_pin":b.meta(b.HERE/"durable.py"),"mode":"restore",
                "manifest_sha256_required":True,"each_reconstructed_gzip_and_raw_part_checked":True,
                "existing_files_checked_by_complete_file_hash":True,
                "each_complete_file_checked":True,"overwrites_forbidden":True}}
        manifest["emission"]={"gzip_bytes":budget["gzip_bytes"],
            "object_stdout_bytes":budget["stdout_bytes"],"manifest_stdout_bytes":0,
            "total_application_stdout_bytes":0,
            "max_gzip_bytes":b.LIMITS["max_export_gzip_bytes"],
            "max_application_stdout_bytes":b.LIMITS["max_export_stdout_bytes"]}
        extra={"complete_source":complete,"raw_files":len(files)}
        for _ in range(8):
            raw=b.encoded(manifest);assert len(raw)<=2<<20
            _,size=framing("manifest",b.raw_meta(raw),extra)
            if manifest["emission"]["manifest_stdout_bytes"]==size:break
            manifest["emission"]["manifest_stdout_bytes"]=size
            manifest["emission"]["total_application_stdout_bytes"]=budget["stdout_bytes"]+size
        else:raise AssertionError("Manifest framing size did not stabilize")
        assert manifest["emission"]["total_application_stdout_bytes"]<=b.LIMITS["max_export_stdout_bytes"]
        b.exact(folder/"manifest.json",raw)
        envelope("manifest",raw,extra,budget)
        assert budget["stdout_bytes"]==manifest["emission"]["total_application_stdout_bytes"]
        b.exact(folder/"log_complete.json",b.encoded({"manifest":b.raw_meta(raw),
            "all_objects_and_manifest_emitted":True,"complete_source":complete}))
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def restore(spec,manifest_path,expected):
    assert manifest_path.is_file() and not manifest_path.is_symlink()
    assert manifest_path.stat().st_size<=2<<20
    with manifest_path.open("rb") as stream:raw=stream.read((2<<20)+1)
    assert len(raw)<=2<<20 and hashlib.sha256(raw).hexdigest()==expected
    manifest=b.read(raw)
    assert manifest["format"]=="MAIN60-WHOLE-DURABLE-RESTORE-V1"
    assert manifest["authority"]==b.meta(b.HERE/"authority.json")
    assert manifest["restore_recipe"]["module_pin"]==b.meta(b.HERE/"durable.py")
    assert manifest["artifact_required_for_restoration"] is False
    plan=b.premises(spec);out=b.relative(manifest["output"])
    assert out.is_relative_to(b.HERE/"runs") and re.fullmatch(r"actions-[0-9]+-[0-9]+",out.name)
    assert len(manifest["files"])==manifest["raw_file_count"]<=b.LIMITS["max_export_files"]
    assert 0<=manifest["total_raw_bytes"]<=b.LIMITS["max_export_raw_bytes"]
    assert sum(item["raw"]["bytes"] for item in manifest["files"].values())==manifest["total_raw_bytes"]
    assert 0<=manifest["objects"]<=b.LIMITS["max_export_objects"]
    emission=manifest["emission"]
    assert emission["max_gzip_bytes"]==b.LIMITS["max_export_gzip_bytes"]
    assert emission["max_application_stdout_bytes"]==b.LIMITS["max_export_stdout_bytes"]
    assert 0<=emission["gzip_bytes"]<=b.LIMITS["max_export_gzip_bytes"]
    assert 0<=emission["total_application_stdout_bytes"]<=b.LIMITS["max_export_stdout_bytes"]
    _,manifest_size=framing("manifest",b.raw_meta(raw),
        {"complete_source":manifest["complete_source"],"raw_files":manifest["raw_file_count"]})
    assert emission["manifest_stdout_bytes"]==manifest_size
    assert emission["object_stdout_bytes"]+manifest_size==emission["total_application_stdout_bytes"]
    seen=set();total=0;references={}
    for name,record in sorted(manifest["files"].items()):
        path=b.relative(name);pin=record["raw"]
        if name in plan["bootstrap_inputs"]:
            assert pin==b.part(plan["bootstrap_inputs"][name])
        elif path==b.HERE/"complete.json":
            assert manifest["complete_source"] is True
        else:
            assert path.is_relative_to(out)
            relative=path.relative_to(out)
            assert len(relative.parts) in (1,2)
            if len(relative.parts)==2:assert relative.parts[0]=="checks" and path.suffix==".json"
            else:assert path.name in set(b.DATA)|{"verified.json","default_contract.json","bootstrap.json",
                "driver_report.json","failure.txt","termination_preflight.json"} or path.suffix==".log"
        assert type(pin["bytes"]) is int and 0<=pin["bytes"]<=b.LIMITS["max_source_bytes"]
        assert len(record["parts"])==(pin["bytes"]+PART-1)//PART
        for ordinal,part in enumerate(record["parts"]):
            assert part["number"]==ordinal and part["offset"]==ordinal*PART
            assert part["raw"]["bytes"]==min(PART,pin["bytes"]-ordinal*PART)
            assert part["offset"]+part["raw"]["bytes"]<=pin["bytes"]
            assert re.fullmatch("[0-9a-f]{64}",part["gzip"]["sha256"])
            filename=part["gzip"]["sha256"]+".gz"
            assert part["file"]=="objects/"+filename
            assert 0<part["gzip"]["bytes"]<=PART+4096
            value={"raw":part["raw"],"gzip":part["gzip"],"file":part["file"]}
            if filename in references:assert references[filename]==value
            references[filename]=value
            assert len(references)<=b.LIMITS["max_export_objects"]
        if path.exists():
            assert b.meta(path)==pin;total+=pin["bytes"];continue
        path.parent.mkdir(parents=True,exist_ok=True)
        temporary=path.with_name(path.name+".next");assert not temporary.exists()
        digest=hashlib.sha256();offset=0
        try:
            with temporary.open("xb") as stream:
                for ordinal,part in enumerate(record["parts"]):
                    assert part["number"]==ordinal and part["offset"]==offset
                    assert re.fullmatch("[0-9a-f]{64}",part["gzip"]["sha256"])
                    filename=part["gzip"]["sha256"]+".gz"
                    assert part["file"]=="objects/"+filename
                    assert 0<part["raw"]["bytes"]<=PART and part["gzip"]["bytes"]<=PART+4096
                    object_path=manifest_path.parent/"objects"/filename
                    assert object_path.resolve()==object_path and not object_path.is_symlink()
                    assert object_path.stat().st_size==part["gzip"]["bytes"]<=PART+4096
                    assert offset+part["raw"]["bytes"]<=pin["bytes"]
                    with object_path.open("rb") as object_stream:packed=object_stream.read(PART+4097)
                    b.check_raw(packed,part["gzip"])
                    with gzip.GzipFile(fileobj=io.BytesIO(packed)) as zipped:
                        block=zipped.read(part["raw"]["bytes"]+1)
                        assert zipped.read(1)==b""
                    b.check_raw(block,part["raw"])
                    assert stream.write(block)==len(block)
                    digest.update(block);offset+=len(block);seen.add(filename)
                stream.flush();os.fsync(stream.fileno())
            assert {"bytes":offset,"sha256":digest.hexdigest()}==pin
            os.replace(temporary,path)
        finally:
            if temporary.exists():temporary.unlink()
        total+=offset;b.rss()
    assert total==manifest["total_raw_bytes"]
    assert len(references)==manifest["objects"]
    assert sum(v["gzip"]["bytes"] for v in references.values())==emission["gzip_bytes"]
    assert sum(framing("gzip-part",v["gzip"],{"raw":v["raw"],"file":v["file"]})[1]
               for v in references.values())==emission["object_stdout_bytes"]
    if manifest["complete_source"]:
        assert manifest["missing_bootstrap_paths"]==[] and manifest["validation_error"] is None
        b.prepared_inputs(spec,plan)
        if __package__:from . import source
        else:import source
        family=source.Family()
        try:family.completed_receipt();family.pin_check()
        finally:family.close()
    return {"restored_files":manifest["raw_file_count"],"complete_source":manifest["complete_source"],
            "artifact_downloads":0}

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("export","restore"));parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path);parser.add_argument("--manifest",type=Path)
    parser.add_argument("--manifest-sha256")
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    if args.mode=="export":
        assert args.output is not None
        export(spec,args.output.resolve())
    else:
        assert args.manifest is not None and args.manifest_sha256
        result=restore(spec,args.manifest.resolve(),args.manifest_sha256)
        print(b.encoded(result).decode(),end="",flush=True)

if __name__=="__main__":main()
