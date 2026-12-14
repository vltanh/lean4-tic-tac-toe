function buildAdaptiveFiniteCore(u,base,model){
"use strict";
const N=model.literal_indices.length,S=model.statistics,U=model.unique_flat_rows;
u.ok(N>=2&&N<=5&&S.roots===N&&S.callbacks===220*N&&S.pure_terminals===109*N&&S.OWIN_terminals===110*N,"Exact provisional finite model");
const files={},edits=[];
function put(name){files[name]=base[name];u.ok(typeof files[name]==="string","Baseline "+name);}
function rep(name,before,after,count=1,label="scope"){
 const actual=files[name].split(before).length-1;u.ok(actual===count,"Exact anchor "+name+" "+before.slice(0,80)+" wanted "+count+" got "+actual);
 edits.push({file:name,label,before,after,occurrences:count});files[name]=files[name].split(before).join(after);
}
const names=["__init__.py","domains.py","policy.py","common.py","source.py","assemble.py","source_check.cpp","verify.py","driver.py","delivery.py"];
for(const name of names){put(name);
 for(const[a,b]of[["forced_h7_finite_source003","adaptive_h7_source001"],["FORCED-H7-FINITE","ADAPTIVE-H7-FINITE"],["FORCED_H7_FINITE","ADAPTIVE_H7_FINITE"],["_forced_h7_pinned_pure_primitives_v1","_adaptive_h7_pinned_pure_primitives_v1"],["forced-h7-native-","adaptive-h7-native-"]]){
  const n=files[name].split(a).length-1;if(n)rep(name,a,b,n,"namespace/protocol");
 }
}
rep("__init__.py",base["__init__.py"].trim(),'"""Candidate ordinary adaptive H7 finite source; fresh source acceptance required."""',1,"module description");
rep("domains.py",'"""Literal four-root ordinary forced-H7 domain."""','"""Exact literal adaptive-H7 domain; entry reply32 and two finite handoffs."""');
rep("domains.py","INDICES=(39460,122063,124058,169583)","INDICES=("+model.literal_indices.join(",")+",)");
rep("domains.py","SHALLOW=()\nDEPTHS={i:1 if i in SHALLOW else 2 for i in INDICES}","DEPTHS={i:2 for i in INDICES}\nROOT_BOOKS=("+model.root_routes.map(r=>"("+[r.H7_index,JSON.stringify(r.book),JSON.stringify(r.motion),r.O8].join(",")+")").join(",")+",)\nBOOK_KEYS=tuple(sorted({row[1] for row in ROOT_BOOKS}))\nROOT_O8={row[0]:row[3] for row in ROOT_BOOKS}\nUNIQUE_FLAT_ROWS="+U);
rep("domains.py","len(INDICES)==4","len(INDICES)=="+N);
rep("domains.py","        assert len(holes(x,BEFORE))==1","        assert entry_reply_valid(x,32)");
rep("domains.py","def positions():","def entry_reply_valid(raw,q):\n    x=cells(raw)\n    return (index_of(x) in INDICES and type(q) is int and q==32\n        and q in BOARD-x-BEFORE and not won(x) and not won(BEFORE)\n        and not holes(x,BEFORE) and not won(BEFORE|{q}))\n\ndef positions():",1,"exact safe nonforced entry");
rep("domains.py",'    return {"roots":4,"root_child_bindings":444,"finite_nodes":36,\n        "callbacks":3932,"terminals":3900,"pure_terminals":444,\n        "OWIN_terminals":3456,"max_remaining":2}',"    return "+JSON.stringify(S));
rep("domains.py",'"positions":4','"positions":'+N);
rep("policy.py","legal_reply(x,d.BEFORE,q) and d.holes(x,d.BEFORE)=={q}","legal_reply(x,d.BEFORE,q) and d.entry_reply_valid(x,q)",1,"exact safe nonforced entry");
rep("source.py",'assert report["runtime_source_replies"]==4','assert report["runtime_source_replies"]==len(d.INDICES)');
rep("source.py",'assert report["runtime_finite_callbacks"]==3932','assert report["runtime_finite_callbacks"]==d.statistics()["callbacks"]');
rep("source.py",'assert report["runtime_finite_terminals"]==3900','assert report["runtime_finite_terminals"]==d.statistics()["terminals"]');
rep("source.py","p.legal_reply(x,d.BEFORE,q) and d.holes(x,d.BEFORE)=={q}","p.legal_reply(x,d.BEFORE,q) and d.entry_reply_valid(x,q)",1,"exact safe nonforced entry");
for(const name of ["source.py","verify.py"]){
 rep(name,"all_original_H8_rows_reconstructed","all_adaptive_books_reconstructed",files[name].split("all_original_H8_rows_reconstructed").length-1,"reconstruction claim");
 rep(name,"all_H9_rows_reconstructed","all_selected_H9_rows_reconstructed",files[name].split("all_H9_rows_reconstructed").length-1,"reconstruction claim");
}
rep("common.py",'"""Pinned inputs and indexed data for a literal ordinary forced-H7 source."""','"""Pinned inputs and indexed data for literal adaptive-H7 finite books."""');
rep("common.py",'    for key in ("candidate_input","origins_input","retained_input"):','    for key in ("candidate_input","origins_input"):');
rep("common.py",'    assert set(spec["origin_inputs"])=={"original39460","original122063","original124058","original169583","pool012","pool016"}','    assert set(spec["book_inputs"])==set(d.BOOK_KEYS)');
rep("common.py",'    for pin in spec["origin_inputs"].values():','    for pin in spec["book_inputs"].values():');
rep("common.py",'"retained_input","origins_input","origin_inputs"','"origins_input","book_inputs"');
rep("common.py",'    assert description["retained_input"]==part(spec["retained_input"])\n','');
rep("common.py",'    assert description["origin_inputs"]=={key:part(pin) for key,pin in spec["origin_inputs"].items()}','    assert description["book_inputs"]=={key:part(pin) for key,pin in spec["book_inputs"].items()}');
rep("common.py",'        assert d.holes(d.decode(i),d.BEFORE)=={item["reply"]}','        assert d.entry_reply_valid(d.decode(i),item["reply"])',1,"exact safe nonforced entry");
rep("common.py",'assert index["root_count"]==4','assert index["root_count"]==len(d.INDICES)');
rep("common.py",'"Forced-H7 RSS cap"','"Adaptive-H7 RSS cap"');
const assembleHead=String.raw`"""Reconstruct literal adaptive finite books from pinned candidate selectors."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import hashlib
from pathlib import Path
import subprocess
if __package__:
    from . import common as b
    from . import policy as p
else:
    import common as b
    import policy as p
d=b.d

def xy(cell):
    assert type(cell) is int and cell in d.BOARD
    return 25*(cell//5%5)+5*(cell//25)+cell%5

def xy_flat(cert):
    p.flat(cert);axis,masks=cert;new_axis=(1,0,2)[axis];result=[0]*5
    for cell in d.BOARD:
        coord=(cell//25,cell//5%5,cell%5)
        local=[coord[j] for j in range(3) if j!=axis]
        if masks[coord[axis]]&(1<<(5*local[0]+local[1])):
            target=xy(cell);xyz=(target//25,target//5%5,target%5)
            planar=[xyz[j] for j in range(3) if j!=new_axis]
            result[xyz[new_axis]]|=1<<(5*planar[0]+planar[1])
    return [new_axis,result]

def row(raw):
    assert isinstance(raw,list) and len(raw)==3
    oo=d.cells(raw[0]);assert raw[0]==sorted(oo) and len(oo)==9
    p.flat(raw[1:])
    return raw

def transformed(raw,motion):
    row(raw);assert motion in ("identity","XY")
    return raw if motion=="identity" else [sorted(map(xy,raw[0])),*xy_flat(raw[1:])]

def expected_records(spec):
    origins=b.load(b.safe(spec["origins_input"]["path"]),1<<20)
    assert origins["format"]=="ADAPTIVE-H7-BOOK-ORIGINS-V1"
    assert origins["candidate_only"] is True and origins["complete_source"] is False
    expected_origins=[{"H7_index":i,"book":key,"motion":motion,"O8":q8}
        for i,key,motion,q8 in d.ROOT_BOOKS]
    assert origins["root_routes"]==expected_origins
    books={key:b.load(b.safe(pin["path"]),2<<20) for key,pin in spec["book_inputs"].items()}
    assert set(books)==set(d.BOOK_KEYS)
    for value in books.values():
        assert value["format"]=="INDEPENDENT-COMPLETE-ADAPTIVE-H7-BOOK-CANDIDATE-V1"
        assert value["candidate_only"] is True and value["source_admission"] is False
        x8=d.cells(value["frame"]["x"]);o8=d.cells(value["frame"]["o"])
        assert len(x8)==len(o8)==8 and not x8&o8 and not d.won(x8) and not d.won(o8)
        assert value["frame"]["x"]==sorted(x8) and value["frame"]["o"]==sorted(o8)
        assert isinstance(value["rows"],list) and value["rows"]
        for raw in value["rows"]:row(raw)
        assert [c["X9"] for c in value["cases"]]==sorted(d.BOARD-x8-o8)
        assert len(value["cases"])==109
        for c in value["cases"]:
            assert set(c)=={"X9","row","O9","pairs"}
            assert type(c["row"]) is int and 0<=c["row"]<len(value["rows"])
        assert sorted({c["row"] for c in value["cases"]})==sorted(value["selected_row_indices"])
    records=[]
    for index,key,motion,q8 in d.ROOT_BOOKS:
        value=books[key];move=(lambda cell:cell) if motion=="identity" else xy
        x=d.decode(index);o=d.BEFORE|{32};xx=x|{34};oo=o|{q8}
        assert d.entry_reply_valid(x,32) and q8==d.ROOT_O8[index]
        assert p.legal_reply(xx,o,q8) and not d.won(oo)
        assert sorted(map(move,value["frame"]["x"]))==sorted(xx)
        assert sorted(map(move,value["frame"]["o"]))==sorted(oo)
        nested={"x":sorted(xx),"o":sorted(oo),"book":{},"unknown":[]}
        for c in sorted(value["cases"],key=lambda c:move(c["X9"])):
            xp=move(c["X9"]);q=move(c["O9"]);selected=transformed(value["rows"][c["row"]],motion)
            final_o=d.cells(selected[0])
            assert xp in d.BOARD-xx-oo and str(xp) not in nested["book"]
            assert final_o==oo|{q} and len(final_o)==9 and p.legal_reply(xx|{xp},oo,q)
            assert not d.won(final_o)
            nested["book"][str(xp)]=[q,selected[1:]]
        assert set(nested["book"])=={str(xp) for xp in d.BOARD-xx-oo}
        book={}
        for xp in sorted(d.BOARD-x-o):
            if xp==34:book[str(xp)]=[q8,nested]
            else:
                assert p.legal_reply(x|{xp},o,34) and d.won(o|{34})
                book[str(xp)]=[34,"OWIN"]
        records.append({"index":index,"reply":32,"node":{"x":sorted(x),"o":sorted(o),"book":book,"unknown":[]}})
    assert [r["index"] for r in records]==list(d.INDICES)
    return records

`;
const begin=files["assemble.py"].indexOf("def normalized(records):");
u.ok(begin>0,"Assembly retained normalizer");rep("assemble.py",files["assemble.py"].slice(0,begin),assembleHead,1,"candidate book reconstruction");
rep("assemble.py",'candidate["format"]=="FORCED-H7-FOUR-FINITE-CANDIDATES-V1"','candidate["format"]=="ADAPTIVE-H7-FINITE-CANDIDATES-V1"');
rep("assemble.py",'        "retained_input":b.part(spec["retained_input"]),\n','');
rep("assemble.py",'"origin_inputs":{key:b.part(pin) for key,pin in spec["origin_inputs"].items()}','"book_inputs":{key:b.part(pin) for key,pin in spec["book_inputs"].items()}');
rep("assemble.py",'"all_original_H8_rows_reconstructed":True,"all_H9_rows_reconstructed":True','"all_adaptive_books_reconstructed":True,"all_selected_H9_rows_reconstructed":True');
rep("source_check.cpp","static const std::array<int,4> IDS={39460,122063,124058,169583};","static const std::array<int,"+N+"> IDS={"+model.literal_indices.join(",")+"};");
rep("source_check.cpp","read_int(input,4,4),nn=read_int(input,36,36)","read_int(input,"+N+","+N+"),nn=read_int(input,"+S.finite_nodes+","+S.finite_nodes+")");
rep("source_check.cpp",'need(!x[root.q]&&!before[root.q]&&holes(x,before)==std::set<int>{root.q},"Unique forced root reply");','need(root.q==32&&!x[root.q]&&!before[root.q]&&holes(x,before).empty(),"Exact safe O7=32 root reply");',1,"exact safe nonforced entry");
rep("source_check.cpp","total.nodes==36&&total.callbacks==3932&&total.pure==444&&total.owin==3456&&total.max_depth==2","total.nodes=="+S.finite_nodes+"&&total.callbacks=="+S.callbacks+"&&total.pure=="+S.pure_terminals+"&&total.owin=="+S.OWIN_terminals+"&&total.max_depth==2");
rep("source_check.cpp",'\\"root_count\\":4','\\"root_count\\":'+N);
rep("verify.py",'"""Cold native, public-certificate and ordinary runtime gates for four literal H7 roots."""','"""Fresh native, public-certificate and ordinary runtime gates for literal adaptive H7 roots."""');
const verifyChanges=[
['value["root_count"]==4','value["root_count"]==len(d.INDICES)'],
['value["fresh_actual_matchings"]==444','value["fresh_actual_matchings"]==d.statistics()["pure_terminals"]'],
['counts["source_replies"]==4','counts["source_replies"]==len(d.INDICES)'],
['counts["finite_callbacks"]==3932 and counts["finite_terminals"]==3900','counts["finite_callbacks"]==d.statistics()["callbacks"] and counts["finite_terminals"]==d.statistics()["terminals"]'],
['counts["pure_terminals"]==444 and counts["OWIN_terminals"]==3456','counts["pure_terminals"]==d.statistics()["pure_terminals"] and counts["OWIN_terminals"]==d.statistics()["OWIN_terminals"]'],
['len(fixtures)==148','len(fixtures)==d.UNIQUE_FLAT_ROWS'],
['nv["root_count"]==4','nv["root_count"]==len(d.INDICES)'],
['nv["fresh_actual_matchings"]==444','nv["fresh_actual_matchings"]==d.statistics()["pure_terminals"]'],
['len(flat_rows)==148','len(flat_rows)==d.UNIQUE_FLAT_ROWS'],
['rt["source_replies"]==4 and rt["finite_callbacks"]==3932 and rt["finite_terminals"]==3900','rt["source_replies"]==len(d.INDICES) and rt["finite_callbacks"]==d.statistics()["callbacks"] and rt["finite_terminals"]==d.statistics()["terminals"]'],
['rt["pure_terminals"]==444 and rt["OWIN_terminals"]==3456','rt["pure_terminals"]==d.statistics()["pure_terminals"] and rt["OWIN_terminals"]==d.statistics()["OWIN_terminals"]'],
['rt["unique_flat_rows"]==148 and rt["opaque_public_payloads"]>=444','rt["unique_flat_rows"]==d.UNIQUE_FLAT_ROWS and rt["opaque_public_payloads"]>=d.statistics()["pure_terminals"]'],
['len(plays)==148','len(plays)==d.UNIQUE_FLAT_ROWS'],
['play["initial_X_marks"] in (8,9)','play["initial_X_marks"]==9'],
['"runtime_source_replies":4,"runtime_finite_callbacks":3932,"runtime_finite_terminals":3900','"runtime_source_replies":len(d.INDICES),"runtime_finite_callbacks":d.statistics()["callbacks"],"runtime_finite_terminals":d.statistics()["terminals"]'],
['"public_pure_leaf_checks":444,"public_OWIN_leaf_checks":3456','"public_pure_leaf_checks":d.statistics()["pure_terminals"],"public_OWIN_leaf_checks":d.statistics()["OWIN_terminals"]'],
['"unique_flat_rows":148,"ordinary_fixture_count":148','"unique_flat_rows":d.UNIQUE_FLAT_ROWS,"ordinary_fixture_count":d.UNIQUE_FLAT_ROWS']];
for(const [a,b]of verifyChanges)rep("verify.py",a,b);
rep("verify.py","                    initial=len(current.x);steps=0","                    initial=len(current.x);assert initial==9;steps=0");
rep("verify.py",'                    assert current.kind in ("OWIN","DRAW")\n                    kinds.add', '                    assert ((current.kind=="DRAW" and steps==54)\n                            or (current.kind=="OWIN" and 1<=steps<=53))\n                    kinds.add',1,"exact pure fixture timing");
rep("verify.py",'            assert play["ordinary_result"] in ("OWIN","DRAW")','            assert ((play["ordinary_result"]=="DRAW" and play["ordinary_steps"]==54)\n                    or (play["ordinary_result"]=="OWIN" and 1<=play["ordinary_steps"]<=53))',1,"exact pure fixture timing");
const oldProbe=String.raw`            with api.runtime.bounded_runtime():
                for completed in (explicit,default):
                    for index in d.INDICES:
                        q,state=completed.reply(d.decode(index))
                        assert q==family_reply(records,index) and state.owner is completed._owner
                        xp=min(d.BOARD-state.x-state.o);answer,child=completed.step(state,xp)
                        assert child.owner is completed._owner and child.x==state.x|{xp}
                        assert child.o==state.o|{answer} and child.remaining<state.remaining
                    completed.pin_check();completed._public()
                api.runtime.collect_and_check()
`;
const newProbe=String.raw`            probes=Counter()
            with api.runtime.bounded_runtime():
                for label,completed in (("explicit",explicit),("no_argument",default)):
                    for index in d.INDICES:
                        q,state=completed.reply(d.decode(index))
                        assert q==family_reply(records,index)==32 and state.owner is completed._owner
                        assert state.kind=="finite" and state.remaining==2
                        probes[label+"_root_replies"]+=1
                        xp=min(d.BOARD-state.x-state.o-{34});answer,terminal=completed.step(state,xp)
                        assert answer==34 and terminal.kind=="OWIN" and terminal.remaining==0
                        assert terminal.x==state.x|{xp} and terminal.o==state.o|{34} and d.won(terminal.o)
                        reject(lambda:completed.step(terminal,0));probes[label+"_offhole_OWIN"]+=1
                        answer,child=completed.step(state,34)
                        assert answer==d.ROOT_O8[index] and child.kind=="finite" and child.remaining==1
                        assert child.owner is completed._owner and child.x==state.x|{34} and child.o==state.o|{answer}
                        probes[label+"_forced_X8_handoffs"]+=1
                        xp=min(d.BOARD-child.x-child.o);answer,pure=completed.step(child,xp)
                        assert pure.kind=="pure" and pure.remaining==0 and pure.owner is completed._owner
                        assert pure.x==child.x|{xp} and pure.o==child.o|{answer} and not d.won(pure.o)
                        probes[label+"_adaptive_X9_handoffs"]+=1
                        xp=min(d.BOARD-pure.x-pure.o);answer,following=completed.step(pure,xp)
                        assert answer is not None and following.kind in ("pure","OWIN") and following.remaining==0
                        assert following.owner is completed._owner and following.x==pure.x|{xp} and following.o==pure.o|{answer}
                        probes[label+"_pure_steps"]+=1
                    completed.pin_check();completed._public()
                api.runtime.collect_and_check()
            assert dict(probes)=={label+"_"+kind:len(d.INDICES)
                for label in ("explicit","no_argument")
                for kind in ("root_replies","offhole_OWIN","forced_X8_handoffs","adaptive_X9_handoffs","pure_steps")}
`;
rep("verify.py",oldProbe,newProbe,1,"exercise both actual finite handoffs in each fresh constructor");
rep("verify.py",'b.encoded({"fresh_explicit_and_no_argument_defaults_passed":True,\n            "proof_inputs":len(proof)','b.encoded({"fresh_explicit_and_no_argument_defaults_passed":True,\n            "constructor_probes":dict(sorted(probes.items())),\n            "proof_inputs":len(proof)',1,"explicit constructor counter units");
rep("driver.py",'receipt["runtime_source_replies"]==4 and receipt["runtime_finite_callbacks"]==3932','receipt["runtime_source_replies"]==len(b.d.INDICES) and receipt["runtime_finite_callbacks"]==b.d.statistics()["callbacks"]');
rep("driver.py",'receipt["runtime_finite_terminals"]==3900','receipt["runtime_finite_terminals"]==b.d.statistics()["terminals"]');
rep("driver.py",'"H7_roots":4','"H7_roots":len(b.d.INDICES)');
rep("driver.py",'"finite_callbacks":3932','"finite_callbacks":b.d.statistics()["callbacks"]');
const perf='b.load(out/"performance.json")["fresh_explicit_and_no_argument_defaults_passed"] is True';
const added=perf+'\n    assert b.load(out/"performance.json")["constructor_probes"]=={\n        label+"_"+kind:len(b.d.INDICES) for label in ("explicit","no_argument")\n        for kind in ("root_replies","offhole_OWIN","forced_X8_handoffs","adaptive_X9_handoffs","pure_steps")}';
rep("delivery.py",perf,added,1,"exporter binds every fresh constructor counter");
rep("delivery.py",'"""Bounded permanent parts for the literal four-root ordinary forced-H7 source."""','"""Bounded permanent parts for literal ordinary adaptive-H7 finite sources."""');
for(const name of names){
 u.ok(!/forced_h7_finite_source003|FORCED.H7.FINITE/.test(files[name]),"No stale protocol "+name);
}
return{format:"ADAPTIVE-H7-PARAMETRIC-CORE-PORT-V1",source_scope_frozen:false,files,edits,statistics:S,unique_flat_rows:U,entry_semantic_change:"exact O7=32 plus live no-X-hole entry",constructor_probes_per_kind_per_constructor:N,source_execution_claimed:false};
}