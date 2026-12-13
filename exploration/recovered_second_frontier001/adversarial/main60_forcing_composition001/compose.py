"""Preserve every old leaf and graft only the exact130 closed residual aliases."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import gc
from pathlib import Path
import time
import common as b

def run(spec,out):
    start=time.monotonic();source=b.load(b.safe(spec["source_map"]))
    pins=b.prepared_inputs(spec,out);b.recheck(pins);peak=b.rss()
    batches=[];aliases=[];partial=[];old_known=0;parents=0
    for batch in range(24):
        catalog,info=b.project_batch(spec,out,batch)
        path=b.batch_path(out,batch,"source.json")
        b.exact(path,b.encoded(catalog))
        batches.append({"batch":batch,"indices":catalog["target_indices"],"parents":info["parents"],
            "source":b.meta(path),"old_known_bindings":info["old_known_bindings"],
            "grafted_bindings":info["grafted_bindings"],"repaired_parent_indices":info["repaired_parent_indices"]})
        aliases.extend(info["aliases"]);partial.extend(info["repaired_parent_indices"])
        parents+=info["parents"];old_known+=info["old_known_bindings"]
        del catalog,info;gc.collect();peak=max(peak,b.rss())
    assert parents==2963 and old_known==328763 and len(aliases)==130
    assert sorted(partial)==source["repair"]["indices"] and len(set(partial))==96
    alias_keys=[(r["batch"],r["index"],r["arrival"]) for r in aliases]
    assert len(set(alias_keys))==130
    repaired_groups=b.load(b.safe(spec["repair"]["targets"]))["targets"]
    expected=sorted(tuple(a) for r in repaired_groups for a in r["aliases"])
    assert sorted(alias_keys)==expected
    groups={}
    for row in aliases:
        value=[row["reply"],row["certificate"]]
        assert row["key"] not in groups or groups[row["key"]]==value
        groups[row["key"]]=value
    assert len(groups)==74
    b.exact(out/"grafts.json",b.encoded({"format":"MAIN60-FORCING-COMPOSITION-GRAFTS-V1",
        "candidate_only":True,"complete_source":False,"aliases":aliases,"actual_boards":74,
        "source_repair":b.meta(b.safe(spec["repair"]["candidate"]))}))
    record={"format":"MAIN60-FORCING-COMPOSITION-PREPARED-V1","candidate_only":True,
        "complete_source":False,"complete_candidate":True,"whole_main60_complete":False,
        "expected":b.EXPECTED,"batches":batches,"parents":parents,"bindings":328893,
        "old_known_bindings":old_known,"grafted_bindings":130,"actual_repair_boards":74,
        "all_old_payloads_unchanged":True,"grafts":b.meta(out/"grafts.json"),
        "source_map":b.meta(b.safe(spec["source_map"])),"plan":b.meta(b.safe(spec["plan"])),
        "repair_receipt":b.meta(b.safe(spec["repair"]["receipt"])),
        "bootstrap":b.meta(out/"bootstrap.json"),"seconds":time.monotonic()-start,
        "maximum_observed_rss_kib":max(peak,b.rss()),"native_queries":0,
        "every_terminal_still_requires_fresh_cold_replay":True}
    b.exact(out/"composition.json",b.encoded(record))
    b.loaded_bound(b.inputs(spec));b.recheck(b.inputs(spec))
    print(b.encoded({"format":record["format"],"parents":parents,"old_known":old_known,
        "grafted":130,"actual_boards":74,"seconds":record["seconds"],"rss_kib":record["maximum_observed_rss_kib"]}).decode(),end="",flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True);a=p.parse_args()
    out=a.output.resolve();assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    spec=b.authenticate(a.authority_sha256)
    with b.deadline(600):run(spec,out)
if __name__=="__main__":main()
