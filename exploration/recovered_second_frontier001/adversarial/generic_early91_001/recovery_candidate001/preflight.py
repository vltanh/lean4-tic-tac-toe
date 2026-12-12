"""Candidate reconstruction and admission smoke; this cannot issue a source receipt."""
if not __debug__:
    raise RuntimeError("Assertions required")
from array import array
from pathlib import Path
import argparse
import gc
import hashlib
import json
import sys
import time

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE/"candidate"))
import common as r
from marking import Coverage,native_inputs
d=r.d
BASELINE=d.ROOT/"exploration/recovered_second_frontier001/root_shared91_fours001/discovery001/snapshots/pass048"

def run(report):
    started=time.monotonic()
    assert not report.exists()
    manifest=r.read(BASELINE/"manifest.json")
    assert r.meta(BASELINE/"manifest.json")=={"bytes":496,"sha256":"eed5e41650f17866d1970ab7e663d409ba44ed649b1d88c14fb0c66559a3615f"}
    assert set(manifest["files"])=={"table.json","table.coverage","classification.bin","report.json"}
    for name,pin in manifest["files"].items():
        assert r.meta(BASELINE/name)==pin
    table=r.read(BASELINE/"table.json")
    assert table["frame"]==d.frame() and table["candidate_only"] is True
    assert table["complete_source"] is False and table["covered"]==6555318
    rows=[r.normalize(row) for row in table["supports"]]
    assert len(rows)==17283
    del table
    old=array("I")
    assert old.itemsize==4
    with (BASELINE/"table.coverage").open("rb") as stream:
        old.fromfile(stream,d.TOTAL)
        assert stream.read()==b""
    if sys.byteorder!="little":old.byteswap()
    pins=r.inputs()
    pins.update(native_inputs())
    paths=[Path(__file__),HERE/"prepare.py",HERE/"domains_template.py",
           HERE/"candidate/copied_inputs.json",HERE/"candidate/worker.py",
           HERE/"candidate/marking.py",HERE/"candidate/engine/engine.py",
           HERE/"candidate/engine/native_finder.cpp",BASELINE/"manifest.json"]
    paths += [BASELINE/name for name in manifest["files"]]
    for path in paths:pins[r.relative(path)]=r.meta(path)
    saved=r.runtime.state()
    with Coverage() as cover:
        assert cover.flags==(BASELINE/"classification.bin").read_bytes()
        assert tuple(cover.flags.count(k) for k in range(5))==(7136248,123,4770,120,18984)
        with r.runtime.bounded_runtime():
            # All staged coverage is regenerated from original rows.
            # Historical tokens are used only for this equivalence diagnostic.
            retained=cover.reconstruct(rows,fresh=False)
            rows.clear()
            values,covered=cover.copy()
            assert covered==6555318
            assert all(bool(a)==bool(b) for a,b in zip(values,old))
            assert all(not token for token,flag in zip(values,cover.flags) if flag in (1,4))
            samples=[]
            for kind in (0,2,3):
                index=next((i for i,(token,flag) in enumerate(zip(values,cover.flags)) if token and flag==kind),None)
                if index is None:continue
                row=retained[values[index]-1]
                x=d.decode(index)
                q,=set(row[0])-d.BEFORE
                hs=d.holes(x)
                assert q in d.BOARD-x-d.BEFORE and (not hs or hs=={q})
                r.check_certificate(x,row[0],row[1:])
                samples.append({"index":index,"kind":kind,"x":sorted(x),"reply":q})
            assert {sample["kind"] for sample in samples}=={0,2,3}
            counters=dict(cover.statistics)
            remaining={str(k):sum(1 for token,flag in zip(values,cover.flags) if not token and flag==k) for k in range(5)}
            del old,values
            gc.collect()
            performance=r.runtime.collect_and_check()
    assert r.runtime.state()==saved
    assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
    record={"format":"SHARED91-RECOVERY-CANDIDATE-PREFLIGHT-V1",
        "candidate_only":True,"complete_source":False,"frame":d.frame(),
        "input_original_rows":17283,"retained_original_rows":len(retained),
        "freshly_rebuilt_candidate_coverage":covered,
        "old_boolean_coverage_equivalent":True,
        "saved_selectors_used_as_proof":False,
        "historical_local_games_replayed":False,
        "fresh_public_admission_smoke":samples,"remaining_by_flag":remaining,
        "statistics":counters,"runtime_restored":True,"inputs":dict(sorted(pins.items()))}
    r.atomic(report,record,immutable=True)
    print(json.dumps({"report":str(report.relative_to(d.ROOT)),"report_meta":r.meta(report),
        "candidate_only":True,"covered":covered,"remaining_by_flag":remaining,
        "seconds":time.monotonic()-started,**performance},sort_keys=True))

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--report",type=Path,required=True)
    a=p.parse_args()
    run(a.report.resolve())
