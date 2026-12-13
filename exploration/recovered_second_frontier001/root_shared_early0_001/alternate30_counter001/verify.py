"""Fresh ordinary interfaces over an independently completed H8 provider."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
from contextlib import contextmanager
import hashlib
from pathlib import Path
import subprocess
import tempfile
import time
if __package__:
    from . import common as b
    from . import source
else:
    import common as b
    import source
d=b.d

def reject(action):
    try:action()
    except (AssertionError,FileNotFoundError):return
    raise AssertionError("Invalid counter call accepted")

def rss():
    import os
    size=int(Path("/proc/self/statm").read_text().split()[1])*os.sysconf("SC_PAGE_SIZE")//1024
    assert size<=393216,("Counter verifier RSS cap",size)
    return size

@contextmanager
def observe(family):
    saved={};last={}
    for name,child in family._children.items():
        assert "reply" not in child.__dict__ and "step" not in child.__dict__
        reply,step=child.reply,child.step;saved[name]=(reply,step)
        def make_reply(name,call):
            def run(x):
                q,state=call(x);last.clear();last.update(frame=name,operation="reply",x=x,q=q,state=state)
                return q,state
            return run
        def make_step(name,call):
            def run(state,xp):
                q,result=call(state,xp);last.clear()
                last.update(frame=name,operation="step",input_state=state,xp=xp,q=q,state=result)
                return q,result
            return run
        child.reply=make_reply(name,reply);child.step=make_step(name,step)
    try:yield last
    finally:
        for name,child in family._children.items():
            del child.reply;del child.step
            assert child.reply.__func__ is family._module.Family.reply
            assert child.step.__func__ is family._module.Family.step

def inspect(previous,xp,q,result,last):
    assert last["frame"]==previous.frame and last["q"]==q
    assert result.child is last["state"]
    if isinstance(previous,source._Pending):
        assert last["operation"]=="reply" and last["x"]==previous.x|{xp}
    else:
        assert last["operation"]=="step" and last["input_state"] is previous.child and last["xp"]==xp
    assert result.x==result.child.x==previous.x|{xp}
    assert result.o==result.child.o and not d.won(result.x)
    if q is None:
        assert isinstance(result,source._Terminal) and result.result=="DRAW"
        assert result.o==previous.o and result.x|result.o==d.BOARD
    else:
        assert q in d.BOARD-result.x-previous.o and result.o==previous.o|{q}
        assert isinstance(result,source._Terminal)==d.won(result.o)
        if isinstance(result,source._Terminal):assert result.result=="OWIN"
    if previous.remaining:assert result.remaining<previous.remaining
    else:assert result.remaining==0

def native(out):
    with tempfile.TemporaryDirectory(prefix="counter30-geometry-") as temporary:
        exe=Path(temporary)/"check"
        subprocess.run(["g++","-std=c++17","-O2",str(b.HERE/"interface_check.cpp"),"-o",str(exe)],
                       check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=120)
        result=subprocess.run([str(exe),str(out/"parent.flags.bin"),str(out/"H8.routes.bin")],
                       check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=600)
    value=b.read(result.stdout)
    assert value["format"]=="ALTERNATE30-COUNTER-NATIVE-V1"
    assert value["parent_raw"]==d.PARENT_RAW and value["delegated_X90_parents"]==6441
    assert value["admitted_H7"]==d.PARENTS and value["primary_H8"]==d.target_count(d.PRIMARY)
    assert value["alternate_H8"]==8 and value["legal_X8_interfaces"]==d.INTERFACES
    assert value["actual_off_counter_O8_wins"]==d.OFF_COUNTER_WINS
    assert value["forced_H8_handoffs"]==d.PARENTS and value["all_actual_X8_nonwinning"] is True
    assert value["all_selected_H8_quiet"] is True and value["H8_provider_validity_replayed"] is False
    flags=(out/"parent.flags.bin").read_bytes();children=(out/"H8.routes.bin").read_bytes()
    assert len(flags)==d.PARENT_RAW and len(children)==d.H8_RAW
    assert set(flags)==set(children)=={0,32,34}
    for name,q in ((d.PRIMARY,32),(d.ALTERNATE,34)):
        for i,value in enumerate(children):assert (value==q)==d.selected(name,i)
    b.exact(out/"native.json",b.encoded({"native":value,"parent_flags":b.meta(out/"parent.flags.bin"),
                                       "H8_routes":b.meta(out/"H8.routes.bin")}))
    return value,flags,children

def run(spec,out):
    assert out.resolve()==out and out.parent==b.HERE/"runs"
    out.mkdir(parents=True,exist_ok=True)
    assert not (out/"verified.json").exists() and not (b.HERE/"complete.json").exists()
    reject(source.Family);reject(lambda:source.Family(out))
    family=source.Family._for_verifier(out)
    assert family._receipt is None and family._spec==spec
    initial=b.merge(family._pins);b.recheck(initial)
    apis=[child._public() for child in family._children.values()]
    assert apis[0].runtime is apis[1].runtime
    runtime=apis[0].runtime;saved=runtime.state();started=time.monotonic()
    compiled,flags,h8routes=native(out)
    counts=Counter();handoff=hashlib.sha256();selected=set();fixtures={};ordinary_kinds=set()
    max_observed_child=0;reachable=None
    def record_pure(index,path,current):
        nonlocal reachable
        child=current.child
        if child.kind!="pure":return
        assert isinstance(child.policy,dict) and "certificate" in child.policy
        key=b.encoded([current.frame,sorted(child.o),child.policy["certificate"]])
        fixtures.setdefault(key,(index,path))
        if isinstance(current,source._Continuation) and reachable is None:reachable=(index,path)
    with runtime.bounded_runtime():
        with observe(family) as last:
            for index,x in d.parents():
                admitted=d.admits(x)
                assert bool(flags[index])==admitted
                if not admitted:
                    reject(lambda x=x:family.reply(x))
                    continue
                q,wait=family.reply(x);name=wait.frame;forced=d.forced_cell(name)
                assert q==flags[index]==d.route(x)
                assert isinstance(wait,source._Pending) and wait.owner is family._owner and wait in family._issued
                assert wait.x==x and wait.o==d.before(name)
                assert wait.remaining==1+family._dependency["max_remaining"][name]
                counts["H7_starts"]+=1
                xp=min(d.BOARD-wait.x-wait.o-{forced})
                last.clear();answer,terminal=family.step(wait,xp)
                assert not last and answer==forced
                assert isinstance(terminal,source._Terminal) and terminal.result=="OWIN" and terminal.child is None
                assert terminal.owner is family._owner and terminal in family._issued
                assert terminal.x==x|{xp} and terminal.o==wait.o|{answer} and d.won(terminal.o)
                assert not d.won(terminal.x)
                reject(lambda terminal=terminal:family.step(terminal,0))
                counts["off_counter_OWIN_samples"]+=1;ordinary_kinds.add("OWIN")
                last.clear();answer,current=family.step(wait,forced);inspect(wait,forced,answer,current,last)
                child=current.child;h8index=d.h8_index(name,x|{forced})
                assert h8routes[h8index]==q and d.selected(name,h8index)
                assert (name,h8index) not in selected;selected.add((name,h8index))
                counts["forced_H8_handoffs"]+=1
                max_observed_child=max(max_observed_child,child.remaining)
                handoff.update(b.encoded([index,name,h8index,forced,answer,child.kind,child.remaining]))
                record_pure(index,(),current)
                def walk(state,path=()):
                    assert isinstance(state,source._Continuation) and state.child.kind=="finite"
                    before=(state.x,state.o,state.remaining,state.child,state.child.policy)
                    for move in sorted(d.BOARD-state.x-state.o):
                        last.clear();response,result=family.step(state,move)
                        inspect(state,move,response,result,last)
                        assert result.owner is family._owner and result in family._issued
                        counts["finite_callbacks"]+=1
                        if isinstance(result,source._Continuation) and result.child.kind=="finite":
                            walk(result,path+(move,))
                        else:
                            counts["finite_terminals"]+=1;record_pure(index,path+(move,),result)
                            if isinstance(result,source._Terminal):
                                assert result.result=="OWIN";ordinary_kinds.add("OWIN")
                                reject(lambda result=result:family.step(result,0))
                    assert state.x==before[0] and state.o==before[1] and state.remaining==before[2]
                    assert state.child is before[3] and state.child.policy is before[4]
                if isinstance(current,source._Continuation) and child.kind=="finite":
                    counts["finite_H8_roots"]+=1;walk(current)
                elif isinstance(current,source._Terminal):
                    assert current.result=="OWIN";ordinary_kinds.add("OWIN")
                if counts["H7_starts"]%1024==0:runtime.collect_and_check();rss()
            assert counts["H7_starts"]==counts["forced_H8_handoffs"]==counts["off_counter_OWIN_samples"]==d.PARENTS
            assert len(selected)==d.PARENTS
            assert Counter(name for name,_ in selected)=={name:d.target_count(name) for name in d.NAMES}
            assert max_observed_child<=max(family._dependency["max_remaining"].values())
            def start(index,path=()):
                _,wait=family.reply(d.parent_decode(index))
                forced=d.forced_cell(wait.frame)
                last.clear();q,current=family.step(wait,forced);inspect(wait,forced,q,current,last)
                for xp in path:
                    assert isinstance(current,source._Continuation) and current.child.kind=="finite"
                    previous=current;last.clear();q,current=family.step(previous,xp);inspect(previous,xp,q,current,last)
                return current
            plays=[]
            for ordinal,(index,path) in enumerate(fixtures.values()):
                current=start(index,path);virtual=current.child
                assert virtual.kind=="pure"
                initial_marks=len(virtual.x);steps=0;initial_terminal=isinstance(current,source._Terminal)
                child_family=family._children[current.frame]
                while virtual.kind!="DRAW":
                    assert virtual.kind=="pure"
                    xp=sorted(d.BOARD-virtual.x-virtual.o,reverse=bool(ordinal%2))[0]
                    old=virtual
                    if isinstance(current,source._Terminal):
                        q,virtual=child_family.step(old,xp)
                    else:
                        previous=current;last.clear();q,current=family.step(previous,xp)
                        inspect(previous,xp,q,current,last);virtual=current.child
                    assert virtual.x==old.x|{xp} and virtual.owner is child_family._owner
                    if q is None:
                        assert virtual.kind=="DRAW" and virtual.o==old.o and virtual.x|virtual.o==d.BOARD
                    else:
                        assert q in d.BOARD-virtual.x-old.o and virtual.o==old.o|{q}
                        assert virtual.kind=="pure" and virtual.remaining==0
                    steps+=1;assert steps<=63-initial_marks
                assert steps==63-initial_marks and isinstance(current,source._Terminal)
                assert current.result in ("DRAW","OWIN")
                if current.result=="DRAW":assert current.child is virtual and current.x|current.o==d.BOARD
                else:assert d.won(current.o)
                ordinary_kinds.add(current.result)
                plays.append({"index":index,"finite_path":list(path),"initial_X_marks":initial_marks,
                    "virtual_steps":steps,"virtual_result":"DRAW","ordinary_result":current.result,
                    "already_ordinary_terminal":initial_terminal})
                reject(lambda current=current:family.step(current,0))
                runtime.collect_and_check();rss()
            premature=False
            if reachable is not None:
                import copy
                index,path=reachable;current=start(index,path)
                assert isinstance(current,source._Continuation) and current.child.kind=="pure"
                child_family=family._children[current.frame];old_step=child_family.step
                xp=min(d.BOARD-current.x-current.o)
                def bad_step(state,move):
                    fake=copy.copy(state);xx=state.x|{move}
                    for key,value in (("x",xx),("kind","DRAW"),("remaining",0),
                        ("policy",{"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(state.o)})):
                        object.__setattr__(fake,key,value)
                    child_family._issued.add(fake)
                    return None,fake
                child_family.step=bad_step
                try:reject(lambda:family.step(current,xp))
                finally:child_family.step=old_step
                premature=True
            index=next(i for i,q in enumerate(flags) if q)
            x=d.parent_decode(index);_,wait=family.reply(x)
            xp=d.forced_cell(wait.frame)
            for bad in (source._Pending(object(),wait.x,wait.o,wait.frame,wait.remaining),
                        source._Pending(family._owner,wait.x,wait.o,wait.frame,wait.remaining),object()):
                reject(lambda bad=bad:family.step(bad,xp))
            for bad in (True,min(wait.x),min(wait.o)):
                reject(lambda bad=bad:family.step(wait,bad))
            for bad in ([],sorted(d.BASE),[True,0,1,2,3,60,120]):
                reject(lambda bad=bad:family.reply(bad))
            other=source.Family._for_verifier(out);_,foreign=other.reply(x)
            reject(lambda:family.step(foreign,xp));other.close()
            reject(lambda:other.step(foreign,xp))
            inside=runtime.state()
            class Probe(Exception):pass
            try:
                with runtime.bounded_runtime():
                    with runtime.bounded_runtime():raise Probe()
            except Probe:pass
            assert runtime.state()==inside
            for child in family._children.values():child._public()
        runtime.collect_and_check()
    assert runtime.state()==saved
    family.pin_check();b.recheck(initial);loaded=b.loaded_bound(initial)
    maximum=family.max_remaining();dependency=family._dependency
    family.close();family.close()
    reject(lambda:family.reply(x));reject(lambda:family.step(wait,xp))
    assert runtime.state()==saved
    runtime_report={"format":"ALTERNATE30-COUNTER-RUNTIME-V1","domain":d.domain(),
        "H7_starts":counts["H7_starts"],"forced_H8_handoffs":counts["forced_H8_handoffs"],
        "off_counter_OWIN_samples":counts["off_counter_OWIN_samples"],
        "finite_H8_roots":counts["finite_H8_roots"],"finite_callbacks":counts["finite_callbacks"],
        "finite_terminals":counts["finite_terminals"],"maximum_observed_child_remaining":max_observed_child,
        "handoff_sha256":handoff.hexdigest(),"all_child_state_identities_preserved":True,
        "all_original_policy_methods_inherited":True,"closed_and_foreign_states_rejected":True,
        "ordinary_terminal_kinds":sorted(ordinary_kinds),"virtual_full_board_plays":plays,
        "premature_DRAW_rejected":premature,"ordinary_pure_state_reachable":reachable is not None,
        "runtime_restored_after_nested_exception":True,"loaded_repository_python":loaded,
        "H8_provider_validity_replayed":False,"accepted_child_completion_required":True,
        "proof_inputs":initial,"rss_kib":rss(),"elapsed_seconds":time.monotonic()-started}
    b.exact(out/"runtime.json",b.encoded(runtime_report))
    proof_inputs=b.receipt_inputs(spec,dependency,out);b.recheck(proof_inputs)
    report={"format":"ALTERNATE30-COUNTER-COMPLETE-V1","complete_counter_controller":True,
        "domain":d.domain(),"child_scope":dependency["scope"],
        "child_receipt":b.part(dependency["receipt"]),"child_proof_inputs":dependency["proof_inputs"],
        "runtime_H7_starts":counts["H7_starts"],"runtime_forced_H8_handoffs":counts["forced_H8_handoffs"],
        "runtime_off_counter_OWIN_samples":counts["off_counter_OWIN_samples"],
        "compiled_X8_interfaces":compiled["legal_X8_interfaces"],
        "compiled_actual_OWIN_branches":compiled["actual_off_counter_O8_wins"],
        "max_reply_remaining":maximum,"finite_callbacks":counts["finite_callbacks"],
        "all_actual_X8_nonwinning":True,"all_child_payload_identities_preserved":True,
        "all_ordinary_terminal_guards_checked":True,"all_original_policy_methods_inherited":True,
        "closed_and_foreign_states_rejected":True,"runtime_restored_after_nested_exception":True,
        "H8_provider_validity_replayed":False,"accepted_child_completion_required":True,
        "ordinary_terminal_kinds":sorted(ordinary_kinds),"virtual_full_board_plays":plays,
        "whole_H7_frame_complete":False,"whole_H6_router_complete":False,
        "ordinary_opening_complete":False,"concrete_Lean_instance":False,"proof_inputs":proof_inputs}
    b.exact(out/"verified.json",b.encoded(report))
    descriptor={"format":"ALTERNATE30-COUNTER-DEFAULT-V1","root":str(out.relative_to(b.ROOT)),
        "authority":b.meta(b.HERE/"authority.json"),"verified":b.meta(out/"verified.json")}
    b.exact(b.HERE/"complete.json",b.encoded(descriptor))
    expected=b.merge(proof_inputs,{
        str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json"),
        str((b.HERE/"complete.json").relative_to(b.ROOT)):b.meta(b.HERE/"complete.json")})
    first=source.Family();second=source.Family(out)
    try:
        assert first.root==second.root==out
        assert first.completed_receipt()==second.completed_receipt()==report
        assert first.proof_inputs()==expected
        assert second.proof_inputs()==b.merge(proof_inputs,
            {str((out/"verified.json").relative_to(b.ROOT)):b.meta(out/"verified.json")})
        first.pin_check();second.pin_check()
    finally:first.close();second.close()
    assert runtime.state()==saved
    print(b.encoded({"complete_counter_controller":True,"fresh_default_passed":True,
        "H7_starts":d.PARENTS,"X8_interfaces":d.INTERFACES,
        "whole_H6_router_complete":False,"concrete_Lean_instance":False}).decode(),end="")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",required=True)
    args=parser.parse_args()
    spec=b.authority(args.authority_sha256)
    run(spec,Path(args.output).resolve())
