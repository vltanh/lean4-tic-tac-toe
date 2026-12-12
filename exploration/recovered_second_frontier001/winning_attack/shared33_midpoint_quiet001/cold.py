#!/usr/bin/env python3
"""Independent cold replay of the exact listed quiet midpoint roots and finite children."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from collections import Counter
import hashlib
import importlib
import json
import os
from pathlib import Path
import sys
import time
import geometry as d

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
DEP_PATH = HERE/"dependencies.json"
DEP_SHA = "a296702aaf411c50c57424a1c46f0478ec1d96cba528551c968e11fa5ea88260"
FORMAT = "SHARED33-MIDPOINT-QUIET-COLD-VERIFIED-V1"
sys.dont_write_bytecode = True

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    path = Path(path)
    assert path.is_file() and not path.is_symlink()
    with path.open("rb") as stream:
        raw = stream.read((64<<20)+1)
    assert len(raw)<=64<<20
    def unique(pairs):
        obj = dict(pairs)
        assert len(obj)==len(pairs),"Duplicate JSON keys"
        return obj
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    raw = Path(path).read_bytes()
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def code_inputs():
    assert meta(DEP_PATH)["sha256"]==DEP_SHA
    record = read(DEP_PATH)
    assert record["format"]=="SHARED33-MIDPOINT-QUIET-PUBLIC-DEPENDENCIES-V1"
    pins = dict(record["files"])
    assert len(pins)==17
    for name,pin in pins.items():
        path = (ROOT/name).resolve()
        assert path.is_relative_to(CASE) and meta(path)==pin
        if path.suffix==".py":
            for parent in path.parents:
                if parent==ROOT:
                    break
                initial = parent/"__init__.py"
                if initial.is_file():
                    assert str(initial.relative_to(ROOT)) in pins
    for path in (Path(__file__),Path(d.__file__),DEP_PATH):
        pins[str(path.resolve().relative_to(ROOT))]=meta(path)
    return dict(sorted(pins.items()))

def check_pins(pins):
    assert all(meta(ROOT/name)==pin for name,pin in pins.items())
    for module in tuple(sys.modules.values()):
        name = getattr(module,"__file__",None)
        if name:
            path = Path(name).resolve()
            if path.suffix==".py" and path.is_relative_to(ROOT):
                assert pins.get(str(path.relative_to(ROOT)))==meta(path),str(path)

def public():
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    runtime=importlib.import_module("last4_early104_guards.runtime")
    v,response=runtime.proof.v,runtime.proof.response
    assert set(d.LINES)==set(map(frozenset,v.LINES))
    return runtime,v,response

def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    assert type(cert[0]) is int and cert[0] in range(3)
    assert isinstance(cert[1],list) and len(cert[1])==5
    assert all(type(mask) is int and 0<=mask<1<<25 for mask in cert[1])

def write_new(path,value):
    path=Path(path).resolve()
    assert path.is_relative_to(ROOT) and not path.exists()
    path.parent.mkdir(parents=True,exist_ok=True)
    temporary=path.with_name(path.name+".pending")
    assert not temporary.exists()
    raw=encoded(value)
    with temporary.open("xb") as stream:
        assert stream.write(raw)==len(raw)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temporary,path)

def load_catalog(path,expected,roots,tasks_sha,pins):
    path=Path(path).resolve()
    assert path.is_relative_to(ROOT) and not path.is_symlink()
    assert isinstance(expected,str) and len(expected)==64 and set(expected)<=set("0123456789abcdef")
    assert meta(path)["sha256"]==expected
    value=read(path)
    assert set(value)=={"format","candidate_only","complete_source","base_x","before_o6",
                        "target_indices","direct","entries","complete_candidate","tasks_sha256"}
    assert value["format"]=="SHARED33-MIDPOINT-QUIET-CANDIDATES-V1"
    assert value["candidate_only"] is True and value["complete_source"] is False
    assert value["complete_candidate"] is True
    assert value["base_x"]==sorted(d.BASE) and value["before_o6"]==sorted(d.BEFORE)
    assert value["target_indices"]==list(roots) and value["tasks_sha256"]==tasks_sha
    direct,entries=value["direct"],value["entries"]
    assert isinstance(direct,dict) and isinstance(entries,dict)
    assert not set(direct)&set(entries)
    assert set(direct)|set(entries)=={str(i) for i in roots}
    pins[str(path.relative_to(ROOT))]=meta(path)
    return direct,entries,path

class Cold:
    def __init__(self,runtime,v):
        self.runtime,self.v=runtime,v
        self.counts=Counter()
        self.signature=hashlib.sha256()
        self.distinct=set()
        self.first=self.last=None

    def terminal(self,cert,x,o,index,path):
        assert len(x)==len(o) and 7<=len(x)<=62
        assert not x&o and not d.won(x)
        flat(cert)
        # Actual matching and local game recurrence are freshly invoked for every occurrence.
        self.v.check_cert(set(x),set(o),cert)
        self.counts["actual_terminal_occurrences"]+=1
        raw=encoded({"x":sorted(x),"o":sorted(o),"certificate":cert})
        self.signature.update(raw)
        self.distinct.add(hashlib.sha256(raw).hexdigest())
        witness=(index,path,x,o,cert)
        if self.first is None:
            self.first=witness
        self.last=witness

    def node(self,node,x,o,index,path):
        assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
        assert isinstance(node["x"],list) and isinstance(node["o"],list)
        assert all(type(p) is int for p in node["x"]+node["o"])
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        assert node["unknown"]==[],"UNKNOWN policies cannot pass"
        assert len(x)==len(o)<62 and not x&o and not d.won(x)
        legal=d.BOARD-x-o
        book=node["book"]
        assert isinstance(book,dict) and set(book)=={str(p) for p in legal}
        self.counts["finite_nodes"]+=1
        depth=1
        for xp in sorted(legal):
            value=book[str(xp)]
            assert isinstance(value,list) and len(value)==2
            q,child=value
            xx=x|{xp}
            assert not d.won(xx)
            assert type(q) is int and q in d.BOARD-xx-o
            forced=d.holes(xx,o)
            assert len(forced)<=1 and (not forced or forced=={q})
            oo=o|{q}
            self.counts["actual_callbacks"]+=1
            self.counts["forced_child_replies"]+=bool(forced)
            if not path:
                self.counts["finite_root_child_bindings"]+=1
            if isinstance(child,dict):
                depth=max(depth,1+self.node(child,xx,oo,index,path+[xp]))
            else:
                self.terminal(child,xx,oo,index,path+[xp])
            if self.counts["actual_callbacks"]%256==0:
                self.runtime.collect_and_check()
        assert depth<=62-len(o)
        return depth

def fixture(witness,choose_max,v,response):
    index,path,x,o,cert=witness
    replies=checks=0
    while True:
        assert len(x)==len(o) and not x&o and not d.won(x)
        free=d.BOARD-x-o
        assert free
        xp=max(free) if choose_max else min(free)
        xx=x|{xp}
        assert not d.won(xx)
        q,child=response.defensive_response(xx,o,xp,cert)
        if q is None:
            assert child=="DRAW" and xx|o==d.BOARD
            assert len(xx)==63 and len(o)==62
            return {"root_index":index,"path":path,"choice":"max" if choose_max else "min",
                    "O_replies":replies,"fresh_continued_checks":checks,
                    "terminal":"DRAW","full_board":True}
        assert type(q) is int and q in d.BOARD-xx-o
        forced=d.holes(xx,o)
        assert len(forced)<=1 and (not forced or forced=={q})
        oo=o|{q}
        flat(child)
        v.check_cert(set(xx),set(oo),child)
        replies+=1
        checks+=1
        x,o,cert=xx,oo,child

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--geometry-only",action="store_true")
    parser.add_argument("--tasks",type=Path,required=True)
    parser.add_argument("--tasks-sha256",required=True)
    parser.add_argument("--catalog",type=Path)
    parser.add_argument("--catalog-sha256")
    parser.add_argument("--report",type=Path,required=True)
    args=parser.parse_args()
    output=args.report.resolve()
    assert output.is_relative_to(ROOT) and not output.exists()
    assert not output.with_name(output.name+".pending").exists()
    pins=code_inputs()
    task_path=args.tasks.resolve()
    assert task_path.is_relative_to(ROOT) and not task_path.is_symlink()
    assert isinstance(args.tasks_sha256,str) and len(args.tasks_sha256)==64
    assert set(args.tasks_sha256)<=set("0123456789abcdef")
    assert meta(task_path)["sha256"]==args.tasks_sha256
    task_value=read(task_path)
    roots=d.validate_tasks(task_value)
    flags=d.full_flags()
    assert task_value["classification_sha256"]==hashlib.sha256(flags).hexdigest()
    assert all(flags[index]==0 for index in roots)
    geometry={"base_x":sorted(d.BASE),"before_o6":sorted(d.BEFORE),
              "raw_H7_roots":d.TOTAL,"quiet_H7_roots":246849,"single_four_H7_roots":56,
              "wins":0,"double_fours":0,"quiet_forks":0,
              "target_indices":list(roots),"target_count":len(roots),
              "classification_sha256":hashlib.sha256(flags).hexdigest()}
    pins[str(task_path.relative_to(ROOT))]=meta(task_path)
    pins=dict(sorted(pins.items()))
    check_pins(pins)
    if args.geometry_only:
        assert args.catalog is None and args.catalog_sha256 is None
        write_new(output,{"format":"SHARED33-MIDPOINT-QUIET-COLD-GEOMETRY-V1",
            "geometry_only":True,"complete_exact_subset":False,"whole_midpoint_complete":False,
            "geometry":geometry,"proof_inputs":pins})
        print(json.dumps({"phase":"geometry","roots":len(roots),
                          "complete_exact_subset":False}),flush=True)
        return
    assert args.catalog is not None and args.catalog_sha256 is not None
    direct,entries,catalog_path=load_catalog(args.catalog,args.catalog_sha256,roots,
                                            args.tasks_sha256,pins)
    pins=dict(sorted(pins.items()))
    runtime,v,response=public()
    check_pins(pins)
    before=runtime.state()
    started=time.monotonic()
    cold,depths=Cold(runtime,v),{}
    try:
        with runtime.bounded_runtime():
            nested_before=runtime.state()
            class Expected(Exception):
                pass
            try:
                with runtime.bounded_runtime():
                    raise Expected()
            except Expected:
                pass
            assert runtime.state()==nested_before
            for number,(index,x) in enumerate(roots.items(),1):
                key=str(index)
                assert d.classify(x)==(0,()) and not d.holes(x,d.BEFORE)
                if key in direct:
                    entry=direct[key]
                    assert isinstance(entry,list) and len(entry)==2
                    q=entry[0]
                    assert type(q) is int and q in d.BOARD-x-d.BEFORE
                    cold.terminal(entry[1],x,d.BEFORE|{q},index,[])
                    depths[key]=0
                else:
                    entry=entries[key]
                    assert isinstance(entry,dict) and set(entry)=={"reply","node"}
                    q=entry["reply"]
                    assert type(q) is int and q in d.BOARD-x-d.BEFORE
                    depths[key]=cold.node(entry["node"],x,d.BEFORE|{q},index,[])
                runtime.collect_and_check()
                print(json.dumps({"phase":"cold_quiet","roots":number,
                    "terminals":cold.counts["actual_terminal_occurrences"],
                    "callbacks":cold.counts["actual_callbacks"],
                    "elapsed_seconds":time.monotonic()-started}),flush=True)
            assert cold.counts["finite_root_child_bindings"]==111*len(entries)
            assert cold.counts["actual_terminal_occurrences"]>=len(direct)+111*len(entries)
            if roots:
                assert cold.first is not None and cold.last is not None
                fixtures=[fixture(cold.first,False,v,response),fixture(cold.last,True,v,response)]
            else:
                assert cold.first is None and cold.last is None
                fixtures=[]
            runtime.collect_and_check()
            check_pins(pins)
    finally:
        assert runtime.state()==before
    check_pins(pins)
    result={"format":FORMAT,"complete_exact_subset":True,"whole_midpoint_complete":False,
            "new_opening_claimed":False,"geometry":geometry,"root_count":len(roots),
            "direct_H7_roots":len(direct),"finite_H7_roots":len(entries),
            "quiet_initial_roots_checked":len(roots),**dict(sorted(cold.counts.items())),
            "distinct_actual_terminal_certificates":len(cold.distinct),
            "terminal_signature_sha256":cold.signature.hexdigest(),
            "remaining_by_root":depths,"max_reply_remaining":max(depths.values(),default=0),
            "every_actual_terminal_freshly_checked":True,
            "all_finite_legal_children_exhausted":True,"unknown":[],
            "pure_continuation_fixtures":fixtures,"no_virtual_OWIN_shortcut":True,
            "runtime_restored_after_normal_and_nested_exception":True,
            "loaded_repository_python_inputs_bound":True,
            "source_catalog":str(catalog_path.relative_to(ROOT)),
            "target_tasks":str(task_path.relative_to(ROOT)),
            "target_selection_provenance_is_not_a_completeness_premise":True,
            "candidate_originals_selectors_or_validity_cache_adopted":False,
            "full_midpoint_and_composition_gates_still_required":True,
            "proof_inputs":pins}
    write_new(output,result)
    print(json.dumps({"phase":"cold_quiet_passed","roots":len(roots),"direct":len(direct),
        "finite":len(entries),"terminals":cold.counts["actual_terminal_occurrences"],
        "elapsed_seconds":time.monotonic()-started,"whole_midpoint_complete":False}),flush=True)

if __name__=="__main__":
    main()
