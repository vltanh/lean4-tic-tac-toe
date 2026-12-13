"""Fresh local games and native selection; archived selectors supply no validity."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import hashlib
from pathlib import Path
import subprocess
import tempfile
if __package__:
    from . import common as b
else:import common as b
d=b.d

def build_native(folder):
    path=Path(folder)/"source_check"
    subprocess.run(["g++","-O3","-std=c++20","-I",str(b.CASE),
        str(b.HERE/"source_check.cpp"),"-o",str(path)],check=True,timeout=120)
    return path

def assemble(spec,out):
    assert out.resolve()==out and out.parent==b.HERE/"runs"
    out.mkdir(parents=True,exist_ok=True)
    assert not any((out/name).exists() for name in (*b.DATA,"verified.json"))
    initial=b.initial_inputs(spec);rows=b.candidates(spec)
    api=b.public(spec,initial);saved=api.runtime.state()
    with api.runtime.bounded_runtime():
        for row in rows:
            oo,axis,masks=row
            local,_=api.v.local_setup(frozenset(oo),axis,tuple(masks))
            assert not local&(d.H8_BASE|frozenset(oo))
            api.runtime.collect_and_check()
    assert api.runtime.state()==saved
    with tempfile.TemporaryDirectory(prefix="counter362-assembly-") as temporary:
        folder=Path(temporary);exe=build_native(folder)
        candidate_text=folder/"candidates.txt";candidate_text.write_bytes(b.normalized(rows))
        result=subprocess.run([str(exe),"--select",str(candidate_text)],
            check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=120)
        selection=b.read(result.stdout)
    assert selection["format"]=="ALTERNATE30-COUNTER362-NATIVE-V1"
    assert selection["candidate_selection_only"] is True and selection["complete_matching_binding_gate"] is False
    assert selection["raw_positions"]==d.TOTAL and selection["selected_positions"]==d.SELECTED
    assert selection["excluded_positions"]==d.TOTAL-d.SELECTED
    report={"format":"ALTERNATE30-COUNTER362-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"initial_inputs":initial,"raw_candidate_rows":len(rows),
        "locally_checked_rows":len(rows),"native_selection":selection,
        "saved_candidate_selector_used":False,"candidate_validity_inherited":False}
    b.exact(out/"selection.json",b.encoded(report))
    assert selection["unresolved"]==0 and selection["fresh_actual_matchings"]==d.SELECTED
    assert selection["used_supports"]==d.SUPPORTS
    bindings=selection["bindings"]
    assert [item["index"] for item in bindings]==list(d.INDICES)
    assert [item["H8_index"] for item in bindings]==list(d.H8_INDICES)
    policies=bytearray();records=[]
    for token,row in enumerate(rows,1):
        raw=b.encoded(row)
        records.append({"token":token,"offset":len(policies),"bytes":len(raw),
            "sha256":hashlib.sha256(raw).hexdigest()})
        policies.extend(raw)
    assert len(policies)<=b.MAX_POLICIES_BYTES
    b.exact(out/"policies.jsonl",bytes(policies))
    index={"format":"ALTERNATE30-COUNTER362-INDEX-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"policies":b.meta(out/"policies.jsonl"),"rows":records,"bindings":bindings}
    description={"format":"ALTERNATE30-COUNTER362-DATA-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":d.statistics()}
    b.exact(out/"source.json",b.encoded(description))
    b.exact(out/"index.json",b.encoded(index))
    b.exact(out/"source.txt",b.normalized(rows,bindings))
    b.data(spec,out);b.recheck(initial)
    report.update(data=b.data_inputs(out),retained_supports=len(rows),
        counter_positions=d.SELECTED,all_selected_roots_have_candidates=True)
    b.exact(out/"assembly.json",b.encoded(report))
    assert api.runtime.state()==saved
    return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    value=assemble(b.authority(args.authority_sha256),args.output.resolve())
    print(b.encoded({k:value[k] for k in ("counter_positions","retained_supports","complete_source")}).decode(),end="",flush=True)
