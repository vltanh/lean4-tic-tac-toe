#!/usr/bin/env python3
"""Rebuild only the completed third package, then issue fresh canonical receipts.

No Git refs, index, branch, PR, or external repository files are changed.
All source data are exact authenticated Git bytes; historical receipts are not
installed. Each verification runs in a separate process with its original mode.
"""
if not __debug__:
    raise RuntimeError("Assertions must be enabled")
import argparse
from contextlib import contextmanager
import fcntl
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import signal
import subprocess
import sys
import tarfile
import time

PUBLIC_REF = "f7232aa80ceda17f7f09c7cc878d995440cc6618"
SOURCE_REF = "7ae28e5"
SECOND_REF = "8ff7c63cc5fa630e843e13b1f88114f2d5c1f3ad"
RESEARCH = "exploration/recovered_third_1_91_120/"
CANONICAL = "ordinary-5x5x5/recovered_third_1_91_120/"
PUBLIC_PRIOR_RECEIPT = "ordinary-5x5x5/owned124_openings/verified.json"
PUBLIC_PRIOR_BLOB = "33c9348ecf0f587ff2bcf6a912210438719fc424"
THIRD_RECEIPT_META = json.loads(r'''{"git_blob":"ede5f3e082b48add557cf8c3427426acd61ee55b","bytes":24655,"sha256":"4a018cc64d9be06a6069ac47cccfb8b9eb2d21be33c0f1ae39fa3762dbe85494"}''')
OLD_RECEIPT_META = json.loads(r'''{"git_blob":"2372f9e7476fdf1d2040e6e5f48320fd2d165d49","bytes":214763,"sha256":"4310265b11c96bf05ba2ac781e2eeef9f4e1634526a22554d421a64db4ee8763"}''')
EXTRA = json.loads(r'''{"opening_lifts/second.py":{"ref":"8ff7c63cc5fa630e843e13b1f88114f2d5c1f3ad","bytes":8704,"sha256":"263f7cc7043ed2419d2b000e1df25747af3d6edd2c37c7d5ad5890259d5ffc57","git_blob":"8b54ee50d88267680d3f70a1d0a90ec782ab2682"},"opening_lifts/second_verify.py":{"ref":"8ff7c63cc5fa630e843e13b1f88114f2d5c1f3ad","bytes":7707,"sha256":"128ecfaa1fa41a84d46aae3d4a7d0733f057d8f04962aa29e60634a1375efd6b","git_blob":"a11ac1f1ac9a532e021e8d9af58c74d86284d545"},"opening_lifts/second.md":{"ref":"8ff7c63cc5fa630e843e13b1f88114f2d5c1f3ad","bytes":1663,"sha256":"94dbf482e24127b73e3ad768ce2c0c1a54aeacff0a3cd036358e75e9bb4cb1e3","git_blob":"a648656abd3d28940a5de1aa6b2f8a38e019e16c"},"opening_lifts/second_geometry.json":{"ref":"8ff7c63cc5fa630e843e13b1f88114f2d5c1f3ad","bytes":403,"sha256":"095c01446bc1d380ef1a640afaa7344526f997c617ff2b268e27c064db85106e","git_blob":"92f13e70f16c18a239180264e5e7d153ab74d705"},"peer_pivot24_owned124/controller_proof/README.md":{"ref":"7ae28e5","bytes":5020,"sha256":"0e2716394e212c27751440146f00dc23f7039aa967d65c9dede1ad1ae656d0ae","git_blob":"a77a4be5288de9411c08e8156a644a01c66d50b0"}}''')
GATES = json.loads(r'''[{"id":"main31","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.normal31_main.source_proof.verify","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/normal31_main/source_proof/complete/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"early90","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_early90.source_proof.verify","args":["--frame","early90"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_early90/source_proof/complete/early90/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"owned94","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_early90.source_proof.verify","args":["--frame","owned94"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_early90/source_proof/complete/owned94/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"normal_prefix","kind":"composition","mode":"file","entry":"ordinary-5x5x5/recovered_third_1_91_120/normal_prefix/verify.py","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/normal_prefix/verified.json","dependencies":["main31","early90","owned94"],"complete_field":"complete_normal_fifth_family"},{"id":"owned43","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_owned124.source_proof.verify","args":["--marker","43"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_owned124/source_proof/complete/ghost43/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"owned81","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_owned124.source_proof.verify","args":["--marker","81"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_owned124/source_proof/complete/ghost81/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"owned100","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_owned124.source_proof.verify","args":["--marker","100"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_owned124/source_proof/complete/ghost100/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"forced_owned","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.root_pivot24_forced.source_proof.verify","args":["--branch","owned124"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/root_pivot24_forced/source_proof/complete/owned124/verified.json","dependencies":[],"complete_field":"complete_guard"},{"id":"owned_actual","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_owned124.controller_proof.verify_guards","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_owned124/controller_proof/complete/guards_verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"owned_controller","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_owned124.controller_proof.verify","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_owned124/controller_proof/complete/verified.json","dependencies":["owned43","owned81","owned100","forced_owned","owned_actual"],"complete_field":"complete_fourth"},{"id":"early43","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_early0.source_proof.verify","args":["--marker","43"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_early0/source_proof/complete/ghost43/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"early81","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_early0.source_proof.verify","args":["--marker","81"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_early0/source_proof/complete/ghost81/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"forced_early","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.root_pivot24_forced.source_proof.verify","args":["--branch","early0"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/root_pivot24_forced/source_proof/complete/early0/verified.json","dependencies":[],"complete_field":"complete_guard"},{"id":"early_actual","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_early0.actual_guards.source_proof.verify","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_early0/actual_guards/source_proof/complete001/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"special100","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_early0_special100.verify","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_early0_special100/complete001/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"ordinary100","kind":"ingredient","mode":"module","entry":"recovered_third_1_91_120.peer_pivot24_early0.early100_ordinary.source_proof.verify","args":["--frame","early100"],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_early0/early100_ordinary/source_proof/complete/early100/verified.json","dependencies":[],"complete_field":"complete_source"},{"id":"early_controller","kind":"composition","mode":"file","entry":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_early0/controller_proof/verify.py","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/peer_pivot24_early0/controller_proof/complete001/verified.json","dependencies":["early43","early81","forced_early","early_actual","special100","ordinary100"],"complete_field":"complete_fourth"},{"id":"old_fourths","kind":"composition","mode":"file","entry":"ordinary-5x5x5/recovered_third_1_91_120/opening_lifts/old_fourths_verify.py","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/opening_lifts/old_fourths_verified.json","dependencies":[],"complete_field":"complete_fourth_interfaces"},{"id":"third","kind":"composition","mode":"file","entry":"ordinary-5x5x5/recovered_third_1_91_120/opening_lifts/verify.py","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/opening_lifts/verified.json","dependencies":["normal_prefix","owned_controller","early_controller"],"complete_field":"complete_third"},{"id":"seconds","kind":"composition","mode":"file","entry":"ordinary-5x5x5/recovered_third_1_91_120/opening_lifts/second_verify.py","args":[],"receipt":"ordinary-5x5x5/recovered_third_1_91_120/opening_lifts/second_verified.json","dependencies":["third","old_fourths"],"complete_field":"complete_second_positions"}]''')
BY_ID = {g["id"]:g for g in GATES}
assert len(GATES) == len(BY_ID) == 20
assert sum(g["mode"] == "module" for g in GATES) == 15
assert sum(g["mode"] == "file" for g in GATES) == 5
PACKAGE_INIT = '"""Finite source contracts and ordinary compositions for {1,91,120}."""\n'
FORMAT = "THIRD31-CANONICAL-RECOVERY-V1"


def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",",":"),
                       allow_nan=False, ensure_ascii=False)+"\n").encode("utf-8")


def unique(pairs):
    result = dict(pairs)
    if len(result) != len(pairs):
        raise ValueError("Duplicate JSON keys")
    return result


def read_json(raw):
    def bad(value):
        raise ValueError("Nonfinite JSON: "+value)
    return json.loads(raw, object_pairs_hook=unique, parse_constant=bad)


def metadata(raw):
    return {"bytes":len(raw), "sha256":hashlib.sha256(raw).hexdigest()}


def git_blob(raw):
    return hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()


def checked_bytes(raw, pin, label):
    assert metadata(raw) == {k:pin[k] for k in ("bytes","sha256")}, ("Input changed",label)
    if "git_blob" in pin:
        assert git_blob(raw) == pin["git_blob"], ("Git blob changed",label)
    return raw


def local_path(root, name):
    rel = PurePosixPath(name)
    assert str(rel) == name and not rel.is_absolute() and ".." not in rel.parts, name
    path = (root/Path(*rel.parts)).resolve()
    assert path.is_relative_to(root) and str(path.relative_to(root)) == name, name
    return path


def git_read(repo, ref, path):
    assert not ref.startswith("-") and ":" not in ref and "\0" not in path
    return subprocess.run(["git","-C",str(repo),"show",f"{ref}:{path}"],
                          check=True, capture_output=True, timeout=60).stdout


def git_commit(repo, ref):
    raw = subprocess.run(["git","-C",str(repo),"rev-parse","--verify",ref+"^{commit}"],
                         check=True, capture_output=True, timeout=30).stdout
    sha = raw.decode().strip()
    assert len(sha) == 40 and all(c in "0123456789abcdef" for c in sha)
    return sha


def atomic(path, raw):
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(path.name+f".tmp.{os.getpid()}")
    with tmp.open("xb") as stream:
        stream.write(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(tmp,path)


def emit(tag, value):
    print(tag+" "+json.dumps(value, sort_keys=True, separators=(",",":"),
                            ensure_ascii=False, allow_nan=False), flush=True)


def emit_file(target, name, reason):
    raw = local_path(target,name).read_bytes()
    emit("FIVECUBE_CANONICAL_FILE",
         {"path":name,"content":raw.decode("utf-8"),**metadata(raw),
          "git_blob":git_blob(raw),"reason":reason})


@contextmanager
def lock(path, blocking=False):
    path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("a+b") as stream:
        fcntl.flock(stream.fileno(),fcntl.LOCK_EX|(0 if blocking else fcntl.LOCK_NB))
        try:
            yield
        finally:
            fcntl.flock(stream.fileno(),fcntl.LOCK_UN)


def state_path(target):
    return target/".third31_recovery"


def read_plan(target):
    return read_json((state_path(target)/"plan.json").read_bytes())


def read_state(target):
    return read_json((state_path(target)/"state.json").read_bytes())


def change_state(target, mutate):
    base=state_path(target)
    with lock(base/"state.lock",blocking=True):
        state=read_state(target)
        mutate(state)
        atomic(base/"state.json",encoded(state))
    return state


def extract_public(repo, target):
    assert not target.exists() or not any(target.iterdir()), "Target must be empty"
    target.mkdir(parents=True,exist_ok=True)
    proc=subprocess.Popen(["git","-C",str(repo),"archive","--format=tar",PUBLIC_REF],
                          stdout=subprocess.PIPE)
    try:
        with tarfile.open(fileobj=proc.stdout,mode="r|") as archive:
            for member in archive:
                name=member.name.rstrip("/")
                if not name:
                    continue
                path=local_path(target,name)
                assert member.isdir() or member.isfile(), ("Unsupported archive member",name)
                if member.isdir():
                    path.mkdir(parents=True,exist_ok=True)
                else:
                    path.parent.mkdir(parents=True,exist_ok=True)
                    src=archive.extractfile(member)
                    assert src is not None
                    with path.open("xb") as out:
                        while True:
                            block=src.read(1<<20)
                            if not block:
                                break
                            out.write(block)
                    path.chmod(member.mode&0o777)
        assert proc.wait(timeout=60)==0
    finally:
        if proc.poll() is None:
            proc.kill()
            proc.wait()


def substitute(text, old, new, count, label, changes):
    assert text.count(old)==count, ("Unexpected relocation shape",label,old,text.count(old))
    changes.append({"old":old,"new":new,"count":count})
    return text.replace(old,new)


def relocate(rel, raw):
    if not rel.endswith((".py",".md")):
        return raw,[]
    text=raw.decode("utf-8")
    changes=[]
    if rel in ("peer_pivot24_owned124/controller_proof/controller.py",
               "peer_pivot24_owned124/controller_proof/guards.py"):
        text=substitute(text,"sys.path.insert(0,str(d.ROOT))",
                        "sys.path.insert(0,str(d.CASE))",1,rel,changes)
        text=substitute(text,"from exploration.recovered_third_1_91_120.",
                        "from recovered_third_1_91_120.",1,rel,changes)
    elif rel=="peer_pivot24_early0/controller_proof/source.py":
        text=substitute(text,"sys.path[:0]=[str(ROOT),str(CASE)]",
                        "sys.path[:0]=[str(CASE)]",1,rel,changes)
        text=substitute(text,"from exploration.recovered_third_1_91_120.",
                        "from recovered_third_1_91_120.",5,rel,changes)
    elif rel=="opening_lifts/old_fourths.py":
        text=substitute(text,"sys.path[:0]=[str(d.ROOT/'exploration/recovered_next_global'),str(d.CASE)]",
                        "sys.path[:0]=[str(d.CASE)]",1,rel,changes)
        text=substitute(text,"from owned124_lifts import source as prior",
                        "from owned124_openings import source as prior",1,rel,changes)
    if rel in ("peer_pivot24_owned124/controller_proof/verify.py",
               "peer_pivot24_owned124/controller_proof/README.md",
               "peer_pivot24_early0/controller_proof/verify.py"):
        text=substitute(text,"FiveCube.CounterDefenseGeneral.two_endpoint_nonloss_of_books",
                        "FiveCube.CounterDefense.two_endpoint_nonloss_of_books",1,rel,changes)
    if rel.endswith(".md"):
        for old,new in ((RESEARCH,CANONICAL),
                        ("exploration.recovered_third_1_91_120.",
                         "recovered_third_1_91_120.")):
            if old in text:
                count=text.count(old)
                text=substitute(text,old,new,count,rel,changes)
    if rel.endswith(".py"):
        assert "exploration." not in text and "exploration/" not in text, ("Research reference",rel)
        compile(text,rel,"exec")
    return text.encode("utf-8"),changes


def validate_inputs(target, plan):
    for name,pin in plan["immutable_files"].items():
        checked_bytes(local_path(target,name).read_bytes(),pin,name)
    for name,pin in plan["shared_public_inputs"].items():
        checked_bytes(local_path(target,name).read_bytes(),pin,name)
    raw=local_path(target,PUBLIC_PRIOR_RECEIPT).read_bytes()
    assert git_blob(raw)==PUBLIC_PRIOR_BLOB, "Public prior receipt changed"
    assert read_json(raw)["complete"] is True


def validate_receipt(target, gate):
    path=local_path(target,gate["receipt"])
    raw=path.read_bytes()
    report=read_json(raw)
    assert report[gate["complete_field"]] is True, ("Incomplete gate",gate["id"])
    pins=report["proof_inputs"]
    assert isinstance(pins,dict) and pins
    for name,pin in pins.items():
        assert name.startswith(("ordinary-5x5x5/","TicTacToe/")), ("Nonpublic proof input",name)
        checked_bytes(local_path(target,name).read_bytes(),pin,name)
    return {**metadata(raw),"git_blob":git_blob(raw),"proof_inputs":len(pins)}


def prepare(args):
    repo=args.source_repo.resolve()
    target=args.target.resolve()
    assert repo!=target and not target.is_relative_to(repo), "Use an isolated public target"
    source_commit=git_commit(repo,SOURCE_REF)
    assert source_commit.startswith(SOURCE_REF)
    assert git_commit(repo,SECOND_REF)==SECOND_REF
    assert git_commit(repo,PUBLIC_REF)==PUBLIC_REF
    if args.create_target:
        extract_public(repo,target)
    assert target.is_dir()
    package=local_path(target,CANONICAL.rstrip("/"))
    assert not package.exists(), "Refusing to overwrite a canonical package"
    assert not state_path(target).exists(), "Recovery state already exists"

    third_raw=checked_bytes(git_read(repo,SOURCE_REF,RESEARCH+"opening_lifts/verified.json"),
                            THIRD_RECEIPT_META,"research third receipt")
    old_raw=checked_bytes(git_read(repo,SOURCE_REF,RESEARCH+"opening_lifts/old_fourths_verified.json"),
                          OLD_RECEIPT_META,"research prior-fourths receipt")
    third,old=read_json(third_raw),read_json(old_raw)
    assert third["complete_third"] is True and len(third["proof_inputs"])==136
    assert old["complete_fourth_interfaces"] is True
    selected={}
    shared={}
    skipped=[]
    for name,pin in third["proof_inputs"].items():
        raw=checked_bytes(git_read(repo,SOURCE_REF,name),pin,name)
        if name.startswith(RESEARCH):
            if name.endswith("verified.json"):
                skipped.append(name)
            else:
                selected[name]={"raw":raw,"ref":source_commit,"pin":pin}
        else:
            assert name.startswith(("ordinary-5x5x5/","TicTacToe/"))
            checked_bytes(local_path(target,name).read_bytes(),pin,name)
            shared[name]=pin
    assert len(shared)==32 and len(skipped)==17
    for name,pin in old["proof_inputs"].items():
        if name.startswith(RESEARCH) and name not in selected:
            assert not name.endswith("verified.json")
            raw=checked_bytes(git_read(repo,SOURCE_REF,name),pin,name)
            selected[name]={"raw":raw,"ref":source_commit,"pin":pin}
    for rel,pin in EXTRA.items():
        name=RESEARCH+rel
        raw=checked_bytes(git_read(repo,pin["ref"],name),pin,name)
        assert name not in selected
        selected[name]={"raw":raw,"ref":git_commit(repo,pin["ref"]),"pin":pin}
    prior=local_path(target,PUBLIC_PRIOR_RECEIPT).read_bytes()
    assert git_blob(prior)==PUBLIC_PRIOR_BLOB and read_json(prior)["complete"] is True

    # Validate every byte and every relocation before writing the new package.
    prepared={}
    entries=[]
    for name,item in sorted(selected.items()):
        rel=name[len(RESEARCH):]
        dest=CANONICAL+rel
        out,changes=relocate(rel,item["raw"])
        prepared[dest]=out
        entries.append({"path":dest,**metadata(out),"git_blob":git_blob(out),
                        "source_path":name,"source_ref":item["ref"],
                        "source_git_blob":git_blob(item["raw"]),
                        "unchanged":not changes,"changes":changes})
    init_name=CANONICAL+"__init__.py"
    assert init_name not in prepared
    prepared[init_name]=PACKAGE_INIT.encode()
    entries.append({"path":init_name,**metadata(prepared[init_name]),
                    "git_blob":git_blob(prepared[init_name]),"unchanged":False,
                    "changes":[{"reason":"Inert canonical package initializer"}]})
    assert not any(name.endswith("verified.json") for name in prepared)
    assert len({g["receipt"] for g in GATES})==20
    assert {CANONICAL+n[len(RESEARCH):] for n in skipped}<={g["receipt"] for g in GATES}
    for name,raw in prepared.items():
        path=local_path(target,name)
        assert not path.exists()
        atomic(path,raw)
    for gate in GATES:
        assert not local_path(target,gate["receipt"]).exists()
    plan={"format":FORMAT,"public_base":PUBLIC_REF,"research_source":source_commit,
          "second_source":SECOND_REF,"proof_receipts_copied":False,
          "historical_receipts_omitted":sorted(skipped),
          "immutable_files":{e["path"]:{k:e[k] for k in ("bytes","sha256","git_blob")} for e in entries},
          "shared_public_inputs":shared,"files":entries,"gates":GATES}
    base=state_path(target)
    atomic(base/"plan.json",encoded(plan))
    atomic(base/"state.json",encoded({"format":FORMAT,"passed":{},"failed":{}}))
    validate_inputs(target,plan)
    emit("FIVECUBE_CANONICAL_PLAN",plan)
    for entry in entries:
        if not entry["unchanged"]:
            emit_file(target,entry["path"],"canonical relocation")
    emit("FIVECUBE_CANONICAL_PROGRESS",{"prepared":True,"files":len(entries),
                                       "gates":20,"complete":False})


def gate_command(target, gate, python):
    head=[python,"-B","-u"]
    if gate["mode"]=="module":
        head+=["-m",gate["entry"]]
    else:
        assert gate["mode"]=="file"
        head+=[str(local_path(target,gate["entry"]))]
    return head+gate["args"]


def run_gate(args, ident):
    target=args.target.resolve()
    gate=BY_ID[ident]
    base=state_path(target)
    with lock(base/(ident+".lock")):
        plan=read_plan(target)
        assert plan["format"]==FORMAT and plan["gates"]==GATES
        validate_inputs(target,plan)
        state=read_state(target)
        for dependency in gate["dependencies"]:
            assert dependency in state["passed"], ("Missing completed dependency",ident,dependency)
            actual=validate_receipt(target,BY_ID[dependency])
            assert actual==state["passed"][dependency]["receipt"], ("Dependency changed",dependency)
        receipt=local_path(target,gate["receipt"])
        if ident in state["passed"]:
            assert args.resume, ("Already replayed; use --resume",ident)
            actual=validate_receipt(target,gate)
            assert actual==state["passed"][ident]["receipt"]
            emit_file(target,gate["receipt"],"fresh replay resumed")
            emit("FIVECUBE_CANONICAL_PROGRESS",{"gate":ident,"status":"already passed","receipt":actual})
            return
        assert not receipt.exists(), ("Untracked receipt; refusing adoption",gate["receipt"])
        env=os.environ.copy()
        env["PYTHONPATH"]=str(target/"ordinary-5x5x5")
        env["PYTHONNOUSERSITE"]="1"
        env["PYTHONDONTWRITEBYTECODE"]="1"
        env["PYTHONHASHSEED"]="0"
        env.pop("PYTHONOPTIMIZE",None)
        command=gate_command(target,gate,args.python)
        emit("FIVECUBE_CANONICAL_PROGRESS",{"gate":ident,"status":"running",
                                           "command":command,"dependencies":gate["dependencies"]})
        started=time.monotonic()
        log=base/"logs"/(ident+f".{time.time_ns()}.log")
        log.parent.mkdir(parents=True,exist_ok=True)
        try:
            # Stream stdout/stderr to Actions while retaining an artifact copy.
            # A separate process group permits a bounded timeout without leaving
            # fixture subprocesses or native checkers running after failure.
            proc=subprocess.Popen(command,cwd=target,env=env,stdout=subprocess.PIPE,
                                  stderr=subprocess.STDOUT,start_new_session=True)
            deadline=started+args.timeout
            import selectors
            selector=selectors.DefaultSelector()
            selector.register(proc.stdout,selectors.EVENT_READ)
            with log.open("xb") as stream:
                while selector.get_map():
                    remaining=deadline-time.monotonic()
                    if remaining<=0:
                        raise TimeoutError("Gate timeout: "+ident)
                    for key,_ in selector.select(min(remaining,5)):
                        block=os.read(key.fileobj.fileno(),65536)
                        if block:
                            stream.write(block)
                            stream.flush()
                            sys.stdout.buffer.write(block)
                            sys.stdout.buffer.flush()
                        else:
                            selector.unregister(key.fileobj)
                returncode=proc.wait(timeout=max(1,deadline-time.monotonic()))
                assert returncode==0, ("Gate failed",ident,returncode)
            validate_inputs(target,plan)
            checked=validate_receipt(target,gate)
        except BaseException as error:
            if "proc" in locals():
                try:
                    os.killpg(proc.pid,signal.SIGKILL)
                except ProcessLookupError:
                    pass
                proc.wait()
            # No failed attempt may leave a default completed receipt installed.
            if receipt.exists():
                quarantine=base/"failed_receipts"/(ident+f".{os.getpid()}.json")
                quarantine.parent.mkdir(parents=True,exist_ok=True)
                os.replace(receipt,quarantine)
            def fail(state):
                state["failed"][ident]={"error":str(error),"seconds":time.monotonic()-started}
            change_state(target,fail)
            emit("FIVECUBE_CANONICAL_PROGRESS",{"gate":ident,"status":"failed","error":str(error)})
            raise
        result={"receipt":checked,"mode":gate["mode"],"seconds":time.monotonic()-started}
        def success(state):
            state["passed"][ident]=result
            state["failed"].pop(ident,None)
        change_state(target,success)
        emit_file(target,gate["receipt"],"fresh canonical replay")
        emit("FIVECUBE_CANONICAL_PROGRESS",{"gate":ident,"status":"passed",**result})


def emit_manifest(args):
    target=args.target.resolve()
    plan,state=read_plan(target),read_state(target)
    validate_inputs(target,plan)
    entries=list(plan["files"])
    for gate in GATES:
        if gate["id"] in state["passed"]:
            pin=validate_receipt(target,gate)
            assert pin==state["passed"][gate["id"]]["receipt"]
            entries.append({"path":gate["receipt"],**{k:pin[k] for k in ("bytes","sha256","git_blob")},
                            "fresh_gate":gate["id"],"unchanged":False})
            if args.contents:
                emit_file(target,gate["receipt"],"fresh canonical replay")
    if args.contents:
        for entry in plan["files"]:
            if not entry["unchanged"]:
                emit_file(target,entry["path"],"canonical relocation")
    result={"format":FORMAT,"public_base":PUBLIC_REF,"research_source":plan["research_source"],
            "second_source":SECOND_REF,"complete":len(state["passed"])==20,
            "gates_passed":sorted(state["passed"]),"gates_pending":[g["id"] for g in GATES if g["id"] not in state["passed"]],
            "files":entries,"file_count":len(entries),"total_bytes":sum(e["bytes"] for e in entries),
            "historical_receipts_installed":False}
    raw=encoded(result)
    atomic(state_path(target)/"selected_files.json",raw)
    emit("FIVECUBE_CANONICAL_MANIFEST",result)
    return result


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    sub=parser.add_subparsers(dest="action",required=True)
    p=sub.add_parser("prepare")
    p.add_argument("--source-repo",type=Path,required=True)
    p.add_argument("--target",type=Path,required=True)
    p.add_argument("--create-target",action="store_true")
    r=sub.add_parser("run")
    r.add_argument("--target",type=Path,required=True)
    r.add_argument("--gates",nargs="+",choices=["all",*BY_ID],default=["all"])
    r.add_argument("--python",default=sys.executable)
    r.add_argument("--timeout",type=float,default=7200)
    r.add_argument("--resume",action="store_true")
    e=sub.add_parser("emit")
    e.add_argument("--target",type=Path,required=True)
    e.add_argument("--contents",action="store_true")
    sub.add_parser("plan")
    args=parser.parse_args()
    if args.action=="prepare":
        prepare(args)
    elif args.action=="run":
        assert args.timeout>0
        ids=[g["id"] for g in GATES] if args.gates==["all"] else args.gates
        assert "all" not in ids and len(ids)==len(set(ids))
        try:
            for ident in ids:
                run_gate(args,ident)
        finally:
            emit_manifest(argparse.Namespace(target=args.target,contents=False))
    elif args.action=="emit":
        emit_manifest(args)
    else:
        emit("FIVECUBE_CANONICAL_GATE_PLAN",{"format":FORMAT,"gates":GATES})


if __name__=="__main__":
    main()
