"""Fresh original-only main33 coverage and exact88-book zero intersection."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import gc
import hashlib
from pathlib import Path
import sys
import time
import boundary as b
import geometry as g

def import_runtime(spec,out,pins):
    names=("domains","common","marking","snapshot_stream001")
    assert all(name not in sys.modules for name in names)
    main=out/"candidate";sys.path.insert(0,str(main))
    import common as r
    import marking as m
    import snapshot_stream001 as streaming
    for module,name in ((r,"common.py"),(r.d,"domains.py"),(m,"marking.py"),(streaming,"snapshot_stream001.py")):
        assert Path(module.__file__).resolve()==main/name
    assert r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE and r.d.TOTAL==g.TOTAL
    assert set(r.d.LINES)==set(g.LINES) and r.d.counts()==g.COUNTS
    for name,pin in {**r.inputs(),**m.native_inputs()}.items():
        assert pins.get(name)==pin,("Unbound actual runtime input",name)
    return r,m,streaming

def original_rows(spec,out,r):
    rows=[];seen=set();piece_reports=[]
    frame=r.digest(r.encoded(r.d.frame()))
    assert frame=="cb7e2837136c4213543ac2afeae091401f7b0bf9c361538e5cd697e3a51634b9"
    for path,count,pin in ((out/"seed.positive.jsonl",23586,spec["successful_pool"]["seed_positive"]),
                           (b.safe(spec["new_suffix"]),2434,b.part(spec["files"][spec["new_suffix"]]))):
        size=records=0;h=hashlib.sha256()
        with path.open("rb") as stream:
            for raw in stream:
                assert raw.endswith(b"\n") and len(raw)<=65536
                h.update(raw);size+=len(raw);records+=1
                item=b.read(raw)
                assert item["candidate_only"] is True and item["public_checked"] is True
                assert item["frame_sha256"]==frame
                x=g.decode(item["witness"])
                assert item["witness_x"]==sorted(x)
                row=r.normalize(item["row"])
                assert not x&frozenset(row[0]) and not g.won(x)
                q,=frozenset(row[0])-g.BEFORE
                hs=g.holes(x,g.BEFORE)
                assert not hs or hs=={q}
                key=b.encoded(row)
                assert key not in seen,"Duplicate original row"
                seen.add(key);rows.append(row)
        assert records==count and {"bytes":size,"sha256":h.hexdigest()}==pin
        piece_reports.append({"input":str(path.relative_to(b.ROOT)),"records":records,**pin})
    assert len(rows)==len(seen)==26020
    del seen;gc.collect()
    return rows,piece_reports

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authenticate(args.authority_sha256)
    out=b.out_path(args.output)
    assert out.is_dir() and not (out/"reconstruction.json").exists()
    prepared=b.load(out/"prepared.json")
    assert prepared["format"]=="MAIN33-FOUR88-PREPARED-V1"
    assert prepared["inputs"]==b.inputs(spec) and prepared["source"]==b.meta(out/"source.json")
    assert prepared["geometry"]==b.meta(out/"geometry.json")
    pins={**b.inputs(spec),**prepared["generated_inputs"]}
    for name in ("prepared.json","source.json","geometry.json"):
        pins[str((out/name).relative_to(b.ROOT))]=b.meta(out/name)
    b.recheck(pins)
    with b.locked(out):
        r,m,streaming=import_runtime(spec,out,pins)
        # Compilation is outside the measured reconstruction and bounded runtime.
        # The outer process-group timeout covers this independent build phase.
        m.build()
        targets=g.targets();all_fours=g.four_tasks()
        assert all(r.d.index_of(g.cells(t["x7"]))==t["index"] for t in all_fours)
        originals,pieces=original_rows(spec,out,r)
        saved=r.runtime.state();started=time.monotonic()
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                r.runtime.collect_and_check()
                with b.deadline(900):
                    retained=cover.reconstruct(originals,fresh=False)
                assert cover.statistics["probes"]==26020
                assert len(retained)==26008 and cover.next_token==26009
                originals.clear();gc.collect()
                assert cover.flags==g.flags()
                classification_sha256=r.digest(cover.flags)
                assert classification_sha256=="a0ff4d74b225df3c8d2b6a538a066f0fcaa39edddd6a8260eee002c51ed08da1"
                count,gaps,stream=streaming.write_selector(
                    out/"fresh.coverage",cover,7027207,r.runtime.collect_and_check,excluded_flags=(1,))
                normalized_gaps={str(k):gaps.get(k,0) for k in range(4)}
                assert normalized_gaps==b.EXPECTED["remaining_by_flag"]
                assert tuple(cover.flags.count(k) for k in range(4))==g.COUNTS
                assert [i for i,k in enumerate(cover.flags) if k==2]==[t["index"] for t in all_fours]
                zeros=[t for t in all_fours if cover.get(t["index"])==0]
                assert len(zeros)==3342
                zero_ids={t["index"] for t in zeros}
                intersection=[t for t in targets if t["index"] in zero_ids]
                already=[t for t in targets if t["index"] not in zero_ids]
                samples=[]
                for kind in (0,2,3):
                    index=next(i for i,k in enumerate(cover.flags) if k==kind and cover.get(i))
                    token=cover.get(index);assert 1<=token<=len(retained)
                    x=g.decode(index);row=retained[token-1]
                    q,=frozenset(row[0])-g.BEFORE
                    assert q in g.BOARD-x-g.BEFORE and not g.won(x)
                    hs=g.holes(x,g.BEFORE);assert not hs or hs=={q}
                    r.check_certificate(x,frozenset(row[0]),row[1:])
                    samples.append({"index":index,"flag":kind,"reply":q,"fresh_actual_check":True})
                stats=dict(cover.statistics)
                b.exact(out/"classification.bin",cover.flags)
            # The large native selector is released before serializing original rows.
            b.exact(out/"retained_originals.json",b.encoded({
                "format":"MAIN33-FOUR88-RETAINED-ORIGINALS-V1","candidate_only":True,
                "complete_source":False,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                "supports":retained,"originals":len(retained)}))
            retained.clear();gc.collect()
            performance=r.runtime.collect_and_check()
        assert r.runtime.state()==saved
        files={name:b.meta(out/name) for name in ("fresh.coverage","classification.bin","retained_originals.json")}
        partition={"format":"MAIN33-FOUR88-ZERO-INTERSECTION-V1","candidate_only":True,
            "complete_source":False,"seed_records":26020,"fresh_candidate_coverage":7027207,
            "fresh_four_zeros":3342,"rekeyed_book_count":88,
            "rekeyed_zero_count":len(intersection),"rekeyed_already_direct_count":len(already),
            "rekeyed_zero_tasks":intersection,"rekeyed_already_direct_tasks":already,
            "other_four_zeros":3342-len(intersection),"saved_selectors_used":False,
            "independent_cold_subset_receipt_required":True}
        report={"format":"MAIN33-FOUR88-RECONSTRUCTION-V1","candidate_only":True,"complete_source":False,
            "originals_consumed":26020,"retained_originals":26008,"covered":count,
            "remaining_by_flag":normalized_gaps,"all_native_python_classification_equal":True,
            "classification_sha256":classification_sha256,"original_pieces":pieces,
            "fresh_actual_smoke":samples,"native_statistics":stats,"streaming":stream,
            "generated_candidate_files":files,"runtime_restored":True,
            "old_local_games_replayed":False,"saved_selector_input":False,
            "seconds":time.monotonic()-started,"performance":performance,"inputs":pins,
            "loaded_repository_python":b.loaded_bound(pins)}
        b.recheck(pins)
        b.exact(out/"all_zero_fours.json",b.encoded({
            "format":"MAIN33-FOUR-ZEROS-V1","candidate_only":True,"complete_source":False,"targets":zeros}))
        b.exact(out/"intersection.json",b.encoded(partition))
        b.exact(out/"reconstruction.json",b.encoded(report))
        print(b.encoded(partition).decode(),end="",flush=True)
        print(b.encoded(report).decode(),end="",flush=True)

if __name__=="__main__":
    main()
