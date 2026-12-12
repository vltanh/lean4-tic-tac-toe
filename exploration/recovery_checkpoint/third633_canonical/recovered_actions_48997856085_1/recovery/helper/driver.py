"""Fresh isolated canonical replay of the completed early120/fourth/third chain."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import ast
import base64
import copy
import fcntl
import gzip
import hashlib
import json
import os
from pathlib import Path,PurePosixPath
import re
import signal
import subprocess
import sys
import tarfile
import time

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
HELPER="exploration/recovery_checkpoint/third633_canonical"
PREFIX="ordinary-5x5x5/recovered_third_1_33_63"
PUBLIC="185ce4579e28b6cdbc4bf6e2bf839867ec5c86c8"
RESEARCH="b5c03c4f1aad3e6718495e8f2fff075bdd5720c2"
R="exploration/recovered_second_frontier001/components/"
PLAN_PIN={"bytes":28341,"sha256":"eef6a02ccdfc3d17fae1a7faf7e1bf462bf570ca8f96713b4f0e43eb4a3f7f0e",
          "git_blob":"f7c14e2939694b70589a69856f3e844c39229541"}
PROTECTED_PIN={"bytes":366379,"sha256":"a8c390d262615c2ac50a7663e9ba0bed4f6f0821e9a6fc60cab5c23f7c5d4902",
               "git_blob":"363e128aff0e139160c0d32629331b1744eec317"}
MID_RESEARCH={"path":R+"midpoint117_ordinary001/verified.json","bytes":18932,
              "sha256":"71be2c8119ed157afa25606d1eb83f9066da3a447a5cd2f81189700b7bd75d0c",
              "git_blob":"83bb5a61def42ffd4a4efec0271346e2d0c29c9f"}
RECEIPTS={
 "early120":{"path":R+"remaining_fourth124_001/source_proof/complete/early120/verified.json",
             "bytes":5093,"sha256":"390c2e2e17c3f00e2a64638ef862ec293a088570151d501d159fd8cd2247703e",
             "git_blob":"cf4377412c512601529b4dd93ca7c8830d93d80c"},
 "fourth124":{"path":R+"remaining_fourth124_001/controller_proof/verified.json",
             "bytes":145877,"sha256":"82220e759b0bab410e29f4d66eb93610d1fd69e0007b9335c5de59a7ff139909",
             "git_blob":"1734c99a36edaf3eee45d8412976a905492fcd2d"},
 "third633":{"path":R+"third_1_33_63_001/verified.json","bytes":154691,
             "sha256":"8650eb75ff88cc6a1029b3685c78cd8f61e9a47253895fd7484060dad72e9fca",
             "git_blob":"d2e3483a4e685fed39d504d6d6034de20535dedc"},
}
FORMATS={
 "early120":("REMAINING-FOURTH124-VERIFIED-V1","complete_source",23,24),
 "fourth124":("REMAINING-FOURTH124-ORDINARY-COMPLETE-V1","complete_ordinary_fourth",936,937),
 "third633":("THIRD-1-33-63-ORDINARY-COMPLETE-V1","complete_ordinary_third",988,989),
}
assert str(HERE.relative_to(ROOT))==HELPER
ACTIVE=None
CANCELLED=False
DEADLINE=None

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def parse(raw,limit=8<<20):
    assert len(raw)<=limit
    def unique(items):
        value=dict(items);assert len(value)==len(items),"Duplicate JSON key";return value
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def path(root,name,exists=True):
    assert isinstance(name,str) and name and not PurePosixPath(name).is_absolute()
    assert str(PurePosixPath(name))==name and ".." not in PurePosixPath(name).parts
    result=Path(root)/name
    assert result.resolve()==result and result.is_relative_to(root)
    if exists:assert result.is_file() and not result.is_symlink(),name
    return result

def meta(p):
    p=Path(p);assert p.is_file() and not p.is_symlink()
    h=hashlib.sha256();size=0
    with p.open("rb") as stream:
        for block in iter(lambda:stream.read(1<<20),b""):
            size+=len(block);h.update(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def part(pin):
    assert type(pin["bytes"]) is int and pin["bytes"]>=0
    assert re.fullmatch("[0-9a-f]{64}",pin["sha256"])
    return {k:pin[k] for k in ("bytes","sha256")}

def git_blob(raw):
    return hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()

def check_raw(raw,pin):
    assert {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}==part(pin)
    if "git_blob" in pin:assert git_blob(raw)==pin["git_blob"]

def read(p):
    p=Path(p);assert p.is_file() and not p.is_symlink() and p.stat().st_size<=8<<20
    return parse(p.read_bytes())

def exact(p,raw):
    p=Path(p);assert p.resolve()==p
    p.parent.mkdir(parents=True,exist_ok=True)
    with p.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())

def atomic(p,value):
    p=Path(p);assert p.resolve()==p
    p.parent.mkdir(parents=True,exist_ok=True)
    tmp=p.with_name(p.name+".next");assert not tmp.is_symlink() and not p.is_symlink()
    with tmp.open("wb") as stream:
        raw=encoded(value);assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(tmp,p)

def merge(*maps):
    out={}
    for mapping in maps:
        assert isinstance(mapping,dict)
        for name,pin in mapping.items():
            assert not Path(name).is_absolute() and ".." not in Path(name).parts
            value=part(pin)
            assert name not in out or out[name]==value,("Conflicting input",name)
            out[name]=value
    return dict(sorted(out.items()))

def recheck(root,pins):
    for name,pin in pins.items():
        assert meta(path(root,name))==part(pin),("Changed input",name)

def git(*args):
    return subprocess.check_output(["git","-C",str(ROOT),*args],timeout=90)

def transformed(raw,item):
    check_raw(raw,item["source_pin"])
    if item["replacements"]:
        text=raw.decode("utf-8")
        for edit in item["replacements"]:
            assert text.count(edit["old"])==edit["count"]
            text=text.replace(edit["old"],edit["new"])
        raw=text.encode()
    check_raw(raw,item["target_pin"])
    return raw

def own(plan,root,side,group):
    suffix={"early120":"/early120/","fourth124":"/fourth124/","third633":"/opening/"}[group]
    selected=[item for item in plan["copy_files"] if suffix in item["target_path"]]
    key=side+"_path";pin=side+"_pin"
    return {item[key]:part(item[pin]) for item in selected}

def legacy(plan,root,canonical):
    name=plan["legacy_premise"]["target_path"]
    if not canonical:
        name=next(x["source_path"] for x in plan["copy_files"] if x["target_path"]==name)
    record=read(path(root,name))
    assert record["format"]=="OWNED124-LIFT-LEGACY-PREMISES-V1"
    assert len(record["proof_inputs"])==921
    return merge({"ordinary-5x5x5/"+n:p for n,p in record["proof_inputs"].items()})

def root_receipt(report,stage):
    fmt,field,count,_=FORMATS[stage]
    assert report["format"]==fmt and report[field] is True
    assert len(report["proof_inputs"])==count
    if stage=="early120":
        assert report["positions"]==report["direct_positions"]==report["runtime_replies"]==6441
        assert report["finite_positions"]==0 and report["excluded_positions"]==[]
        assert report["max_reply_remaining"]==0 and report["initial_forced_replies_checked"]==3
        assert report["runtime_restored_after_normal_and_nested_exception"] is True
    else:
        assert report["runtime_restored"] is True and report["loaded_repository_inputs_bound"] is True
        assert report["source_archives_replayed_here"] is False and report["opaque_child_payloads_preserved"] is True
        assert report["complete_second_claimed"] is False and report["first_class_claimed"] is False
        assert report["empty_board_claimed"] is False and report["concrete_Lean_instance_claimed"] is False
        assert report["actual_only_OWIN"] is True and report["full_board_DRAW_only"] is True
        loaded=report["loaded_repository_python_modules"]
        assert loaded==sorted(set(loaded)) and set(loaded)<=set(report["proof_inputs"])
        if stage=="fourth124":
            assert report["fifth_roots"]==117 and report["sixth_histories"]==13455
            assert report["seventh_histories"]==1520415 and report["actual_setup_H7_callbacks"]==753710
            assert report["actual_legacy_H7_callbacks"]==25990 and len(report["ordinary_fullplays"])==11
        else:
            assert report["fourth_roots"]==119 and report["fifth_histories"]==13923
            assert report["actual_O5_wins"]==13572 and report["midpoint_fifth_bindings"]==234
            assert report["remaining_fifth_bindings"]==117 and len(report["ordinary_fullplays"])==9

def get_plan():
    raw=(HERE/"plan_draft001.json").read_bytes();check_raw(raw,PLAN_PIN)
    plan=parse(raw)
    assert plan["format"]=="THIRD633-CANONICAL-RELOCATION-PLAN-V1"
    assert plan["public_base"]==PUBLIC and plan["public_prefix"]==PREFIX
    assert len(plan["copy_files"])==19
    assert plan["copy_summary"]["exact_executable_string_replacements"]==3
    assert [g["id"] for g in plan["gates"]]==list(FORMATS)
    for g in plan["gates"]:
        assert g["mode"]=="file" and g["proof_input_count"]==FORMATS[g["id"]][2]
    return plan

def protected(plan):
    p=path(ROOT,plan["prior_public_proof_inputs"]["path"])
    raw=p.read_bytes();check_raw(raw,PROTECTED_PIN)
    record=parse(raw)
    assert record["format"]=="PUBLIC185-PROTECTED-PROOF-INPUTS-V1"
    assert record["public_head"]==PUBLIC and len(record["files"])==1978
    return merge(record["files"])

def research_inputs(plan,reports):
    early=reports["early120"]["proof_inputs"]
    own_early=own(plan,ROOT,"source","early120")
    assert len(own_early)==8 and all(early[n]==p for n,p in own_early.items())
    external={n:p for n,p in early.items() if n not in own_early}
    assert len(external)==15 and all(n.startswith("ordinary-5x5x5/") for n in external)
    early=merge(external,own_early)
    fourth=merge(legacy(plan,ROOT,False),early,
        {RECEIPTS["early120"]["path"]:part(RECEIPTS["early120"])},
        own(plan,ROOT,"source","fourth124"))
    mid=read(path(ROOT,MID_RESEARCH["path"]))
    assert meta(path(ROOT,MID_RESEARCH["path"]))==part(MID_RESEARCH)
    assert mid["format"]=="MIDPOINT117-ORDINARY-FOURTH-COMPLETE-V1"
    assert mid["complete_ordinary_fourth"] is True and len(mid["proof_inputs"])==62
    third=merge(fourth,{RECEIPTS["fourth124"]["path"]:part(RECEIPTS["fourth124"])},
                mid["proof_inputs"],{MID_RESEARCH["path"]:part(MID_RESEARCH)},
                own(plan,ROOT,"source","third633"))
    expected={"early120":early,"fourth124":fourth,"third633":third}
    for stage,want in expected.items():
        assert reports[stage]["proof_inputs"]==want
        recheck(ROOT,want)
    return expected,external

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=parse(raw)
    assert spec["format"]=="THIRD633-CANONICAL-REPLAY-AUTHORITY-V1"
    assert spec["public_base"]==PUBLIC and spec["completed_research_checkpoint"]==RESEARCH
    assert spec["research_receipts"]==RECEIPTS and spec["research_midpoint_receipt"]==MID_RESEARCH
    assert spec["reference_plan"]==PLAN_PIN and spec["protected_input_record"]==PROTECTED_PIN
    assert spec["fresh_canonical_gates"]==3 and spec["old_receipts_to_install"]==0
    assert spec["source_bytes_changed_beyond_plan"] is False
    assert git("rev-parse","--verify",PUBLIC+"^{commit}").decode().strip()==PUBLIC
    assert git("rev-parse","--verify",RESEARCH+"^{commit}").decode().strip()==RESEARCH
    subprocess.run(["git","-C",str(ROOT),"merge-base","--is-ancestor",RESEARCH,"HEAD"],
                   check=True,timeout=30)
    required={HELPER+"/"+name for name in
              ("driver.py","default_check.py","ci.py","public_workflow.yml","public_readme.md","plan_draft001.json")}
    assert set(spec["files"])==required
    for name,pin in spec["files"].items():
        content=path(ROOT,name).read_bytes();check_raw(content,pin)
        if name.endswith(".py"):ast.parse(content,filename=name)
    plan=get_plan();prior=protected(plan)
    for item in plan["copy_files"]:
        content=path(ROOT,item["source_path"]).read_bytes()
        assert git("show",item["source_head"]+":"+item["source_path"])==content
        transformed(content,item)
        assert item["target_path"].startswith(PREFIX+"/") and item["target_path"] not in prior
    reports={}
    for stage,pin in RECEIPTS.items():
        raw=path(ROOT,pin["path"]).read_bytes();check_raw(raw,pin)
        assert git("show",RESEARCH+":"+pin["path"])==raw
        reports[stage]=parse(raw);root_receipt(reports[stage],stage)
    original,external=research_inputs(plan,reports)
    for name,pin in merge(legacy(plan,ROOT,False),external).items():
        assert prior.get(name)==pin,("Unprotected old premise",name)
    assert len(original["third633"])==988
    return spec,plan,prior,reports,external

def initializer_state(root,admitted):
    candidates=set()
    for name in admitted:
        for parent in (root/name).parents:
            if parent==root:break
            candidates.add(parent/"__init__.py")
    states={}
    for p in sorted(candidates):
        name=str(p.relative_to(root))
        if p.exists():
            assert name in admitted and meta(p)==admitted[name],("Unexpected initializer",name)
            states[name]=meta(p)
        else:states[name]=None
    return states

def prepare(run,spec,plan,prior):
    canonical=run/"canonical"
    assert not canonical.exists()
    archive=run/"public_base.tar"
    subprocess.run(["git","-C",str(ROOT),"archive","--format=tar","--output",str(archive),PUBLIC],
                   check=True,timeout=180)
    canonical.mkdir()
    with tarfile.open(archive,"r:") as bundle:
        members=bundle.getmembers()
        for m in members:
            target=canonical/m.name
            assert not PurePosixPath(m.name).is_absolute() and ".." not in PurePosixPath(m.name).parts
            assert target.resolve()==target and target.is_relative_to(canonical)
            assert m.isdir() or m.isfile(),"No links or devices in isolated archive"
        for m in members:
            target=canonical/m.name
            if m.isdir():target.mkdir(parents=True,exist_ok=True)
            else:
                stream=bundle.extractfile(m);assert stream is not None
                target.parent.mkdir(parents=True,exist_ok=True)
                with target.open("xb") as out:
                    while True:
                        block=stream.read(1<<20)
                        if not block:break
                        assert out.write(block)==len(block)
                os.chmod(target,m.mode&0o777)
    recheck(canonical,prior)
    assert not (canonical/PREFIX).exists()
    for item in plan["copy_files"]:
        raw=transformed(path(ROOT,item["source_path"]).read_bytes(),item)
        exact(path(canonical,item["target_path"],False),raw)
    for gate in plan["gates"]:assert not (canonical/gate["receipt"]).exists()
    admitted=merge(prior,{x["target_path"]:x["target_pin"] for x in plan["copy_files"]})
    states=initializer_state(canonical,admitted)
    for name in plan["initializer_policy"]["absent"]:assert not (canonical/name).exists()
    assert (canonical/PREFIX/"__init__.py").exists() is False
    mid=plan["completed_public_premise"];mid_path=path(canonical,mid["receipt_path"])
    assert meta(mid_path)==part(mid["receipt_pin"])
    release_raw=path(canonical,mid["release_path"]).read_bytes()
    assert git_blob(release_raw)==mid["release_git_blob"]
    prior_release=parse(release_raw)
    assert prior_release["all_five_fresh_canonical_gates_passed"] is True
    assert prior_release["complete_ordinary_fourth"] is True
    receipt=read(mid_path)
    assert receipt["complete_ordinary_fourth"] is True and len(receipt["proof_inputs"])==62
    assert receipt["midpoint"]=={"provider":"canonical","root":None}
    recheck(canonical,receipt["proof_inputs"])
    for name,pin in merge(receipt["proof_inputs"],{mid["receipt_path"]:meta(mid_path)}).items():
        assert prior.get(name)==pin
    atomic(run/"initializers.json",states)
    atomic(run/"preparation.json",{
        "format":"THIRD633-CANONICAL-PREPARATION-V1","public_base":PUBLIC,
        "source_checkpoint":RESEARCH,"prior_proof_inputs_rehashed":1978,
        "new_input_files":19,"historical_receipts_installed":False,
        "plan":meta(HERE/"plan_draft001.json"),"authority":meta(HERE/"authority.json"),
        "new_files":{x["target_path"]:part(x["target_pin"]) for x in plan["copy_files"]},
        "initializer_states":states})
    recheck(canonical,prior)
    return canonical

def translated(plan,name):
    matches=[x for x in plan["receipt_path_transport"] if name.startswith(x["source_prefix"])]
    assert len(matches)<=1
    if matches:
        x=matches[0];return x["target_prefix"]+name[len(x["source_prefix"]):]
    assert name.startswith("ordinary-5x5x5/"),("Unmapped research input",name)
    return name

def expected_inputs(plan,canonical,external):
    gates={g["id"]:g for g in plan["gates"]}
    early=merge(external,own(plan,canonical,"target","early120"))
    fourth=merge(legacy(plan,canonical,True),early,
        {gates["early120"]["receipt"]:meta(path(canonical,gates["early120"]["receipt"]))},
        own(plan,canonical,"target","fourth124"))
    result={"early120":early,"fourth124":fourth}
    if (canonical/gates["fourth124"]["receipt"]).is_file():
        mid=plan["completed_public_premise"]["receipt_path"];mr=read(path(canonical,mid))
        result["third633"]=merge(fourth,
            {gates["fourth124"]["receipt"]:meta(path(canonical,gates["fourth124"]["receipt"]))},
            mr["proof_inputs"],{mid:meta(path(canonical,mid))},own(plan,canonical,"target","third633"))
    return result

def compare(plan,canonical,stage,reference,current,want):
    root_receipt(current,stage)
    assert current["proof_inputs"]==want
    recheck(canonical,want)
    mapped=[translated(plan,name) for name in reference["proof_inputs"]]
    assert len(set(mapped))==len(mapped) and set(mapped)==set(want)
    a=copy.deepcopy(reference);b=copy.deepcopy(current)
    del a["proof_inputs"];del b["proof_inputs"]
    if "loaded_repository_python_modules" in a:
        old=a["loaded_repository_python_modules"];new=b["loaded_repository_python_modules"]
        mapped=[translated(plan,name) for name in old]
        assert len(mapped)==len(set(mapped))==len(new)
        assert sorted(mapped)==new and set(new)<=set(want)
        a["loaded_repository_python_modules"]=sorted(mapped)
    assert a==b,("Strict canonical semantic mismatch",stage,
                sorted(k for k in set(a)|set(b) if a.get(k)!=b.get(k)))
    return {"format":"THIRD633-CANONICAL-SEMANTIC-COMPARISON-V1","gate":stage,
            "strict_nonpath_semantics_equal":True,"numeric_counts_equal":True,
            "runtime_binding_equal":reference.get("runtime_binding_sha256",reference.get("binding_sha256"))
                                     ==current.get("runtime_binding_sha256",current.get("binding_sha256")),
            "exact_input_path_transport":True,"current_inputs_rehashed":len(want),
            "repository_module_paths_transported_and_sorted":True,
            "research_receipt":part(RECEIPTS[stage])}

def requested(sig,frame):
    global CANCELLED
    CANCELLED=True

def stop_process(proc):
    if proc is None:return
    try:os.killpg(proc.pid,signal.SIGTERM)
    except ProcessLookupError:pass
    until=time.monotonic()+3
    while proc.poll() is None and time.monotonic()<until:time.sleep(.05)
    try:os.killpg(proc.pid,signal.SIGKILL)
    except ProcessLookupError:pass
    proc.wait(timeout=10)

def command(run,name,argv,cwd,seconds):
    global ACTIVE
    assert re.fullmatch("[a-z0-9_]+",name)
    if CANCELLED:raise InterruptedError("Cancellation requested")
    available=DEADLINE-time.monotonic();assert available>0
    deadline=time.monotonic()+min(seconds,available)
    logfile=run/(name+".log")
    print(json.dumps({"phase":name,"started":True},sort_keys=True),flush=True)
    with logfile.open("xb") as stream:
        proc=subprocess.Popen([sys.executable,"-B","-u",*map(str,argv)],cwd=cwd,
             stdout=stream,stderr=subprocess.STDOUT,start_new_session=True,
             env={**os.environ,"PYTHONDONTWRITEBYTECODE":"1","PYTHONNOUSERSITE":"1",
                  "PYTHONHASHSEED":"0","PYTHONOPTIMIZE":""})
        ACTIVE=proc
        try:
            if CANCELLED:raise InterruptedError("Cancellation requested")
            while proc.poll() is None:
                if CANCELLED:raise InterruptedError("Cancellation requested")
                if time.monotonic()>deadline:raise TimeoutError("Bounded canonical phase timed out: "+name)
                time.sleep(.1)
            if CANCELLED:raise InterruptedError("Cancellation requested")
            assert proc.returncode==0,("Canonical phase failed",name,proc.returncode)
        except BaseException:
            stream.flush()
            with logfile.open("rb") as source:
                source.seek(max(0,logfile.stat().st_size-65536));raw=source.read()
            print("FAILED_PHASE_TAIL "+name+"\n"+raw.decode("utf-8",errors="replace"),flush=True)
            raise
        finally:
            stop_process(proc);ACTIVE=None
    print(json.dumps({"phase":name,"passed":True},sort_keys=True),flush=True)

def verify_default(run,canonical,stage,current,want):
    report=read(run/(stage+"_default.json"))
    assert report["format"]=="THIRD633-CANONICAL-DEFAULT-CHECK-V1"
    assert report["stage"]==stage and report["complete_default_contract"] is True
    assert report["runtime_restored"] is True
    plan=get_plan();gate=next(g for g in plan["gates"] if g["id"]==stage)
    receipt_path=path(canonical,gate["receipt"])
    assert report["receipt"]==meta(receipt_path)
    expected=merge(want,{gate["receipt"]:meta(receipt_path)})
    assert report["proof_inputs"]==expected and len(expected)==FORMATS[stage][3]
    assert report["first_callbacks"]=={"early120":4,"fourth124":117,"third633":119}[stage]
    assert report["validation_helper"]==meta(HERE/"default_check.py")
    assert set(report["loaded_repository_python_modules"])<=set(expected)
    recheck(canonical,expected)
    return {"receipt":meta(receipt_path),"default":meta(run/(stage+"_default.json")),
            "proof_inputs":len(want),"default_inputs":len(expected)}

def release(run,canonical,spec,plan,prior,status):
    assert set(status["passed"])==set(FORMATS) and not status["failed"]
    new={x["target_path"]:part(x["target_pin"]) for x in plan["copy_files"]}
    for gate in plan["gates"]:new[gate["receipt"]]=meta(path(canonical,gate["receipt"]))
    assert len(new)==22 and not set(new)&set(prior)
    recheck(canonical,new);recheck(canonical,prior)
    admitted=merge(prior,new)
    assert initializer_state(canonical,admitted)==read(run/"initializers.json")
    additions={
        PREFIX+"/README.md":HERE/"public_readme.md",
        PREFIX+"/ci.py":HERE/"ci.py",
        ".github/workflows/third633_composition.yml":HERE/"public_workflow.yml",
    }
    for name,donor in additions.items():
        target=path(canonical,name,False)
        assert not target.exists() and name not in prior
        exact(target,donor.read_bytes())
    tooling={name:meta(path(canonical,name)) for name in additions}
    final=read(path(canonical,plan["gates"][-1]["receipt"]))
    external={n:p for n,p in final["proof_inputs"].items() if n not in new}
    assert len(external)==967 and all(prior.get(n)==p for n,p in external.items())
    comparisons={}
    for stage in FORMATS:
        value=read(run/(stage+"_comparison.json"))
        assert value["strict_nonpath_semantics_equal"] is True and value["runtime_binding_equal"] is True
        comparisons[stage]=value
    value={"format":"THIRD633-PUBLIC-RELEASE-V1","public_base":PUBLIC,
        "completed_research_checkpoint":RESEARCH,
        "canonical_replay_head":os.environ.get("GITHUB_SHA"),
        "canonical_replay_run":os.environ.get("GITHUB_RUN_ID"),
        "canonical_replay_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "authority":meta(HERE/"authority.json"),"relocation_plan":meta(HERE/"plan_draft001.json"),
        "protected_input_record":PROTECTED_PIN,"prior_public_proof_inputs_rehashed":1978,
        "prior_public_proof_inputs_unchanged":True,"new_proof_files":22,
        "protected_proof_union_count":2000,"all_three_fresh_canonical_gates_passed":True,
        "all_fresh_default_contracts_passed":True,"all_numeric_semantics_preserved":True,
        "repository_module_paths_transported_exactly":True,"historical_receipts_installed":False,
        "exact_executable_import_replacements":3,"proof_files":dict(sorted(new.items())),
        "external_proof_inputs":dict(sorted(external.items())),"tooling_files":tooling,
        "gate_receipts":{g["id"]:{"path":g["receipt"],**meta(path(canonical,g["receipt"]))}
                         for g in plan["gates"]},
        "comparisons":comparisons,
        "scope":{"X3":[1,33,63],"before_O2":[31,62],"actual_O3":0,
                 "fourth_roots":119,"fifth_histories":13923,"actual_O5_wins":13572,
                 "midpoint_fifth_bindings":234,"remaining_fifth_bindings":117},
        "complete_early120_source":True,"complete_ordinary_fourth":True,
        "complete_ordinary_third":True,"complete_second_orbit":False,
        "complete_first_class":False,"ordinary_empty_board_solved":False,
        "new_concrete_Lean_instance":False,"fixed_O2_33_62_inventory_changed":False,
        "old_public_source_theorems_are_explicit_premises":True,
        "old_source_archives_replayed_here":False,
        "proof_boundary":"External Python/C++ certificates and fresh ordinary transport/composition replay."}
    exact(path(canonical,PREFIX+"/release.json",False),encoded(value))
    selected=merge(new,tooling,{PREFIX+"/release.json":meta(path(canonical,PREFIX+"/release.json"))})
    assert len(selected)==26
    for name,pin in selected.items():
        target=path(run/"publication",name,False);exact(target,path(canonical,name).read_bytes())
        assert meta(target)==pin
    atomic(run/"selected_files.json",selected)
    return meta(path(canonical,PREFIX+"/release.json"))

def run_all(run,expected):
    global DEADLINE
    assert not run.exists()
    run.mkdir(parents=True)
    status={"format":"THIRD633-CANONICAL-RUN-V1","passed":{},"failed":False,
            "complete_canonical_third":False,"all_three_fresh":False,
            "old_receipts_adopted":0,"public_base":PUBLIC,"research_checkpoint":RESEARCH}
    old={s:signal.getsignal(s) for s in (signal.SIGTERM,signal.SIGINT)}
    for s in old:signal.signal(s,requested)
    DEADLINE=time.monotonic()+9000
    lock=(run/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    try:
        spec,plan,prior,references,external=authenticate(expected)
        atomic(run/"authority_snapshot.json",spec)
        canonical=prepare(run,spec,plan,prior)
        status["prepared"]=True;atomic(run/"status.json",status)
        for gate in plan["gates"]:
            stage=gate["id"]
            assert all(dep in status["passed"] for dep in gate["needs"])
            recheck(canonical,prior)
            command(run,stage+"_full",[canonical/gate["entry"],*gate["args"]],
                    canonical,gate["timeout_seconds"])
            current=read(path(canonical,gate["receipt"]))
            wants=expected_inputs(plan,canonical,external)
            comparison=compare(plan,canonical,stage,references[stage],current,wants[stage])
            comparison["canonical_receipt"]=meta(path(canonical,gate["receipt"]))
            atomic(run/(stage+"_comparison.json"),comparison)
            command(run,stage+"_default",[HERE/"default_check.py","--root",canonical,
                    "--stage",stage,"--report",run/(stage+"_default.json")],canonical,300)
            checked=verify_default(run,canonical,stage,current,wants[stage])
            recheck(canonical,prior)
            admitted=merge(prior,{x["target_path"]:x["target_pin"] for x in plan["copy_files"]})
            assert initializer_state(canonical,admitted)==read(run/"initializers.json")
            status["passed"][stage]=checked;atomic(run/"status.json",status)
            print(json.dumps({"gate":stage,"fresh_full_gate_and_default":True,**checked},sort_keys=True),flush=True)
        status["release"]=release(run,canonical,spec,plan,prior,status)
        status["complete_canonical_third"]=True;status["all_three_fresh"]=True
    except BaseException as error:
        status["failed"]=True;status["failure_type"]=type(error).__name__
        status["failure"]=str(error)[:4096]
        raise
    finally:
        stop_process(ACTIVE)
        atomic(run/"status.json",status)
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
        for s,handler in old.items():signal.signal(s,handler)

def valid_passed(run,canonical,plan,stage,record,reference,external):
    gate=next(g for g in plan["gates"] if g["id"]==stage)
    assert meta(path(canonical,gate["receipt"]))==record["receipt"]
    assert meta(run/(stage+"_default.json"))==record["default"]
    current=read(path(canonical,gate["receipt"]))
    wanted=expected_inputs(plan,canonical,external)[stage]
    compare(plan,canonical,stage,reference,current,wanted)
    assert verify_default(run,canonical,stage,current,wanted)==record

def export(run,expected):
    spec,plan,prior,references,external=authenticate(expected)
    if not run.exists():run.mkdir(parents=True)
    lock=(run/"writer.lock").open("a")
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    oldmask=signal.pthread_sigmask(signal.SIG_BLOCK,{signal.SIGTERM,signal.SIGINT})
    try:
        status=read(run/"status.json") if (run/"status.json").is_file() else {
            "format":"THIRD633-CANONICAL-RUN-V1","passed":{},"failed":True,
            "complete_canonical_third":False,"all_three_fresh":False}
        assert set(status.get("passed",{}))<=set(FORMATS)
        canonical=run/"canonical";complete=False;failure=None
        selected={}
        if canonical.is_dir():
            for item in plan["copy_files"]:
                candidate=path(canonical,item["target_path"],False)
                if candidate.is_file():
                    assert meta(candidate)==part(item["target_pin"])
                    selected[item["target_path"]]=meta(candidate)
            for stage,record in status.get("passed",{}).items():
                valid_passed(run,canonical,plan,stage,record,references[stage],external)
                name=next(g["receipt"] for g in plan["gates"] if g["id"]==stage)
                selected[name]=meta(path(canonical,name))
            if status.get("complete_canonical_third"):
                assert status["failed"] is False and status["all_three_fresh"] is True
                assert set(status["passed"])==set(FORMATS)
                release_path=path(canonical,PREFIX+"/release.json")
                assert meta(release_path)==status["release"]
                final=read(release_path)
                assert final["format"]=="THIRD633-PUBLIC-RELEASE-V1"
                assert final["all_three_fresh_canonical_gates_passed"] is True
                assert final["all_fresh_default_contracts_passed"] is True
                assert final["proof_files"]==selected and len(selected)==22
                recheck(canonical,prior);recheck(canonical,selected)
                assert final["prior_public_proof_inputs_unchanged"] is True
                for name,pin in final["tooling_files"].items():
                    assert meta(path(canonical,name))==pin
                    selected[name]=pin
                selected[PREFIX+"/release.json"]=meta(release_path)
                assert read(run/"selected_files.json")==selected and len(selected)==26
                complete=True
        files={};recovery={};diagnostics={};total=0
        def add(destination,name,raw):
            nonlocal total
            assert name not in destination and len(raw)<=8<<20
            total+=len(raw);assert total<=16<<20
            destination[name]={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
                               "git_blob":git_blob(raw),"encoding":"base64",
                               "content":base64.b64encode(raw).decode()}
        for name,pin in sorted(selected.items()):
            raw=path(canonical,name).read_bytes();check_raw(raw,pin);add(files,name,raw)
        helper_names=("authority.json","plan_draft001.json","driver.py","default_check.py",
                      "ci.py","public_workflow.yml","public_readme.md")
        for name in helper_names:add(recovery,"helper/"+name,(HERE/name).read_bytes())
        add(recovery,"protected_inputs.json",path(ROOT,plan["prior_public_proof_inputs"]["path"]).read_bytes())
        for name in ("authority_snapshot.json","preparation.json","initializers.json","status.json","selected_files.json"):
            p=run/name
            if p.is_file():add(recovery,name,p.read_bytes())
        for stage in FORMATS:
            for ending in ("_comparison.json","_default.json"):
                p=run/(stage+ending)
                if p.is_file():add(recovery,p.name,p.read_bytes())
            gate=next(g for g in plan["gates"] if g["id"]==stage)
            receipt=canonical/gate["receipt"]
            if receipt.is_file() and stage not in status.get("passed",{}):
                add(diagnostics,"unaccepted_"+stage+"_verified.json",receipt.read_bytes())
            for suffix in ("_full.log","_default.log"):
                p=run/(stage+suffix)
                if p.is_file():
                    with p.open("rb") as stream:
                        stream.seek(max(0,p.stat().st_size-65536));raw=stream.read()
                    add(diagnostics,p.name+".tail",raw)
            metrics=receipt.with_name("metrics.json")
            if metrics.is_file():add(diagnostics,stage+"_metrics.json",metrics.read_bytes())
        value={"format":"THIRD633-CANONICAL-TEXT-BUNDLE-V1","complete_canonical_third":complete,
               "all_three_fresh_canonical_gates":complete,"old_receipts_adopted":0,
               "public_base":PUBLIC,"completed_research_checkpoint":RESEARCH,
               "source_head":os.environ.get("GITHUB_SHA"),"source_run":os.environ.get("GITHUB_RUN_ID"),
               "source_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
               "files":files,"recovery_files":recovery,"diagnostics":diagnostics,
               "status":status,"expanded_member_bytes":total,
               "complete_second_orbit":False,"complete_first_class":False,"empty_board_solved":False}
        raw=encoded(value);assert len(raw)<=24<<20
        packed=gzip.compress(raw,compresslevel=9,mtime=0)
        chunk_size=49152
        header={"format":"THIRD633-CANONICAL-RECOVERY-HEADER-V1",
                "complete_canonical_third":complete,"all_three_fresh":complete,
                "files":len(files),"recovery_files":len(recovery),"diagnostics":len(diagnostics),
                "gzip_bytes":len(packed),"gzip_sha256":hashlib.sha256(packed).hexdigest(),
                "raw_bytes":len(raw),"raw_sha256":hashlib.sha256(raw).hexdigest(),
                "chunks":(len(packed)+chunk_size-1)//chunk_size,"old_receipts_adopted":0}
        folder=run/"exports"/header["gzip_sha256"];folder.mkdir(parents=True,exist_ok=True)
        for name,content in (("bundle.json.gz",packed),("manifest.json",encoded(header))):
            p=folder/name
            if p.exists():assert p.read_bytes()==content
            else:exact(p,content)
        print("THIRD633_CANONICAL_BEGIN "+encoded(header).decode().strip(),flush=True)
        for i in range(0,len(packed),chunk_size):
            print("THIRD633_CANONICAL_CHUNK "+str(i//chunk_size)+" "+
                  base64.b64encode(packed[i:i+chunk_size]).decode(),flush=True)
        print("THIRD633_CANONICAL_END "+header["gzip_sha256"],flush=True)
        marker=folder/"stdout_complete.json"
        if marker.exists():assert read(marker)==header
        else:exact(marker,encoded(header))
        print("THIRD633_CANONICAL_EXPORTED "+encoded(header).decode().strip(),flush=True)
        if not complete:raise SystemExit("Only partial canonical output is available")
    finally:
        fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
        signal.pthread_sigmask(signal.SIG_SETMASK,oldmask)

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("mode",choices=("authenticate","run","export"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args()
    out=a.output.resolve()
    assert out==a.output.absolute() and out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    if a.mode=="authenticate":
        assert not out.exists()
        _,plan,prior,_,_=authenticate(a.authority_sha256)
        print(json.dumps({"completed_research_receipts":3,"canonical_fresh_gates_required":3,
                          "protected_public_inputs":len(prior),"selected_inputs":len(plan["copy_files"]),
                          "canonical_source_complete":False},sort_keys=True),flush=True)
    elif a.mode=="run":run_all(out,a.authority_sha256)
    else:export(out,a.authority_sha256)

if __name__=="__main__":
    main()
