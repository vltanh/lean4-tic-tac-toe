"""Bounded permanent retiming outputs and the exact archived main60 restoration."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gzip
import hashlib
import io
import os
from pathlib import Path
import re
if __package__:
    from . import common as b
else:
    import common as b

TAG="RETIMING44_DURABLE"
PART=1<<20
LIMITS={"max_files":16,"max_file_bytes":16<<20,"max_raw_bytes":32<<20,
        "max_objects":64,"max_gzip_bytes":8<<20,"max_stdout_bytes":12<<20}
OUTPUTS={"geometry.json","runtime.json","verified.json","performance.json","default_contract.json",
         "driver_report.json","failure.txt","child_restore.log","verify.log","termination_preflight.json"}

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def relative(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts and "\\" not in name
    path=b.ROOT/name
    assert path.resolve()==path and not path.is_symlink()
    return path

def framing(kind,pin,extra):
    length=4*((pin["bytes"]+2)//3);chunks=(length+4095)//4096
    header={"format":"RETIMING44-DURABLE-LOG-V2","kind":kind,**pin,"chunks":chunks,**extra}
    begin=TAG+"_BEGIN "+b.encoded(header).decode().strip()
    finish=TAG+"_END "+pin["sha256"]
    size=len(begin.encode())+1+len(finish.encode())+1
    for number in range(chunks):
        size+=len(TAG+"_CHUNK "+str(number)+" ")+min(4096,length-4096*number)+1
    return header,size

def envelope(kind,raw,extra,budget):
    pin=raw_meta(raw);header,size=framing(kind,pin,extra)
    assert budget["stdout_bytes"]+size<=LIMITS["max_stdout_bytes"]
    if kind=="gzip-part":
        budget["gzip_bytes"]+=len(raw);assert budget["gzip_bytes"]<=LIMITS["max_gzip_bytes"]
    budget["stdout_bytes"]+=size
    text=base64.b64encode(raw).decode()
    print(TAG+"_BEGIN "+b.encoded(header).decode().strip(),flush=True)
    for number in range(header["chunks"]):
        print(TAG+"_CHUNK "+str(number)+" "+text[4096*number:4096*(number+1)],flush=True)
    print(TAG+"_END "+pin["sha256"],flush=True)

def child_restore_contract(spec):
    contract=spec["main60_restore"]
    manifest_pin=contract["manifest"];path=b.safe(manifest_pin["path"])
    assert b.meta(path)==b.part(manifest_pin)
    assert b.part(spec["files"][manifest_pin["path"]])==b.part(manifest_pin)
    manifest=b.load(path,2<<20)
    assert manifest["format"]=="MAIN60-WHOLE-DURABLE-RESTORE-V1"
    assert manifest["complete_source"] is True and manifest["local_H7_only"] is True
    assert manifest["authority"]==b.meta((b.ROOT/b.MAIN_PREFIX)/"authority.json")
    assert manifest["authority"]["sha256"]==b.MAIN_AUTHORITY_SHA256
    assert manifest["artifact_required_for_restoration"] is False
    assert manifest["missing_bootstrap_paths"]==[] and manifest["validation_error"] is None
    assert manifest["restore_recipe"]["module_pin"]==b.meta((b.ROOT/b.MAIN_PREFIX)/"durable.py")
    assert manifest["restore_recipe"]["module"]==str(((b.ROOT/b.MAIN_PREFIX)/"durable.py").relative_to(b.ROOT))
    assert not set(manifest["files"])&set(spec["files"]),"Restored logical paths in pre-restore authority"
    objects={}
    for item in manifest["files"].values():
        for part in item["parts"]:
            name=part["file"]
            assert name=="objects/"+part["gzip"]["sha256"]+".gz"
            filename=str((path.parent/name).relative_to(b.ROOT))
            if filename in objects:assert objects[filename]==part["gzip"]
            objects[filename]=part["gzip"]
    assert len(objects)==manifest["objects"] and objects==b.merge(contract["objects"])
    for name,pin in objects.items():assert b.part(spec["files"][name])==pin
    b.recheck(objects)
    return [str((b.ROOT/b.MAIN_PREFIX)/"durable.py"),"restore","--authority-sha256",b.MAIN_AUTHORITY_SHA256,
            "--manifest",str(path),"--manifest-sha256",manifest_pin["sha256"]]

def export(spec,out):
    b.recheck(b.own_inputs(spec));child_restore_contract(spec)
    assert out.resolve()==out and out.is_dir() and out.is_relative_to(b.HERE/"runs")
    stopped=b.load(out/"driver_report.json")
    assert stopped["all_managed_children_stopped_before_export"] is True
    assert stopped["unreaped_children"]==[]
    lock=(b.HERE/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        folder=out/"exports"/"durable"
        if (folder/"log_complete.json").exists():return
        folder.mkdir(parents=True,exist_ok=True);objects=folder/"objects";objects.mkdir(exist_ok=True)
        paths={}
        for path in sorted(out.iterdir()):
            assert not path.is_symlink()
            if path.is_file() and path.name in OUTPUTS-{"verified.json","default_contract.json"}:
                paths[str(path.relative_to(b.ROOT))]=path
        complete=False;validation_error=None
        try:
            assert stopped["failed"] is False
            descriptor=b.load(b.HERE/"complete.json")
            assert descriptor["root"]==str(out.relative_to(b.ROOT))
            assert descriptor["verified"]==b.meta(out/"verified.json")
            performance=b.load(out/"performance.json")
            assert performance["fresh_no_argument_default_passed"] is True
            if __package__:from . import source
            else:import source
            family=source.Family()
            try:
                receipt=family.completed_receipt();boundary=family.proof_inputs()
                assert receipt["complete_local_H6_controller"] is True and receipt["frame"]==b.d.frame()
                assert receipt["gate_outputs"]=={str((out/name).relative_to(b.ROOT)):b.meta(out/name)
                    for name in b.OUTPUTS}
                assert receipt["role_handoffs"]==b.d.ROLE_COUNTS and receipt["ordinary_fixture_count"]==88
                contract=b.load(out/"default_contract.json")
                assert contract["actual_explicit_constructor_checked"] is True
                assert contract["actual_no_argument_constructor_checked"] is True
                assert contract["proof_inputs"]==boundary and contract["starts_checked"]==44
                b.recheck(boundary)
            finally:family.close()
            complete=True
        except Exception as error:
            validation_error=type(error).__name__+": "+str(error)
        if complete:
            paths[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.HERE/"complete.json"
            for name in ("verified.json","default_contract.json"):
                paths[str((out/name).relative_to(b.ROOT))]=out/name
        assert len(paths)<=LIMITS["max_files"]
        assert sum(b.meta(path)["bytes"] for path in paths.values())<=LIMITS["max_raw_bytes"]
        files={};emitted=set();total=0;budget={"gzip_bytes":0,"stdout_bytes":0}
        for name,path in sorted(paths.items()):
            pin=b.meta(path);assert pin["bytes"]<=LIMITS["max_file_bytes"]
            parts=[];digest=hashlib.sha256();offset=0
            with path.open("rb") as stream:
                for number,raw in enumerate(iter(lambda:stream.read(PART),b"")):
                    digest.update(raw);raw_pin=raw_meta(raw)
                    packed=gzip.compress(raw,compresslevel=9,mtime=0);packed_pin=raw_meta(packed)
                    assert len(packed)<=PART+4096
                    filename="objects/"+packed_pin["sha256"]+".gz"
                    b.exact(folder/filename,packed)
                    parts.append({"number":number,"offset":offset,"raw":raw_pin,"gzip":packed_pin,"file":filename})
                    if filename not in emitted:
                        emitted.add(filename);assert len(emitted)<=LIMITS["max_objects"]
                        envelope("gzip-part",packed,{"raw":raw_pin,"file":filename},budget)
                    offset+=len(raw);b.rss()
            assert {"bytes":offset,"sha256":digest.hexdigest()}==pin==b.meta(path)
            files[name]={"raw":pin,"parts":parts};total+=offset
        if complete:b.recheck(boundary)
        manifest={"format":"RETIMING44-DURABLE-RESTORE-V2","authority":b.meta(b.HERE/"authority.json"),
            "source_run":os.environ.get("GITHUB_RUN_ID"),"source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
            "source_head":os.environ.get("GITHUB_SHA"),"output":str(out.relative_to(b.ROOT)),
            "frame":b.d.frame(),"complete_local_H6_controller":complete,"whole_H6_router_complete":False,
            "ordinary_opening_complete":False,"concrete_Lean_instance":False,"validation_error":validation_error,
            "raw_file_count":len(files),"total_raw_bytes":total,"objects":len(emitted),"files":files,
            "limits":LIMITS,"artifact_required_for_restoration":False,
            "child_restore_manifest":spec["main60_restore"]["manifest"],
            "restore_recipe":{"module":str((b.HERE/"delivery.py").relative_to(b.ROOT)),
                "module_pin":b.meta(b.HERE/"delivery.py"),"mode":"restore",
                "child_restore_required_first":True,"manifest_sha256_required":True,
                "each_reconstructed_gzip_and_raw_part_checked":True,
                "existing_files_checked_by_complete_file_hash":True,"overwrites_forbidden":True}}
        manifest["emission"]={"gzip_bytes":budget["gzip_bytes"],"object_stdout_bytes":budget["stdout_bytes"],
            "manifest_stdout_bytes":0,"total_application_stdout_bytes":0}
        extra={"complete_local_H6_controller":complete,"raw_files":len(files)}
        for _ in range(8):
            raw=b.encoded(manifest);assert len(raw)<=2<<20
            _,size=framing("manifest",raw_meta(raw),extra)
            if manifest["emission"]["manifest_stdout_bytes"]==size:break
            manifest["emission"]["manifest_stdout_bytes"]=size
            manifest["emission"]["total_application_stdout_bytes"]=budget["stdout_bytes"]+size
        else:raise AssertionError("Manifest framing did not stabilize")
        assert manifest["emission"]["total_application_stdout_bytes"]<=LIMITS["max_stdout_bytes"]
        b.exact(folder/"manifest.json",raw)
        envelope("manifest",raw,extra,budget)
        assert budget["stdout_bytes"]==manifest["emission"]["total_application_stdout_bytes"]
        b.exact(folder/"log_complete.json",b.encoded({"manifest":raw_meta(raw),
            "all_objects_and_manifest_emitted":True,"complete_local_H6_controller":complete}))
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def restore(spec,path,expected):
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    assert path.stat().st_size<=2<<20
    with path.open("rb") as stream:raw=stream.read((2<<20)+1)
    assert len(raw)<=2<<20 and hashlib.sha256(raw).hexdigest()==expected
    manifest=b.read(raw);assert manifest["format"]=="RETIMING44-DURABLE-RESTORE-V2"
    assert manifest["authority"]==b.meta(b.HERE/"authority.json") and manifest["frame"]==b.d.frame()
    assert manifest["limits"]==LIMITS and manifest["artifact_required_for_restoration"] is False
    assert manifest["whole_H6_router_complete"] is False and manifest["ordinary_opening_complete"] is False
    assert manifest["restore_recipe"]["module_pin"]==b.meta(b.HERE/"delivery.py")
    assert manifest["child_restore_manifest"]==spec["main60_restore"]["manifest"]
    child_restore_contract(spec)
    # The separate, pinned child restoration must have already completed.
    [b.dependency(spec,role) for role in b.ROLES]
    out=relative(manifest["output"])
    assert out.is_relative_to(b.HERE/"runs") and re.fullmatch(r"actions-[0-9]+-[0-9]+",out.name)
    assert len(manifest["files"])==manifest["raw_file_count"]<=LIMITS["max_files"]
    assert 0<=manifest["total_raw_bytes"]<=LIMITS["max_raw_bytes"]
    assert sum(item["raw"]["bytes"] for item in manifest["files"].values())==manifest["total_raw_bytes"]
    assert 0<=manifest["objects"]<=LIMITS["max_objects"]
    emission=manifest["emission"]
    assert 0<=emission["gzip_bytes"]<=LIMITS["max_gzip_bytes"]
    assert 0<=emission["total_application_stdout_bytes"]<=LIMITS["max_stdout_bytes"]
    _,size=framing("manifest",raw_meta(raw),
        {"complete_local_H6_controller":manifest["complete_local_H6_controller"],"raw_files":manifest["raw_file_count"]})
    assert emission["manifest_stdout_bytes"]==size
    assert emission["object_stdout_bytes"]+size==emission["total_application_stdout_bytes"]
    references={};total=0
    for name,record in sorted(manifest["files"].items()):
        target=relative(name);pin=record["raw"]
        if target==b.HERE/"complete.json":assert manifest["complete_local_H6_controller"] is True
        else:
            assert target.parent==out and target.name in OUTPUTS
            if target.name in ("verified.json","default_contract.json"):
                assert manifest["complete_local_H6_controller"] is True
        assert type(pin["bytes"]) is int and 0<=pin["bytes"]<=LIMITS["max_file_bytes"]
        assert len(record["parts"])==(pin["bytes"]+PART-1)//PART
        for number,part in enumerate(record["parts"]):
            assert part["number"]==number and part["offset"]==number*PART
            assert part["raw"]["bytes"]==min(PART,pin["bytes"]-number*PART)
            assert part["offset"]+part["raw"]["bytes"]<=pin["bytes"]
            assert re.fullmatch("[0-9a-f]{64}",part["gzip"]["sha256"])
            assert part["file"]=="objects/"+part["gzip"]["sha256"]+".gz"
            assert 0<part["gzip"]["bytes"]<=PART+4096
            value={"raw":part["raw"],"gzip":part["gzip"],"file":part["file"]}
            if part["file"] in references:assert references[part["file"]]==value
            references[part["file"]]=value;assert len(references)<=LIMITS["max_objects"]
        if target.exists():
            assert b.meta(target)==pin;total+=pin["bytes"];continue
        target.parent.mkdir(parents=True,exist_ok=True)
        temporary=target.with_name(target.name+".next");assert not temporary.exists()
        digest=hashlib.sha256();offset=0
        try:
            with temporary.open("xb") as stream:
                for part in record["parts"]:
                    assert part["offset"]==offset and offset+part["raw"]["bytes"]<=pin["bytes"]
                    obj=path.parent/part["file"]
                    assert obj.resolve()==obj and obj.is_file() and not obj.is_symlink()
                    assert obj.stat().st_size==part["gzip"]["bytes"]<=PART+4096
                    with obj.open("rb") as zipped:packed=zipped.read(PART+4097)
                    assert raw_meta(packed)==part["gzip"]
                    with gzip.GzipFile(fileobj=io.BytesIO(packed)) as zipped:
                        block=zipped.read(part["raw"]["bytes"]+1);assert zipped.read(1)==b""
                    assert raw_meta(block)==part["raw"]
                    assert stream.write(block)==len(block);digest.update(block);offset+=len(block)
                stream.flush();os.fsync(stream.fileno())
            assert {"bytes":offset,"sha256":digest.hexdigest()}==pin
            os.replace(temporary,target)
        finally:
            if temporary.exists():temporary.unlink()
        total+=offset;b.rss()
    assert total==manifest["total_raw_bytes"] and len(references)==manifest["objects"]
    assert sum(v["gzip"]["bytes"] for v in references.values())==emission["gzip_bytes"]
    assert sum(framing("gzip-part",v["gzip"],{"raw":v["raw"],"file":v["file"]})[1]
               for v in references.values())==emission["object_stdout_bytes"]
    if manifest["complete_local_H6_controller"]:
        assert manifest["validation_error"] is None
        stopped=b.load(out/"driver_report.json")
        assert stopped["failed"] is False and stopped["all_managed_children_stopped_before_export"] is True
        assert stopped["unreaped_children"]==[]
        descriptor=b.load(b.HERE/"complete.json")
        assert descriptor["root"]==str(out.relative_to(b.ROOT))
        assert descriptor["verified"]==b.meta(out/"verified.json")
        assert b.load(out/"performance.json")["fresh_no_argument_default_passed"] is True
        if __package__:from . import source
        else:import source
        family=source.Family()
        try:
            receipt=family.completed_receipt()
            assert receipt["gate_outputs"]=={str((out/name).relative_to(b.ROOT)):b.meta(out/name)
                for name in b.OUTPUTS}
        finally:family.close()
    return {"restored_files":manifest["raw_file_count"],
        "complete_local_H6_controller":manifest["complete_local_H6_controller"],"artifact_downloads":0}

def main():
    parser=argparse.ArgumentParser();parser.add_argument("mode",choices=("export","restore"))
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path)
    parser.add_argument("--manifest",type=Path);parser.add_argument("--manifest-sha256")
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    if args.mode=="export":
        assert args.output is not None;export(spec,args.output.resolve())
    else:
        assert args.manifest is not None and args.manifest_sha256
        result=restore(spec,args.manifest.resolve(),args.manifest_sha256)
        print(b.encoded(result).decode(),end="",flush=True)

if __name__=="__main__":main()
