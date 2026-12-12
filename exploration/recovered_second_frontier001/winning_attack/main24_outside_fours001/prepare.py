"""Fresh original-only native reconstruction and a bounded exact four subset.

No historical selector, lease, local game, or source validity is adopted.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import gc
import hashlib
import importlib.util
from pathlib import Path
import subprocess
import sys
import time
import boundary as b
import geometry as g

def normalize_originals(spec,r):
    baseline=b.safe(spec["baseline"]["table_path"])
    assert b.meta(baseline)==b.part(spec["baseline"]["table_pin"])
    data=b.load(baseline)
    assert data["frame"]==r.d.frame() and data["candidate_only"] is True
    assert data["complete_source"] is False and data["covered"]==6555318
    rows=[r.normalize(row) for row in data["supports"]]
    assert len(rows)==17283
    seen={b.encoded(row) for row in rows};assert len(seen)==len(rows)
    del data;gc.collect()
    frame=r.digest(r.encoded(r.d.frame()))
    assert frame=="e278f73476f432d708c948d1b33772a37ff96e585672c65baaadc56df8b9fb2c"
    counts=[];duplicates=0
    for pin in spec["journals"]:
        name=pin["path"];assert b.meta(b.safe(name))==b.part(pin)
        count=0
        with b.safe(name).open("rb") as stream:
            for line in stream:
                assert line.endswith(b"\n") and len(line)<=65536
                item=b.read(line);count+=1
                assert item["frame_sha256"]==frame
                assert item["candidate_only"] is True and item["public_checked"] is True
                x=g.decode(item["witness"]);assert item["witness_x"]==sorted(x)
                row=r.normalize(item["row"]);q,=set(row[0])-g.BEFORE
                assert q in g.BOARD-x-g.BEFORE and not g.won(x)
                hs=g.holes(x,g.BEFORE);assert len(hs)<=1 and (not hs or hs=={q})
                key=b.encoded(row)
                if key in seen:
                    duplicates+=1
                else:
                    seen.add(key);rows.append(row)
        assert count==pin["records"];counts.append(count)
    assert counts==[16005,3051]
    assert len(rows)+duplicates==17283+sum(counts)
    consumed=len(rows);seen.clear();gc.collect()
    return rows,{"baseline_records":17283,"journal_records":counts,
                 "unique_original_rows":consumed,"identical_rows_deduplicated":duplicates}

def old64(spec):
    receipt=b.load(b.safe(spec["completed64_receipt"]))
    assert receipt["complete_exact_subset"] is True and receipt["root_count"]==64
    assert receipt["root_child_bindings"]==7104 and receipt["unknown"]==[]
    assert receipt["all_111_root_children_and_all_recursive_children_checked"] is True
    assert receipt["fresh_every_actual_terminal"] is True
    assert receipt["full_main24_gate_still_required"] is True
    indices=sorted(map(int,receipt["remaining_by_root"]))
    assert indices==spec["completed64_indices"]
    assert set(indices)<={t["index"] for t in g.four_tasks()}
    return frozenset(indices)

def prepare(spec,out,batch):
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs" and not out.exists()
    assert type(batch) is int and 0<=batch<23
    pins=b.inputs(spec,generated=True)
    r,m=b.import_runtime(spec)
    stream_path=b.safe(spec["stream_helper_path"])
    module_spec=importlib.util.spec_from_file_location("_main24_four_stream",stream_path)
    streaming=importlib.util.module_from_spec(module_spec)
    sys.modules[module_spec.name]=streaming;module_spec.loader.exec_module(streaming)
    b.loaded_bound(pins)
    independent=b.load(b.safe(spec["independent_geometry_report"]))
    tasks=list(g.four_tasks())
    expected_pairs=[[t["index"],t["reply"]] for t in tasks]
    assert expected_pairs==independent["required_indices_and_forced_replies"]
    assert all(r.d.index_of(g.cells(t["x7"]))==t["index"] for t in tasks)
    known=old64(spec)
    rows,original_report=normalize_originals(spec,r)
    out.mkdir(parents=True,exist_ok=False)
    saved=r.runtime.state();started=time.monotonic()
    with m.Coverage() as cover:
        with r.runtime.bounded_runtime():
            with b.deadline(900):
                retained=cover.reconstruct(rows,fresh=False)
            assert cover.statistics["probes"]==len(rows)
            assert len(retained)==36207 and cover.next_token==36208
            rows.clear();gc.collect()
            count,gaps,stream_info=streaming.write_selector(
                out/"fresh.coverage",cover,7075726,r.runtime.collect_and_check,excluded_flags=(1,4))
            assert count==7075726
            assert {str(k):v for k,v in gaps.items()}==b.EXPECTED["remaining_by_flag"]
            assert len(cover.flags)==g.TOTAL
            assert tuple(cover.flags.count(k) for k in range(5))==g.COUNTS
            assert [i for i,flag in enumerate(cover.flags) if flag==2]==[t["index"] for t in tasks]
            b.exact(out/"classification.bin",cover.flags)
            zeros=[t for t in tasks if cover.get(t["index"])==0];assert len(zeros)==2867
            eligible=[t for t in zeros if t["index"] not in known]
            selected=eligible[batch::23]
            assert 0<len(selected)<=128
            selected_geometry=g.selected_geometry(selected)
            used={};states={};unknown_shadows=set()
            for record in g.groups(selected).values():
                xx=g.cells(record["x8"])
                for erased in sorted(xx-g.BASE):
                    shadow=xx-{erased};index=g.index_of(shadow);token=cover.get(index)
                    if not token:
                        unknown_shadows.add(index);continue
                    assert 1<=token<=len(retained)
                    row=retained[token-1];q,=set(row[0])-g.BEFORE
                    if q in xx:
                        continue
                    assert not shadow&frozenset(row[0])
                    used[token]=row;states[index]=token
            remap={token:i+1 for i,token in enumerate(sorted(used))}
            hints={"format":"MAIN24-FOUR-SHADOW-HINTS-V1","candidate_only":True,"complete_source":False,
                   "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                   "supports":[used[token] for token in sorted(used)],
                   "states":{str(i):remap[t] for i,t in sorted(states.items())},
                   "uncovered_shadow_indices":sorted(unknown_shadows),
                   "old_local_games_replayed":False,"saved_selectors_adopted":False}
            target_data={"format":"MAIN24-FOUR-TARGETS-V1","candidate_only":True,"complete_source":False,
                         "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                         "full_zero_four_count":2867,"known64_zero_intersection":sorted(known&{t["index"] for t in zeros}),
                         "batch":batch,"batch_count":23,"selection":"eligible_sorted[batch::23]",
                         "targets":selected,"geometry":selected_geometry}
            all_zeros={"format":"MAIN24-FOUR-CANDIDATE-ZEROS-V1","candidate_only":True,
                       "complete_source":False,"targets":zeros,
                       "known64_zero_intersection":target_data["known64_zero_intersection"],
                       "new_repair_parent_count":len(eligible),"candidate_covered":count}
            table={"format":"MAIN24-FOUR-RECONSTRUCTED-ORIGINALS-V1","candidate_only":True,
                   "complete_source":False,"frame":r.d.frame(),"supports":retained}
            b.exact(out/"table.json",b.encoded(table))
            del table;retained.clear();gc.collect()
            report={"format":"MAIN24-FOUR-RECONSTRUCTION-V1","candidate_only":True,"complete_source":False,
                    "covered":count,"retained_originals":36207,"originals":original_report,
                    "remaining_by_flag":{str(k):v for k,v in gaps.items()},
                    "selected_parents":len(selected),"selected_geometry":selected_geometry,
                    "shadow_hint_states":len(states),"shadow_hint_originals":len(used),
                    "native_statistics":dict(cover.statistics),"streaming":stream_info,
                    "classification":r.digest(cover.flags),"inputs":pins,
                    "finder_queries":0,"old_local_games_replayed":False,"saved_selectors_used":False,
                    "fresh_original_only_native_reconstruction":True,
                    "seconds":time.monotonic()-started,"performance":b.collect(r)}
    assert r.runtime.state()==saved
    report["runtime_restored"]=True
    report["loaded_repository_python_inputs_bound"]=True
    report["loaded_repository_python"]=b.loaded_bound(pins)
    b.recheck(pins)
    b.exact(out/"targets.json",b.encoded(target_data))
    b.exact(out/"all_zero_fours.json",b.encoded(all_zeros))
    b.exact(out/"shadow_hints.json",b.encoded(hints))
    b.exact(out/"reconstruction.json",b.encoded(report))
    names=("fresh.coverage","classification.bin","table.json","targets.json",
           "all_zero_fours.json","shadow_hints.json","reconstruction.json")
    manifest={"format":"MAIN24-FOUR-PREPARATION-V1","candidate_only":True,"complete_source":False,
              "inputs":pins,"files":{n:b.meta(out/n) for n in names},
              "binary_layout":{"fresh.coverage":"little-endian uint32","classification.bin":"uint8"}}
    b.exact(out/"preparation_manifest.json",b.encoded(manifest))
    print(b.encoded(report).decode(),end="",flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--bootstrap",action="store_true")
    p.add_argument("--output",type=Path)
    p.add_argument("--batch",type=int,default=0)
    a=p.parse_args()
    spec=b.authenticate(a.authority_sha256,generated=not a.bootstrap)
    if a.bootstrap:
        assert a.output is None
        subprocess.run([sys.executable,"-B",str(b.OLD/"prepare.py")],check=True)
        b.authenticate(a.authority_sha256,generated=True)
        print(b.encoded({"bootstrap_generated_pins_match":True,"candidate_only":True,
                         "complete_source":False}).decode(),end="",flush=True)
        return
    assert a.output is not None
    out=a.output.resolve();assert out==a.output.absolute()
    prepare(spec,out,a.batch)

if __name__=="__main__":
    main()
