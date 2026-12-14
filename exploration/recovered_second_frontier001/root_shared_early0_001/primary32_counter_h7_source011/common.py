"""Pinned source inputs, exact selected rows and the public pure-policy API."""
if not __debug__:raise RuntimeError("Assertions required")
import base64
import hashlib
import importlib
import importlib.util
import json
import os
from pathlib import Path
import sys
sys.dont_write_bytecode=True
if __package__:
    from . import domains as d
    from . import policy as p
else:
    import domains as d
    import policy as p
HERE,ROOT,CASE=d.HERE,d.ROOT,d.CASE
PURE=ROOT/"exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof"
PURE_SHA256="eca28372a48fcf8ceb93246fe9073815d5a0cb133925bb2593310ef189a9ffe9"
OWN=("__init__.py","domains.py","common.py","policy.py","source.py",
     "assemble.py","source_check.cpp","selected_mask.hpp","verify.py","driver.py","delivery.py")
DATA=("source.json","index.json","policies.jsonl","source.txt")
RESULTS=("native.json",*(f"public-{i:03d}.json" for i in range(d.PUBLIC_BATCHES)),
         *(f"runtime-{i:03d}.json" for i in range(d.RUNTIME_BATCHES)),"guards.json")
MAX_POLICY_BYTES=4<<10
MAX_POLICIES_BYTES=1<<20
_METHODS=None

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key";return out
    def bad(value):raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def load(path,limit=8<<20):
    path=Path(path)
    assert path.is_file() and not path.is_symlink() and path.stat().st_size<=limit
    with path.open("rb") as stream:raw=stream.read(limit+1)
    assert len(raw)<=limit
    return read(raw)

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    digest=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):digest.update(raw);size+=len(raw)
    return {"bytes":size,"sha256":digest.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    assert str(Path(name))==name and ".." not in Path(name).parts and "\\" not in name
    path=ROOT/name;assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==part(pin),name

def merge(*maps):
    result={}
    for pins in maps:
        for name,pin in pins.items():
            value=part(pin)
            if name in result:assert result[name]==value,("Conflicting input",name)
            result[name]=value
    return dict(sorted(result.items()))

def exact(path,raw):
    path=Path(path);assert path.resolve()==path and path.is_relative_to(HERE) and not path.is_symlink()
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():assert path.read_bytes()==raw;return
    temporary=path.with_name(path.name+".next");assert not temporary.exists()
    with temporary.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temporary,path)

def loaded_bound(pins):
    result=[]
    for module in tuple(sys.modules.values()):
        name=getattr(module,"__file__",None)
        if not name:continue
        path=Path(name).resolve()
        if path.suffix==".py" and path.is_relative_to(ROOT):
            relative=str(path.relative_to(ROOT))
            assert pins.get(relative)==meta(path),("Unbound loaded repository module",relative)
            result.append(relative)
    return sorted(set(result))

def scope(spec=None):
    if spec is not None:assert spec["scope"]==d.scope()
    return d.scope()

def authority(expected=None):
    path=HERE/"authority.json"
    if expected is not None:assert meta(path)["sha256"]==expected
    spec=load(path)
    assert spec["format"]=="PRIMARY32-COUNTER-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["scope"]==d.scope()
    assert spec["statistics"]==d.statistics() and spec["expected_candidate_rows"]==d.CANDIDATE_SUPPORTS
    assert spec["expected_retained_supports"]==d.SUPPORTS
    assert spec["candidate_inputs_supply_no_validity"] is True
    for flag in ("whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
        assert spec[flag] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    assert spec["candidate_input"]["path"]==str((HERE/"candidates.json").relative_to(ROOT))
    assert spec["domain_input"]["path"]==str((HERE/"selected_domain.json").relative_to(ROOT))
    assert part(spec["domain_input"])=={"bytes":d.DOMAIN_BYTES,"sha256":d.DOMAIN_SHA256}
    assert spec["residual_input"]["path"]==str((HERE/"residual160.json").relative_to(ROOT))
    assert set(spec["residual_input"])=={"path","bytes","sha256","git_blob"}
    assert {k:spec["residual_input"][k] for k in ("bytes","sha256","git_blob")}==d._DOMAIN["current_residual_input"]
    excluded=spec["accepted009010_exclusion"]
    assert set(excluded)=={"accepted_sources","H7_indices","H8_indices","source_validity_inherited","accepted_positions_used_only_for_exclusion"}
    assert excluded==d._DOMAIN["disjoint_from_accepted009010"]
    assert excluded["accepted_sources"]==[{"bytes":4198,"git_blob":"a71ac1dc6ebcaa4d40ab00e685e4fb3b32532ba1","path":"exploration/recovery_checkpoint/progress188/review/nine_accepted_source.json","sha256":"59bdadd399917aeac95a1568443c9d8e7cc117be0b28b5b381b032e12762edd5"},{"bytes":4264,"git_blob":"b687fd811d707578df9255371e09834147db3571","path":"exploration/recovery_checkpoint/progress189/review/ten_accepted_source.json","sha256":"a3c1202a951a6597957b9680b9e4604a24833fd6c9e6b570cb7fa4cf1871583a"}]
    assert excluded["H7_indices"]==[121632,121637,122630,123042,123332,123647,123987,124742,125072,191572]
    assert excluded["H8_indices"]==[113711,113716,114616,115012,115292,115597,115927,116662,116984,180784]
    assert excluded["source_validity_inherited"] is False
    assert excluded["accepted_positions_used_only_for_exclusion"] is True
    assert not set(d.INDICES)&set(excluded["H7_indices"])
    assert not set(d.H8_INDICES)&set(excluded["H8_indices"])
    required=set(spec["code"])|set(spec["runtime_inputs"])|set(spec["native_inputs"])|{spec["candidate_input"]["path"],spec["domain_input"]["path"],spec["residual_input"]["path"]}
    assert set(spec["files"])==required
    for group in ("code","runtime_inputs","native_inputs"):
        for name,pin in spec[group].items():assert part(spec["files"][name])==part(pin)
    for field in ("candidate_input","domain_input","residual_input"):
        assert part(spec["files"][spec[field]["path"]])==part(spec[field])
    assert set(spec["native_inputs"])=={str((CASE/name).relative_to(ROOT)) for name in
        ("bulk_verify/check.cpp","matching_reduction/hall_components.hpp")}
    assert meta(PURE/"source.py")["sha256"]==PURE_SHA256
    assert part(spec["runtime_inputs"][str((PURE/"source.py").relative_to(ROOT))])==meta(PURE/"source.py")
    recheck(spec["files"])
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists()
    residual(spec)
    return spec

def residual(spec):
    value=load(safe(spec["residual_input"]["path"]),1<<20)
    assert value["format"]=="PRIMARY-AFTER009010-RESIDUAL-V1"
    assert value["accepted_positions_are_external_premises"] is True
    assert value["accepted_sources_revalidated_here"] is False
    assert value["frame"]==d.child_frame() and value["target_count"]==160
    assert value["regular_query_count"]==70 and value["hard_pair_count"]==90
    assert value["hard_pair"]==[20,100] and value["full_primary_positions"]==60395
    assert value["accepted_primary_positions"]==60235
    for flag in ("whole_frame_complete","ordinary_opening_complete","concrete_Lean_instance"):
        assert value[flag] is False
    excluded=spec["accepted009010_exclusion"]
    assert value["accepted_sources"]==excluded["accepted_sources"]
    assert value["removed_H8_indices"]==excluded["H8_indices"]
    assert value["historical_residual"]=={"bytes":45978,"git_blob":"7f0c242221782da684350d2bbf57197f2ddb58aa","sha256":"e2955fbc734797399d668dbf1895476f5d506f83505fc1d6445da721addb947d"}
    mask=value["target_mask"]
    assert set(mask)=={"encoding","universe","bytes","sha256","base64"}
    assert mask["encoding"]=="LSB0-COLEX-BITSET-V1" and mask["universe"]==d.H8_TOTAL
    assert mask["bytes"]==(d.H8_TOTAL+7)//8
    raw=base64.b64decode(mask["base64"],validate=True)
    assert base64.b64encode(raw).decode()==mask["base64"]
    assert len(raw)==mask["bytes"] and hashlib.sha256(raw).hexdigest()==mask["sha256"]
    if d.H8_TOTAL%8:assert raw[-1]>>(d.H8_TOTAL%8)==0
    assert sum(v.bit_count() for v in raw)==160
    assert all(raw[i>>3]&(1<<(i&7)) for i in d.H8_INDICES)
    assert all(not raw[i>>3]&(1<<(i&7)) for i in excluded["H8_indices"])
    # Accepted predecessors only delimit the residual; these rows need fresh validity.
    return value

def initial_inputs(spec):
    pins=merge(spec["files"])
    pins[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    return dict(sorted(pins.items()))

def public(spec,pins):
    global _METHODS
    name="_alternate30_primary32_pinned_pure_primitives_v1"
    if name not in sys.modules:
        initializer=PURE/"__init__.py"
        assert meta(initializer)==part(spec["runtime_inputs"][str(initializer.relative_to(ROOT))])
        module_spec=importlib.util.spec_from_file_location(name,initializer,submodule_search_locations=[str(PURE)])
        module=importlib.util.module_from_spec(module_spec);sys.modules[name]=module
        module_spec.loader.exec_module(module)
    else:assert Path(sys.modules[name].__file__).resolve()==PURE/"__init__.py"
    api=importlib.import_module(name+".source")
    assert Path(api.__file__).resolve()==PURE/"source.py"
    assert meta(PURE/"source.py")["sha256"]==PURE_SHA256
    assert set(api.d.LINES)==set(d.LINES)==set(map(frozenset,api.v.LINES))
    assert api.BOARD==d.BOARD and api.ROOT==ROOT and api.CASE==CASE
    assert Path(api.runtime.__file__).resolve()==CASE/"last4_early104_guards/runtime.py"
    assert Path(api.v.__file__).resolve()==CASE/"three_round/verify.py"
    assert Path(api.response.__file__).resolve()==CASE/"delayed_counter/response.py"
    methods=(api.pure_policy,api.pure_step,api.flat)
    if _METHODS is None:_METHODS=methods
    assert methods==_METHODS
    for method in methods:assert Path(method.__code__.co_filename).resolve()==PURE/"source.py"
    loaded_bound(pins)
    return api

def data_inputs(root):
    return {str((root/name).relative_to(ROOT)):meta(root/name) for name in DATA}
def receipt_inputs(spec,root):
    return merge(initial_inputs(spec),data_inputs(root),
        {str((root/name).relative_to(ROOT)):meta(root/name) for name in RESULTS})
def normalized(rows,bindings=None):
    lines=[str(len(rows))]
    for oo,axis,masks in rows:
        q,=frozenset(oo)-d.H8_BEFORE
        lines.append(" ".join(map(str,(q,axis,*masks))))
    if bindings is not None:
        lines.append(str(len(bindings)))
        for item in bindings:
            lines.append(" ".join(map(str,(item["index"],item["H8_index"],item["token"],item["reply"]))))
    return ("\n".join(lines)+"\n").encode()
def candidates(spec):
    value=load(safe(spec["candidate_input"]["path"]),1<<20)
    assert value["format"]=="PRIMARY011-ADDITIVE-COLD-PROPOSALS-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert value["frame"]==d.child_frame()
    assert value["current_residual_input"]=={k:spec["residual_input"][k] for k in ("bytes","sha256","git_blob")}
    assert value["disjoint_from_accepted009010"]==spec["accepted009010_exclusion"]
    assert isinstance(value["supports"],list) and len(value["supports"])==d.CANDIDATE_SUPPORTS
    # Prior coverage, unknown masks and descriptive origins supply no validity.
    rows=[p.normalize(row) for row in value["supports"]]
    assert len({encoded(row) for row in rows})==d.CANDIDATE_SUPPORTS
    return rows
def data(spec,root):
    description=load(root/"source.json")
    assert set(description)=={"format","candidate_only","complete_source","scope","proof_inputs","statistics"}
    assert description["format"]=="PRIMARY32-COUNTER-DATA-V1"
    assert description["candidate_only"] is True and description["complete_source"] is False
    assert description["scope"]==d.scope() and description["statistics"]==d.statistics()
    assert description["proof_inputs"]==initial_inputs(spec)
    index=load(root/"index.json",8<<20)
    assert set(index)=={"format","candidate_only","complete_source","scope","policies","rows","bindings","candidate_tokens"}
    assert index["format"]=="PRIMARY32-COUNTER-INDEX-V1"
    assert index["candidate_only"] is True and index["complete_source"] is False and index["scope"]==d.scope()
    assert index["policies"]==meta(root/"policies.jsonl") and index["policies"]["bytes"]<=MAX_POLICIES_BYTES
    assert len(index["rows"])==d.SUPPORTS and len(index["bindings"])==d.SELECTED
    origins=index["candidate_tokens"]
    assert isinstance(origins,list) and len(origins)==d.SUPPORTS
    assert all(type(t) is int and 1<=t<=d.CANDIDATE_SUPPORTS for t in origins)
    assert origins==sorted(set(origins))
    proposals=candidates(spec)
    records={};end=0;rows=[]
    with (root/"policies.jsonl").open("rb") as stream:
        for token,item in enumerate(index["rows"],1):
            assert set(item)=={"token","offset","bytes","sha256"} and item["token"]==token
            assert type(item["offset"]) is int and item["offset"]==end
            assert type(item["bytes"]) is int and 0<item["bytes"]<=MAX_POLICY_BYTES
            raw=stream.read(item["bytes"]);assert {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}==part(item)
            row=p.normalize(read(raw));assert encoded(row)==raw
            assert row==proposals[origins[token-1]-1],"Retained proposal value changed"
            records[token]=item;rows.append(row);end+=item["bytes"]
        assert stream.read(1)==b"" and end==index["policies"]["bytes"]
    assert len({encoded(row) for row in rows})==d.SUPPORTS
    bindings={}
    for expected,item in zip(d.INDICES,index["bindings"]):
        assert set(item)=={"index","H8_index","token","reply"}
        assert type(item["index"]) is int and item["index"]==expected
        assert type(item["H8_index"]) is int and item["H8_index"]==d.TO_H8[expected]
        token=item["token"];assert type(token) is int and 1<=token<=d.SUPPORTS
        q,=frozenset(rows[token-1][0])-d.H8_BEFORE
        assert type(item["reply"]) is int and item["reply"]==q
        assert p.legal_reply(d.decode(expected)|{d.FORCED_X8},d.H8_BEFORE,q)
        bindings[expected]=item
    assert {r["token"] for r in bindings.values()}==set(records)
    assert (root/"source.txt").read_bytes()==normalized(rows,index["bindings"])
    return records,bindings,index
def rss():
    size=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert size<=245760,("Primary32 RSS cap",size)
    return size
