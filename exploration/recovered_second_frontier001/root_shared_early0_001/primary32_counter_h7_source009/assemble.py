"""Select fresh crossings; preserve exact retained proposal values for the cold gate."""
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
    initial=b.initial_inputs(spec);proposals=b.candidates(spec)
    with tempfile.TemporaryDirectory(prefix="primary32-assembly-") as temporary:
        folder=Path(temporary);exe=build_native(folder)
        candidate_text=folder/"candidates.txt";candidate_text.write_bytes(b.normalized(proposals))
        result=subprocess.run([str(exe),"--select",str(candidate_text)],
            check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=180)
        selection=b.read(result.stdout)
    assert selection["format"]=="PRIMARY32-COUNTER-NATIVE-V1"
    assert selection["candidate_selection_only"] is True and selection["complete_matching_binding_gate"] is False
    assert selection["raw_positions"]==d.TOTAL and selection["selected_positions"]==d.SELECTED
    assert selection["excluded_positions"]==d.TOTAL-d.SELECTED
    report={"format":"PRIMARY32-COUNTER-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"initial_inputs":initial,"raw_candidate_rows":len(proposals),
        "locally_checked_rows":0,"local_games_deferred_to_public_batches":True,
        "native_selection":selection,"saved_candidate_selector_used":False,"candidate_validity_inherited":False}
    b.exact(out/"selection.json",b.encoded(report))
    assert selection["unresolved"]==0 and selection["fresh_actual_matchings"]==d.SELECTED
    assert selection["used_supports"]==d.SUPPORTS
    original=selection["bindings"]
    assert [item["index"] for item in original]==list(d.INDICES)
    assert [item["H8_index"] for item in original]==list(d.H8_INDICES)
    origins=sorted({item["token"] for item in original})
    assert len(origins)==d.SUPPORTS and all(type(t) is int and 1<=t<=d.CANDIDATE_SUPPORTS for t in origins)
    remap={old:new for new,old in enumerate(origins,1)}
    rows=[proposals[token-1] for token in origins]
    bindings=[{**item,"token":remap[item["token"]]} for item in original]
    policies=bytearray();records=[]
    for token,row in enumerate(rows,1):
        raw=b.encoded(row)
        records.append({"token":token,"offset":len(policies),"bytes":len(raw),
            "sha256":hashlib.sha256(raw).hexdigest()})
        policies.extend(raw)
    assert len(policies)<=b.MAX_POLICIES_BYTES
    b.exact(out/"policies.jsonl",bytes(policies))
    index={"format":"PRIMARY32-COUNTER-INDEX-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"policies":b.meta(out/"policies.jsonl"),"rows":records,
        "bindings":bindings,"candidate_tokens":origins}
    description={"format":"PRIMARY32-COUNTER-DATA-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":d.statistics()}
    b.exact(out/"source.json",b.encoded(description))
    b.exact(out/"index.json",b.encoded(index))
    b.exact(out/"source.txt",b.normalized(rows,bindings))
    b.data(spec,out);b.recheck(initial)
    report.update(data=b.data_inputs(out),retained_supports=len(rows),
        unused_candidate_rows=d.CANDIDATE_SUPPORTS-len(rows),retained_proposal_values_unchanged=True,
        counter_positions=d.SELECTED,all_selected_roots_have_candidates=True)
    b.exact(out/"assembly.json",b.encoded(report))
    return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    value=assemble(b.authority(args.authority_sha256),args.output.resolve())
    print(b.encoded({k:value[k] for k in ("counter_positions","retained_supports","complete_source")}).decode(),end="",flush=True)
