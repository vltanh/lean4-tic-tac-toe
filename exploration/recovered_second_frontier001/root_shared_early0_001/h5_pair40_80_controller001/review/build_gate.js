function buildH54080Gate(u,git,baseline){
"use strict";let s=baseline;const edits=[],pin=v=>({git_blob:git.gitBlob(u.bytes(v)),...u.rawMeta(u.bytes(v))});
function edit(from,to){const n=s.split(from).length-1;u.ok(n>0,"Missing gate delta "+from.slice(0,120));s=s.split(from).join(to);edits.push({from,to,count:n});}
edit('"""Fresh ordinary four-root H5 gate over five completed H6 sources."""','"""Fresh ordinary two-root H5 gate with four bounded finite-aware fixture batches."""');
edit("QUAD39-47-59-107","PAIR40-80");
edit('("o30","o30_3100","o30_362","o30_184")','("o30","o30_3100","o30_362","o30_184","o30_52")');
edit('("direct","primary","primary002","primary004","primary006","alternate")','("direct","primary","primary002","primary004","primary006","primary007","alternate","finite4")');
edit('"H5_starts":4','"H5_starts":2');edit('"X6_interfaces":460','"X6_interfaces":230');
edit('payloads==460','payloads==230');edit('"runtime_H5_starts":4','"runtime_H5_starts":2');edit('"runtime_X6_interfaces":460','"runtime_X6_interfaces":230');
edit('runtime_report["runtime_H5_starts"]==4 and runtime_report["runtime_X6_interfaces"]==460','runtime_report["runtime_H5_starts"]==2 and runtime_report["runtime_X6_interfaces"]==230');
edit('runtime_report["opaque_H6_payloads"]==460','runtime_report["opaque_H6_payloads"]==230');
edit('"opaque_H6_payloads":460','"opaque_H6_payloads":230');
edit('"geometric_X7_interfaces":51980','"geometric_X7_interfaces":25990');
edit('assert type(prefix) is list and len(prefix) in (2,3) and prefix[0]==plan["X6_move"]\n    steps=[];observed=[]',
'assert type(prefix) is list and len(prefix) in (2,3,4) and prefix[0]==plan["X6_move"]\n    finite=plan["counter_case"].startswith("finite_")\n    assert finite==(plan["H7_role"]=="finite4")\n    assert (len(prefix)==4 if finite else len(prefix) in (2,3))\n    finite_replies=[];finite_ranks=[]\n    steps=[];observed=[]');
edit('if plan["counter_case"]!="ordinary":','if plan["counter_case"] in ("forced","OWIN"):');
edit('assert plan["H7_role"] in ("primary","primary002","primary004","primary006","alternate")','assert plan["H7_role"] in ("primary","primary002","primary004","primary006","primary007","alternate")');
edit('if number==2 and plan["counter_case"]!="ordinary":','if number==2 and plan["counter_case"] in ("forced","OWIN"):');
edit('            if type(state) is source._Terminal:\n                assert (state.result=="OWIN" and d.won(state.o)) or (',
'            if finite and 1<=number<=3:\n                assert state.child.role=="finite4"\n                finite_replies.append(q);finite_ranks.append(state.remaining)\n                assert q==plan["expected_finite_O_replies"][number-1]\n                assert state.remaining==plan["expected_finite_rank_path"][number-1]\n                if number<3:\n                    assert type(state) is source._Continuation and state.child.child.kind=="finite"\n                elif plan["expected_terminal_on_prefix"]=="OWIN":\n                    assert type(state) is source._Terminal and state.result=="OWIN"\n                else:\n                    assert plan["expected_terminal_on_prefix"]=="CONTINUE" and type(state) is source._Continuation\n            if type(state) is source._Terminal:\n                assert (state.result=="OWIN" and d.won(state.o)) or (');
edit('    assert len(prefix)<=len(steps)<=58 and state.role==plan["role"]\n    result=',
'    assert len(prefix)<=len(steps)<=58 and state.role==plan["role"]\n    assert finite_replies==plan["expected_finite_O_replies"] and finite_ranks==plan["expected_finite_rank_path"]\n    result=');
edit('        opaque_child_adoptions=len(observed),steps_sha256=digest(steps))','        opaque_child_adoptions=len(observed),steps_sha256=digest(steps),\n        finite_O_replies=finite_replies,finite_remaining_path=finite_ranks)');
edit('    assert selected in d.SELECTED\n    runtime=family._public();saved=runtime.state();plan=b.expected_fixtures(spec)\n    rows=[row for row in plan["rows"] if row["H5_move"]==selected]\n    expected_counts={39:29,47:27,59:29,107:27}\n    assert len(rows)==expected_counts[selected]',
'    assert type(selected) is int and 0<=selected<4\n    runtime=family._public();saved=runtime.state();plan=b.expected_fixtures(spec)\n    batch=plan["fixture_batches"][selected]\n    assert batch["number"]==selected and batch["phase"]=="fixtures"+str(selected).zfill(3)\n    rows=[plan["rows"][i] for i in batch["row_ids"]]\n    assert len(rows)==batch["ordinary_fixture_count"]==23\n    assert all(row["H5_move"]==batch["H5_move"] for row in rows)');
edit('    assert len(plays)==expected_counts[selected]','    assert len(plays)==23');
edit('"fixture_H5_move":selected,"fixture_ids":','"fixture_batch_number":selected,"fixture_H5_move":batch["H5_move"],"fixture_ids":');
edit('out/("fixtures"+str(selected)+".json")','out/("fixtures"+str(selected).zfill(3)+".json")');
edit('def guards(spec,out,family,pins):','def guards(spec,out,family,pins,foreign):\n    assert type(foreign) is source._Wait and type(foreign.owner) is object\n    assert set(vars(foreign))=={"owner","x","o","remaining"} and foreign.remaining==4\n    assert type(foreign.x) is frozenset and type(foreign.o) is frozenset');
edit('outside==113','outside==115');edit('"outside_start_rejections":113','"outside_start_rejections":115');edit('guard["outside_start_rejections"]==113','guard["outside_start_rejections"]==115');
edit('family.start([0,1,39,60,120,120])','family.start([0,1,40,60,120,120])');
edit('family.start([0,1,39,60])','family.start([0,1,40,60])');
edit('    other=None\n    try:\n        with runtime.bounded_runtime():','    try:\n        with runtime.bounded_runtime():');
edit('_,o362=family.step(wait,7)','_,o362=family.step(wait,6)');
edit('_,o184=family.step(wait,20)','_,o184=family.step(wait,67)\n            _,o52=family.step(wait,5)');
edit('and o184.role=="o30_184"','and o184.role=="o30_184" and o52.role=="o30_52"');
edit('_,o30pure=family.step(o30,5)','_,o30pure=family.step(o30,2)');
edit('_,o3100pure=family.step(o3100,5)','_,o3100pure=family.step(o3100,3)');
edit('_,o184pure=family.step(o184,2)','_,o184pure=family.step(o184,2)\n            _,o52pure=family.step(o52,2)');
edit('(o30pure,o3100pure,o362pure,o184pure,narrowpure)','(o30pure,o3100pure,o362pure,o184pure,o52pure,narrowpure)');
edit('o184pure.remaining==narrowpure.remaining','o184pure.remaining==o52pure.remaining==narrowpure.remaining');
edit('o362pure.child.role==o184pure.child.role=="direct"','o362pure.child.role==o184pure.child.role==o52pure.child.role=="direct"');
edit('_,other_o362=family.step(wait,7)','_,other_o362=family.step(wait,6)');
edit('_,other_o184=family.step(wait,20)','_,other_o184=family.step(wait,67)\n            _,other_o52=family.step(wait,5)\n            finite_pairs=[]\n            for plan in b.expected_fixtures(spec)["rows"]:\n                if plan["counter_case"]!="finite_lowest":continue\n                _,fw=family.start(d.BASE|{plan["H5_move"]})\n                _,fs=family.step(fw,plan["prefix_X_moves"][0])\n                _,first=family.step(fs,plan["prefix_X_moves"][1])\n                _,nested=family.step(first,plan["prefix_X_moves"][2])\n                assert first.remaining==2 and nested.remaining==1\n                assert first.child.role==nested.child.role=="finite4"\n                finite_pairs.append((first,nested))\n            assert len(finite_pairs)==4');
edit('(o184pure,"x",set(o184pure.x),o184pure),(o184pure.child,"role","primary",o184pure)):',
'(o184pure,"x",set(o184pure.x),o184pure),(o184pure.child,"role","primary",o184pure),\n                    (o52,"role","o30",o52),(o52,"child",other_o52.child,o52),\n                    (o52.child,"owner",object(),o52),(o52.child,"remaining",2,o52),\n                    (o52pure,"x",set(o52pure.x),o52pure),(o52pure.child,"role","primary",o52pure)):');
edit('                o184policy=o184pure.child.child.child.policy','                o184policy=o184pure.child.child.child.policy\n                o52policy=o52pure.child.child.child.policy');
edit('(o184policy,o184pure),(narrowpolicy,narrowpure)','(o184policy,o184pure),(o52policy,o52pure),(narrowpolicy,narrowpure)');
edit('                    mutations+=1\n            finally:\n                assert family._public is public_forbidden',
'                    mutations+=1\n                for pair in finite_pairs:\n                    for state in pair:\n                        payload=state.child.child;policy=payload.policy\n                        assert type(policy) is dict\n                        policy["_h5_nested_finite_probe"]=True\n                        try:reject(lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))\n                        finally:del policy["_h5_nested_finite_probe"]\n                        mutations+=1\n                        mutate_attr(payload,"policy",b.read(b.encoded(policy)),lambda state=state:family.step(state,min(d.BOARD-state.x-state.o)))\n                        mutations+=1\n                reject(lambda:family.step(foreign,2))\n            finally:\n                assert family._public is public_forbidden');
edit('mutations==40','mutations==64');edit('"mutations_rejected_before_public_access":40','"mutations_rejected_before_public_access":64');edit('guard["mutations_rejected_before_public_access"]==40','guard["mutations_rejected_before_public_access"]==64');edit('"mutation_rejection_count":40','"mutation_rejection_count":64');
edit('            other=source.Family._for_verifier(out)\n            _,foreign=other.start(d.ROOTS[0])\n            reject(lambda:family.step(foreign,2))\n            other.close()\n            reject(lambda:other.start(d.ROOTS[0]))\n','');
edit('        if other is not None:other.close()\n','');
edit('"completed_children_required_in_verifier":True,"proof_inputs":pins,','"completed_children_required_in_verifier":True,\n        "foreign_wait_has_no_family_reference":True,"foreign_constructor_sequenced_before_active":True,"proof_inputs":pins,');
edit('def aggregate(spec,out,family,pins):',String.raw`def prepare_foreign_wait(out):
    # Only this genuinely issued opaque Wait survives; no Family or proof map does.
    other=source.Family._for_verifier(out);reference=weakref.ref(other)
    runtime=other._public();saved=runtime.state()
    with runtime.bounded_runtime():
        _,foreign=other.start(d.ROOTS[0])
    assert runtime.state()==saved
    assert type(foreign) is source._Wait and type(foreign.owner) is object
    assert foreign.owner is other._owner and foreign in other._issued
    assert set(vars(foreign))=={"owner","x","o","remaining"}
    assert type(foreign.x) is frozenset and type(foreign.o) is frozenset
    assert all(type(p) is int for p in foreign.x|foreign.o) and foreign.remaining==4
    release_closed_family(other)
    reject(lambda:other.start(d.ROOTS[0]))
    del other
    gc.collect()
    assert reference() is None,"Retained foreign Wait kept its Family alive"
    return foreign

def aggregate(spec,out,family,pins):`);
edit('batches=[b.load(out/("fixtures"+str(v)+".json")) for v in d.SELECTED]','batches=[b.load(out/("fixtures"+str(n).zfill(3)+".json")) for n in range(4)]');
edit('plan=b.expected_fixtures(spec)["rows"];assert len(plan)==112','fixture_plan=b.expected_fixtures(spec);plan=fixture_plan["rows"];assert len(plan)==92');
edit('for selected,fx in zip(d.SELECTED,batches):\n        rows=[row for row in plan if row["H5_move"]==selected]',
'for number,fx in enumerate(batches):\n        batch=fixture_plan["fixture_batches"][number]\n        rows=[plan[i] for i in batch["row_ids"]]');
edit('assert fx["fixture_H5_move"]==selected and fx["fixture_ids"]==[row["id"] for row in rows]','assert fx["fixture_batch_number"]==number and fx["fixture_H5_move"]==batch["H5_move"] and fx["fixture_ids"]==[row["id"] for row in rows]');
edit('assert fx["ordinary_fixture_count"]==len(rows)=={39:29,47:27,59:29,107:27}[selected]','assert fx["ordinary_fixture_count"]==len(rows)==batch["ordinary_fixture_count"]==23');
edit('len(plays)==112 and [p["id"] for p in plays]==list(range(112))','len(plays)==92 and [p["id"] for p in plays]==list(range(92))');
edit('"opaque_child_adoptions","steps_sha256"}','"opaque_child_adoptions","steps_sha256","finite_O_replies","finite_remaining_path"}');
edit('        if record["counter_case"]=="OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==3',
'        assert record["finite_O_replies"]==item["expected_finite_O_replies"]\n        assert record["finite_remaining_path"]==item["expected_finite_rank_path"]\n        if record["counter_case"]=="OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==3\n        if record["counter_case"]=="finite_OWIN":assert record["result"]=="OWIN" and record["X_callbacks"]==4');
edit('    assert guard["format"]=="H5-PAIR40-80-GUARDS-V1"','    finite_plays=[row for row in plays if row["H7_role"]=="finite4"]\n    assert len(finite_plays)==12\n    finite_routes={(row["H5_move"],row["X6_move"],row["role"],row["child_H7_index"]) for row in finite_plays}\n    assert len(finite_routes)==4 and {row["child_H7_index"] for row in finite_plays}=={122063,124058}\n    for route in finite_routes:\n        assert {row["counter_case"] for row in finite_plays if (row["H5_move"],row["X6_move"],row["role"],row["child_H7_index"])==route}=={"finite_lowest","finite_highest","finite_OWIN"}\n    assert guard["format"]=="H5-PAIR40-80-GUARDS-V1"');
edit('"inherited_policy_methods_unchanged","strict_public_hook_exercised","completed_children_required_in_verifier"):','"inherited_policy_methods_unchanged","strict_public_hook_exercised","completed_children_required_in_verifier",\n                "foreign_wait_has_no_family_reference","foreign_constructor_sequenced_before_active"):');
edit('"ordinary_fixture_count":112','"ordinary_fixture_count":92');
edit('"fixture_batches":4,"fixture_batch_H5_moves":list(d.SELECTED),"fixture_batch_sha256":batch_digests,','"fixture_batches":4,"fixture_batch_H5_moves":[40,40,80,80],"fixture_batch_sha256":batch_digests,\n        "nested_finite_fixture_count":12,"nested_finite_route_instances":4,"nested_finite_H7_indices":[122063,124058],\n        "finite_fixture_transcript_sha256":digest(finite_plays),');
edit('("geometry","runtime","fixtures39","fixtures47","fixtures59","fixtures107","guards","aggregate")','("geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate")');
edit('        family=source.Family._for_verifier(out)','        foreign=prepare_foreign_wait(out) if args.phase=="guards" else None\n        family=source.Family._for_verifier(out)');
edit('        dispatch={"geometry":geometry,"runtime":runtime_gate,"guards":guards,"aggregate":aggregate}','        dispatch={"geometry":geometry,"runtime":runtime_gate,"aggregate":aggregate}');
edit('        else:result=dispatch[args.phase](spec,out,family,pins)','        elif args.phase=="guards":result=guards(spec,out,family,pins,foreign)\n        else:result=dispatch[args.phase](spec,out,family,pins)');
return{code:s,ledger:{format:"H5-PAIR40-80-EXACT-GATE-PORT-V1",baseline:pin(baseline),current:pin(s),edits,groups:edits.length,replacements:edits.reduce((n,e)=>n+e.count,0)}};
}