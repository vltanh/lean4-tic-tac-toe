"""Fresh local games and native selections for the fixed literal H7 domain."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from pathlib import Path
import subprocess
import tempfile
if __package__:
    from . import common as b
    from . import policy as p
else:
    import common as b
    import policy as p
d=b.d

def normalized(rows):
    lines=[str(len(rows))]
    for oo,axis,masks in rows:
        q,=frozenset(oo)-d.BEFORE
        lines.append(" ".join(map(str,(q,axis,*masks))))
    return ("\n".join(lines)+"\n").encode()

def build_native(folder):
    path=Path(folder)/"source_check"
    subprocess.run(["g++","-O3","-std=c++20","-I",str(b.CASE),
        str(b.HERE/"source_check.cpp"),"-o",str(path)],check=True,timeout=120)
    return path

def assemble(spec,out):
    assert out.resolve()==out and out.parent==b.HERE/"runs"
    out.mkdir(parents=True,exist_ok=True)
    assert not any((out/name).exists() for name in (*b.DATA,"verified.json"))
    initial=b.initial_inputs(spec);mask=b.selected_mask(spec)
    api=b.public(spec,initial);saved=api.runtime.state()
    candidates={};raw_rows=0
    for pin in spec["candidate_inputs"]:
        data=b.load(b.safe(pin["path"]))
        assert data["format"]=="COMPANION-PURE-COMPACT-CANDIDATES-V1"
        assert data["candidate_only"] is True and data["complete_source"] is False
        # The discovery name describes its former search subset; its full board frame is exact.
        assert data["frame"]==d.frame("alternate30_quiet_endpoint_h7") and data["fixed_reply"] is None
        assert isinstance(data["supports"],list) and len(data["supports"])<=b.MAX_SUPPORTS
        for raw in data["supports"]:
            row=p.normalize(raw);raw_rows+=1;candidates.setdefault(b.encoded(row),row)
    assert raw_rows==spec["expected_candidate_rows"]==1651 and len(candidates)<=b.MAX_SUPPORTS
    rows=[];rejected=0
    with api.runtime.bounded_runtime():
        for row in candidates.values():
            oo,axis,masks=row
            try:
                local,_=api.v.local_setup(frozenset(oo),axis,tuple(masks))
                assert not local&(d.BASE|frozenset(oo))
            except AssertionError:
                rejected+=1;continue
            rows.append(row)
            if len(rows)%64==0:api.runtime.collect_and_check()
    assert api.runtime.state()==saved and rows
    with tempfile.TemporaryDirectory(prefix="alternate30-direct-assembly-") as temporary:
        folder=Path(temporary);exe=build_native(folder)
        candidate_text=folder/"candidates.txt";candidate_text.write_bytes(normalized(rows))
        mask_path=folder/"selected.mask";mask_path.write_bytes(mask)
        selected=folder/"selected.bin";flags=folder/"flags.bin"
        completed=subprocess.run([str(exe),"--select",str(candidate_text),str(mask_path),str(selected),str(flags)],
            check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=900)
        selection=b.read(completed.stdout)
        assert selection["format"]=="ALTERNATE30-DIRECT-H7-NATIVE-V1"
        assert selection["candidate_selection_only"] is True and selection["complete_matching_binding_gate"] is False
        assert selection["raw_positions"]==d.TOTAL and selection["selected_positions"]==d.SELECTED
        assert selection["excluded_positions"]==d.TOTAL-d.SELECTED
        tokens=b.binary(selected)
        missing_count=0;missing_sample=[]
        for index,token in enumerate(tokens):
            assert 0<=token<=len(rows)
            if not d.selected(mask,index):assert token==0
            elif not token:
                missing_count+=1
                if len(missing_sample)<32:missing_sample.append(index)
        assert selection["uncovered"]==missing_count
        assert selection["fresh_actual_matchings"]==d.SELECTED-missing_count
        report={"format":"ALTERNATE30-DIRECT-H7-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
            "scope":b.scope(spec),"initial_inputs":initial,"raw_candidate_rows":raw_rows,
            "unique_candidate_rows":len(candidates),"locally_rejected_rows":rejected,
            "locally_checked_rows":len(rows),"native_selection":selection,
            "unresolved_count":missing_count,"unresolved_sample":missing_sample,
            "saved_candidate_selector_used":False,"candidate_validity_inherited":False}
        b.exact(out/"selection.json",b.encoded(report))
        assert missing_count==0,("Missing literal selected H7 roots",missing_count,missing_sample)
        used=sorted({token for token in tokens if token})
        remap={token:i+1 for i,token in enumerate(used)}
        retained=[rows[token-1] for token in used]
        final_tokens=[remap[token] if token else 0 for token in tokens]
        direct={"format":"ALTERNATE30-DIRECT-H7-SOURCE-V1","candidate_only":True,"complete_source":False,
            "scope":b.scope(spec),"proof_inputs":initial,"supports":retained}
        b.exact(out/"source.json",b.encoded(direct))
        b.exact(out/"source.coverage",b.binary_bytes(final_tokens))
        b.exact(out/"source.mask",mask)
        b.exact(out/"source.txt",normalized(retained))
        b.data(spec,out);b.recheck(initial)
        report.update(data=b.data_inputs(out),retained_supports=len(retained),
            direct_positions=d.SELECTED,all_selected_roots_have_candidates=True)
        b.exact(out/"assembly.json",b.encoded(report))
    assert api.runtime.state()==saved
    return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    value=assemble(b.authority(args.authority_sha256),args.output.resolve())
    print(b.encoded({k:value[k] for k in ("direct_positions","retained_supports","complete_source")}).decode(),end="",flush=True)
