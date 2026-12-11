"""Small reproducible format-bound screen; never a whole-primary proof."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from itertools import combinations
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json
import struct
import time
import bounds as b

ROOT,HERE = b.ROOT,b.HERE
SAMPLE = 64
SALT = "LAST4-PRIMARY-TAIL-CAPACITY-SAMPLE-V1"
DPATH = ROOT/"exploration/recovered_last4_quiet/domains.py"
spec = importlib.util.spec_from_file_location("primary_tail_domain",DPATH)
d = importlib.util.module_from_spec(spec)
spec.loader.exec_module(d)


def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()


def quiet(x,o):
    live = [line for line in b.lines() if not line&o]
    assert not any(len(line&x)>=4 for line in live)
    tails = [line-x for line in live if len(line&x)==3]
    assert not any(a != z and a&z for i,a in enumerate(tails) for z in tails[:i])


def forced_indices(ghost):
    base,before,variables = d.frame(ghost)
    result = set()
    for line in b.lines():
        if line&before:
            continue
        assert len(line&base) <= 1
        if len(line&base) == 1:
            for extra in combinations(sorted(line-base),3):
                x = base|set(extra)
                assert not x&before and len(x)==7
                result.add(d.index_of(ghost,x))
    assert len(result)==56
    return result


def run():
    b.values() # Require the exact completed finite lower-bound receipt.
    assert set(b.lines())==set(d.LINES) and d.TOTAL==246905
    paths=[Path(__file__).resolve(),DPATH,HERE/"verified_bounds.json"]
    paths += [ROOT/name for name in b.inputs()]
    for ghost in (41,83):
        folder=ROOT/f"exploration/recovered_last4_quiet/ghost{ghost}/snapshots/native_light000"
        paths += [folder/n for n in ("report.json","table.coverage","table.json")]
    pins={str(p.relative_to(ROOT)):b.meta(p) for p in sorted(set(paths))}
    frames={}
    for ghost in (41,83):
        folder=ROOT/f"exploration/recovered_last4_quiet/ghost{ghost}/snapshots/native_light000"
        snapshot=json.loads((folder/"report.json").read_text())
        table=json.loads((folder/"table.json").read_text())
        assert snapshot["candidate_only"] is True and snapshot["complete_source"] is False
        assert table["candidate_only"] is True and table["complete_source"] is False
        base,before,variables=d.frame(ghost)
        assert table["base_x"]==sorted(base) and table["before_o6"]==sorted(before)
        raw=(folder/"table.coverage").read_bytes()
        assert len(raw)==4*d.TOTAL
        tokens=struct.unpack("<"+str(d.TOTAL)+"I",raw)
        assert max(tokens)<=len(table["supports"])
        forced=forced_indices(ghost)
        assert all(not tokens[i] for i in forced)
        uncovered={i for i,t in enumerate(tokens) if not t}-forced
        assert len(uncovered)==snapshot["quiet_uncovered"]
        hard=snapshot["unknowns"]
        assert len(hard)==len(set(hard)) and set(hard)<=uncovered
        candidates=uncovered-set(hard)
        key=lambda i:hashlib.sha256(f"{SALT}|{ghost}|{i}".encode()).digest()
        sample=sorted(sorted(candidates,key=key)[:SAMPLE])
        assert len(sample)==SAMPLE and not set(sample)&set(hard)
        records=[];minimum_hist=Counter();excluded=[]
        for index in sorted(set(hard)|set(sample)):
            x=d.decode(ghost,index)
            assert d.index_of(ghost,x)==index and not tokens[index]
            quiet(x,before)
            ranks=b.rank(x,before)
            assert len(ranks)==112 and {r["reply"]for r in ranks}==b.BOARD-x-before
            admissible=[r for r in ranks if r["axes"]]
            minimum=min(min(r["lower"])for r in ranks)
            minimum_hist[minimum]+=1
            item={"index":index,"kind":"prior_UNKNOWN"if index in hard else"reproducible_sample",
                  "x7":sorted(x),"minimum_required":minimum,"free_after_O7":111,
                  "admissible_reply_count":len(admissible),
                  "admissible_reply_axes":[[r["reply"],r["axes"]]for r in admissible],
                  "best_replies":ranks[:8],"flat_five_slice_excluded":not admissible}
            if not admissible:
                item["all_reply_bounds"]=ranks
                excluded.append(index)
            records.append(item)
        frames[str(ghost)]={"base_x":sorted(base),"before_o6":sorted(before),
            "snapshot":"native_light000","uncovered_quiet":len(uncovered),
            "prior_UNKNOWN_indices":hard,"sample_indices":sample,
            "checked_positions":len(records),"minimum_required_histogram":dict(sorted(minimum_hist.items())),
            "format_excluded_indices":excluded,"records":records}
        print(json.dumps({"ghost":ghost,"checked":len(records),"prior_UNKNOWN":len(hard),
                          "sample":len(sample),"excluded":excluded,
                          "minimum_histogram":dict(sorted(minimum_hist.items()))},sort_keys=True),flush=True)
    assert pins=={name:b.meta(ROOT/name)for name in pins}
    return {"format":"LAST4-PRIMARY-TAIL-FORMAT-SCREEN-V1","complete_primary_source":False,
            "all_quiet_feasible_claimed":False,"ordinary_loss_claimed":False,
            "native_search_performed":False,"source_certificates_replayed":False,
            "completed_capacity_receipt_is_explicit_premise":True,
            "sample_count_per_frame":SAMPLE,"sample_rule":"Smallest SHA256(salt|ghost|index) among uncovered quiet roots not in prior UNKNOWN list.",
            "sample_salt":SALT,"frames":frames,"proof_inputs":pins}


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--report",type=Path,default=HERE/"primary_tail_capacity.json")
    args=parser.parse_args();started=time.monotonic();result=run();raw=encoded(result)
    if args.report.exists():assert args.report.read_bytes()==raw
    else:args.report.write_bytes(raw)
    print(json.dumps({"report":str(args.report),"sha256":hashlib.sha256(raw).hexdigest(),
                      "bytes":len(raw),"seconds":time.monotonic()-started},sort_keys=True),flush=True)
