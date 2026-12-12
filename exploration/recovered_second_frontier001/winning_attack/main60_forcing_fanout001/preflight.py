"""Fresh geometry, native/public admission and exact H9 exchange preflight."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import ast
import copy
from pathlib import Path
import time
import boundary as b
import geometry as g
import shadow_exchange as exchange

def global_geometry(spec):
    h8=b.load(b.safe(spec["geometry_reference"]["h8"]))
    h9=b.load(b.safe(spec["geometry_reference"]["h9"]))
    assert h8["geometry_only"] is True and h8["complete_source"] is False
    assert h8["base_x"]==sorted(g.BASE) and h8["before_o6"]==sorted(g.BEFORE)
    assert h8["single_four_parents"]==5223 and h8["child_bindings"]==579753
    actual=g.tactical_groups()
    expected={}
    for row in h8["exception_boards"]:
        assert row["kind"]=="single_four" and len(row["holes"])==1
        key=g.group_key(row["x8"],row["before_o7"])
        expected[key]=(row["holes"][0],row["parent_indices"])
    assert set(expected)==set(actual)
    for key,row in actual.items():
        assert expected[key]==(row["forced_reply"],sorted(i for i,_ in row["bindings"]))
    posts={}
    for row in actual.values():
        x=g.cells(row["x8"]);o=g.cells(row["before_o7"])|{row["forced_reply"]}
        key=g.post_key(x,o)
        post=posts.setdefault(key,{"x":x,"o":o,"orders":0,"histories":0})
        post["orders"]+=1;post["histories"]+=len(row["bindings"])
    assert len(posts)==54 and all(p["orders"]==2 and p["histories"]==4 for p in posts.values())
    assert set(posts)=={g.post_key(p["x8"],p["o8"]) for p in h9["post_O8_states"]}
    seen=set()
    for p in posts.values():
        x,o=p["x"],p["o"];legal=g.BOARD-x-o
        assert len(legal)==109
        for xp in legal:
            xx=x|{xp};kind,hs=g.classify(xx,o)
            assert kind=="quiet" and not hs
            key=g.group_key(xx,o);assert key not in seen;seen.add(key)
    assert len(seen)==5886==h9["distinct_actual_H9_boards"]
    return {"four_parents":5223,"forced_H8_bindings":216,"distinct_forced_H8":108,
            "tactical_parents":len(g.tactical_indices()),"post_O8_states":54,
            "distinct_quiet_H9":5886,"matches_independent_frozen_census":True}

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--batch",type=int,required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256,a.batch);out=a.output.resolve()
    b.output_for(spec,out)
    assert not (out/"preflight.json").exists()
    pins=b.prepared_pins(spec,out)
    for name in pins:
        if name.endswith(".py") and name.startswith(str(b.HERE.relative_to(b.ROOT))+"/"):
            ast.parse(b.safe(name).read_text(),filename=name)
    legacy,_,known=b.legacy45(spec)
    r,m,_,got=b.import_runtime(spec,out,native=True)
    assert got==pins
    saved=r.runtime.state();started=time.monotonic();smoke=[];exchanges=[];negative=[]
    stats={"actual_terminal_checks":0};cache=exchange.new_cache()
    def reject(name,call):
        try:
            value=call()
        except (AssertionError,KeyError,ValueError,TypeError):
            negative.append(name);return
        assert value is None,"Malformed proposal accepted: "+name
        negative.append(name)
    with r.runtime.bounded_runtime(),b.deadline(600):
        with m.Coverage() as cover:
            b.collect(r);b.release_duplicate_flags(cover,r.d);b.collect(r)
            assert tuple(cover.flags.count(k) for k in range(4))==g.COUNTS
            assert [i for i,v in enumerate(cover.flags) if v==2]==[t["index"] for t in g.four_tasks()]
            geometry=global_geometry(spec)
            assert not known&g.tactical_indices()
            initial=[]
            with b.safe(spec["positive_pieces"][0]).open("rb") as source:
                for _ in range(3):
                    line=source.readline();assert line.endswith(b"\n")
                    row=r.normalize(b.read(line)["row"])
                    ticket=cover.probe(row);assert ticket["gain"]>0
                    cover.check(ticket);cover.discard(ticket)
                    initial.append((g.decode(ticket["witness"]),g.cells(row[0]),row[1:]))
                    smoke.append({"witness":ticket["witness"],"fresh_native_and_public_check":True})
            sx,so,cert=initial[0]
            xp=min(g.BOARD-sx-so)
            q8,c8=r.proof.response.defensive_response(set(sx|{xp}),set(so),xp,cert)
            assert type(q8) is int and q8 in g.BOARD-sx-so-{xp} and r.flat(c8)
            r.v.check_cert(set(sx|{xp}),set(so|{q8}),c8)
            xp2=min(g.BOARD-sx-so-{xp,q8})
            target=sx|{xp,xp2};before=so|{q8}
            proposal=exchange.propose(r,g,sx,so,cert,[xp,xp2],target,before,cache,stats)
            assert proposal is not None
            q9,c9,origin=proposal
            b.actual_child(r,c9,target,before|{q9},stats,maximum=0)
            exchanges.append({"kind":"H7_two_insertions_to_actual_H9","x":sorted(target),
                              "before":sorted(before),"reply":q9,"fresh_actual_terminal":True})
            t=g.four_map()[min(known)];node=legacy["entries"][str(t["index"])]["node"]
            e=min(map(int,node["book"]));reply8,cert8=node["book"][str(e)]
            x8=g.cells(node["x"])|{e};o8=g.cells(node["o"])|{reply8}
            e9=min(g.BOARD-x8-o8)
            proposal8=exchange.propose(r,g,x8,o8,cert8,[e9],x8|{e9},o8,cache,stats)
            assert proposal8 is not None
            reply9,cert9,_=proposal8
            b.actual_child(r,cert9,x8|{e9},o8|{reply9},stats,maximum=0)
            exchanges.append({"kind":"legacy45_H8_to_actual_H9","x":sorted(x8|{e9}),
                              "before":sorted(o8),"reply":reply9,"fresh_actual_terminal":True})
            reject("duplicate insertion",lambda:exchange.propose(r,g,sx,so,cert,[xp,xp],target,before,cache,stats))
            reject("wrong target size",lambda:exchange.propose(r,g,sx,so,cert,[xp],target,before,cache,stats))
            reject("occupied actual board",lambda:exchange.propose(r,g,sx,so,cert,[xp,xp2],target,before|{xp},cache,stats))
            reject("bad flat certificate",lambda:exchange.propose(r,g,sx,so,[3,cert[1]],[xp,xp2],target,before,cache,stats))
            reject("missing insertion",lambda:exchange.propose(r,g,sx,so,cert,[],target,before,cache,stats))
            reject("bad cache schema",lambda:exchange.propose(r,g,sx,so,cert,[xp,xp2],target,before,{},stats))
            wrong=min(g.BOARD-target-before-{q9})
            reject("wrong final O set",lambda:exchange.propose(r,g,sx,so,cert,[xp,xp2],target,(before-{q8})|{wrong},cache,stats))
            reject("virtual reply owns later X",lambda:exchange.propose(r,g,sx,so,cert,[xp,q8],sx|{xp,q8},so|{wrong},cache,stats))
            forced=next(iter(g.tactical_groups().values()))
            index,arrival=forced["bindings"][0];task=g.four_map()[index]
            x=g.cells(task["x7"]);o=g.BEFORE|{task["reply"]}
            xx=x|{arrival};oo=o|{forced["forced_reply"]}
            child={"x":sorted(xx),"o":sorted(oo),"book":{},"unknown":sorted(g.BOARD-xx-oo)}
            root={"x":sorted(x),"o":sorted(o),
                  "book":{str(arrival):[forced["forced_reply"],child]},
                  "unknown":sorted(g.BOARD-x-o-{arrival})}
            ready,depth,leaves,missing=g.shape_partial(root,x,o)
            assert not ready and depth==2 and leaves==0 and missing==110+109
            malformed=copy.deepcopy(root);malformed["book"][str(arrival)][1]["unknown"].pop()
            try:g.shape_partial(malformed,x,o)
            except AssertionError:negative.append("missing H9 obligation")
            else:raise AssertionError("Missing H9 obligation accepted")
            assert len(negative)==9
            performance=b.collect(r)
    assert r.runtime.state()==saved
    b.loaded_bound(pins);b.recheck(pins)
    report={"format":"MAIN60-FORCING-FANOUT-PREFLIGHT-V1","complete_preflight":True,
            "candidate_only":True,"complete_source":False,"inputs":pins,"batch":spec["_batch"],
            "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
            "raw_positions":g.TOTAL,"counts":list(g.COUNTS),"geometry":geometry,
            "native_python_full_flags_match":True,"native_public_smoke":smoke,
            "actual_H9_exchange_smoke":exchanges,"negative_cases":negative,
            "partial_H9_fixture":{"complete":False,"depth":2,"unknown_bindings":219},
            "statistics":stats,"native_game_queries":0,"runtime_restored":True,
            "loaded_repository_python":b.loaded_bound(pins),
            "seconds":time.monotonic()-started,"performance":performance}
    b.exact(out/"preflight.json",b.encoded(report))
    print(b.encoded({k:report[k] for k in ("format","complete_preflight","geometry","negative_cases",
        "seconds","native_game_queries")}).decode(),end="",flush=True)

if __name__=="__main__":
    main()
