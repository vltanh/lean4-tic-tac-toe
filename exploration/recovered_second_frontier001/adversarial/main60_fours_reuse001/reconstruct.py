"""Original-only fixed065 reconstruction and exact45-root zero intersection."""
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
HERE,ROOT,MAIN=b.HERE,b.ROOT,b.MAIN
encoded,read,safe,inputs=b.encoded,b.read,b.safe,b.inputs

def import_runtime(spec):
    assert all(name not in sys.modules for name in ("domains","common","marking_v2","snapshot_stream001"))
    sys.path.insert(0,str(MAIN))
    import common as r
    import marking_v2 as marking
    import snapshot_stream001 as streaming
    assert Path(r.__file__).resolve()==MAIN/"common.py"
    assert Path(r.d.__file__).resolve()==MAIN/"domains.py"
    assert Path(marking.__file__).resolve()==MAIN/"marking_v2.py"
    assert Path(streaming.__file__).resolve()==MAIN/"snapshot_stream001.py"
    assert set(r.d.LINES)==set(g.LINES)
    assert r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE and r.d.TOTAL==g.TOTAL
    assert r.d.counts()==(7154957,11,5223,54)
    expected=inputs(spec)
    for name,pin in {**r.inputs(),**marking.native_inputs()}.items():
        assert expected.get(name)==pin,("Unbound actual runtime input",name)
    return r,marking,streaming


def original_rows(spec,r):
    rows=[];seen=set();h=hashlib.sha256();size=0
    frame=r.digest(r.encoded(r.d.frame()))
    assert frame=="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
    for name in spec["positive_pieces"]:
        with safe(name).open("rb") as f:
            for line in f:
                assert line.endswith(b"\n") and len(line)<=65536
                h.update(line);size+=len(line)
                item=read(line)
                assert item["candidate_only"] is True and item["public_checked"] is True
                assert item["frame_sha256"]==frame
                x=g.decode(item["witness"])
                assert item["witness_x"]==sorted(x)
                row=r.normalize(item["row"])
                assert not x&frozenset(row[0]) and not g.won(x)
                q,=frozenset(row[0])-g.BEFORE
                forced=g.holes(x,g.BEFORE)
                assert not forced or forced=={q}
                key=encoded(row);assert key not in seen,"Duplicate original allocation"
                seen.add(key);rows.append(row)
    assert len(rows)==29709
    assert {"bytes":size,"sha256":h.hexdigest(),"records":len(rows)}==spec["positive_union"]
    del seen;gc.collect()
    return rows


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authenticate(args.authority_sha256)
    out=b.out_path(args.output);assert out.is_dir() and (out/"source.json").is_file()
    assert not (out/"reconstruction.json").exists()
    pins=b.inputs(spec);pins[str((out/"source.json").relative_to(ROOT))]=b.meta(out/"source.json")
    with b.locked(out):
        r,m,streaming=import_runtime(spec)
        target=g.targets();all_fours=g.four_tasks()
        assert all(r.d.index_of(g.cells(t["x7"]))==t["index"] for t in all_fours)
        originals=original_rows(spec,r)
        saved=r.runtime.state();started=time.monotonic()
        with r.runtime.bounded_runtime():
            with m.Coverage() as cover:
                r.runtime.collect_and_check()
                with b.deadline(600):
                    retained=cover.reconstruct(originals,fresh=False)
                assert cover.statistics["probes"]==29709
                assert len(retained)==29539 and cover.next_token==29540
                originals.clear();gc.collect()
                count,gaps,stream=streaming.write_selector(
                    out/"fresh.coverage",cover,7062174,r.runtime.collect_and_check,excluded_flags=(1,))
                assert count==7062174
                assert {str(k):v for k,v in gaps.items()}==spec["expected_reconstruction"]["remaining_by_flag"]
                assert tuple(cover.flags.count(k) for k in range(4))==(7154957,11,5223,54)
                assert [i for i,k in enumerate(cover.flags) if k==2]==[t["index"] for t in all_fours]
                zeros=[t for t in all_fours if cover.get(t["index"])==0]
                assert len(zeros)==3331
                zero_ids={t["index"] for t in zeros}
                intersection=[t for t in target if t["index"] in zero_ids]
                already=[t for t in target if t["index"] not in zero_ids]
                actual_checks=[]
                for kind in (0,2,3):
                    index=next(i for i,k in enumerate(cover.flags) if k==kind and cover.get(i))
                    token=cover.get(index);assert 1<=token<=len(retained)
                    x=g.decode(index);row=retained[token-1]
                    q,=frozenset(row[0])-g.BEFORE
                    assert q in g.BOARD-x-g.BEFORE and not g.won(x)
                    hs=g.holes(x,g.BEFORE);assert not hs or hs=={q}
                    r.check_certificate(x,frozenset(row[0]),row[1:])
                    actual_checks.append({"index":index,"kind":kind,"reply":q,"fresh_actual_certificate":True})
                statistics=dict(cover.statistics)
                retained.clear();gc.collect()
                performance=r.runtime.collect_and_check()
        assert r.runtime.state()==saved
        intersection_report={"format":"MAIN60-FOUR45-ZERO-INTERSECTION-V1","candidate_only":True,
            "complete_source":False,"seed_records":29709,"fresh_candidate_coverage":7062174,
            "fresh_four_zeros":3331,"rekeyed_book_count":45,
            "rekeyed_zero_count":len(intersection),"rekeyed_already_direct_count":len(already),
            "rekeyed_zero_tasks":intersection,"rekeyed_already_direct_tasks":already,
            "other_four_zeros":3331-len(intersection),
            "cold_subset_receipt_required":True,"saved_selectors_used":False}
        report={"format":"MAIN60-FOUR45-RECONSTRUCTION-V1","candidate_only":True,"complete_source":False,
            "originals_consumed":29709,"retained_originals":29539,"covered":count,
            "remaining_by_flag":{str(k):v for k,v in gaps.items()},
            "all_native_python_four_indices_equal":True,"classification_sha256":r.digest(cover.flags),
            "fresh_actual_smoke":actual_checks,"native_statistics":statistics,"streaming":stream,
            "selector":b.meta(out/"fresh.coverage"),"runtime_restored":True,
            "old_local_games_replayed":False,"saved_selector_input":False,
            "seconds":time.monotonic()-started,"performance":performance,"inputs":pins,
            "loaded_repository_python":b.loaded_bound(pins)}
        b.recheck(pins)
        b.exact(out/"all_zero_fours.json",encoded({"format":"MAIN60-FOUR-ZEROS-V1",
            "candidate_only":True,"complete_source":False,"targets":zeros}))
        b.exact(out/"intersection.json",encoded(intersection_report))
        b.exact(out/"reconstruction.json",encoded(report))
        print(encoded(intersection_report).decode(),end="",flush=True)
        print(encoded(report).decode(),end="",flush=True)

if __name__=="__main__":
    main()
