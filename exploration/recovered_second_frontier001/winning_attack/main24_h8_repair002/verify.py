"""Independent actual-terminal replay of the completed per-batch subset.

No search, hint, old receipt or candidate coverage is a validity premise.
The original selected parents are fixed; all partial parents remain UNKNOWN.
"""
if not __debug__:raise RuntimeError("Assertions required")
from collections import Counter
import argparse
import hashlib
import json
import os
from pathlib import Path
import sys
import time
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(path):
    path=Path(path);assert path.is_file() and not path.is_symlink() and path.stat().st_size<=16<<20
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate key"
        return out
    def bad(value):raise ValueError(value)
    return json.loads(path.read_bytes(),object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as stream:
        for raw in iter(lambda:stream.read(1<<20),b""):h.update(raw);size+=len(raw)
    return {"bytes":size,"sha256":h.hexdigest()}

def recheck(pins):
    for name,pin in pins.items():
        path=ROOT/name
        assert path.resolve()==path and meta(path)==pin,name

def flat(raw):
    return (isinstance(raw,list) and len(raw)==2 and type(raw[0]) is int and raw[0] in range(3)
            and isinstance(raw[1],list) and len(raw[1])==5
            and all(type(h) is int and 0<=h<1<<25 for h in raw[1]))

def journal(path,label,lease):
    count=0;previous="0"*64;out=[]
    with path.open("rb") as stream:
        for line in stream:
            assert line.endswith(b"\n") and len(line)<=65536
            def unique(pairs):
                value=dict(pairs);assert len(value)==len(pairs);return value
            item=json.loads(line,object_pairs_hook=unique)
            assert encoded(item)==line
            assert item["format"]=="MAIN24-H8-FANOUT-"+label.upper()+"-V1"
            assert item["candidate_only"] is True and item["lease_sha256"]==lease
            assert item["sequence"]==count and item["previous_sha256"]==previous
            previous=hashlib.sha256(line).hexdigest();count+=1;out.append(item)
    return out

def atomic(path,value):
    raw=encoded(value);temp=path.with_name(path.name+".next")
    if path.exists():assert path.read_bytes()==raw,"Changed complete receipt";return
    with temp.open("xb") as stream:
        assert stream.write(raw)==len(raw);stream.flush();os.fsync(stream.fileno())
    os.replace(temp,path)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--batch",type=int,choices=[i for i in range(23) if i!=19],required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();out=a.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    authority=HERE/"authority.json"
    assert meta(authority)["sha256"]==a.authority_sha256
    authority_record=read(authority)
    assert authority_record["format"]=="MAIN24-H8-FANOUT-AUTHORITY-V1"
    assert authority_record["candidate_only"] is True and authority_record["complete_source"] is False
    assert authority_record["source_head"]=="6e5e0eda9cad27a3b1ca6cc3d50f9456f3c7ffa0"
    assert authority_record["batches"]==[i for i in range(23) if i!=19]
    assert set(authority_record["seeds"])==set(map(str,authority_record["batches"]))
    row=authority_record["seeds"][str(a.batch)]
    assert row["source_batch"]==a.batch
    assert row["source_run"]==(48988879432 if a.batch==0 else 48991559481)
    assert not set(authority_record["files"])&set(row["files"])
    spec={**authority_record,**row,"files":{**authority_record["files"],**row["files"]}}
    expected=spec["expected"]
    assert spec["new_H9_expansion"] is False
    pins={n:{k:p[k] for k in ("bytes","sha256")} for n,p in spec["files"].items()}
    pins[str(authority.relative_to(ROOT))]=meta(authority)
    recheck(pins)
    for name in spec["absent_initializers"]:assert not (ROOT/name).exists()
    seed=read(ROOT/spec["seed_files"]["candidate"])
    assert (out/"seed.json").read_bytes()==(ROOT/spec["seed_files"]["candidate"]).read_bytes()
    old=read(ROOT/spec["seed_files"]["authority"])
    targets=read(ROOT/spec["seed_files"]["targets"])
    zeros=read(ROOT/spec["seed_files"]["zeros"])
    assessment=read(ROOT/spec["assessment"])
    assert assessment["format"]=="MAIN24-H8-FANOUT-SEED-INVENTORY-V1"
    assessment=assessment["batches"][str(a.batch)]
    assert assessment["expected"]==expected
    domain={t["index"]:t for t in g.four_tasks()}
    assert len(domain)==4770 and len(zeros["targets"])==2867
    assert zeros["targets"]==sorted(zeros["targets"],key=lambda t:t["index"])
    assert len({t["index"] for t in zeros["targets"]})==2867
    assert all(domain[t["index"]]==t for t in zeros["targets"])
    old64=set(old["completed64_indices"]);assert len(old64)==64
    eligible=[t for t in zeros["targets"] if t["index"] not in old64]
    assert len(eligible)==2803 and targets["batch"]==a.batch and targets["batch_count"]==23
    selected=eligible[a.batch::23];assert selected==targets["targets"] and len(selected)==expected["parents"]
    indices=[t["index"] for t in selected]
    catalog=read(out/"candidate.json")
    assert seed["format"]==catalog["format"]=="MAIN24-FOUR-FINITE-CANDIDATES-V1"
    assert set(catalog)==set(seed)
    for key in set(seed)-{"entries","complete_candidate"}:assert catalog[key]==seed[key]
    assert seed["base_x"]==sorted(g.BASE) and seed["before_o6"]==sorted(g.BEFORE)
    assert seed["candidate_only"] is True and seed["complete_source"] is False
    assert seed["target_indices"]==indices and set(seed["entries"])==set(map(str,indices))
    assert set(catalog["entries"])==set(seed["entries"])
    groups={};added={};complete=[];unknown=[];old_complete=[];retained_count=0;retained_finite=0
    for task in selected:
        i=task["index"];x=g.cells(task["x7"]);q=task["reply"];o=g.BEFORE|{q}
        assert g.index_of(x)==i and g.holes(x,g.BEFORE)=={q}
        oldentry=seed["entries"][str(i)];entry=catalog["entries"][str(i)]
        assert set(oldentry)==set(entry)=={"reply","node"} and type(q) is int
        assert oldentry["reply"]==entry["reply"]==q
        previous,node=oldentry["node"],entry["node"]
        for item in (previous,node):
            assert set(item)=={"x","o","book","unknown"}
            assert item["x"]==sorted(x) and item["o"]==sorted(o)
            assert isinstance(item["book"],dict) and isinstance(item["unknown"],list)
            assert item["unknown"]==sorted(set(item["unknown"]))
            assert all(type(p) is int for p in item["unknown"])
            legal=g.BOARD-x-o;assert len(legal)==111
            assert set(item["book"])|{str(p) for p in item["unknown"]}=={str(p) for p in legal}
            assert not set(item["book"])&{str(p) for p in item["unknown"]}
        if not previous["unknown"]:old_complete.append(i)
        (unknown if node["unknown"] else complete).append(i)
        for xp,value in previous["book"].items():
            assert node["book"].get(xp)==value,("Changed original payload",i,xp)
            retained_count+=1;retained_finite+=not flat(value[1])
        assert set(node["unknown"])<=set(previous["unknown"])
        for xp in previous["unknown"]:
            xx=x|{xp};key=g.group_key(xx,o)
            rec=groups.setdefault(key,{"key":key,"x8":sorted(xx),"before_o7":sorted(o),"bindings":[]})
            rec["bindings"].append([i,xp])
            if str(xp) in node["book"]:
                value=node["book"][str(xp)]
                assert isinstance(value,list) and len(value)==2
                qq,cert=value;assert type(qq) is int and qq in g.safe_replies(xx,o) and flat(cert)
                assert key not in added or added[key]==value
                added[key]=value
    assert retained_count==expected["known_bindings"] and retained_finite==expected["finite_H8_children"]
    assert len(old_complete)==expected["complete_parents"]
    assert len(groups)==expected["unknown_boards"]
    assert sum(len(v["bindings"]) for v in groups.values())==expected["unknown_bindings"]
    assert set(old_complete)<=set(complete) and complete
    assert catalog["complete_candidate"]==(not unknown)
    for group in groups.values():
        group["bindings"].sort()
        xx,oo=g.cells(group["x8"]),g.cells(group["before_o7"])
        group["tactics"]={"xwin":g.won(xx),"forced_replies":sorted(g.holes(xx,oo)),
                        "quiet_fork_moves":sorted({next(iter(a&b)) for a,b in g.tail_pairs(xx,oo)})}
    assert assessment["targets"]==sorted(groups.values(),key=lambda v:v["bindings"][0])
    for key,group in groups.items():
        for i,xp in group["bindings"]:
            node=catalog["entries"][str(i)]["node"]
            if key in added:assert node["book"].get(str(xp))==added[key] and xp not in node["unknown"]
            else:assert str(xp) not in node["book"] and xp in node["unknown"]
    target_output=read(out/"targets.json")
    assert target_output["format"]=="MAIN24-H8-FANOUT-TARGETS-V1"
    assert target_output["source_batch"]==a.batch and target_output["seed"]==meta(out/"seed.json")
    assert target_output["targets"]==list(groups.values())
    assert Counter(len(v["tactics"]["forced_replies"]) for v in groups.values())==Counter({0:expected["quiet_unknown"],1:expected["forced_unknown"]})
    for group in groups.values():assert not group["tactics"]["xwin"] and not group["tactics"]["quiet_fork_moves"]
    lease=read(out/"inputs.json")
    assert lease["format"]=="MAIN24-H8-FANOUT-LEASE-V1"
    assert lease["inputs"]==dict(sorted(pins.items())) and lease["profiles"]==spec["profiles"]
    assert lease["no_H9_expansion"] is True and lease["source_batch"]==a.batch
    assert lease["original_bindings"]==expected["known_bindings"]
    assert lease["original_missing_boards"]==expected["unknown_boards"]
    assert lease["original_missing_bindings"]==expected["unknown_bindings"]
    assert lease["original_finite_H8_children"]==expected["finite_H8_children"]
    assert lease["original_max_child_remaining"]==expected["max_known_child_remaining"]
    assert lease["limits"]==spec["limits"]
    assert lease["seed"]==meta(out/"seed.json") and lease["targets"]==meta(out/"targets.json")
    lease_hash=hashlib.sha256(encoded(lease)).hexdigest()
    starts=journal(out/"attempts.jsonl","attempts",lease_hash);tried=set();per_profile=Counter()
    for item in starts:
        key,pid,q=item["key"],item["profile"],item["reply"]
        assert key in groups and type(pid) is int and pid in range(3)
        assert all(item[k]==groups[key][k] for k in groups[key])
        assert item["parameters"]==spec["profiles"][pid] and item["status"]=="STARTED"
        assert type(q) is int and q in g.safe_replies(groups[key]["x8"],groups[key]["before_o7"])
        assert (key,pid,q) not in tried
        if not groups[key]["tactics"]["forced_replies"]:assert not any(k==key and oldq==q for k,_,oldq in tried)
        tried.add((key,pid,q));per_profile[pid]+=1
    assert all(n<=128 for n in per_profile.values()) and len(starts)<=384
    assert all(n<=8 for n in Counter((k,pid) for k,pid,_ in tried).values())
    positives=journal(out/"positive.jsonl","positive",lease_hash);seen={}
    for item in positives:
        key=item["key"]
        assert key in added and key not in seen and item["public_checked"] is True
        assert all(item[k]==groups[key][k] for k in groups[key])
        assert [item["reply"],item["certificate"]]==added[key]
        origin=item["origin"]
        if origin["kind"]=="native":
            number=origin["attempt"];assert type(number) is int and 0<=number<len(starts)
            start=starts[number]
            assert start["key"]==key and start["reply"]==item["reply"] and start["profile"]==origin["profile"]
        else:
            assert origin["kind"]=="actual_checked_proposal" and origin["from_key"] in seen
            assert seen[origin["from_key"]]==added[key]
        seen[key]=added[key]
    assert seen==added
    results=journal(out/"results.jsonl","results",lease_hash);finished=set()
    for item in results:
        number=item["attempt"];assert type(number) is int and 0<=number<len(starts) and number not in finished
        assert item["status"] in ("POSITIVE","UNKNOWN");finished.add(number)
        if item["status"]=="POSITIVE":
            start=starts[number];assert start["key"] in added and added[start["key"]][0]==start["reply"]
    report=read(out/"report.json")
    assert report["format"]=="MAIN24-H8-FANOUT-REPORT-V1" and report["inputs"]==pins
    assert report["lease_sha256"]==lease_hash and report["prior_payloads_unchanged"] is True
    assert report["seed_fully_rechecked"] is True and report["runtime_restored"] is True
    resolved_bindings=sum(len(groups[key]["bindings"]) for key in added)
    remaining_bindings=expected["unknown_bindings"]-resolved_bindings
    assert report["source_batch"]==a.batch
    assert report["complete_indices"]==complete and report["unknown_H8_bindings"]==remaining_bindings
    assert report["unknown_actual_boards"]==expected["unknown_boards"]-len(added)
    assert report["known_H8_bindings"]==expected["known_bindings"]+resolved_bindings
    assert remaining_bindings==sum(len(e["node"]["unknown"]) for e in catalog["entries"].values())
    missing=read(out/"missing.json")
    assert missing=={"format":"MAIN24-H8-FANOUT-MISSING-V1","candidate_only":True,
         "complete_source":False,"bindings":remaining_bindings,
         "tasks":[groups[k] for k in sorted(groups) if k not in added]}
    assert report["journal_records"]=={"positive":len(positives),"attempts":len(starts),"results":len(results)}
    for label in ("positive","attempts","results"):
        assert report["journal_files"][label]==meta(out/(label+".jsonl"))
    for name in ("seed.json","targets.json","preflight.json","inputs.json","candidate.json",
                 "positive.jsonl","attempts.jsonl","results.jsonl","report.json","missing.json"):
        pins[str((out/name).relative_to(ROOT))]=meta(out/name)
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime
    v=runtime.proof.v;response=runtime.proof.response
    assert set(map(frozenset,v.LINES))==set(g.LINES)
    stats={"finite_nodes":0,"actual_callbacks":0,"actual_terminal_occurrences":0,"forced_child_replies":0}
    sig=hashlib.sha256()
    def replay(node,x,o,budget=None):
        assert len(x)==len(o) and not x&o and not g.won(x)
        if budget is None:budget=len(g.BOARD-x-o)//2
        if flat(node):
            v.check_cert(set(x),set(o),node)
            stats["actual_terminal_occurrences"]+=1
            sig.update(encoded([sorted(x),sorted(o),node]));return 0
        assert budget>0 and set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
        legal=g.BOARD-x-o
        assert set(node["book"])=={str(p) for p in legal}
        stats["finite_nodes"]+=1;depth=1
        for xp in sorted(legal):
            value=node["book"][str(xp)]
            assert isinstance(value,list) and len(value)==2
            q,nxt=value;xx=x|{xp}
            assert type(q) is int and q in g.safe_replies(xx,o)
            stats["forced_child_replies"]+=bool(g.holes(xx,o));stats["actual_callbacks"]+=1
            depth=max(depth,1+replay(nxt,xx,o|{q},budget-1))
        assert depth<=budget;return depth
    def fullplay(index,reverse,first=None):
        node=catalog["entries"][str(index)]["node"]
        x,o=g.cells(node["x"]),g.cells(node["o"]);steps=continued=owins=0
        while True:
            legal=sorted(g.BOARD-x-o,reverse=reverse);assert legal
            xp=first if steps==0 and first is not None else legal[0]
            assert xp in legal;xx=x|{xp};assert not g.won(xx)
            if isinstance(node,dict):
                assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
                q,child=node["book"][str(xp)]
            else:q,child=response.defensive_response(xx,o,xp,node)
            steps+=1
            if q is None:
                assert child=="DRAW" and xx|o==g.BOARD and len(xx)==63 and len(o)==62
                return {"index":index,"reverse":reverse,"first":first,"steps":steps,"result":"DRAW",
                        "continued_checks":continued,"continued_after_actual_O_wins":owins}
            assert type(q) is int and q in g.BOARD-xx-o
            x,o,node=xx,o|{q},child;owins+=g.won(o)
            if flat(node):v.check_cert(set(x),set(o),node);continued+=1
    saved=runtime.state();started=time.monotonic();depths={}
    with runtime.bounded_runtime():
        for number,i in enumerate(complete):
            node=catalog["entries"][str(i)]["node"]
            depths[str(i)]=replay(node,g.cells(node["x"]),g.cells(node["o"]))
            if number%16==0:runtime.collect_and_check()
        deepest=max(complete,key=lambda i:(depths[str(i)],i))
        deepnode=catalog["entries"][str(deepest)]["node"]
        first=next((int(xp) for xp,(_,child) in sorted(deepnode["book"].items(),key=lambda v:int(v[0]))
                    if not flat(child)),None)
        fixtures=[fullplay(complete[0],False),fullplay(deepest,True,first)]
        performance=runtime.collect_and_check();inside=runtime.state()
        class Probe(Exception):pass
        try:
            with runtime.bounded_runtime():raise Probe()
        except Probe:pass
        assert runtime.state()==inside
    assert runtime.state()==saved
    loaded=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound Python",name)
                loaded.append(name)
    recheck(pins)
    receipt={"format":"MAIN24-H8-FANOUT-COLD-SUBSET-V1","complete_exact_subset":True,
             "source_batch":a.batch,"selected_parent_count":expected["parents"],"seed_complete_indices":old_complete,
             "complete_indices":complete,"unknown_indices":unknown,"root_count":len(complete),
             "new_completed_roots":len(complete)-expected["complete_parents"],"new_actual_H8_boards":len(added),
             "unknown_H8_bindings":remaining_bindings,"resolved_H8_bindings":resolved_bindings,
             "unknown_actual_H8_boards":expected["unknown_boards"]-len(added),
             "original_known_bindings_retained":expected["known_bindings"],
             "original_finite_H8_children_retained":expected["finite_H8_children"],
             "original_max_child_remaining":expected["max_known_child_remaining"],"no_new_H9_expansion":True,
             "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"root_child_bindings":111*len(complete),
             "remaining_by_root":depths,"max_reply_remaining":max(depths.values()),
             "forced_initial_replies_checked":len(complete),"fresh_every_actual_terminal":True,
             "all_legal_X_children_checked":True,"no_virtual_OWIN_shortcut":True,
             "pure_continuation_fixtures":fixtures,"terminal_signature_sha256":sig.hexdigest(),**stats,
             "journal_candidate_bijection_checked":True,"queries_started":len(starts),
             "runtime_restored_after_normal_and_nested_exception":True,
             "loaded_repository_python_inputs_bound":True,"loaded_repository_python":sorted(set(loaded)),
             "proof_inputs":dict(sorted(pins.items())),"whole_main24_complete":False,"new_opening_claimed":False}
    atomic(out/"verified.json",receipt)
    atomic(out/"verification_performance.json",{"seconds":time.monotonic()-started,"performance":performance})
    print(encoded({k:receipt[k] for k in ("format","root_count","new_completed_roots","new_actual_H8_boards",
          "unknown_H8_bindings","actual_terminal_occurrences","terminal_signature_sha256")}).decode(),end="",flush=True)

if __name__=="__main__":main()
