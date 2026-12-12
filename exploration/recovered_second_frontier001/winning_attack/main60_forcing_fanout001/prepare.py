"""Fresh original-only native reconstruction and exact bounded parent selection."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import gc
import hashlib
from itertools import combinations
from pathlib import Path
import time
import boundary as b
import geometry as g

def originals(spec,r,observation):
    seen=set();h=hashlib.sha256();total=0;count=0;pieces=[]
    try:
        for name in spec["positive_pieces"]:
            n=0
            with b.safe(name).open("rb") as source:
                for line in source:
                    assert line.endswith(b"\n") and len(line)<=65536
                    item=b.read(line)
                    assert item["candidate_only"] is True and item["public_checked"] is True
                    assert item["frame_sha256"]==b.FRAME and type(item["witness"]) is int
                    x=g.decode(item["witness"])
                    assert item["witness_x"]==sorted(x) and r.d.decode(item["witness"])==x
                    row=r.normalize(item["row"])
                    assert row==item["row"] and not x&frozenset(row[0]) and not g.won(x)
                    q,=frozenset(row[0])-g.BEFORE
                    hs=g.holes(x,g.BEFORE)
                    assert q in g.BOARD-x-g.BEFORE and len(hs)<=1 and (not hs or hs=={q})
                    key=r.encoded(row);assert key not in seen
                    seen.add(key);h.update(line);total+=len(line);count+=1;n+=1
                    if count%128==0:
                        b.collect(r)
                    yield row
            pieces.append({"path":name,"records":n,"pin":b.meta(b.safe(name))})
        assert count==spec["pool"]["expected"]["original_records"]
        observation.update({"records":count,"distinct_rows":len(seen),"pieces":pieces,
                            "concatenation":{"bytes":total,"sha256":h.hexdigest()}})
    finally:
        seen.clear();gc.collect()

def reconstruct(spec,out):
    pins=b.prepared_pins(spec,out)
    preflight=b.load(out/"preflight.json")
    assert preflight["format"]=="MAIN60-FORCING-FANOUT-PREFLIGHT-V1"
    assert preflight["complete_preflight"] is True and preflight["inputs"]==pins
    pins[str((out/"preflight.json").relative_to(b.ROOT))]=b.meta(out/"preflight.json")
    assert not (out/"preparation_manifest.json").exists()
    r,m,stream,base_pins=b.import_runtime(spec,out,native=True)
    assert all(pins.get(n)==v for n,v in base_pins.items())
    old_source,old_receipt,known=b.legacy45(spec)
    expected=spec["pool"]["expected"]
    required=list(g.four_tasks())
    old_remaining=b.load(b.safe(spec["pool"]["remaining"]))["indices"]
    original_report={};saved=r.runtime.state();started=time.monotonic()
    with r.runtime.bounded_runtime(),b.deadline(900):
        with m.Coverage() as cover:
            before_clear=b.collect(r);b.release_duplicate_flags(cover,r.d);after_clear=b.collect(r)
            assert tuple(cover.flags.count(k) for k in range(4))==g.COUNTS
            assert [i for i,v in enumerate(cover.flags) if v==2]==[t["index"] for t in required]
            retained=cover.reconstruct(originals(spec,r,original_report),fresh=False)
            assert cover.statistics["probes"]==expected["original_records"]==original_report["records"]
            assert len(retained)==expected["retained_originals"] and cover.next_token==len(retained)+1
            count,gaps,stream_info=stream.write_selector(out/"fresh.coverage",cover,expected["covered"],
                r.runtime.collect_and_check,excluded_flags=(1,))
            assert count==expected["covered"] and b.meta(out/"fresh.coverage")==expected["selector"]
            assert {str(k):v for k,v in gaps.items()}==expected["remaining_by_flag"]
            assert b.meta_bytes(cover.flags)==expected["classification"]
            b.exact(out/"classification.bin",cover.flags)
            assert len(old_remaining)==g.TOTAL-11-count
            assert all(cover.flags[i]!=1 and cover.get(i)==0 for i in old_remaining)
            zeros=[t for t in required if cover.get(t["index"])==0]
            assert [t["index"] for t in zeros]==[i for i in old_remaining if cover.flags[i]==2]
            selected,priority=b.selection(spec,zeros,known)
            structure=g.structure(selected)
            assert structure["posts"]=={} and structure["h9"]=={}
            assert structure["summary"]["forced_H8_bindings"]==0
            retained_bytes=r.encoded(retained)
            assert b.meta_bytes(retained_bytes)==expected["retained_rows"]
            b.exact(out/"retained.json",retained_bytes);del retained_bytes
            used={};states={};uncovered=set();lookups=0
            def offer(shadow,target):
                nonlocal lookups
                index=g.index_of(shadow);token=cover.get(index);lookups+=1
                if not token:
                    uncovered.add(index);return
                assert 1<=token<=len(retained) and cover.flags[index]!=1
                row=retained[token-1];q,=frozenset(row[0])-g.BEFORE
                if q in target:
                    return
                assert not shadow&frozenset(row[0])
                used[token]=row;states[index]=token
            for number,row in enumerate(structure["h8"].values()):
                x=g.cells(row["x8"])
                for erased in sorted(x-g.BASE):
                    offer(x-{erased},x)
                if number%128==0:
                    b.collect(r)
            for number,row in enumerate(structure["h9"].values()):
                x=g.cells(row["x9"])
                for pair in combinations(sorted(x-g.BASE),2):
                    offer(x-frozenset(pair),x)
                if number%128==0:
                    b.collect(r)
            remap={token:i+1 for i,token in enumerate(sorted(used))}
            hints={"format":"MAIN60-FORCING-FANOUT-SHADOW-HINTS-V1","candidate_only":True,
                   "complete_source":False,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                   "supports":[used[token] for token in sorted(used)],
                   "states":{str(i):remap[token] for i,token in sorted(states.items())},
                   "uncovered_shadow_indices":sorted(uncovered),
                   "fresh_reconstruction_only":True,"historical_selector_adopted":False,
                   "certificate_validity_assumed":False,"native_game_queries":0}
            target_data={"format":"MAIN60-FORCING-FANOUT-TARGETS-V1","candidate_only":True,
                         "complete_source":False,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                         "maximum_parents":128,"targets":selected,"priority_order":priority,
                         "selection":"sorted literal complement, contiguous disjoint 128-parent slice",
                         "batch":spec["_batch"],"all_batch_count":24,
                         "known128_zero_intersection":sorted(b.pilot128(spec)&{t["index"] for t in zeros}),
                         "tactical_zero_indices":sorted(g.tactical_indices()&{t["index"] for t in zeros}-known-b.pilot128(spec)),
                         "known45_zero_intersection":sorted(known&{t["index"] for t in zeros}),
                         "geometry":structure["summary"]}
            zero_data={"format":"MAIN60-FORCING-FANOUT-ZEROS-V1","candidate_only":True,
                       "complete_source":False,"targets":zeros,"full_four_count":5223,
                       "known45_zero_intersection":target_data["known45_zero_intersection"],
                       "known128_zero_intersection":target_data["known128_zero_intersection"],
                       "batch":spec["_batch"],
                       "eligible_parent_count":len(zeros)-len(target_data["known45_zero_intersection"])-len(target_data["known128_zero_intersection"]),
                       "fresh_candidate_covered":count,"required_zero_count":len(old_remaining),
                       "all_required_zeros_equal_XY_report":True}
            b.exact(out/"targets.json",b.encoded(target_data))
            b.exact(out/"all_zero_fours.json",b.encoded(zero_data))
            b.exact(out/"shadow_hints.json",b.encoded(hints))
            b.exact(out/"obligations.json",b.encoded(structure))
            hint_count=len(used);state_count=len(states)
            retained.clear();used.clear();states.clear();gc.collect()
            performance=b.collect(r)
            assert r.d.flags.cache_info().currsize==0
            report={"format":"MAIN60-FORCING-FANOUT-RECONSTRUCTION-V1","candidate_only":True,
                    "complete_source":False,"covered":count,"retained_originals":expected["retained_originals"],
                    "originals":original_report,"remaining_by_flag":{str(k):v for k,v in gaps.items()},
                    "selected_parents":len(selected),"selected_geometry":structure["summary"],"batch":spec["_batch"],
                    "shadow_hint_states":state_count,"shadow_hint_originals":hint_count,
                    "shadow_lookup_calls":lookups,"native_statistics":dict(cover.statistics),
                    "streaming":stream_info,"inputs":pins,"native_game_queries":0,
                    "saved_selectors_used":False,"fresh_original_only_native_reconstruction":True,
                    "all_selector_flags_and_retained_rows_equal_XY_report":True,
                    "before_clear":before_clear,"after_clear":after_clear,
                    "seconds":time.monotonic()-started,"performance":performance}
    assert r.runtime.state()==saved
    report["runtime_restored"]=True;report["loaded_repository_python"]=b.loaded_bound(pins)
    b.recheck(pins)
    b.exact(out/"reconstruction.json",b.encoded(report))
    names=("fresh.coverage","classification.bin","retained.json","targets.json",
           "all_zero_fours.json","shadow_hints.json","obligations.json","reconstruction.json")
    manifest={"format":"MAIN60-FORCING-FANOUT-PREPARATION-V1","candidate_only":True,
              "complete_source":False,"inputs":pins,"files":{n:b.meta(out/n) for n in names},
              "binary_layout":{"fresh.coverage":"little-endian uint32","classification.bin":"uint8"}}
    b.exact(out/"preparation_manifest.json",b.encoded(manifest))
    print(b.encoded({k:report[k] for k in ("format","covered","retained_originals",
        "selected_parents","selected_geometry","remaining_by_flag","seconds","native_game_queries")}).decode(),end="",flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("mode",choices=("bootstrap","reconstruct"))
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--batch",type=int,required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256,a.batch);out=a.output.resolve()
    assert out==a.output.absolute()
    b.output_for(spec,out)
    if a.mode=="bootstrap":
        b.bootstrap(spec,out)
        print(b.encoded({"bootstrap_complete":True,"candidate_only":True,"complete_source":False,
                         "native_game_queries":0}).decode(),end="",flush=True)
    else:
        reconstruct(spec,out)

if __name__=="__main__":
    main()
