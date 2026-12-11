"""Fresh actual-board checks before adding optional retiming hints to journals."""
import argparse, fcntl, hashlib, json
from pathlib import Path
import domains as d
import marking as m
import remote as r
import engine
from early81_guard import proof

def main(args):
    root=args.destination.resolve()
    root.relative_to(d.ROOT)
    domain,_=d.load(args.domain,args.candidate)
    groups={g["reply"]:g for g in domain["groups"]}
    assigned=set(json.loads(args.groups_json))
    assert assigned<=set(groups)
    hints=d.read(args.hints)
    assert hints["candidate_only"]is True and hints["complete_source"]is False
    hint_pin=engine.meta(args.hints)
    results=[]
    with (root/"writer.lock").open("a+") as lock:
        fcntl.flock(lock.fileno(),fcntl.LOCK_EX|fcntl.LOCK_NB)
        with engine.limits(),proof.response_runtime():
            for item in hints["records"]:
                q=item["target_group"]
                if q not in assigned:
                    continue
                g=groups[q];index=item["target_index"]
                assert g["roots"][index]==item["x"]
                row=m.normalize(item["row"],g["before"])
                x=frozenset(item["x"]);o=frozenset(row[0])
                assert not x&o
                try:
                    engine.check_certificate(x,o,row[1:])
                except AssertionError:
                    results.append({"group":q,"index":index,"status":"UNKNOWN"})
                    continue
                record={"group":q,"witness":index,"x":item["x"],"row":row,
                        "row_sha256":hashlib.sha256(d.encoded(row)).hexdigest(),
                        "origin":"retimed_hint_fresh_actual_check",
                        "public_checked":True,"candidate_only":True}
                r.record_check(record,g)
                folder=root/f"q{q:03d}"
                folder.mkdir(parents=True,exist_ok=True)
                history,_=r.journal(folder/"positive.jsonl",repair=True)
                if not any(entry["row"]==row for entry,_ in history):
                    with r.transaction():
                        r.append(folder/"positive.jsonl",record)
                results.append({"group":q,"index":index,"status":"CANDIDATE"})
        assert engine.meta(args.hints)==hint_pin
    print("H8_RETIMING_HINTS "+json.dumps({"complete_source":False,
          "fresh_actual_checks":len(results),"results":results},sort_keys=True),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    for name in ("destination","domain","candidate","hints"):
        p.add_argument("--"+name,type=Path,required=True)
    p.add_argument("--groups-json",required=True)
    main(p.parse_args())
