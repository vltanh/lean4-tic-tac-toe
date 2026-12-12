#!/usr/bin/env python3
"""Mandatory exact-domain, rejection and one concrete O-order-exchange preflight."""
if not __debug__:
    raise RuntimeError("Assertions required")
import copy
import hashlib
from pathlib import Path
import sys
import tempfile
import boundary as b
import geometry as g

def rejects(call):
    try:
        call()
    except (AssertionError,ValueError):
        return
    raise AssertionError("Malformed fixture was accepted")

def main():
    prepared=b.read(b.HERE/"prepared.json")
    assert prepared["format"]=="SHARED33-MIDPOINT-QUIET-PREPARED-V1"
    inputs=dict(prepared["inputs"])
    inputs.update(b.pins((Path(__file__),b.HERE/"prepared.json")))
    b.check_pins(inputs,loaded=False)
    import repair
    import cold
    flags=g.full_flags()
    assert tuple(flags.count(k) for k in range(5))==(246849,0,56,0,0)
    for index in range(g.TOTAL):
        assert g.index_of(g.decode(index))==index
    quiet=next(i for i,flag in enumerate(flags) if flag==0)
    forced=next(i for i,flag in enumerate(flags) if flag==2)
    x=g.decode(quiet)
    fixture={"format":"SHARED33-MIDPOINT-QUIET-TASKS-V1","candidate_only":True,
             "complete_source":False,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
             "remaining_quiet_count":1,
             "targets":[{"index":quiet,"x7":sorted(x),"before_o6":sorted(g.BEFORE)}]}
    assert g.validate_tasks(fixture)=={quiet:x}
    mutations=[]
    bad=copy.deepcopy(fixture);bad["targets"][0]={"index":forced,"x7":sorted(g.decode(forced)),
                                               "before_o6":sorted(g.BEFORE)}
    rejects(lambda:g.validate_tasks(bad));mutations.append("forcing_root_excluded")
    bad=copy.deepcopy(fixture);bad["targets"]*=2;bad["remaining_quiet_count"]=2
    rejects(lambda:g.validate_tasks(bad));mutations.append("duplicate_root")
    bad=copy.deepcopy(fixture);bad["targets"][0]["x7"][0]=True
    rejects(lambda:g.validate_tasks(bad));mutations.append("boolean_cell")
    bad=copy.deepcopy(fixture);bad["targets"][0]["before_o6"]=[]
    rejects(lambda:g.validate_tasks(bad));mutations.append("wrong_before_board")
    bad=copy.deepcopy(fixture);bad["complete_source"]=True
    rejects(lambda:g.validate_tasks(bad));mutations.append("candidate_scope_changed")

    # Rejection happens before any terminal acceptance; no mock certificate is admitted.
    class NoTerminal:
        def check_cert(self,*_):
            raise RuntimeError("Malformed-node test reached a terminal")
    class NoRuntime:
        def collect_and_check(self):
            raise RuntimeError("Malformed-node test reached collection")
    test=cold.Cold(NoRuntime(),NoTerminal())
    q=min(g.BOARD-x-g.BEFORE);o=g.BEFORE|{q};legal=g.BOARD-x-o
    node={"x":sorted(x),"o":sorted(o),"book":{},"unknown":[]}
    rejects(lambda:test.node(node,x,o,quiet,[]));mutations.append("missing_finite_children")
    node["unknown"]=[min(legal)]
    rejects(lambda:test.node(node,x,o,quiet,[]));mutations.append("unknown_finite_child")
    node["unknown"]=[]
    node["book"]={str(p):[min(x),[0,[0]*5]] for p in legal}
    rejects(lambda:test.node(node,x,o,quiet,[]));mutations.append("occupied_finite_reply")
    (b.HERE/"runs").mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=b.HERE/"runs",prefix="preflight-") as folder:
        path=Path(folder)/"positive.jsonl"
        raw=b'{"fixture":1}\n{"unfinished"'
        path.write_bytes(raw)
        assert repair.complete_lines(path)==[b'{"fixture":1}']
        backup=path.with_name("torn_positive.jsonl_"+hashlib.sha256(raw).hexdigest()+".bin")
        assert backup.read_bytes()==raw and path.read_bytes()==b'{"fixture":1}\n'
        repair.append(path,{"fixture":2})
        assert repair.complete_lines(path)==[b'{"fixture":1}',b'{"fixture":2}']

    sys.path.insert(0,str(b.HERE/"candidate"))
    import marking as m
    runtime,v,response=b.public()
    b.check_pins(inputs)
    before=runtime.state()
    exchange=None
    with runtime.bounded_runtime():
        with m.Coverage() as cover:
            assert cover.flags==flags
            rows=b.read(b.HERE/"originals.json")["supports"]
            for row in rows[:64]:
                ticket=cover.probe(row)
                if not ticket["gain"]:
                    cover.discard(ticket)
                    continue
                shadow=g.decode(ticket["witness"]);source_o=g.cells(row[0])
                cover.discard(ticket)
                cert=row[1:]
                v.check_cert(set(shadow),set(source_o),cert)
                for erased in sorted(g.BOARD-shadow-source_o):
                    x8=shadow|{erased}
                    for xp in sorted(shadow-g.BASE):
                        target=x8-{xp}
                        if g.classify(target)!=(0,()):
                            continue
                        other,child=response.defensive_response(x8,source_o,erased,cert)
                        b.flat(child)
                        assert type(other) is int and other in g.BOARD-x8-source_o
                        q,=source_o-g.BEFORE
                        final_o=source_o|{other}
                        v.check_cert(set(x8),set(final_o),child)
                        for first,second in ((q,other),(other,q)):
                            assert first in g.BOARD-target-g.BEFORE
                            o7=g.BEFORE|{first}
                            assert xp in g.BOARD-target-o7
                            assert second in g.BOARD-x8-o7 and o7|{second}==final_o
                            hs=g.holes(x8,o7)
                            assert not hs or hs=={second}
                        exchange={"parent_index":g.index_of(target),"parent_x7":sorted(target),
                                  "added_x8":xp,"shadow_x7":sorted(shadow),"erased":erased,
                                  "source_o7":sorted(source_o),"response":other,
                                  "actual_x8":sorted(x8),"final_o8":sorted(final_o),
                                  "source_certificate":cert,"child_certificate":child,
                                  "both_O_orders_checked":True}
                        break
                    if exchange is not None:
                        break
                if exchange is not None:
                    break
            assert exchange is not None
        runtime.collect_and_check()
        b.check_pins(inputs)
    assert runtime.state()==before
    b.check_pins(inputs)
    report={"format":"SHARED33-MIDPOINT-QUIET-PREFLIGHT-V1","candidate_only":True,
            "complete_source":False,"exact_domain_roots":g.TOTAL,
            "flag_counts":[246849,0,56,0,0],"all_colex_roundtrips":True,
            "rejected_mutations":mutations,"torn_journal_preserved_and_prefix_resumed":True,
            "actual_exchange_fixture":exchange,"runtime_restored":True,"inputs":inputs,
            "native_game_queries":0,"new_target_root_completed":False}
    b.exact_write(b.HERE/"preflight.json",b.encoded(report))
    print(b.encoded({"phase":"quiet_preflight","rejected_mutations":len(mutations),
                    "actual_exchange_fixture":True,"complete_source":False}).decode(),flush=True)

if __name__=="__main__":
    main()
