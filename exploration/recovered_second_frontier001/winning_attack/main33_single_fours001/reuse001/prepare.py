"""Prepare exact same-board proposals and a private original-only kernel."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import ast
import gc
import gzip
import hashlib
from pathlib import Path
import boundary as b
import geometry as g

def raw_meta(raw):
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def project(spec):
    old={}
    for mark,name in spec["old_book_files"].items():
        raw=b.safe(name).read_bytes()
        if mark=="121":
            raw=gzip.decompress(raw)
            assert raw_meta(raw)==spec["old121_decoded"]
        value=b.read(raw)
        if mark in ("30","123"):
            assert set(value)=={"format","entries"}
            assert value["format"]=={
                "30":"B30-EARLY33-NORMAL-MAIN-FINITE-V1",
                "123":"SECOND123-RECOVERED-EARLY33-NORMAL-MAIN-FINITE-V1"}[mark]
            expected={str(i) for i in g.LEGACY_INDICES[int(mark)]}
            if mark=="123":
                expected.add("73074")
            assert set(value["entries"])==expected
            old[int(mark)]=value["entries"]
        else:
            assert mark=="121" and set(value)=={str(i) for i in g.LEGACY_INDICES[121]}
            old[121]=value
    proposal=b.load(b.safe(spec["book_candidate"]))
    assert proposal["format"]=="MAIN33-SAME-BOARD-FOUR-BOOK-PROPOSALS-V1"
    assert proposal["candidate_only"] is True and proposal["complete_source"] is False
    assert proposal["fresh_public_checks_performed"] is False
    assert proposal["exact_current_zero_membership_checked"] is False
    assert proposal["frame"]=={"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"degree":4}
    assert set(proposal["entries"])=={str(t["index"]) for t in g.targets()}
    inventory=b.load(b.safe(spec["book_inventory"]))
    assert inventory["format"]=="MAIN33-SAME-BOARD-OLD-BOOK-INVENTORY-V1"
    assert inventory["books"]==88 and inventory["H8_leaves"]==9768
    entries={};origins=[];expected_inventory=[]
    for task in g.targets():
        mark,old_index=task["source_fixed_mark"],task["source_index"]
        entry=old[mark][str(old_index)]
        if mark==121:
            assert set(entry)=={"index","variables","x","o","reply","certificate","unknown"}
            assert entry["index"]==old_index and entry["x"]==task["x7"]
            assert entry["o"]==sorted(g.BEFORE) and entry["unknown"]==[]
            assert entry["variables"]==sorted(g.cells(task["x7"])-g.BASE-{mark})
            entry={"reply":entry["reply"],"node":entry["certificate"]}
        g.shape(entry,task)
        origin={"source_fixed_mark":mark,"source_index":old_index}
        assert proposal["entries"][str(task["index"])]=={**entry,"origin":origin}
        entries[str(task["index"])]=entry
        origins.append([mark,old_index,task["index"]])
        expected_inventory.append({"index":task["index"],**origin,"reply":task["reply"],"H8_leaves":111})
    assert inventory["entries"]==expected_inventory
    assert inventory["outside_four_pilot"]==[
        {"index":6986414,"source_fixed_mark":123,"source_index":73074,"reply":41}]
    assert len(entries)==88
    return {"format":"MAIN33-FOUR88-CANDIDATE-V1","candidate_only":True,"complete_source":False,
            "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"entries":entries,
            "origins":origins,"actual_old_policies_unchanged":True}

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authenticate(args.authority_sha256)
    pins=b.inputs(spec);out=b.out_path(args.output)
    assert not out.exists()
    source=project(spec)
    geometry=g.report()
    ref=b.load(b.safe(spec["geometry_reference"]))
    assert ref["line_count"]==109 and ref["complete_source"] is False
    assert len(ref["required_four_roots"])==5223 and len(ref["excluded_win_indices"])==11
    assert ref["source_frame"]=={"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
        "raw_positions":g.TOTAL,"required_positions":g.TOTAL-11,"counts":list(g.COUNTS),
        "classification_sha256":"a0ff4d74b225df3c8d2b6a538a066f0fcaa39edddd6a8260eee002c51ed08da1"}
    assert set(map(frozenset,ref["lines"]))==set(g.LINES)
    assert ref["required_four_roots"]==[
        {k:t[k] for k in ("index","x7","reply")} for t in g.four_tasks()]
    flags=g.flags()
    assert hashlib.sha256(flags).hexdigest()==ref["source_frame"]["classification_sha256"]
    assert [i for i,k in enumerate(flags) if k==1]==ref["excluded_win_indices"]
    del flags
    bundle=b.load(b.safe(spec["kernel_bundle"]))
    assert bundle["format"]=="QUIET33-RECOVERY-CANDIDATE-CODE-V1"
    assert bundle["candidate_only"] is True and bundle["complete_source"] is False
    assert bundle["checkpoint"]=="5279888b1570ea6da9961609257b2dcfebdc423f"
    assert len(bundle["files"])==bundle["file_count"]==14
    out.mkdir(parents=True,exist_ok=False)
    with b.locked(out):
        generated={}
        for name,pin in spec["kernel_members"].items():
            member=bundle["files"][name]
            raw=member["content"].encode("utf-8")
            assert raw_meta(raw)==b.part(pin)==b.part(member)
            target=out/"candidate"/Path(name).name
            if target.suffix==".py":
                ast.parse(raw,filename=str(target))
            b.exact(target,raw);generated[str(target.relative_to(b.ROOT))]=b.meta(target)
        helper=b.HERE/"snapshot_stream001.py";target=out/"candidate/snapshot_stream001.py"
        b.exact(target,helper.read_bytes());generated[str(target.relative_to(b.ROOT))]=b.meta(target)
        del bundle
        seed=b.load(b.safe(spec["seed_bundle"]),16<<20)
        assert seed["frame"]=="main" and seed["checkpoint"]=="5279888b1570ea6da9961609257b2dcfebdc423f"
        assert set(seed["files"])=={"inputs.json","positive.jsonl","attempts.jsonl","restart.json"}
        member=seed["files"]["positive.jsonl"]
        assert member["encoding"]=="utf-8"
        raw=member["content"].encode("utf-8")
        assert raw_meta(raw)==b.part(member)==spec["successful_pool"]["seed_positive"]
        assert raw.endswith(b"\n") and raw.count(b"\n")==23586
        target=out/"seed.positive.jsonl"
        b.exact(target,raw);generated[str(target.relative_to(b.ROOT))]=b.meta(target)
        del seed,member,raw
        gc.collect()
        b.exact(out/"source.json",b.encoded(source))
        b.exact(out/"geometry.json",b.encoded(geometry))
        b.recheck(pins)
        report={"format":"MAIN33-FOUR88-PREPARED-V1","candidate_only":True,"complete_source":False,
                "roots":88,"actual_H8_bindings":9768,"actual_X_O_unchanged":True,
                "old_policy_values_unchanged":True,"old_certificate_validity_adopted":False,
                "old_receipt_used":False,"saved_selector_used":False,"old_lease_or_cursor_copied":False,
                "kernel_modified":False,"game_search_queries":0,
                "seed_original_records":23586,"suffix_original_records":2434,
                "inputs":pins,"generated_inputs":dict(sorted(generated.items())),
                "source":b.meta(out/"source.json"),"geometry":b.meta(out/"geometry.json"),
                "loaded_repository_python":b.loaded_bound(pins)}
        b.exact(out/"prepared.json",b.encoded(report))
        print(b.encoded(report).decode(),end="",flush=True)

if __name__=="__main__":
    main()
