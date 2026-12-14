"""Cold local-game replay and native selection over all 330 shared boards and 330 family links."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import hashlib
from pathlib import Path
import signal
import subprocess
import sys
import tempfile
if __package__:from . import common as b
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
    initial=b.initial_inputs(spec);rows=b.candidates(spec);d.census()
    api=b.public(spec,initial);saved=api.runtime.state()
    with api.runtime.bounded_runtime():
        for f,row in rows:
            oo,axis,masks=row
            local,_=api.v.local_setup(frozenset(oo),axis,tuple(masks))
            assert not local&(d.BASES[f]|frozenset(oo))
            api.runtime.collect_and_check()
    assert api.runtime.state()==saved
    with tempfile.TemporaryDirectory(prefix="family44-assembly-") as temporary:
        folder=Path(temporary);exe=build_native(folder)
        path=folder/"candidates.txt";path.write_bytes(b.normalized(rows))
        try:
            result=subprocess.run([str(exe),"--select",str(path)],
                check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=120)
        except subprocess.CalledProcessError as error:
            if error.stderr:
                sys.stderr.buffer.write(error.stderr);sys.stderr.buffer.flush()
            raise
        selection=b.read(result.stdout)
    assert selection["format"]=="EARLY104-FAMILY44-NATIVE-V1"
    assert selection["candidate_selection_only"] is True and selection["complete_matching_binding_gate"] is False
    assert selection["support_rows"]==d.SUPPORTS and selection["selected_bindings"]==d.BINDINGS
    assert selection["family_bindings"]==d.FAMILY_BINDINGS
    report={"format":"EARLY104-FAMILY44-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"initial_inputs":initial,"raw_candidate_rows":d.SUPPORTS,"locally_checked_rows":d.SUPPORTS,
        "native_selection":selection,"saved_candidate_selector_used":False,"candidate_validity_inherited":False}
    b.exact(out/"selection.json",b.encoded(report))
    assert selection["unresolved"]==0 and selection["used_supports"]==d.SUPPORTS
    assert selection["frame_rows"]==list(d.ROW_COUNTS) and selection["frame_bindings"]==[len(v) for v in d.SELECTED]
    assert selection["row_board_pairs_examined"]==d.MATCHING_PAIRS
    assert all(item["token"]==i+1 for i,item in enumerate(selection["row_witnesses"]))
    policies=bytearray();records=[]
    for token,record in enumerate(rows,1):
        raw=b.encoded(record)
        records.append({"token":token,"frame":record[0],"offset":len(policies),"bytes":len(raw),
            "sha256":hashlib.sha256(raw).hexdigest()});policies.extend(raw)
    assert len(policies)<=b.MAX_POLICIES_BYTES
    b.exact(out/"policies.jsonl",bytes(policies))
    index={"format":"EARLY104-FAMILY44-INDEX-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"policies":b.meta(out/"policies.jsonl"),"rows":records,
        "bindings":selection["bindings"],"row_witnesses":selection["row_witnesses"]}
    description={"format":"EARLY104-FAMILY44-DATA-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":d.statistics()}
    b.exact(out/"source.json",b.encoded(description));b.exact(out/"index.json",b.encoded(index))
    b.exact(out/"source.txt",b.normalized(rows,index["bindings"],index["row_witnesses"]))
    b.data(spec,out);b.recheck(initial)
    report.update(data=b.data_inputs(out),retained_supports=d.SUPPORTS,selected_bindings=d.BINDINGS,
        all_selected_leaves_have_candidates=True)
    b.exact(out/"assembly.json",b.encoded(report))
    assert api.runtime.state()==saved;return report
if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    def expired(*_):raise TimeoutError("Family44 assembly budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,600)
    try:
        value=assemble(b.authority(args.authority_sha256),args.output.resolve())
        print(b.encoded({k:value[k] for k in ("retained_supports","selected_bindings","complete_source")}).decode(),end="",flush=True)
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)
