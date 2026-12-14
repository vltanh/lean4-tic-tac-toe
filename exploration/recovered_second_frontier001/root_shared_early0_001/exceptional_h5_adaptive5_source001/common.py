"""Pinned three-book inputs and an authenticated pure-policy runtime seam."""
if not __debug__:raise RuntimeError("Assertions required")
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
     "assemble.py","source_check.cpp","verify.py","driver.py","delivery.py")
DATA=("source.json","index.json","policies.jsonl","source.txt")
RESULTS=("native.json","certificates.json","runtime.json","guards.json")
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

PHASES=("assemble","native","public","runtime","guards","aggregate")
COMPLETE_FLAGS=("all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","literal_H6_start_checked","all_counter_H8_interfaces_replayed","forced_handoff_identity_preserved","actual_counter_OWIN_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation")
def scope(spec=None):
    if spec is not None:assert spec["scope"]==d.scope()
    return d.scope()
def authority(expected=None):
    path=HERE/"authority.json"
    if expected is not None:assert meta(path)["sha256"]==expected
    spec=load(path)
    assert spec["format"]=="EXCEPTIONAL-H5-ADAPTIVE5-AUTHORITY-V1"
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["scope"]==d.scope()
    assert spec["statistics"]==d.statistics() and spec["expected_candidate_rows"]==119
    assert spec["candidate_inputs_supply_no_validity"] is True
    for flag in ("whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"):
        assert spec[flag] is False
    assert set(spec["code"])=={str((HERE/name).relative_to(ROOT)) for name in OWN}
    assert spec["candidate_input"]["path"]==str((HERE/"seeds/candidates.json").relative_to(ROOT))
    assert spec["theorem_input"]["path"]==d.THEOREM
    required=set(spec["code"])|set(spec["runtime_inputs"])|set(spec["native_inputs"])|{
        spec["candidate_input"]["path"],d.THEOREM}
    assert len(required)==32 and set(spec["files"])==required
    for group in ("code","runtime_inputs","native_inputs"):
        for name,pin in spec[group].items():assert part(spec["files"][name])==part(pin)
    for group in ("candidate_input","theorem_input"):
        assert part(spec["files"][spec[group]["path"]])==part(spec[group])
    assert set(spec["native_inputs"])=={str((CASE/name).relative_to(ROOT)) for name in
        ("bulk_verify/check.cpp","matching_reduction/hall_components.hpp")}
    assert len(spec["runtime_inputs"])==18
    assert meta(PURE/"source.py")["sha256"]==PURE_SHA256
    assert part(spec["runtime_inputs"][str((PURE/"source.py").relative_to(ROOT))])==meta(PURE/"source.py")
    assert spec["expected_closures"]=={"static":32,"initial":33,"prepared":37,"receipt":41,"explicit":42,"default":43}
    recheck(spec["files"])
    for name in spec["absent_initializers"]:
        path=ROOT/name;assert path.resolve()==path and not path.exists()
    return spec
def initial_inputs(spec):
    pins=merge(spec["files"]);pins[str((HERE/"authority.json").relative_to(ROOT))]=meta(HERE/"authority.json")
    assert len(pins)==33;return dict(sorted(pins.items()))
def public(spec,pins):
    global _METHODS
    name="_exceptional_h5_adaptive5_pinned_pure_primitives_v1"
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
    result=merge(initial_inputs(spec),data_inputs(root),
        {str((root/name).relative_to(ROOT)):meta(root/name) for name in RESULTS})
    assert len(result)==41;return result
def normalized(rows,bindings=None,witnesses=None):
    lines=[str(len(rows))]
    for f,row in rows:
        oo,axis,masks=row;q,=frozenset(oo)-d.BEFORES[f]
        lines.append(" ".join(map(str,(f,q,axis,*masks))))
    if bindings is not None:
        assert witnesses is not None
        lines.append(str(len(bindings)))
        for item in bindings:
            lines.append(" ".join(map(str,(item["frame"],item["index"],item["cell"],item["token"],item["reply"]))))
        lines.append(str(len(witnesses)))
        for item in witnesses:
            lines.append(" ".join(map(str,(item["token"],item["frame"],item["index"],item["cell"]))))
    return ("\n".join(lines)+"\n").encode()
def candidates(spec):
    value=load(safe(spec["candidate_input"]["path"]),1<<20)
    assert value["format"]=="EXCEPTIONAL-H5-ADAPTIVE5-CONTINUATION-SEEDS-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert value["all_old_rows_are_proposals_only"] is True and value["no_original_validity_inherited"] is True
    assert value["candidate_prefix"]=={"O5":20,"O6":30} and value["source_prefix"]=={"H5":91,"O5":30,"O6":20}
    assert value["post_O6_board_normalization_only"] is True
    assert isinstance(value["frames"],list) and len(value["frames"])==6
    rows=[]
    for f,item in enumerate(value["frames"]):
        assert item["name"]==d.NAMES[f] and item["frame"]==d.frame(f)
        assert item["selected_indices"]==list(d.SELECTED[f])
        assert isinstance(item["supports"],list) and len(item["supports"])==d.ROW_COUNTS[f]
        current=[p.normalize(f,row) for row in item["supports"]]
        assert len({encoded(row) for row in current})==d.ROW_COUNTS[f]
        rows.extend([f,row] for row in current)
    assert len(rows)==119
    # Candidate selectors, prior UNKNOWNs, source receipts and origins supply no validity.
    return rows
def data(spec,root):
    description=load(root/"source.json")
    assert set(description)=={"format","candidate_only","complete_source","scope","proof_inputs","statistics"}
    assert description["format"]=="EXCEPTIONAL-H5-ADAPTIVE5-DATA-V1"
    assert description["candidate_only"] is True and description["complete_source"] is False
    assert description["scope"]==d.scope() and description["statistics"]==d.statistics()
    assert description["proof_inputs"]==initial_inputs(spec)
    index=load(root/"index.json",1<<20)
    assert set(index)=={"format","candidate_only","complete_source","scope","policies","rows","bindings","row_witnesses"}
    assert index["format"]=="EXCEPTIONAL-H5-ADAPTIVE5-INDEX-V1"
    assert index["candidate_only"] is True and index["complete_source"] is False and index["scope"]==d.scope()
    assert index["policies"]==meta(root/"policies.jsonl") and index["policies"]["bytes"]<=MAX_POLICIES_BYTES
    assert len(index["rows"])==119 and len(index["bindings"])==339 and len(index["row_witnesses"])==119
    records={};end=0;rows=[];frames=[f for f,n in enumerate(d.ROW_COUNTS) for _ in range(n)]
    with (root/"policies.jsonl").open("rb") as stream:
        for token,item in enumerate(index["rows"],1):
            assert set(item)=={"token","frame","offset","bytes","sha256"} and item["token"]==token
            assert type(item["frame"]) is int and item["frame"]==frames[token-1]
            assert type(item["offset"]) is int and item["offset"]==end
            assert type(item["bytes"]) is int and 0<item["bytes"]<=MAX_POLICY_BYTES
            raw=stream.read(item["bytes"]);assert {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}==part(item)
            row=p.record(read(raw));assert encoded(row)==raw and row[0]==item["frame"]
            records[token]=item;rows.append(row);end+=item["bytes"]
        assert stream.read(1)==b"" and end==index["policies"]["bytes"]
    assert rows==candidates(spec)
    bindings={}
    expected=[(f,i) for f in range(d.FRAME_COUNT) for i in d.SELECTED[f]]
    for (f,i),item in zip(expected,index["bindings"]):
        assert set(item)=={"frame","index","cell","token","reply"}
        assert all(type(item[k]) is int for k in item)
        assert (item["frame"],item["index"],item["cell"])==(f,i,d.VARIABLES[f][i])
        token=item["token"];assert 1<=token<=119 and rows[token-1][0]==f
        q,=frozenset(rows[token-1][1][0])-d.BEFORES[f]
        assert item["reply"]==q and p.legal_reply(d.decode(f,i),d.BEFORES[f],q)
        h=d.holes(d.decode(f,i),d.BEFORES[f]);assert not h or h==frozenset((q,))
        bindings[(f,i)]=item
    witnesses={}
    for token,item in enumerate(index["row_witnesses"],1):
        assert set(item)=={"token","frame","index","cell"} and all(type(item[k]) is int for k in item)
        f=rows[token-1][0];i=item["index"]
        assert item["token"]==token and item["frame"]==f and i in d.SELECTED[f]
        assert item["cell"]==d.VARIABLES[f][i]
        q,=frozenset(rows[token-1][1][0])-d.BEFORES[f]
        assert p.legal_reply(d.decode(f,i),d.BEFORES[f],q)
        witnesses[token]=item
    assert (root/"source.txt").read_bytes()==normalized(rows,index["bindings"],index["row_witnesses"])
    return records,bindings,witnesses,index
def rss():
    size=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert size<=245760,("Exceptional5 verification RSS cap",size)
    return size
