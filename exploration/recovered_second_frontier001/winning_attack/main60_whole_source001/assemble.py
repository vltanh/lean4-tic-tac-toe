"""Deterministically assemble candidate direct rows and opaque finite policies."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import gc
import hashlib
import os
from pathlib import Path
import sys
import time
if __package__:
    from . import common as b
    from . import policy as p
else:
    import common as b
    import policy as p
d=b.d

def run(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    assert out.is_dir() and not any((out/name).exists() for name in b.DATA)
    plan=b.premises(spec);pins=b.prepared_inputs(spec,plan)
    started=time.monotonic();flags=d.flags()
    baseline=plan["baseline"]
    original=b.load(b.safe(baseline["retained.json"]["path"]))
    assert isinstance(original,list) and len(original)==45498
    rows=[p.normalize(row) for row in original]
    del original
    token_for={b.encoded(row):i+1 for i,row in enumerate(rows)}
    assert len(token_for)==len(rows)
    tokens=b.binary(b.safe(baseline["selector.bin"]["path"]))
    assert b.safe(baseline["classification.bin"]["path"]).read_bytes()==flags
    assert all(0<=v<=len(rows) for v in tokens)
    assert set(tokens)-{0}==set(range(1,len(rows)+1))
    assert sum(bool(v) for v in tokens)==p.BASELINE_DIRECT
    baseline_zeros={i for i,v in enumerate(tokens) if not v and flags[i]!=1}
    assert len(baseline_zeros)==p.QUIET_FLATS+p.FINITE_ROOTS
    quiet_seen=set();quiet_transcript=hashlib.sha256();quiet_records=[]
    for provider in plan["quiet_providers"]:
        candidate,entries=b.provider_data(plan,provider)
        assert len(provider["indices"]) in (16,3918)
        digest=hashlib.sha256()
        for index in provider["indices"]:
            assert index in baseline_zeros and index not in quiet_seen and flags[index]==0
            entry=entries[str(index)]
            assert set(entry)=={"reply","policy"}
            x=d.decode(index);q=entry["reply"]
            assert p.safe_reply(x,d.BEFORE,q);p.flat(entry["policy"])
            row=p.normalize([sorted(d.BEFORE|{q}),*entry["policy"]]);key=b.encoded(row)
            if key not in token_for:
                rows.append(row);token_for[key]=len(rows)
            assert tokens[index]==0
            tokens[index]=token_for[key];quiet_seen.add(index)
            raw=b.encoded([sorted(x),sorted(d.BEFORE|{q}),entry["policy"]])
            digest.update(raw);quiet_transcript.update(b.encoded([index,entry]))
        quiet_records.append({"name":provider["name"],"indices":provider["indices"],
                               "terminal_sha256":digest.hexdigest()})
        del candidate,entries;gc.collect();b.rss()
    assert len(quiet_seen)==p.QUIET_FLATS
    finite=set(b.finite_indices(plan))
    assert baseline_zeros-quiet_seen==finite
    assert finite.isdisjoint(quiet_seen) and not finite&d.WINS
    assert all(flags[i] in (2,3) for i in finite)
    assert sum(bool(v) for v in tokens)==p.DIRECT_ROOTS
    assert all(bool(v)+int(i in finite)==int(flags[i]!=1) for i,v in enumerate(tokens))
    records={};counts=p.empty_stats();provider_records=[];staged={}
    for provider in plan["finite_providers"]:
        candidate,entries=b.provider_data(plan,provider)
        name=provider["name"];assert name and name.replace("-","").replace("_","").isalnum()
        path=out/"staged"/(name+".jsonl");path.parent.mkdir(parents=True,exist_ok=True)
        local=p.empty_stats();digest=hashlib.sha256()
        with path.open("xb") as stream:
            for index in provider["indices"]:
                assert index in finite and index not in records
                entry=entries[str(index)]
                statistics,signature=p.root_stats(index,entry)
                p.add_stats(local,statistics)
                row={"index":index,"reply":entry["reply"],"node":entry["node"]}
                raw=b.encoded(row);offset=stream.tell()
                assert len(raw)<=1<<20 and stream.write(raw)==len(raw)
                record={"index":index,"provider":name,"provider_offset":offset,**b.raw_meta(raw),
                        "reply":entry["reply"],"remaining":statistics["max_remaining"],
                        "statistics":{**statistics,"terminal_sha256":signature}}
                records[index]=record
                digest.update(b.encoded([index,signature]))
            stream.flush();os.fsync(stream.fileno())
        p.add_stats(counts,local);staged[name]=b.meta(path)
        provider_records.append({"name":name,"indices":provider["indices"],
            "statistics":local,"root_signatures_sha256":digest.hexdigest()})
        del candidate,entries;gc.collect();b.rss()
    assert set(records)==finite and counts==p.FINITE_EXPECTED
    policy_path=out/"policies.jsonl";index_rows=[]
    handles={name:(out/"staged"/(name+".jsonl")).open("rb") for name in staged}
    try:
        with policy_path.open("xb") as stream:
            for index in sorted(records):
                record=records[index];src=handles[record["provider"]]
                src.seek(record["provider_offset"]);raw=src.read(record["bytes"])
                assert b.raw_meta(raw)==b.part(record)
                row=b.read(raw);assert b.encoded(row)==raw and row["index"]==index
                item={key:value for key,value in record.items() if key!="provider_offset"}
                item["offset"]=stream.tell()
                assert stream.write(raw)==len(raw);index_rows.append(item)
            stream.flush();os.fsync(stream.fileno())
    finally:
        for stream in handles.values():stream.close()
    b.exact(out/"source.json",b.encoded({"format":"MAIN60-WHOLE-DIRECT-V1",
        "frame":d.frame(),"supports":rows}))
    if sys.byteorder!="little":tokens.byteswap()
    b.exact(out/"source.coverage",tokens.tobytes())
    index={"format":"MAIN60-WHOLE-INDEX-V1","candidate_only":True,"complete_source":False,
        "base_x":sorted(d.BASE),"before_o6":sorted(d.BEFORE),"root_count":p.FINITE_ROOTS,
        "root_indices":sorted(finite),"entries":index_rows,"policies":b.meta(policy_path),
        "expected":p.FINITE_EXPECTED,"max_reply_remaining":2}
    b.exact(out/"index.json",b.encoded(index))
    b.recheck(pins);loaded=b.loaded_bound(pins)
    report={"format":"MAIN60-WHOLE-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
        "local_H7_only":True,"ordinary_opening_complete":False,"inputs":pins,
        "baseline_direct_positions":p.BASELINE_DIRECT,"quiet_additions":p.QUIET_FLATS,
        "direct_positions":p.DIRECT_ROOTS,"finite_positions":p.FINITE_ROOTS,
        "supports":len(rows),"finite_statistics":counts,"finite_providers":provider_records,
        "quiet_providers":quiet_records,"quiet_entry_sha256":quiet_transcript.hexdigest(),
        "all_policy_values_preserved":True,"retained_nested_nodes":110,
        "excluded_direct_pilot_index":5545830,
        "outputs":{name:b.meta(out/name) for name in b.DATA if name!="assembly.json"},
        "staged":staged,"new_search_queries":0,"certificate_validity_adopted":False,
        "loaded_repository_python":loaded}
    b.exact(out/"assembly.json",b.encoded(report))
    print(b.encoded({"phase":"assemble","direct":p.DIRECT_ROOTS,"finite":p.FINITE_ROOTS,
        "supports":len(rows),"statistics":counts,"seconds":time.monotonic()-started,
        "rss_kib":b.rss()}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();spec=b.authority(args.authority_sha256)
    with b.deadline(b.LIMITS["assemble_seconds"]):run(spec,args.output.resolve())

if __name__=="__main__":main()
