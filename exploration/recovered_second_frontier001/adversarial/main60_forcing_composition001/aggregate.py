"""Require all24 fresh cold receipts and reconstruct the global terminal stream."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import hashlib
from pathlib import Path
import time
import common as b
import geometry as g

def merge(target,source):
    for name,pin in source.items():
        if name in target:assert target[name]==pin
        target[name]=pin

def run(spec,out):
    started=time.monotonic();pins=b.prepared_inputs(spec,out);b.recheck(pins)
    prepared=b.load(out/"composition.json");grafts=b.load(out/"grafts.json")
    assert prepared["format"]=="MAIN60-FORCING-COMPOSITION-PREPARED-V1"
    assert prepared["complete_candidate"] is True and prepared["expected"]==b.EXPECTED
    assert prepared["grafts"]==b.meta(out/"grafts.json")
    source=b.load(b.safe(spec["source_map"]));plan=b.load(b.safe(spec["plan"]))
    expected_indices=[t["index"] for t in plan["targets"]]
    complete=[];batch_records=[];depths={};total=0;old_known=0;new_bindings=0;old_partial=[]
    global_signature=hashlib.sha256();aliases=[];peak=b.rss()
    for batch in range(24):
        expected,projection=b.project_batch(spec,out,batch)
        path=b.batch_path(out,batch,"source.json");catalog=b.load(path);assert catalog==expected
        receipt_path=b.batch_path(out,batch,"verified.json");receipt=b.load(receipt_path)
        performance_path=b.batch_path(out,batch,"verification_performance.json");performance=b.load(performance_path)
        indices=catalog["target_indices"];count=len(indices);assert count==(19 if batch==23 else 128)
        assert receipt["format"]=="MAIN60-FORCING-COMPOSITION-BATCH-COLD-V1"
        assert receipt["batch"]==batch and receipt["complete_exact_subset"] is True
        assert receipt["complete_indices"]==indices and receipt["unknown_indices"]==[]
        assert receipt["root_count"]==receipt["finite_nodes"]==receipt["forced_initial_replies_checked"]==count
        assert receipt["root_child_bindings"]==receipt["actual_callbacks"]==receipt["actual_terminal_occurrences"]==111*count
        assert receipt["forced_child_replies"]==0 and receipt["max_reply_remaining"]==1
        assert receipt["base_x"]==sorted(g.BASE) and receipt["before_o6"]==sorted(g.BEFORE)
        for name in ("fresh_every_actual_terminal","all_legal_X_children_checked","all_actual_H8_quiet",
                     "no_H9_layer","no_virtual_OWIN_shortcut",
                     "runtime_restored_after_normal_and_nested_exception","loaded_repository_python_inputs_bound"):
            assert receipt[name] is True
        assert receipt["native_queries"]==0 and receipt["whole_main60_complete"] is False
        assert receipt["old_receipts_expanded"] is False and receipt["new_opening_claimed"] is False
        expected_pins=b.prepared_inputs(spec,out,batch)
        assert receipt["proof_inputs"]==expected_pins;b.recheck(expected_pins);merge(pins,expected_pins)
        assert receipt["source_file"]==b.meta(path)
        assert receipt["old_source_file"]==b.meta(out/"source"/("batch-"+str(batch).zfill(2))/"candidate.json")
        assert receipt["old_payloads_preserved"]==projection["old_known_bindings"]
        assert receipt["grafted_aliases"]==projection["grafted_bindings"]
        assert receipt["repaired_parent_indices"]==projection["repaired_parent_indices"]
        assert receipt["remaining_by_root"]=={str(i):1 for i in indices}
        loaded=receipt["loaded_repository_python"]
        assert loaded==sorted(set(loaded)) and all(n in expected_pins for n in loaded)
        fixtures=receipt["pure_continuation_fixtures"]
        assert len(fixtures)==2
        for fixture,index,reverse in ((fixtures[0],indices[0],False),(fixtures[1],indices[-1],True)):
            assert fixture["index"]==index and fixture["reverse"] is reverse
            assert fixture["steps"]==56 and fixture["result"]=="DRAW" and fixture["continued_checks"]==55
            assert type(fixture["continued_after_O_wins"]) is int and 0<=fixture["continued_after_O_wins"]<=55
        perf=performance["performance"]
        assert set(perf)=={"current_rss_kib","cyclic_objects_collected"}
        assert type(perf["current_rss_kib"]) is int and 0<perf["current_rss_kib"]<=245760
        assert type(perf["cyclic_objects_collected"]) is int and perf["cyclic_objects_collected"]>=0
        assert type(performance["seconds"]) in (int,float) and 0<=performance["seconds"]<=1800
        local=hashlib.sha256();callbacks=0
        for index in indices:
            node=catalog["entries"][str(index)]["node"];x=g.cells(node["x"]);o=g.cells(node["o"])
            assert node["unknown"]==[] and len(g.BOARD-x-o)==111
            for xp in sorted(g.BOARD-x-o):
                q,cert=node["book"][str(xp)];assert b.flat(cert) and type(q) is int and q in g.BOARD-x-o-{xp}
                raw=b.encoded([sorted(x|{xp}),sorted(o|{q}),cert])
                local.update(raw);global_signature.update(raw);callbacks+=1
            depths[str(index)]=1
        assert callbacks==111*count and local.hexdigest()==receipt["terminal_signature_sha256"]
        for data_path in (receipt_path,performance_path):
            pins[str(data_path.relative_to(b.ROOT))]=b.meta(data_path)
        record={"batch":batch,"indices":indices,"parents":count,"source":b.meta(path),
                "receipt":b.meta(receipt_path),"performance":b.meta(performance_path),
                "terminals":callbacks,"terminal_signature_sha256":local.hexdigest()}
        batch_records.append(record);complete.extend(indices);total+=callbacks
        old_known+=projection["old_known_bindings"];new_bindings+=projection["grafted_bindings"]
        old_partial.extend(projection["repaired_parent_indices"]);aliases.extend(projection["aliases"])
        peak=max(peak,b.rss())
    assert complete==expected_indices and len(complete)==len(set(complete))==2963
    assert total==328893 and old_known==328763 and new_bindings==130
    assert sorted(old_partial)==source["repair"]["indices"] and len(set(old_partial))==96
    assert grafts["format"]=="MAIN60-FORCING-COMPOSITION-GRAFTS-V1" and grafts["aliases"]==aliases
    assert grafts["actual_boards"]==74 and len(set(r["key"] for r in aliases))==74
    for name in ("composition.json","grafts.json"):
        pins[str((out/name).relative_to(b.ROOT))]=b.meta(out/name)
    for name,pin in b.load(out/"bootstrap.json")["source_files"].items():
        assert b.meta(out/name)==pin;pins[str((out/name).relative_to(b.ROOT))]=pin
    b.loaded_bound(pins);b.recheck(pins)
    index={"format":"MAIN60-FORCING-COMPOSITION-INDEX-V1","complete_forcing_family":True,
           "whole_main60_complete":False,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
           "scope":"Exact immutable2963-parent forcing complement","root_count":2963,
           "root_indices":complete,"shards":batch_records,"max_reply_remaining":1,
           "terminal_signature_sha256":global_signature.hexdigest()}
    b.exact(out/"source_index.json",b.encoded(index))
    pins[str((out/"source_index.json").relative_to(b.ROOT))]=b.meta(out/"source_index.json")
    receipt={"format":"MAIN60-FORCING-COMPOSITION-COLD-FAMILY-V1","complete_exact_subset":True,
             "complete_forcing_family":True,"scope":"Exact immutable2963-parent forcing complement",
             "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"root_count":2963,
             "root_indices":complete,"unknown_indices":[],"batch_count":24,"batches":batch_records,
             "remaining_by_root":depths,"max_reply_remaining":1,"finite_nodes":2963,
             "actual_callbacks":total,"actual_terminal_occurrences":total,"forced_child_replies":0,
             "fresh_every_actual_terminal":True,"all_legal_X_children_checked":True,
             "independent_fresh_process_per_batch":True,"no_H9_layer":True,"no_virtual_OWIN_shortcut":True,
             "all_old_payloads_unchanged":True,"old_known_bindings":old_known,
             "new_repair_aliases":130,"new_repair_actual_boards":74,"repaired_parent_indices":sorted(old_partial),
             "terminal_signature_sha256":global_signature.hexdigest(),"pure_DRAW_fixtures":48,
             "native_queries":0,"proof_inputs":dict(sorted(pins.items())),
             "whole_main60_complete":False,"old_receipts_expanded":False,"new_opening_claimed":False}
    b.recheck(pins);b.exact(out/"verified.json",b.encoded(receipt))
    b.exact(out/"performance.json",b.encoded({"seconds":time.monotonic()-started,
        "maximum_observed_rss_kib":max(peak,b.rss()),"batch_cold_seconds":sum(b.load(b.batch_path(out,k,"verification_performance.json"))["seconds"] for k in range(24))}))
    print(b.encoded({k:receipt[k] for k in ("format","complete_forcing_family","root_count",
        "actual_terminal_occurrences","terminal_signature_sha256","whole_main60_complete")}).decode(),end="",flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True);a=p.parse_args()
    out=a.output.resolve();assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    spec=b.authenticate(a.authority_sha256)
    with b.deadline(600):run(spec,out)
if __name__=="__main__":main()
