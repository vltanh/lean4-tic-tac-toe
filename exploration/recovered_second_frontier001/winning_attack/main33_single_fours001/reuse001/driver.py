"""Bounded authentication and lossless stopped export for the88-book pilot."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import base64
import gzip
import hashlib
from pathlib import Path
import traceback
import boundary as b
import geometry as g

NAMES=("geometry.json","source.json","prepared.json","all_zero_fours.json",
       "intersection.json","reconstruction.json","verified.json","verification_performance.json")

def completed(spec,out):
    source=b.load(out/"source.json")
    assert source["format"]=="MAIN33-FOUR88-CANDIDATE-V1"
    assert set(source["entries"])=={str(t["index"]) for t in g.targets()}
    for t in g.targets():
        g.shape(source["entries"][str(t["index"])],t)
    receipt=b.load(out/"verified.json")
    assert receipt["format"]=="MAIN33-FOUR88-COLD-SUBSET-V1" and receipt["complete_exact_subset"] is True
    assert receipt["root_count"]==88 and receipt["root_child_bindings"]==9768
    assert receipt["actual_terminal_occurrences"]==9768 and receipt["max_reply_remaining"]==1
    assert receipt["unknown"]==[] and receipt["fresh_every_actual_terminal"] is True
    assert receipt["all_111_children_checked"] is True and receipt["old_source_receipt_assumed"] is False
    assert receipt["whole_main33_complete"] is False and receipt["new_opening_claimed"] is False
    assert receipt["runtime_restored_after_normal_and_nested_exception"] is True
    assert receipt["root_indices"]==[t["index"] for t in g.targets()]
    assert len(receipt["pure_full_board_plays"])==2
    assert all(p["terminal"]=="DRAW" for p in receipt["pure_full_board_plays"])
    expected={n:b.part(p) for n,p in b.load(b.HERE/"dependencies.json")["files"].items()}
    for p in (b.HERE/"cold.py",b.HERE/"geometry.py",b.HERE/"dependencies.json",out/"source.json"):
        expected[str(p.relative_to(b.ROOT))]=b.meta(p)
    assert receipt["proof_inputs"]==expected and len(expected)==21
    b.recheck(expected)
    prepared=b.load(out/"prepared.json")
    assert prepared["format"]=="MAIN33-FOUR88-PREPARED-V1"
    assert prepared["inputs"]==b.inputs(spec) and prepared["source"]==b.meta(out/"source.json")
    assert prepared["geometry"]==b.meta(out/"geometry.json")
    generated=prepared["generated_inputs"]
    assert set(generated)=={
        str((out/"candidate"/name).relative_to(b.ROOT))
        for name in ("domains.py","common.py","marking.py","coverage.cpp","snapshot_stream001.py")
    }|{str((out/"seed.positive.jsonl").relative_to(b.ROOT))}
    b.recheck(generated)
    rebuilt=b.load(out/"reconstruction.json")
    assert rebuilt["format"]=="MAIN33-FOUR88-RECONSTRUCTION-V1"
    assert rebuilt["covered"]==7027207 and rebuilt["retained_originals"]==26008
    assert rebuilt["remaining_by_flag"]==spec["expected_reconstruction"]["remaining_by_flag"]
    assert rebuilt["originals_consumed"]==26020 and rebuilt["runtime_restored"] is True
    assert rebuilt["classification_sha256"]=="a0ff4d74b225df3c8d2b6a538a066f0fcaa39edddd6a8260eee002c51ed08da1"
    expected_rebuild={**b.inputs(spec),**generated}
    for name in ("prepared.json","source.json","geometry.json"):
        expected_rebuild[str((out/name).relative_to(b.ROOT))]=b.meta(out/name)
    assert rebuilt["inputs"]==expected_rebuild
    for name,pin in rebuilt["generated_candidate_files"].items():
        assert name in ("fresh.coverage","classification.bin","retained_originals.json")
        assert b.meta(out/name)==pin
    assert set(rebuilt["generated_candidate_files"])=={"fresh.coverage","classification.bin","retained_originals.json"}
    assert rebuilt["generated_candidate_files"]["fresh.coverage"]["bytes"]==28640980
    assert rebuilt["generated_candidate_files"]["classification.bin"]["bytes"]==7160245
    intersection=b.load(out/"intersection.json")
    assert intersection["format"]=="MAIN33-FOUR88-ZERO-INTERSECTION-V1"
    assert intersection["fresh_four_zeros"]==3342 and intersection["rekeyed_book_count"]==88
    assert intersection["seed_records"]==26020 and intersection["fresh_candidate_coverage"]==7027207
    assert intersection["rekeyed_zero_count"]+intersection["rekeyed_already_direct_count"]==88
    assert intersection["rekeyed_zero_count"]==len(intersection["rekeyed_zero_tasks"])
    assert intersection["rekeyed_already_direct_count"]==len(intersection["rekeyed_already_direct_tasks"])
    assert sorted(intersection["rekeyed_zero_tasks"]+intersection["rekeyed_already_direct_tasks"],
                  key=lambda t:t["index"])==list(g.targets())
    assert intersection["other_four_zeros"]==3342-intersection["rekeyed_zero_count"]
    zeros=b.load(out/"all_zero_fours.json")
    assert zeros["format"]=="MAIN33-FOUR-ZEROS-V1" and zeros["candidate_only"] is True
    assert zeros["complete_source"] is False and len(zeros["targets"])==3342
    zero_ids={t["index"] for t in zeros["targets"]};assert len(zero_ids)==3342
    domain={t["index"]:t for t in g.four_tasks()}
    assert all(domain[t["index"]]==t for t in zeros["targets"])
    assert intersection["rekeyed_zero_tasks"]==[t for t in g.targets() if t["index"] in zero_ids]
    assert intersection["rekeyed_already_direct_tasks"]==[t for t in g.targets() if t["index"] not in zero_ids]
    b.recheck(b.inputs(spec))
    return receipt,intersection

def export(spec,out):
    out.mkdir(parents=True,exist_ok=True)
    with b.locked(out):
        ready=False;error=None;receipt=intersection=None
        try:
            receipt,intersection=completed(spec,out);ready=True
        except Exception:
            error=traceback.format_exc()
        files={};total=0
        for name in NAMES:
            p=out/name
            if not p.exists():
                continue
            assert p.is_file() and not p.is_symlink()
            raw=p.read_bytes();assert len(raw)<=2<<20
            total+=len(raw);assert total<=8<<20
            files[str(p.relative_to(b.ROOT))]={**b.meta(p),"encoding":"base64",
                                             "content":base64.b64encode(raw).decode()}
        value={"format":"MAIN33-FOUR88-EXPORT-V1","complete_exact_subset":ready,
               "whole_main33_complete":False,"new_opening_claimed":False,
               "fresh_intersection_available":intersection is not None,
               "rekeyed_zero_count":intersection["rekeyed_zero_count"] if intersection else None,
               "error":error,"files":files,"expanded_member_bytes":total,
               "authority":b.meta(b.HERE/"authority.json"),
               "candidate_selector_classification_and_retained_rows_artifact_only":True}
        raw=b.encoded(value);compressed=gzip.compress(raw,compresslevel=6,mtime=0)
        digest=hashlib.sha256(compressed).hexdigest()
        text64=base64.b64encode(compressed).decode()
        chunks=[text64[i:i+16384] for i in range(0,len(text64),16384)]
        header={"format":"MAIN33-FOUR88-EXPORT-HEADER-V1","complete_exact_subset":ready,
                "whole_main33_complete":False,"raw_bytes":len(raw),
                "raw_sha256":hashlib.sha256(raw).hexdigest(),
                "gzip_bytes":len(compressed),"gzip_sha256":digest,"chunks":len(chunks)}
        folder=out/"exports";folder.mkdir(exist_ok=True)
        for name,data in ((digest+".json.gz",compressed),(digest+".manifest.json",b.encoded(header))):
            target=folder/name
            if target.exists():
                assert target.read_bytes()==data
            else:
                b.exact(target,data)
        print("MAIN33_FOUR88_BEGIN "+b.encoded(header).decode().strip(),flush=True)
        for number,chunk in enumerate(chunks):
            print("MAIN33_FOUR88_CHUNK "+str(number)+" "+chunk,flush=True)
        print("MAIN33_FOUR88_END "+digest,flush=True)
        marker=folder/(digest+".stdout_complete")
        data=(digest+"\n").encode()
        if marker.exists():
            assert marker.read_bytes()==data
        else:
            b.exact(marker,data)
        if not ready:
            raise SystemExit("Exact cold subset and reconstruction have not both passed")

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("command",choices=("authenticate","export"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    spec=b.authenticate(args.authority_sha256)
    if args.command=="authenticate":
        assert args.output is None
        print(b.encoded({"authenticated_inputs":len(b.inputs(spec)),"roots":88,
                         "actual_leaf_occurrences":9768,"whole_main33_complete":False}).decode(),end="")
    else:
        assert args.output is not None
        export(spec,b.out_path(args.output))

if __name__=="__main__":
    main()
