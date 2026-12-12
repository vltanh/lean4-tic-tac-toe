"""Independent actual-terminal replay and exact retention for 33 H9 complements.

No discovery code, selector or historical certificate validity is imported.
"""
if not __debug__:raise RuntimeError("Assertions required")
from collections import Counter
import copy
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
            assert item["format"]=="MAIN24-H9-COMPLEMENT-"+label.upper()+"-V1"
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
    authority=HERE/"authority.json";assert meta(authority)["sha256"]==a.authority_sha256
    spec=read(authority)
    assert spec["format"]=="MAIN24-H9-COMPLEMENT-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    assert spec["source_run"]==49006650322 and spec["source_attempt"]==1
    assert spec["source_head"]=="5b03ac0a40b94fb4e6076db4bced7c2a2094015d"
    assert spec["base_x"]==sorted(g.BASE) and spec["before_o6"]==sorted(g.BEFORE)
    assert spec["new_H10_expansion"] is False
    expected={"parents":33,"known_H8_bindings":3612,"missing_H8_bindings":51,
              "pre_O8_boards":27,"post_O8_boards":15,"flat_graft_poststates":3,
              "finite_poststates":12,"H9_physical_children":1308,
              "retained_finite_children":0}
    assert spec["expected"]==expected
    pins={name:{k:pin[k] for k in ("bytes","sha256")} for name,pin in spec["files"].items()}
    pins[str(authority.relative_to(ROOT))]=meta(authority)
    recheck(pins)
    for name in spec["absent_initializers"]:assert not (ROOT/name).exists()
    assert (out/"seed.json").read_bytes()==(ROOT/spec["seed_path"]).read_bytes()
    seed=read(out/"seed.json")
    assert seed["format"]=="MAIN24-H9-COMPLEMENT-SEED-V1"
    assert seed["candidate_only"] is True and seed["complete_source"] is False
    assert seed["expected"]==expected and seed["source_run"]==spec["source_run"]
    assert seed["source_head"]==spec["source_head"]
    indices=seed["target_indices"]
    assert indices==sorted(set(indices)) and len(indices)==33
    assert set(seed["entries"])==set(seed["parent_sources"])==set(map(str,indices))
    domain={t["index"]:t for t in g.four_tasks()};assert len(domain)==4770
    seen=set()
    for batch_text,source in seed["sources"].items():
        batch=int(batch_text);cat=read(ROOT/source["candidate"]["path"])
        receipt=read(ROOT/source["receipt"]["path"])
        for role in ("candidate","receipt","recovery"):
            item=source[role]
            assert pins[item["path"]]=={k:item[k] for k in ("bytes","sha256")}
        assert receipt["format"]=="MAIN24-H8-FANOUT-COLD-SUBSET-V1"
        assert receipt["source_batch"]==batch and receipt["complete_exact_subset"] is True
        assert receipt["whole_main24_complete"] is False
        assert receipt["proof_inputs"][source["candidate"]["path"]]==meta(ROOT/source["candidate"]["path"])
        for index,parent in seed["parent_sources"].items():
            if parent["batch"]!=batch:continue
            assert index not in seen;seen.add(index)
            assert parent["candidate"]==source["candidate"]["path"] and parent["receipt"]==source["receipt"]["path"]
            assert parent["recovery"]==source["recovery"]["path"]
            assert seed["entries"][index]==cat["entries"][index]
            assert int(index) in receipt["unknown_indices"]
        for pk,donor in seed["flat_donors"].items():
            if donor["batch"]!=batch:continue
            assert donor["parent"] in receipt["complete_indices"]
            assert donor["candidate"]==source["candidate"]["path"] and donor["receipt"]==source["receipt"]["path"]
            entry=cat["entries"][str(donor["parent"])]
            payload=entry["node"]["book"][str(donor["arrival"])]
            assert payload==donor["payload"] and flat(payload[1])
            assert g.board_key(g.cells(entry["node"]["x"])|{donor["arrival"]},
                               g.cells(entry["node"]["o"])|{payload[0]})==pk
    assert seen==set(seed["entries"])
    posts={};pre=set();known=0
    for index in indices:
        task=domain[index];entry=seed["entries"][str(index)];node=entry["node"]
        x=g.cells(task["x7"]);q=task["reply"];o=g.BEFORE|{q}
        assert set(entry)=={"reply","node"} and entry["reply"]==q
        assert g.index_of(x)==index and g.holes(x,g.BEFORE)=={q}
        assert set(node)=={"x","o","book","unknown"} and node["x"]==sorted(x) and node["o"]==sorted(o)
        legal=g.BOARD-x-o;assert len(legal)==111
        assert node["unknown"]==sorted(set(node["unknown"])) and node["unknown"]
        assert all(type(xp) is int and xp in legal for xp in node["unknown"])
        assert set(node["book"])|{str(xp) for xp in node["unknown"]}=={str(xp) for xp in legal}
        assert not set(node["book"])&{str(xp) for xp in node["unknown"]}
        for xp_text,value in node["book"].items():
            xp=int(xp_text);qq,cert=value
            assert str(xp)==xp_text and type(qq) is int and qq in g.safe_replies(x|{xp},o) and flat(cert)
            known+=1
        for xp in node["unknown"]:
            xx=x|{xp};hs=g.holes(xx,o)
            assert not g.won(xx) and len(hs)==1
            qq=next(iter(hs));assert g.safe_replies(xx,o)=={qq}
            oo=o|{qq};assert not g.won(oo)
            pk=g.board_key(xx,oo);pre.add(g.board_key(xx,o))
            rec=posts.setdefault(pk,{"key":pk,"x8":sorted(xx),"o8":sorted(oo),"bindings":[]})
            rec["bindings"].append({"batch":seed["parent_sources"][str(index)]["batch"],
                                   "parent":index,"arrival":xp,"reply":qq,"pre_key":g.board_key(xx,o)})
    assert known==3612 and len(posts)==15 and len(pre)==27
    assert sum(len(row["bindings"]) for row in posts.values())==51
    graft_keys=set(seed["flat_donors"]);assert len(graft_keys)==3 and graft_keys<set(posts)
    children={}
    for pk,row in sorted(posts.items()):
        row["bindings"].sort(key=lambda d:(d["batch"],d["parent"],d["arrival"]))
        row["mode"]="flat_graft" if pk in graft_keys else "finite"
        x,o=g.cells(row["x8"]),g.cells(row["o8"])
        legal=sorted(g.BOARD-x-o);assert len(legal)==109
        for xp in legal:
            xx=x|{xp};kind,hs=g.classify(xx,o)
            assert kind=="quiet" and not hs
            if pk in graft_keys:continue
            key=g.board_key(xx,o);assert key not in children
            children[key]={"key":key,"x9":sorted(xx),"before_o8":sorted(o),
                           "post_key":pk,"arrival":xp,
                           "bindings":[[z["parent"],z["arrival"],xp] for z in row["bindings"]]}
    assert len(children)==1308
    assert sum(len(posts[k]["bindings"]) for k in graft_keys)==3
    structure={"format":"MAIN24-H9-COMPLEMENT-OBLIGATIONS-V1","candidate_only":True,
               "complete_source":False,"expected":expected,"posts":dict(sorted(posts.items())),
               "children":dict(sorted(children.items()))}
    assert read(out/"obligations.json")==structure
    preflight=read(out/"preflight.json")
    assert preflight["format"]=="MAIN24-H9-COMPLEMENT-PREFLIGHT-V1" and preflight["inputs"]==pins
    assert preflight["expected"]==expected and preflight["actual_known_payloads_checked"]==3612
    assert preflight["actual_flat_grafts_checked"]==3 and preflight["runtime_restored"] is True
    lease=read(out/"inputs.json")
    assert lease["format"]=="MAIN24-H9-COMPLEMENT-LEASE-V1"
    leased=dict(pins)
    for name in ("seed.json","obligations.json","preflight.json","shadow_hints.json",
                 "reconstruction.json","preparation_manifest.json"):
        leased[str((out/name).relative_to(ROOT))]=meta(out/name)
    assert lease["inputs"]==leased and lease["expected"]==expected
    assert lease["seed"]==meta(out/"seed.json") and lease["obligations"]==meta(out/"obligations.json")
    assert lease["hints"]==meta(out/"shadow_hints.json")
    assert lease["profiles"]==spec["profiles"] and lease["limits"]==spec["limits"]
    assert lease["preserve_every_existing_payload"] is True and lease["new_H10_expansion"] is False
    assert lease["all_51_forced_aliases"] is True and lease["only_actual_flat_admissions"] is True
    lease_hash=hashlib.sha256(encoded(lease)).hexdigest()
    entries=copy.deepcopy(seed["entries"])
    post_nodes={key:{"x":row["x8"],"o":row["o8"],"book":{},
                    "unknown":sorted(g.BOARD-g.cells(row["x8"])-g.cells(row["o8"]))}
                for key,row in posts.items() if key not in graft_keys}
    for pk,node in post_nodes.items():
        for alias in posts[pk]["bindings"]:
            root=entries[str(alias["parent"])]["node"];xp=alias["arrival"]
            root["book"][str(xp)]=[alias["reply"],node];root["unknown"].remove(xp)
    attempts=journal(out/"attempts.jsonl","attempts",lease_hash)
    tried=set();per_profile=Counter()
    for item in attempts:
        key,pid,q=item["key"],item["profile"],item["reply"]
        assert key in children and type(pid) is int and pid in range(3)
        row=children[key]
        assert item["actual_x"]==row["x9"] and item["actual_before_o"]==row["before_o8"]
        assert item["parameters"]==spec["profiles"][pid] and item["status"]=="STARTED"
        assert type(q) is int and q in g.safe_replies(row["x9"],row["before_o8"])
        assert not any(k==key and qq==q for k,_,qq in tried)
        tried.add((key,pid,q));per_profile[pid]+=1
    assert len(attempts)<=384 and all(n<=128 for n in per_profile.values())
    assert all(n<=8 for n in Counter((k,pid) for k,pid,_ in tried).values())

    positives=journal(out/"positive.jsonl","positive",lease_hash)
    grafted=set();installed=set();native_positive=set()
    for item in positives:
        level,key,q,cert=item["level"],item["key"],item["reply"],item["certificate"]
        assert type(level) is int and level in (8,9) and item["public_checked"] is True and flat(cert)
        origin=item["origin"]
        if level==8:
            assert key in graft_keys and key not in grafted and q is None
            row=posts[key];x,o=g.cells(row["x8"]),g.cells(row["o8"])
            assert item["aliases"]==row["bindings"]
            assert origin=={"kind":"exact_post_O8_flat_graft","donor":seed["flat_donors"][key]}
            assert cert==seed["flat_donors"][key]["payload"][1]
            for alias in row["bindings"]:
                node=entries[str(alias["parent"])]["node"];xp=alias["arrival"]
                assert str(xp) not in node["book"] and xp in node["unknown"]
                node["book"][str(xp)]=[alias["reply"],cert];node["unknown"].remove(xp)
            grafted.add(key)
        else:
            assert key in children and key not in installed
            row=children[key];x,before=g.cells(row["x9"]),g.cells(row["before_o8"])
            assert type(q) is int and q in g.safe_replies(x,before);o=before|{q}
            assert item["aliases"]==row["bindings"]
            if origin["kind"]=="native":
                number=origin["attempt"]
                assert type(number) is int and 0<=number<len(attempts) and number not in native_positive
                attempt=attempts[number]
                assert attempt["key"]==key and attempt["reply"]==q and attempt["profile"]==origin["profile"]
                native_positive.add(number)
            elif origin["kind"]=="actual_checked_proposal":
                prior=origin["from_key"];assert prior in installed
                old=children[prior]
                assert post_nodes[old["post_key"]]["book"][str(old["arrival"])]==[q,cert]
            else:
                assert origin["kind"] in ("checked_H8_shadow","checked_H7_two_deletion_shadow")
                assert origin["actual_final_certificate_checked_by_caller"] is True
            node=post_nodes[row["post_key"]];xp=row["arrival"]
            assert str(xp) not in node["book"] and xp in node["unknown"]
            node["book"][str(xp)]=[q,cert];node["unknown"].remove(xp);installed.add(key)
        assert item["actual_x"]==sorted(x) and item["actual_o"]==sorted(o)
    results=journal(out/"results.jsonl","results",lease_hash);finished=set()
    for item in results:
        number=item["attempt"]
        assert type(number) is int and 0<=number<len(attempts) and number not in finished
        assert item["status"] in ("POSITIVE","UNKNOWN");finished.add(number)
        assert (number in native_positive)==(item["status"]=="POSITIVE")
    def ready_shape(node,x,o,budget):
        assert len(x)==len(o) and not x&o and not g.won(x)
        if flat(node):return True,0,1,0
        assert budget>0 and isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        legal=g.BOARD-x-o
        assert isinstance(node["book"],dict) and isinstance(node["unknown"],list)
        unknown=node["unknown"]
        assert unknown==sorted(set(unknown)) and all(type(p) is int and p in legal for p in unknown)
        assert set(node["book"])|{str(p) for p in unknown}=={str(p) for p in legal}
        assert not set(node["book"])&{str(p) for p in unknown}
        ready=not unknown;depth=1;terminals=0;missing=len(unknown)
        for xp_text,value in sorted(node["book"].items(),key=lambda t:int(t[0])):
            xp=int(xp_text);q,child=value;assert str(xp)==xp_text
            assert isinstance(value,list) and len(value)==2
            assert type(q) is int and q in g.safe_replies(x|{xp},o)
            done,left,leaves,gaps=ready_shape(child,x|{xp},o|{q},budget-1)
            ready=ready and done;depth=max(depth,1+left);terminals+=leaves;missing+=gaps
        assert depth<=budget
        return ready,depth,terminals,missing
    complete=[];remaining={};all_leaves=all_missing=0
    for index in indices:
        node=entries[str(index)]["node"]
        ready,depth,leaves,gaps=ready_shape(node,g.cells(node["x"]),g.cells(node["o"]),2)
        if ready:complete.append(index);remaining[str(index)]=depth
        all_leaves+=leaves;all_missing+=gaps
    expected_catalog={"format":"MAIN24-H9-COMPLEMENT-CANDIDATES-V1","candidate_only":True,
             "complete_source":False,"complete_candidate":len(complete)==33,
             "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
             "target_indices":indices,"entries":entries,"complete_indices":complete}
    catalog=read(out/"candidate.json");assert catalog==expected_catalog
    assert complete,"No completed parent is available for a cold-subset receipt"
    for index,old in seed["entries"].items():
        assert all(catalog["entries"][index]["node"]["book"].get(k)==v for k,v in old["node"]["book"].items())
    ready_posts=sorted(grafted|{key for key,node in post_nodes.items() if not node["unknown"]})
    unknown_posts=sorted(set(posts)-set(ready_posts))
    remaining_bindings=sum(len(posts[key]["bindings"]) for key in unknown_posts)
    unknown_h9=[children[key] for key in sorted(children) if key not in installed]
    assert read(out/"missing.json")=={"format":"MAIN24-H9-COMPLEMENT-MISSING-V1",
             "candidate_only":True,"complete_source":False,"poststates":unknown_posts,
             "remaining_H8_bindings":remaining_bindings,"H9_tasks":unknown_h9,
             "all_partial_nodes_retained":True}
    report=read(out/"report.json")
    assert report["format"]=="MAIN24-H9-COMPLEMENT-REPORT-V1" and report["inputs"]==leased
    assert report["lease_sha256"]==lease_hash
    assert report["seed_fully_checked"] is True and report["journal_replay_complete"] is True
    assert report["prior_payloads_unchanged"] is True and report["runtime_restored"] is True and report["error"] is None
    assert report["original_known_H8_bindings"]==3612 and report["original_missing_H8_bindings"]==51
    assert report["complete_indices"]==complete and report["remaining_by_complete_root"]==remaining
    assert report["complete_poststates"]==ready_posts and report["unknown_poststates"]==unknown_posts
    assert report["remaining_H8_bindings"]==remaining_bindings
    assert report["remaining_H9_physical_children"]==len(unknown_h9)
    assert report["known_terminal_occurrences"]==all_leaves and report["recursive_unknown_occurrences"]==all_missing
    assert report["H8_flat_grafts"]==len(grafted) and report["H9_flat_admissions"]==len(installed)
    assert report["maximum_new_root_remaining"]==2 and report["new_H10_expansion"] is False
    assert report["whole_main24_complete"] is False
    assert report["journal_records"]=={"positive":len(positives),"attempts":len(attempts),"results":len(results)}
    assert report["queries_by_profile"]=={str(k):v for k,v in sorted(per_profile.items())}
    for name in ("positive","attempts","results"):assert report["journal_files"][name]==meta(out/(name+".jsonl"))
    pins=dict(leased)
    for name in ("inputs.json","candidate.json","positive.jsonl","attempts.jsonl","results.jsonl","report.json","missing.json"):
        pins[str((out/name).relative_to(ROOT))]=meta(out/name)
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(CASE),str(CASE/"strategy_extensions")]
    from last4_early104_guards import runtime
    v=runtime.proof.v;response=runtime.proof.response
    assert set(map(frozenset,v.LINES))==set(g.LINES)
    all_stats={"callbacks":0,"terminals":0,"finite_nodes":0}
    cold_stats={"callbacks":0,"terminals":0,"finite_nodes":0}
    all_sig=hashlib.sha256();cold_sig=hashlib.sha256()
    def replay(node,x,o,budget,completed):
        assert len(x)==len(o) and not x&o and not g.won(x)
        if flat(node):
            v.check_cert(set(x),set(o),node)
            raw=encoded([sorted(x),sorted(o),node]);all_sig.update(raw);all_stats["terminals"]+=1
            if completed:cold_sig.update(raw);cold_stats["terminals"]+=1
            return True,0
        assert budget>0 and set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        legal=g.BOARD-x-o;unknown=node["unknown"]
        assert unknown==sorted(set(unknown)) and all(type(p) is int and p in legal for p in unknown)
        assert set(node["book"])|{str(p) for p in unknown}=={str(p) for p in legal}
        assert not set(node["book"])&{str(p) for p in unknown}
        all_stats["finite_nodes"]+=1
        if completed:assert not unknown;cold_stats["finite_nodes"]+=1
        ready=not unknown;depth=1
        for xp_text,value in sorted(node["book"].items(),key=lambda t:int(t[0])):
            xp=int(xp_text);q,nxt=value
            assert str(xp)==xp_text and xp in legal and type(q) is int and q in g.safe_replies(x|{xp},o)
            all_stats["callbacks"]+=1
            if completed:cold_stats["callbacks"]+=1
            done,left=replay(nxt,x|{xp},o|{q},budget-1,completed)
            ready=ready and done;depth=max(depth,1+left)
        assert depth<=budget
        return ready,depth
    def fullplay(index,reverse):
        node=catalog["entries"][str(index)]["node"]
        x,o=g.cells(node["x"]),g.cells(node["o"]);steps=continued=0;first_owin=None
        if g.won(o):first_owin=0
        while True:
            free=sorted(g.BOARD-x-o,reverse=reverse);assert free
            xp=free[0];xx=x|{xp};assert not g.won(xx)
            if len(xx|o)==125:
                assert len(xx)==63 and len(o)==62
                return {"index":index,"reverse":reverse,"full_board":True,"X_steps":steps+1,
                        "actual_outcome":"OWIN" if first_owin is not None else "DRAW",
                        "first_actual_O_win_step":first_owin,
                        "continued_pure_checks":continued,"no_virtual_OWIN_shortcut":True}
            if flat(node):
                q,nxt=response.defensive_response(set(xx),set(o),xp,node)
                assert type(q) is int and q in g.safe_replies(xx,o) and flat(nxt)
                v.check_cert(set(xx),set(o|{q}),nxt);continued+=1
            else:
                assert node["unknown"]==[]
                q,nxt=node["book"][str(xp)]
                assert type(q) is int and q in g.safe_replies(xx,o)
            x,o,node=xx,o|{q},nxt;steps+=1
            if first_owin is None and g.won(o):first_owin=steps
            if steps%16==0:runtime.collect_and_check()
    before=runtime.state();started=time.monotonic();fixtures=[]
    with runtime.bounded_runtime():
        for offset,index in enumerate(indices,1):
            node=catalog["entries"][str(index)]["node"]
            done,depth=replay(node,g.cells(node["x"]),g.cells(node["o"]),2,index in complete)
            assert done==(index in complete)
            if done:assert depth==remaining[str(index)]
            if offset%4==0:runtime.collect_and_check()
        assert all_stats["terminals"]==all_leaves
        cases=[(complete[0],False),(complete[-1],True)]
        finite=[i for i in complete if remaining[str(i)]==2]
        if finite:cases.append((finite[0],False))
        for index,reverse in cases:fixtures.append(fullplay(index,reverse))
        runtime.collect_and_check()
    assert runtime.state()==before
    class Probe(Exception):pass
    try:
        with runtime.bounded_runtime():
            with runtime.bounded_runtime():raise Probe()
    except Probe:pass
    assert runtime.state()==before
    loaded=[]
    for module in tuple(sys.modules.values()):
        raw=getattr(module,"__file__",None)
        if raw:
            path=Path(raw).resolve()
            if path.is_relative_to(ROOT) and path.suffix==".py":
                name=str(path.relative_to(ROOT));assert pins.get(name)==meta(path),("Unbound Python",name)
                loaded.append(name)
    recheck(pins)
    receipt={"format":"MAIN24-H9-COMPLEMENT-COLD-SUBSET-V1","complete_exact_subset":True,
             "selected_parent_count":33,"complete_indices":complete,
             "unknown_indices":[i for i in indices if i not in complete],"root_count":len(complete),
             "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
             "original_known_payloads_retained":3612,"all_51_aliases_checked":True,
             "complete_poststates":ready_posts,"unknown_poststates":unknown_posts,
             "remaining_H8_bindings":remaining_bindings,"remaining_H9_physical_children":len(unknown_h9),
             "actual_callbacks":cold_stats["callbacks"],"actual_terminal_occurrences":cold_stats["terminals"],
             "finite_nodes":cold_stats["finite_nodes"],"terminal_signature_sha256":cold_sig.hexdigest(),
             "all_known_payloads_actual_replay":all_stats,"all_known_terminal_signature_sha256":all_sig.hexdigest(),
             "all_legal_X_children_checked_for_completed_roots":True,
             "all_partial_nodes_retained":True,"fresh_every_known_actual_terminal":True,
             "max_reply_remaining":max(remaining.values()),"remaining_by_root":remaining,
             "H8_flat_grafts":len(grafted),"H9_flat_admissions":len(installed),
             "queries_started":len(attempts),"journal_candidate_bijection_checked":True,
             "no_virtual_OWIN_shortcut":True,"new_H10_expansion":False,
             "pure_continuation_fixtures":fixtures,
             "runtime_restored_after_normal_and_nested_exception":True,
             "proof_inputs":dict(sorted(pins.items())),
             "loaded_repository_python":sorted(set(loaded)),"loaded_repository_python_inputs_bound":True,
             "whole_main24_complete":False,"new_opening_claimed":False}
    atomic(out/"verified.json",receipt)
    print(encoded({"complete_roots":len(complete),"remaining_H8_bindings":remaining_bindings,
                   "actual_terminals":cold_stats["terminals"],"elapsed_seconds":time.monotonic()-started,
                   "receipt":meta(out/"verified.json"),"performance":runtime.collect_and_check()}).decode(),
          end="",flush=True)

if __name__=="__main__":main()
