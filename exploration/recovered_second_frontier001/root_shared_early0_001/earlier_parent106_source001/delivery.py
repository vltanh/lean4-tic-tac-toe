"""Bounded permanent parts for the complete early-O6=104 and XY general counter."""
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
if __package__:from . import common as b
else:import common as b

TAG="EARLIER_PARENT106_EARLY104_DURABLE"
PART=1<<20
LIMITS={"max_files":32,"max_file_bytes":4<<20,"max_raw_bytes":16<<20,
        "max_objects":64,"max_gzip_bytes":4<<20,"max_stdout_bytes":8<<20}
OUTPUTS=set(b.DATA)|set(b.RESULTS)|{"verified.json","performance.json","driver_report.json",
    "failure.txt","assemble.log","native.log","public.log","runtime.log","guards.log","aggregate.log",
    "termination_preflight.json","selection.json","assembly.json","default_contract.json"}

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
    header={"format":"EARLIER-PARENT106-EARLY104-DURABLE-LOG-V1","kind":kind,**pin,"chunks":chunks,**extra}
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

def source_boundary(spec,out):
    assert b.load(out/"performance.json")["fresh_no_argument_default_passed"] is True
    if __package__:from . import source
    else:import source
    family=source.Family()
    try:
        assert family.root==out and family.max_remaining()==113
        receipt=family.completed_receipt();boundary=family.proof_inputs()
        assert receipt["format"]=="EARLIER-PARENT106-EARLY104-COMPLETE-V1"
        assert receipt["complete_source"] is True and receipt["complete_local_H6_controller"] is True
        assert receipt["scope"]==b.scope(spec) and receipt["statistics"]==b.d.statistics()
        assert receipt["rank_semantics"]=="actual_free_cells" and receipt["max_start_remaining"]==113
        assert receipt["runtime_H6_starts"]==2 and receipt["runtime_H7_interfaces"]==226
        assert receipt["runtime_initial_counter_interfaces"]==222
        assert receipt["canonical_H6_starts"]==1 and receipt["canonical_H7_interfaces"]==113
        assert receipt["canonical_initial_counter_interfaces"]==111 and receipt["initial_counter_case_scope"]=="canonical_root"
        assert receipt["pure_bindings"]==330 and receipt["selected_supports"]==102
        assert receipt["initial_counter_cases"]=={"endpoint":2,"equal":69,"unequal":40,"full_pass":0}
        assert receipt["mirrored_pure_bindings"]==330 and receipt["mirrored_actual_certificate_checks"]==432
        mirrored=receipt["mirrored"]
        assert mirrored["runtime_H6_starts"]==1 and mirrored["runtime_H7_interfaces"]==113
        assert mirrored["runtime_initial_counter_interfaces"]==111 and len(mirrored["ordinary_counter_fixtures"])==111
        assert receipt["runtime_access_scope"]=="authenticated_cache_inside_bounded_phases"
        assert receipt["strict_rehash_at_every_runtime_callback"] is False
        for flag in b.COMPLETE_FLAGS:assert receipt[flag] is True,flag
        for flag in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance",
                     "candidate_validity_inherited","saved_candidate_selector_used"):
            assert receipt[flag] is False,flag
        assert receipt["proof_inputs"]==b.receipt_inputs(spec,out) and len(receipt["proof_inputs"])==41
        assert len(boundary)==43
        default=b.load(out/"default_contract.json")
        assert default["format"]=="EARLIER-PARENT106-EARLY104-DEFAULT-CONTRACT-V1"
        assert default["scope"]==b.d.scope() and default["proof_inputs"]==boundary
        assert default["real_explicit_constructor_passed"] is True
        assert default["real_no_argument_constructor_passed"] is True
        assert default["rank_semantics"]=="actual_free_cells" and default["max_start_remaining"]==113
        assert default["counter_and_direct_branches_checked"] is True
        assert default["mirrored_counter_and_direct_branches_checked"] is True
        assert default["XY_projection_checked"] is True and default["supported_H6_roots"]==2
        b.recheck(boundary)
        return receipt,boundary
    finally:family.close()

def completed(spec,out):
    stopped=b.load(out/"driver_report.json")
    assert stopped["failed"] is False and stopped["complete_source"] is True
    assert stopped["complete_local_H6_controller"] is True
    assert stopped["all_managed_children_stopped_before_export"] is True and stopped["unreaped_children"]==[]
    assert [x["name"] for x in stopped["phases"]]==["assemble","native","public","runtime","guards","aggregate"]
    assert all(x.get("returncode")==0 and x.get("failed",False) is False for x in stopped["phases"])
    return source_boundary(spec,out)

def export(spec,out):
    b.recheck(b.initial_inputs(spec))
    assert out.resolve()==out and out.is_dir() and out.parent==b.HERE/"runs"
    assert re.fullmatch(r"actions-[0-9]+-[0-9]+",out.name)
    stopped=b.load(out/"driver_report.json")
    assert stopped["all_managed_children_stopped_before_export"] is True and stopped["unreaped_children"]==[]
    lock=(b.HERE/"writer.lock").open("a");fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        folder=out/"exports"/"durable"
        if (folder/"log_complete.json").exists():return
        folder.mkdir(parents=True,exist_ok=True);objects=folder/"objects";objects.mkdir(exist_ok=True)
        complete=False;validation_error=None
        try:
            receipt,boundary=completed(spec,out);complete=True
        except Exception as error:
            validation_error=type(error).__name__+": "+str(error)
        paths={}
        for path in sorted(out.iterdir()):
            assert not path.is_symlink()
            if path.is_file() and path.name in OUTPUTS and (path.name not in ("verified.json","default_contract.json") or complete):
                paths[str(path.relative_to(b.ROOT))]=path
        if complete:
            paths[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.HERE/"complete.json"
            expected={str((out/name).relative_to(b.ROOT)) for name in OUTPUTS-{"failure.txt"}}
            expected.add(str((b.HERE/"complete.json").relative_to(b.ROOT)))
            assert set(paths)==expected and len(paths)==22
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
        run=os.environ["GITHUB_RUN_ID"];attempt=os.environ["GITHUB_RUN_ATTEMPT"];head=os.environ["GITHUB_SHA"]
        assert run.isdecimal() and attempt.isdecimal() and re.fullmatch("[0-9a-f]{40}",head)
        assert out.name=="actions-"+run+"-"+attempt
        manifest={"format":"EARLIER-PARENT106-EARLY104-DURABLE-RESTORE-V1","authority":b.meta(b.HERE/"authority.json"),
            "source_run":run,"source_attempt":attempt,"source_head":head,"output":str(out.relative_to(b.ROOT)),
            "scope":b.scope(spec),
            "complete_source":complete,"complete_local_H6_controller":complete,
            "whole_H6_router_complete":False,"ordinary_opening_complete":False,"concrete_Lean_instance":False,
            "validation_error":validation_error,"raw_file_count":len(files),"total_raw_bytes":total,
            "objects":len(emitted),"files":files,"limits":LIMITS,"artifact_required_for_restoration":False,
            "restore_recipe":{"module":str((b.HERE/"delivery.py").relative_to(b.ROOT)),
                "module_pin":b.meta(b.HERE/"delivery.py"),"mode":"restore","manifest_sha256_required":True,
                "each_reconstructed_gzip_and_raw_part_checked":True,
                "existing_files_checked_by_complete_file_hash":True,"overwrites_forbidden":True}}
        manifest["emission"]={"gzip_bytes":budget["gzip_bytes"],"object_stdout_bytes":budget["stdout_bytes"],
            "manifest_stdout_bytes":0,"total_application_stdout_bytes":0}
        extra={"complete_source":complete,"raw_files":len(files)}
        for _ in range(8):
            raw=b.encoded(manifest);assert len(raw)<=2<<20
            _,size=framing("manifest",raw_meta(raw),extra)
            if manifest["emission"]["manifest_stdout_bytes"]==size:break
            manifest["emission"]["manifest_stdout_bytes"]=size
            manifest["emission"]["total_application_stdout_bytes"]=budget["stdout_bytes"]+size
        else:raise AssertionError("Manifest framing did not stabilize")
        assert manifest["emission"]["total_application_stdout_bytes"]<=LIMITS["max_stdout_bytes"]
        b.exact(folder/"manifest.json",raw);envelope("manifest",raw,extra,budget)
        assert budget["stdout_bytes"]==manifest["emission"]["total_application_stdout_bytes"]
        b.exact(folder/"log_complete.json",b.encoded({"manifest":raw_meta(raw),
            "all_objects_and_manifest_emitted":True,"complete_source":complete}))
    finally:fcntl.flock(lock,fcntl.LOCK_UN);lock.close()

def restore(spec,path,expected):
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    assert path.stat().st_size<=2<<20
    with path.open("rb") as stream:raw=stream.read((2<<20)+1)
    assert len(raw)<=2<<20 and hashlib.sha256(raw).hexdigest()==expected
    manifest=b.read(raw);assert manifest["format"]=="EARLIER-PARENT106-EARLY104-DURABLE-RESTORE-V1"
    assert manifest["authority"]==b.meta(b.HERE/"authority.json")
    assert manifest["scope"]==b.scope(spec)
    assert manifest["limits"]==LIMITS and manifest["artifact_required_for_restoration"] is False
    assert manifest["complete_source"] is manifest["complete_local_H6_controller"]
    assert type(manifest["complete_source"]) is bool
    for flag in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
        assert manifest[flag] is False
    assert manifest["restore_recipe"]["module_pin"]==b.meta(b.HERE/"delivery.py")
    assert manifest["restore_recipe"]["module"]==str((b.HERE/"delivery.py").relative_to(b.ROOT))
    out=relative(manifest["output"])
    assert out.parent==b.HERE/"runs" and re.fullmatch(r"actions-[0-9]+-[0-9]+",out.name)
    assert manifest["source_run"].isdecimal() and manifest["source_attempt"].isdecimal()
    assert re.fullmatch("[0-9a-f]{40}",manifest["source_head"])
    assert out.name=="actions-"+manifest["source_run"]+"-"+manifest["source_attempt"]
    assert len(manifest["files"])==manifest["raw_file_count"]<=LIMITS["max_files"]
    assert 0<=manifest["total_raw_bytes"]<=LIMITS["max_raw_bytes"]
    assert sum(item["raw"]["bytes"] for item in manifest["files"].values())==manifest["total_raw_bytes"]
    assert 0<=manifest["objects"]<=LIMITS["max_objects"]
    emission=manifest["emission"]
    assert 0<=emission["gzip_bytes"]<=LIMITS["max_gzip_bytes"]
    assert 0<=emission["total_application_stdout_bytes"]<=LIMITS["max_stdout_bytes"]
    _,size=framing("manifest",raw_meta(raw),{"complete_source":manifest["complete_source"],
        "raw_files":manifest["raw_file_count"]})
    assert emission["manifest_stdout_bytes"]==size
    assert emission["object_stdout_bytes"]+size==emission["total_application_stdout_bytes"]
    references={};total=0
    for name,record in sorted(manifest["files"].items()):
        target=relative(name);pin=record["raw"]
        if target==b.HERE/"complete.json":assert manifest["complete_source"] is True
        else:
            assert target.parent==out and target.name in OUTPUTS
            if target.name in ("verified.json","default_contract.json"):assert manifest["complete_source"] is True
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
    if manifest["complete_source"]:
        assert manifest["validation_error"] is None;completed(spec,out)
    return {"restored_files":manifest["raw_file_count"],"complete_source":manifest["complete_source"],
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
