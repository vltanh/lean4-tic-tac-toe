"""Independent cold replay of completed parents among the exact96 residuals.

All10526 old child payloads and130 missing aliases are retained explicitly.
No old receipt, search hint or candidate coverage is a validity premise.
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
REPAIR_PARENTS=tuple([2459,2817,2903,2908,6478,6480,6484,6527,6915,120220,149698,558692,636223,690182,690263,854893,1089799,1089868,1089874,1128938,1311418,1466933,1503870,1503939,1503945,2556559,2556628,2556634,2764228,2808583,2810347,2845328,2845421,2851218,2853610,2853633,2913935,3009353,3211988,3254568,3255405,3255423,3323329,3323398,3323404,3338449,3338793,3351982,3355573,3364728,3379389,3379733,3380217,3380218,3380220,3380231,3380242,3380849,3380873,3381154,3381178,3381508,3395872,3396727,3454258,3833231,4422644,4422713,4422719,4552099,5773933,5917169,5918573,5918597,6027582,6914709,6914778,6914784,7037057,7057324,7058728,7058752,7153713,7153729,7153735,7153736,7153767,7153782,7153788,7153792,7153793,7153802,7160139,7160144,7160153,7160228])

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
            assert item["format"]=="MAIN60-ALL-RESIDUAL-H8-"+label.upper()+"-V1"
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
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();out=a.output.resolve()
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs"
    authority=HERE/"authority.json"
    assert meta(authority)["sha256"]==a.authority_sha256
    spec=read(authority)
    assert spec["format"]=="MAIN60-ALL-RESIDUAL-H8-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_run"]==49033182951 and spec["source_attempt"]==1
    assert spec["source_head"]=="65c3b3f51ff6d101e1ced6532d15b6993b129ddb"
    assert spec["observer_run"]==49039922485 and spec["observer_job"]==150843610774
    assert spec["observer_head"]=="b04dbd8a40d8cd0ee7794fdf3e9a97d891ce2ffa"
    assert spec["repair_parent_indices"]==list(REPAIR_PARENTS)
    assert spec["old_receipts_are_not_mathematical_premises"] is True and spec["new_H9_expansion"] is False
    pins={n:{k:p[k] for k in ("bytes","sha256")} for n,p in spec["files"].items()}
    pins[str(authority.relative_to(ROOT))]=meta(authority)
    recheck(pins)
    for name in spec["absent_initializers"]:assert not (ROOT/name).exists()
    source=read(ROOT/spec["source_map"]);hints=read(ROOT/spec["observer_hints"])
    boot=read(out/"bootstrap.json")
    assert boot["format"]=="MAIN60-ALL-RESIDUAL-H8-BOOTSTRAP-V1"
    assert boot["static_inputs"]==dict(sorted(pins.items())) and boot["certificate_validity_adopted"] is False
    assert boot["artifact"]=={"id":16644876436,"bytes":110453370,
        "sha256":"121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"}
    assert boot["selected_parent_indices"]==list(REPAIR_PARENTS) and boot["all130_aliases_preserved"] is True
    domain={t["index"]:t for t in g.four_tasks()};assert len(domain)==5223
    selected=source["targets"];indices=[t["index"] for t in selected]
    assert indices==list(REPAIR_PARENTS) and len(indices)==96 and all(domain[t["index"]]==t for t in selected)
    entries={};batch_by_index={};source_files={}
    for record in source["batches"]:
        batch=record["batch"];folder=out/("source/batch-"+str(batch).zfill(2))
        for name,old in (("candidate.json","materialized/candidate.json"),("targets.json","targets.json")):
            expected={k:record["members"][old][k] for k in ("bytes","sha256")}
            assert meta(folder/name)==expected
            source_files[str((folder/name).relative_to(out))]=expected
            pins[str((folder/name).relative_to(ROOT))]=expected
        old=read(folder/"candidate.json");tasks=read(folder/"targets.json")
        assert old["format"]=="MAIN60-FORCING-FANOUT-CANDIDATES-V1"
        assert old["candidate_only"] is True and old["complete_source"] is False
        assert tasks["batch"]==batch and tasks["all_batch_count"]==24
        assert all(domain[t["index"]]==t for t in tasks["targets"])
        oldids=[t["index"] for t in tasks["targets"]]
        assert oldids==old["target_indices"]==sorted(set(oldids))
        assert set(old["entries"])==set(map(str,oldids))
        for i in record["selected_indices"]:
            assert i in indices and str(i) not in entries and i in oldids
            entries[str(i)]=old["entries"][str(i)];batch_by_index[i]=batch
    assert boot["source_files"]==source_files and set(map(int,entries))==set(indices)
    expected_seed={"format":"MAIN60-ALL-RESIDUAL-H8-CANDIDATES-V1","candidate_only":True,
        "complete_source":False,"complete_candidate":False,"base_x":sorted(g.BASE),
        "before_o6":sorted(g.BEFORE),"target_indices":indices,
        "source_batch_by_index":{str(i):batch_by_index[i] for i in indices},"entries":entries}
    seed=read(out/"seed.json");assert seed==expected_seed
    assert (out/"seed.json").read_bytes()==encoded(expected_seed)
    for name in ("seed.json","targets.json"):
        assert meta(out/name)==boot["projected_files"][name]
        pins[str((out/name).relative_to(ROOT))]=meta(out/name)
    pins[str((out/"bootstrap.json").relative_to(ROOT))]=meta(out/"bootstrap.json")
    catalog=read(out/"candidate.json")
    assert seed["format"]==catalog["format"]=="MAIN60-ALL-RESIDUAL-H8-CANDIDATES-V1"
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
        assert all(g.classify(x|{xp},o)==("quiet",frozenset()) for xp in legal)
        if not previous["unknown"]:old_complete.append(i)
        (unknown if node["unknown"] else complete).append(i)
        for xp,value in previous["book"].items():
            assert node["book"].get(xp)==value,("Changed original payload",i,xp)
            assert isinstance(value,list) and len(value)==2 and flat(value[1])
            assert type(value[0]) is int and value[0] in g.safe_replies(x|{int(xp)},o)
            retained_count+=1;retained_finite+=not flat(value[1])
        assert set(node["unknown"])<=set(previous["unknown"])
        for xp in previous["unknown"]:
            xx=x|{xp};key=g.group_key(xx,o)
            rec=groups.setdefault(key,{"key":key,"x8":sorted(xx),"before_o7":sorted(o),"bindings":[],"aliases":[]})
            rec["bindings"].append([i,xp]);rec["aliases"].append([batch_by_index[i],i,xp])
            if str(xp) in node["book"]:
                value=node["book"][str(xp)]
                assert isinstance(value,list) and len(value)==2
                qq,cert=value;assert type(qq) is int and qq in g.safe_replies(xx,o) and flat(cert)
                assert key not in added or added[key]==value
                added[key]=value
    assert retained_count==10526 and retained_finite==0 and len(old_complete)==0
    assert sorted(set(indices)-set(old_complete))==list(REPAIR_PARENTS)
    assert len(groups)==74 and sum(len(v["bindings"]) for v in groups.values())==130
    assert set(old_complete)<=set(complete)
    assert catalog["complete_candidate"]==(not unknown)
    all_complete=complete
    complete=[i for i in all_complete if i in REPAIR_PARENTS]
    assert complete,"No newly completed parent exists for this cold subset"
    assert sorted(complete+unknown)==list(REPAIR_PARENTS)
    assert sum(len(seed["entries"][str(i)]["node"]["book"]) for i in REPAIR_PARENTS)==10526
    for group in groups.values():
        group["bindings"].sort();group["aliases"].sort()
        xx,oo=g.cells(group["x8"]),g.cells(group["before_o7"])
        group["tactics"]={"xwin":g.won(xx),"forced_replies":sorted(g.holes(xx,oo)),
                        "quiet_fork_moves":sorted({next(iter(a&b)) for a,b in g.tail_pairs(xx,oo)})}
    expected_groups={v["group_key"]:v for v in hints["boards"]}
    assert set(expected_groups)==set(groups) and hints["complete_observation"] is True
    for key,group in groups.items():
        expected=expected_groups[key]
        assert group["x8"]==expected["x8"] and group["before_o7"]==expected["before_o7"]
        assert group["aliases"]==expected["missing_aliases"]
        assert expected["reported_present_aliases"]==expected["unobserved_batch_aliases"]==[]
    assert read(out/"targets.json")=={"format":"MAIN60-ALL-RESIDUAL-H8-TARGETS-V1",
        "candidate_only":True,"complete_source":False,"parents":list(REPAIR_PARENTS),
        "source_map":meta(ROOT/spec["source_map"]),"targets":[groups[k] for k in sorted(groups)]}
    assert Counter(len(v["tactics"]["forced_replies"]) for v in groups.values())=={0:74}
    for key,group in groups.items():
        assert not group["tactics"]["xwin"] and not group["tactics"]["quiet_fork_moves"]
        values=[catalog["entries"][str(i)]["node"]["book"].get(str(xp)) for i,xp in group["bindings"]]
        assert all(v==values[0] for v in values),"Every alias must be filled together and identically"
        assert (key in added)==(values[0] is not None)
    added_bindings=sum(len(groups[key]["bindings"]) for key in added)
    lease=read(out/"inputs.json")
    assert lease["format"]=="MAIN60-ALL-RESIDUAL-H8-LEASE-V1"
    assert lease["inputs"]==dict(sorted(pins.items())) and lease["profiles"]==spec["profiles"]
    assert lease["no_H9_expansion"] is True and lease["original_bindings"]==10526
    assert lease["original_missing_boards"]==74 and lease["original_missing_bindings"]==130
    assert lease["repair_parent_indices"]==list(REPAIR_PARENTS) and lease["selected_old_siblings"]==10526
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
    raw_hints=(ROOT/spec["hint_originals"]).read_bytes();assert raw_hints.endswith(b"\n")
    hints_by_number={};previous="0"*64
    for number,line in enumerate(raw_hints.splitlines(keepends=True)):
        item=json.loads(line);assert encoded(item)==line
        assert item["format"]=="MAIN60-FANOUT-H8-REPAIR-POSITIVE-V1"
        assert item["sequence"]==number and item["previous_sha256"]==previous
        previous=hashlib.sha256(line).hexdigest()
        key=item["key"];assert key in groups
        assert item["x8"]==groups[key]["x8"] and item["before_o7"]==groups[key]["before_o7"]
        assert type(item["reply"]) is int and item["reply"] in g.safe_replies(item["x8"],item["before_o7"])
        assert flat(item["certificate"]);hints_by_number[number]=item
    assert len(hints_by_number)==4 and len({v["key"] for v in hints_by_number.values()})==4
    assert sum(len(groups[v["key"]]["bindings"]) for v in hints_by_number.values())==8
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
        elif origin["kind"]=="fresh_seed_hint":
            hint=hints_by_number[origin["number"]]
            assert hint["key"]==key and [hint["reply"],hint["certificate"]]==added[key]
            assert origin["source_sha256"]==hashlib.sha256(raw_hints).hexdigest()
        else:
            assert origin["kind"]=="actual_checked_proposal" and origin["from_key"] in seen
            assert seen[origin["from_key"]]==added[key]
            assert groups[origin["from_key"]]["before_o7"]==groups[key]["before_o7"]
        seen[key]=added[key]
    assert seen==added
    results=journal(out/"results.jsonl","results",lease_hash);finished=set()
    for item in results:
        number=item["attempt"];assert type(number) is int and 0<=number<len(starts) and number not in finished
        assert item["status"] in ("POSITIVE","UNKNOWN");finished.add(number)
        if item["status"]=="UNKNOWN":
            assert not any(v["origin"].get("kind")=="native" and v["origin"].get("attempt")==number for v in positives)
        if item["status"]=="POSITIVE":
            assert any(v["origin"].get("kind")=="native" and v["origin"].get("attempt")==number for v in positives)
            start=starts[number];assert start["key"] in added and added[start["key"]][0]==start["reply"]
    report=read(out/"report.json")
    assert report["format"]=="MAIN60-ALL-RESIDUAL-H8-REPORT-V1" and report["inputs"]==pins
    assert report["lease_sha256"]==lease_hash and report["prior_payloads_unchanged"] is True
    assert report["seed_fully_rechecked"] is True and report["runtime_restored"] is True
    assert report["complete_indices"]==all_complete and report["new_complete_indices"]==complete
    assert report["new_complete_parents"]==len(complete)
    assert report["unknown_H8_bindings"]==130-added_bindings and report["unknown_actual_boards"]==74-len(added)
    assert report["known_H8_bindings"]==10526+added_bindings
    assert report["statistics"]["seed_H8_bindings_checked"]==10526
    assert report["selected_old_siblings"]==10526 and report["fresh_seed_scope"]=="all96 selected partial parents only"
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
    def replay(node,x,o,budget=1):
        assert len(x)==len(o) and not x&o and not g.won(x)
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
        assert stats["actual_callbacks"]==stats["actual_terminal_occurrences"]==111*len(complete)
        assert stats["finite_nodes"]==len(complete) and stats["forced_child_replies"]==0
        fixtures=[fullplay(complete[0],False,seed["entries"][str(complete[0])]["node"]["unknown"][0]),
                  fullplay(complete[-1],True,seed["entries"][str(complete[-1])]["node"]["unknown"][0])]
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
    receipt={"format":"MAIN60-ALL-RESIDUAL-H8-COLD-SUBSET-V1","complete_exact_subset":True,
             "selected_parent_count":96,"preserved_seed_parent_count":96,
             "seed_complete_indices":old_complete,"candidate_complete_indices":all_complete,
             "complete_indices":complete,"unknown_indices":unknown,"root_count":len(complete),
             "new_completed_roots":len(complete),"new_actual_H8_boards":len(added),
             "new_H8_bindings":added_bindings,"unknown_H8_bindings":130-added_bindings,
             "original_known_bindings_retained":10526,"selected_old_siblings":10526,
             "original_finite_H8_children_retained":0,"no_new_H9_expansion":True,
             "old_receipts_expanded":False,"cold_scope":"newly completed original partial parents only",
             "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"root_child_bindings":111*len(complete),
             "remaining_by_root":depths,"max_reply_remaining":max(depths.values()),
             "forced_initial_replies_checked":len(complete),"fresh_every_actual_terminal":True,
             "all_legal_X_children_checked":True,"no_virtual_OWIN_shortcut":True,
             "pure_continuation_fixtures":fixtures,"terminal_signature_sha256":sig.hexdigest(),**stats,
             "journal_candidate_bijection_checked":True,"queries_started":len(starts),
             "runtime_restored_after_normal_and_nested_exception":True,
             "loaded_repository_python_inputs_bound":True,"loaded_repository_python":sorted(set(loaded)),
             "proof_inputs":dict(sorted(pins.items())),"whole_main60_complete":False,"new_opening_claimed":False}
    atomic(out/"verified.json",receipt)
    atomic(out/"verification_performance.json",{"seconds":time.monotonic()-started,"performance":performance})
    print(encoded({k:receipt[k] for k in ("format","root_count","new_completed_roots","new_actual_H8_boards",
          "unknown_H8_bindings","actual_terminal_occurrences","terminal_signature_sha256")}).decode(),end="",flush=True)

if __name__=="__main__":main()
