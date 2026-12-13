"""Select candidates afresh; unresolved roots prevent source assembly."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from collections import Counter
import gc
import hashlib
import os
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

def normalized(rows,entries):
    output=[str(len(rows))+" "+str(len(entries))]
    for oo,axis,masks in rows:
        q,=frozenset(oo)-d.BEFORE
        output.append(" ".join(map(str,(q,axis,*masks))))
    for index,item in sorted(entries.items()):output.append(str(index)+" "+str(item["reply"]))
    return ("\n".join(output)+"\n").encode()

def build_native(folder):
    path=Path(folder)/"source_check"
    subprocess.run(["g++","-O3","-std=c++20","-I",str(b.CASE),
        str(b.HERE/"source_check.cpp"),"-o",str(path)],check=True,timeout=120)
    return path

def assemble(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs")
    out.mkdir(parents=True,exist_ok=True)
    assert not any((out/name).exists() for name in (*b.DATA,"verified.json"))
    initial=b.initial_inputs(spec);api=b.public(spec,initial);saved=api.runtime.state()
    candidates={};raw_rows=0
    for pin in spec["candidate_inputs"]:
        data=b.load(b.safe(pin["path"]))
        assert data["format"]=="COMPANION-PURE-CANDIDATES-V1"
        assert data["candidate_only"] is True and data["complete_source"] is False
        assert data["frame"]==d.frame() and data["fixed_reply"] is None
        for raw in data["supports"]:
            row=p.normalize(raw);raw_rows+=1;candidates.setdefault(b.encoded(row),row)
    assert len(candidates)<=8192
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
    assert api.runtime.state()==saved
    with tempfile.TemporaryDirectory(prefix="free30-assembly-") as temporary:
        folder=Path(temporary);exe=build_native(folder)
        candidate_text=folder/"candidates.txt";candidate_text.write_bytes(normalized(rows,{}))
        selected=folder/"selected.bin";flags=folder/"flags.bin";multiple=folder/"multiple.bin"
        completed=subprocess.run([str(exe),"--select",str(candidate_text),str(selected),str(flags),str(multiple)],
            check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE,timeout=600)
        selection=b.read(completed.stdout)
        assert selection["format"]=="FORCE30-FREE-O7-NATIVE-V1"
        assert selection["candidate_selection_only"] is True and selection["geometry_only"] is False
        assert selection["complete_matching_binding_gate"] is False
        assert selection["raw_positions"]==selection["nonwinning_positions"]==d.TOTAL
        assert flags.read_bytes()==bytes(d.TOTAL) and multiple.read_bytes()==bytes([2])*d.TOTAL
        tokens=b.binary(selected);missing={i for i,v in enumerate(tokens) if not v}
        assert selection["uncovered"]==len(missing)
        assert selection["fresh_actual_matchings"]==d.TOTAL-len(missing)
        chosen={};finite_seen=0
        for pin in spec["finite_inputs"]:
            candidate=b.load(b.safe(pin["path"]))
            assert candidate["format"]=="FORCE30-FREE-O7-FINITE-CANDIDATES-V1"
            assert candidate["candidate_only"] is True and candidate["complete_source"] is False
            assert candidate["frame"]==d.frame() and isinstance(candidate["entries"],list)
            for entry in candidate["entries"]:
                assert isinstance(entry,dict) and set(entry)=={"index","reply","node"}
                index=entry["index"]
                assert type(index) is int and 0<=index<d.TOTAL
                finite_seen+=1
                if index not in missing:continue
                raw=b.encoded(entry);assert len(raw)<=b.MAX_POLICY_BYTES
                raw_pin={"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}
                if index in chosen:
                    assert b.part(chosen[index])==raw_pin
                    continue
                stats,signature=p.root_stats(index,{"reply":entry["reply"],"node":entry["node"]})
                path=folder/("finite-"+str(index)+".json")
                with path.open("xb") as stream:assert stream.write(raw)==len(raw)
                chosen[index]={"index":index,"reply":entry["reply"],"remaining":stats["max_remaining"],
                    **raw_pin,"statistics":stats,"terminal_sha256":signature,"input":pin["path"]}
            del candidate
            gc.collect();b.rss()
        unresolved=sorted(missing-set(chosen))
        report={"format":"FORCE30-FREE-O7-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
            "frame":d.frame(),"initial_inputs":initial,"raw_candidate_rows":raw_rows,
            "unique_candidate_rows":len(candidates),"locally_rejected_rows":rejected,
            "locally_checked_rows":len(rows),"native_selection":selection,
            "candidate_direct_positions":d.TOTAL-len(missing),"finite_candidates_seen":finite_seen,
            "selected_finite_roots":len(chosen),"unresolved_indices":unresolved}
        b.exact(out/"selection.json",b.encoded(report))
        assert not unresolved,("Missing actual force30 H7 roots",unresolved[:20],len(unresolved))
        used=sorted({token for token in tokens if token})
        remap={token:i+1 for i,token in enumerate(used)}
        retained=[rows[token-1] for token in used]
        final_tokens=[remap[token] if token else 0 for token in tokens]
        entries=[];offset=0;digest=hashlib.sha256();stats=p.empty_stats()
        policy_path=out/"finite.policies.jsonl";temporary_path=policy_path.with_name(policy_path.name+".next")
        assert not temporary_path.exists() and not policy_path.exists()
        with temporary_path.open("xb") as stream:
            for index,item in sorted(chosen.items()):
                raw=(folder/("finite-"+str(index)+".json")).read_bytes()
                assert {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}==b.part(item)
                assert offset+len(raw)<=b.MAX_POLICIES_BYTES
                entries.append({**item,"offset":offset});offset+=len(raw);digest.update(raw)
                assert stream.write(raw)==len(raw)
                p.add_stats(stats,item["statistics"])
            stream.flush();os.fsync(stream.fileno())
        os.replace(temporary_path,policy_path)
        policy_pin={"bytes":offset,"sha256":digest.hexdigest()}
        assert b.meta(policy_path)==policy_pin
        direct={"format":"FORCE30-FREE-O7-DIRECT-V1","candidate_only":True,"complete_source":False,
            "frame":d.frame(),"proof_inputs":initial,"supports":retained}
        index={"format":"FORCE30-FREE-O7-FINITE-INDEX-V1","candidate_only":True,"complete_source":False,
            "frame":d.frame(),"root_count":len(entries),"statistics":stats,"policies":policy_pin,"entries":entries}
        b.exact(out/"source.json",b.encoded(direct))
        b.exact(out/"source.coverage",b.binary_bytes(final_tokens))
        b.exact(out/"finite.index.json",b.encoded(index))
        b.exact(out/"source.txt",normalized(retained,chosen))
        b.data(spec,out);b.recheck(initial)
        report.update({"data":b.data_inputs(out),"retained_supports":len(retained),
            "direct_positions":d.TOTAL-len(entries),"finite_positions":len(entries),
            "finite_statistics":stats,"all_roots_have_candidates":True})
        b.exact(out/"assembly.json",b.encoded(report))
    assert api.runtime.state()==saved
    return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    value=assemble(b.authority(args.authority_sha256),args.output.resolve())
    print(b.encoded({k:value[k] for k in ("direct_positions","finite_positions","retained_supports","complete_source")}).decode(),end="",flush=True)
