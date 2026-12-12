"""Pinned final five fork-child duties; old replies are scheduling hints only."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import sys
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN=ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/main60"

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON key"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as f:
        for part in iter(lambda:f.read(1<<20),b""):
            h.update(part);size+=len(part)
    return {"bytes":size,"sha256":h.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    rel=Path(name);assert str(rel)==name and ".." not in rel.parts
    path=ROOT/rel
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    for parent in path.parents:
        if parent==ROOT:break
        assert not parent.is_symlink()
    return path

def part(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-FORK-NATIVE-REPAIR-AUTHORITY-V2"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_checkpoint"]=="0dafe7a2944d64965cf4f9e714ec5324f9a4fd6c"
    assert spec["expected_seed"]=={
        "roots":10,"bindings":1110,"known_bindings":1105,"unknown_bindings":5,
        "distinct_boards":1105,"distinct_unknown_boards":5}
    assert spec["positive_union"]=={
        "bytes":9508126,"sha256":"52dec1dfcebf9817718d52637fcb29ca0206357d8aec52265718b03bf0981e61",
        "records":29709}
    assert set(spec["source_members"])=={
        "geometry.json","targets.json","shadow_hints.json","reconstruction.json",
        "preparation_manifest.json","materialized/inputs.json",
        "materialized/positive.jsonl","materialized/candidate.json","materialized/report.json"}
    assert len(spec["positive_pieces"])==8 and len(set(spec["positive_pieces"]))==8
    for name,pin in spec["files"].items():
        assert meta(safe(name))==part(pin),name
    assert all(name in spec["files"] for name in spec["positive_pieces"])
    assert all(name in spec["files"] for name in spec["source_members"].values())
    assert set(spec["native_seed"])=={"candidate","missing","report","attempts"}
    assert all(name in spec["files"] for name in spec["native_seed"].values())
    assert spec["limits"]=={"rss_mib":240,"setup_seconds":600,"profile_seconds":170,
                            "queries_per_profile":40,"replies_per_board_per_profile":8}
    expected_profiles=[
        {"axes":[1,0,2],"growth":0,"options":256,"local_calls":500000,"nodes":500000,"per_query":0.75,"seed":601001},
        {"axes":[2,0,1],"growth":16,"options":512,"local_calls":500000,"nodes":500000,"per_query":1.25,"seed":601019},
        {"axes":[0,1,2],"growth":16,"options":512,"local_calls":1000000,"nodes":1000000,"per_query":1.5,"seed":601037}]
    assert spec["profiles"]==expected_profiles
    return spec

def inputs(spec):
    return {**{n:part(p) for n,p in spec["files"].items()},
            str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}

def recheck(pins):
    for name,pin in pins.items():
        assert meta(safe(name))==pin,name

def exact(path,raw):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())

def flat(value):
    return (isinstance(value,list) and len(value)==2 and type(value[0]) is int
            and value[0] in range(3) and isinstance(value[1],list) and len(value[1])==5
            and all(type(h) is int and 0<=h<1<<25 for h in value[1]))

def state_key(x,o):
    return ",".join(map(str,sorted(x)))+"|"+",".join(map(str,sorted(o)))

def seed(spec):
    source=read(safe(spec["native_seed"]["candidate"]).read_bytes())
    tasks=read(safe(spec["source_members"]["targets.json"]).read_bytes())
    assert tasks["format"]=="MAIN60-FORK-TARGETS-V1"
    assert tasks["candidate_only"] is True and tasks["complete_source"] is False
    assert g.cells(tasks["base_x"])==g.BASE and g.cells(tasks["before_o6"])==g.BEFORE
    domain={t["index"]:t for t in g.fork_tasks()}
    chosen=tasks["targets"];assert len(chosen)==10
    assert all(t==domain[t["index"]] for t in chosen)
    indices=sorted(t["index"] for t in chosen);assert len(set(indices))==10
    assert source["format"]=="MAIN60-FORK-FINITE-CANDIDATES-V1"
    assert source["candidate_only"] is True and source["complete_source"] is False
    assert source["complete_candidate"] is False and source["direct"]=={}
    assert source["target_indices"]==indices
    assert g.cells(source["base_x"])==g.BASE and g.cells(source["before_o6"])==g.BEFORE
    assert set(source["entries"])==set(map(str,indices))
    groups={};known=[];unknown=0
    for i in indices:
        t=domain[i];entry=source["entries"][str(i)];node=entry["node"]
        x=g.cells(t["x7"]);o=g.BEFORE|{t["reply"]}
        assert type(entry["reply"]) is int and entry["reply"]==t["reply"]
        assert set(entry)=={"reply","node"} and set(node)=={"x","o","book","unknown"}
        assert g.cells(node["x"])==x and g.cells(node["o"])==o
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        free=sorted(g.BOARD-x-o);assert len(free)==111
        assert isinstance(node["book"],dict) and isinstance(node["unknown"],list)
        assert all(type(p) is int for p in node["unknown"])
        assert node["unknown"]==sorted(set(node["unknown"]))
        seen=set()
        for key in node["book"]:
            assert str(int(key))==key and int(key) in free
            seen.add(int(key))
        assert set(node["unknown"])==set(free)-seen
        for xp in free:
            xx=x|{xp}
            assert not g.won(xx) and not g.holes(xx,o) and not g.tail_pairs(xx,o)
            assert g.safe_replies(xx,o)==g.BOARD-xx-o
            key=state_key(xx,o)
            group=groups.setdefault(key,{"x8":sorted(xx),"before_o7":sorted(o),"bindings":[]})
            group["bindings"].append([i,xp])
            if str(xp) in node["book"]:
                value=node["book"][str(xp)]
                assert isinstance(value,list) and len(value)==2
                q,cert=value
                assert type(q) is int and q in g.BOARD-xx-o and flat(cert)
                known.append((i,xp,q,cert))
            else:
                unknown+=1
    assert len(known)==1105 and unknown==5 and len(groups)==1105
    zero={state_key(g.cells(source["entries"][str(i)]["node"]["x"])|{xp},
                    source["entries"][str(i)]["node"]["o"])
          for i in indices for xp in source["entries"][str(i)]["node"]["unknown"]}
    assert len(zero)==5
    for group in groups.values():
        group["bindings"].sort()
    missing=read(safe(spec["native_seed"]["missing"]).read_bytes())
    assert missing["format"]=="MAIN60-FORK-NATIVE-MISSING-V1"
    assert missing["candidate_only"] is True and missing["complete_source"] is False
    assert missing["bindings"]==5 and missing["distinct_actual_boards"]==5
    expected=[{**groups[key],"actual_key":key} for key in sorted(zero)]
    assert missing["tasks"]==expected
    report=read(safe(spec["native_seed"]["report"]).read_bytes())
    assert report["actual_H8_leaves"]==1105 and report["unknown_H8_bindings"]==5
    assert report["unknown_actual_boards"]==5 and report["complete_roots"]==7
    assert report["seed_fully_rechecked"] is True and report["runtime_restored"] is True
    assert report["complete_source"] is False
    return chosen,source,groups,known

def runtime(spec):
    assert all(name not in sys.modules for name in ("domains","common","marking_v2"))
    sys.path.insert(0,str(MAIN))
    import common as r
    assert Path(r.__file__).resolve()==MAIN/"common.py"
    assert Path(r.d.__file__).resolve()==MAIN/"domains.py"
    assert set(r.d.LINES)==set(g.LINES) and r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE
    pins=inputs(spec)
    assert all(pins.get(n)==v for n,v in r.inputs().items())
    location=MAIN/"engine/engine.py"
    module_spec=importlib.util.spec_from_file_location("main60_fork_native_engine",location)
    engine=importlib.util.module_from_spec(module_spec)
    sys.modules[module_spec.name]=engine;module_spec.loader.exec_module(engine)
    assert engine.CASE==r.d.CASE and engine.v is r.v
    return r,engine

def mask_pool(spec,r,known):
    masks=set();seen=set();size=0;h=hashlib.sha256();count=0
    frame=r.digest(r.encoded(r.d.frame()))
    assert frame=="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
    for name in spec["positive_pieces"]:
        with safe(name).open("rb") as f:
            for line in f:
                assert line.endswith(b"\n") and len(line)<=65536
                size+=len(line);h.update(line);item=read(line)
                assert item["candidate_only"] is True and item["public_checked"] is True
                assert item["frame_sha256"]==frame
                x=g.decode(item["witness"]);assert item["witness_x"]==sorted(x)
                row=r.normalize(item["row"]);key=encoded(row)
                assert key not in seen;seen.add(key);count+=1
                assert not x&frozenset(row[0])
                masks.update(row[2])
    assert {"bytes":size,"sha256":h.hexdigest(),"records":count}==spec["positive_union"]
    for _,_,_,cert in known:
        masks.update(cert[1])
    return masks

def prior_replies(spec,groups):
    """Authenticate old UNKNOWN history, without adopting a prior worker lease."""
    report=read(safe(spec["native_seed"]["report"]).read_bytes())
    path=safe(spec["native_seed"]["attempts"])
    assert meta(path)==report["attempt_journal"]
    previous="0"*64;count=0;tried=set();remaining={}
    missing=read(safe(spec["native_seed"]["missing"]).read_bytes())
    targets={item["actual_key"] for item in missing["tasks"]}
    with path.open("rb") as stream:
        for line in stream:
            assert line.endswith(b"\n") and len(line)<=65536
            item=read(line);assert encoded(item)==line
            assert item["format"]=="MAIN60-FORK-NATIVE-ATTEMPT-V1"
            assert item["candidate_only"] is True
            assert item["lease_sha256"]==report["lease_sha256"]
            assert item["sequence"]==count and item["previous_sha256"]==previous
            key,pid,q=item["actual_key"],item["profile"],item["reply"]
            assert key in groups and type(pid) is int and pid in range(3)
            assert type(q) is int and q in g.safe_replies(groups[key]["x8"],groups[key]["before_o7"])
            assert item["parameters"]==spec["profiles"][pid]
            assert all(item[k]==groups[key][k] for k in ("x8","before_o7","bindings"))
            assert item["result"] in ("POSITIVE","UNKNOWN") and (key,pid,q) not in tried
            tried.add((key,pid,q))
            if key in targets:
                assert item["result"]=="UNKNOWN"
                remaining.setdefault(key,set()).add(q)
            previous=hashlib.sha256(line).hexdigest();count+=1
    assert count==199==report["attempt_records"] and set(remaining)==targets
    assert all(len(qs)==1 for qs in remaining.values())
    return remaining
