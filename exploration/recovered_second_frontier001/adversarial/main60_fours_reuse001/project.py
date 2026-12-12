"""Rekey exact existing45 books; this projection is not a cold proof."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
from pathlib import Path
import boundary as b
import geometry as g

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256);pins=b.inputs(spec)
    out=b.out_path(a.output);assert not out.exists()
    reference=b.load(b.HERE/"geometry_reference.json")
    actual=g.report()
    assert reference["format"]=="MAIN60-FOUR45-INDEPENDENT-REFERENCE-V1"
    assert all(actual[k]==reference[k] for k in actual if k!="format")
    raw=b.load(b.safe(spec["donor_late"]))
    assert set(raw)=={"format","entries"} and raw["format"]=="B30-EARLY0-H7-FRAME-FINITE-V1"
    assert set(raw["entries"])=={str(i) for i in g.LEGACY_INDICES}
    # The old receipt is provenance only. The new checker replays every leaf.
    old=b.load(b.safe(spec["donor_receipt"]))
    assert old["complete_source"] is True and old["finite_positions"]==45
    assert old["max_reply_remaining"]==1 and old["current_fours"]==52
    assert old["frame"]["base_x"]==sorted(g.DONOR_BASE) and old["frame"]["before_o"]==sorted(g.BEFORE)
    entries={}
    for task in g.targets():
        entry=raw["entries"][str(task["old_index"])]
        g.shape(entry,task)
        entries[str(task["index"])]=entry
    assert len(entries)==45
    candidate={"format":"MAIN60-FOUR45-CANDIDATE-V1","candidate_only":True,"complete_source":False,
               "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
               "entries":entries,"old_to_generic":[[t["old_index"],t["index"]] for t in g.targets()],
               "donor_late":b.meta(b.safe(spec["donor_late"]))}
    out.mkdir(parents=True,exist_ok=False)
    with b.locked(out):
        b.recheck(pins)
        b.exact(out/"geometry.json",b.encoded(actual))
        b.exact(out/"source.json",b.encoded(candidate))
        report={"format":"MAIN60-FOUR45-PROJECTION-V1","candidate_only":True,"complete_source":False,
                "roots":45,"children":4995,"rank_changed":True,"actual_X_O_unchanged":True,
                "old_policy_values_unchanged":True,"certificate_validity_adopted":False,
                "inputs":pins,"source":b.meta(out/"source.json"),
                "loaded_repository_python":b.loaded_bound(pins)}
        b.exact(out/"projection.json",b.encoded(report))
    print(b.encoded(report).decode(),end="",flush=True)

if __name__=="__main__":
    main()
