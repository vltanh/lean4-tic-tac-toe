"""Exact byte closure and bounded data access for the main60 local source."""
if not __debug__:
    raise RuntimeError("Assertions required")
from array import array
from contextlib import contextmanager
import hashlib
import json
import os
from pathlib import Path
import signal
import sys
if __package__:
    from . import domains as d
    from . import policy as p
else:
    import domains as d
    import policy as p

HERE=Path(__file__).resolve().parent
ROOT=d.ROOT
CASE=d.CASE
OWN=("__init__.py","domains.py","policy.py","common.py","assemble.py","source.py",
     "source_check.cpp","gate.py","restore.py","restore_pilot.py","durable.py","transport.py","driver.py")
DATA=("source.json","source.coverage","policies.jsonl","index.json","assembly.json")
COMPLETION_FLAGS=("fresh_all_original_local_games","fresh_every_direct_matching",
    "fresh_every_finite_terminal","native_geometry_matches_python",
    "all_policy_values_preserved","all_runtime_interfaces_checked",
    "runtime_restored_after_normal_and_nested_exception",
    "closed_instances_reject_reply_and_step","full_board_DRAW_tested",
    "no_virtual_OWIN","loaded_repository_python_inputs_bound")
LIMITS={"rss_kib":245760,"restore_seconds":900,"assemble_seconds":900,
    "phase_seconds":1800,"aggregate_seconds":600,"overall_seconds":14400,
    "gzip_part_bytes":1<<20,"max_source_bytes":64<<20,
    "max_export_raw_bytes":256<<20,"max_export_files":512,"max_export_objects":512,
    "max_export_gzip_bytes":48<<20,"max_export_stdout_bytes":72<<20}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        result=dict(pairs);assert len(result)==len(pairs),"Duplicate JSON key"
        return result
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=8<<20):
    path=Path(path)
    assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    return read(path.read_bytes())

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    digest=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):
            digest.update(raw);size+=len(raw)
    return {"bytes":size,"sha256":digest.hexdigest()}

def relative(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts and "\\" not in name
    path=ROOT/name
    assert path.resolve()==path and not path.is_symlink(),name
    return path

def safe(name):
    path=relative(name);assert path.is_file(),name
    return path

def check_raw(raw,pin):
    assert raw_meta(raw)==part(pin)
    if "git_blob" in pin:
        assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==pin["git_blob"]

def recheck(pins):
    for name,pin in pins.items():
        path=safe(name);assert meta(path)==part(pin),name
        if "git_blob" in pin:check_raw(path.read_bytes(),pin)

def merge(pins,more):
    for name,pin in more.items():
        value=part(pin)
        if name in pins:assert pins[name]==value,("Conflicting pin",name)
        pins[name]=value

def exact(path,raw,allowed=None):
    path=Path(path)
    assert path.resolve()==path and not path.is_symlink()
    if allowed is None:
        assert path.is_relative_to(HERE)
    else:
        assert str(path.relative_to(ROOT)) in allowed
        check_raw(raw,allowed[str(path.relative_to(ROOT))])
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert path.read_bytes()==raw
        return
    temporary=path.with_name(path.name+".next");assert not temporary.exists()
    with temporary.open("xb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)

def binary(path):
    assert meta(path)["bytes"]==4*d.TOTAL
    result=array("I")
    assert result.itemsize==4
    with Path(path).open("rb") as stream:result.fromfile(stream,d.TOTAL)
    assert len(result)==d.TOTAL
    if sys.byteorder!="little":result.byteswap()
    return result

def rss():
    value=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert value<=LIMITS["rss_kib"],("Main60 source RSS cap",value)
    return value

@contextmanager
def deadline(seconds):
    assert 0<seconds<=LIMITS["overall_seconds"] and signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    old=signal.getsignal(signal.SIGALRM)
    def stop(*_):raise TimeoutError("Bounded main60 source phase")
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:yield
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

@contextmanager
def protected():
    old={sig:signal.signal(sig,signal.SIG_IGN) for sig in (signal.SIGTERM,signal.SIGINT)}
    try:yield
    finally:
        for sig,handler in old.items():signal.signal(sig,handler)

def loaded_bound(pins):
    names=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT))
                assert pins.get(name)==meta(path),("Unbound loaded Python",name)
                names.append(name)
    return sorted(set(names))

def authority(expected=None):
    path=HERE/"authority.json";raw=path.read_bytes()
    if expected is not None:assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-WHOLE-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT))
    assert spec["base_x"]==sorted(d.BASE) and spec["before_o6"]==sorted(d.BEFORE)
    assert spec["finite_expected"]==p.FINITE_EXPECTED and spec["limits"]==LIMITS
    assert spec["local_H7_only"] is True and spec["ordinary_opening_complete"] is False
    assert spec["candidate_inputs_supply_no_validity"] is True
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    for name,pin in spec["code"].items():assert part(spec["files"][name])==part(pin)
    recheck(spec["files"])
    for name in spec["absent_initializers"]:assert not relative(name).exists(),name
    assert meta(HERE/"premises.json")==part(spec["premises"])
    return spec

def premises(spec=None):
    spec=authority() if spec is None else spec
    plan=load(HERE/"premises.json",8<<20)
    assert plan["format"]=="MAIN60-WHOLE-PREMISES-V1"
    assert plan["prefix"]==str(HERE.relative_to(ROOT)) and plan["basis"]==spec["basis"]
    assert plan["base_x"]==sorted(d.BASE) and plan["before_o6"]==sorted(d.BEFORE)
    assert len(plan["finite_providers"])==27 and len(plan["quiet_providers"])==2
    assert len({item["name"] for item in plan["finite_providers"]})==27
    assert len(plan["bootstrap_inputs"])>=51
    assert set(plan["baseline"])=={"selector.bin","retained.json","classification.bin"}
    for name,pin in plan["bootstrap_inputs"].items():
        assert part(plan["proof_inputs"][name])==part(pin)
    assert len(finite_indices(plan))==p.FINITE_ROOTS
    quiet=[i for item in plan["quiet_providers"] for i in item["indices"]]
    assert len(quiet)==len(set(quiet))==p.QUIET_FLATS
    return plan

def finite_indices(plan):
    values=[]
    for provider in plan["finite_providers"]:
        indices=provider["indices"]
        assert indices==sorted(set(indices)) and all(type(i) is int and 0<=i<d.TOTAL for i in indices)
        values.extend(indices)
    assert len(values)==len(set(values))==p.FINITE_ROOTS
    return sorted(values)

def static_inputs(spec,plan):
    pins={}
    merge(pins,{name:pin for name,pin in plan["proof_inputs"].items()
                if name not in plan["bootstrap_inputs"]})
    merge(pins,spec["files"])
    name=str((HERE/"authority.json").relative_to(ROOT));pins[name]=meta(HERE/"authority.json")
    recheck(pins)
    return dict(sorted(pins.items()))

def prepared_inputs(spec,plan):
    pins=static_inputs(spec,plan)
    merge(pins,plan["bootstrap_inputs"])
    recheck(pins)
    for provider in plan.get("provenance_receipts",[]):receipt(plan,provider)
    return dict(sorted(pins.items()))

def data_inputs(spec,plan,out):
    pins=prepared_inputs(spec,plan)
    merge(pins,{str((out/name).relative_to(ROOT)):meta(out/name) for name in DATA})
    return dict(sorted(pins.items()))

def phase_names(plan):
    return ["native","local","interface"]+["finite-"+item["name"] for item in plan["finite_providers"]]

def receipt_inputs(spec,plan,out):
    pins=data_inputs(spec,plan,out)
    for name in phase_names(plan):
        path=out/"checks"/(name+".json")
        pins[str(path.relative_to(ROOT))]=meta(path)
    return dict(sorted(pins.items()))

def receipt(plan,provider):
    if "receipt" not in provider:return None
    raw=provider["receipt"];r=load(safe(raw["path"]),16<<20)
    assert meta(safe(raw["path"]))==part(raw)
    for key,value in provider.get("receipt_contract",{}).items():assert r[key]==value,(provider["name"],key)
    for name,pin in r["proof_inputs"].items():
        assert part(plan["proof_inputs"][name])==part(pin),("Missing premise closure",name)
        assert meta(safe(name))==part(pin),name
    return r

def provider_data(plan,provider):
    receipt(plan,provider)
    raw=provider["candidate"];path=safe(raw["path"])
    assert meta(path)==part(raw)
    candidate=load(path,16<<20)
    assert isinstance(candidate,dict) and isinstance(candidate["entries"],dict)
    for key,value in provider.get("candidate_contract",{}).items():assert candidate[key]==value
    entries=candidate["entries"]
    assert set(map(str,provider["indices"]))<=set(entries)
    return candidate,entries
