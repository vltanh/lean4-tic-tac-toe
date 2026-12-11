"""Freshly admit targeted H8 repairs; the combined gate proves all source entries."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
import argparse
from pathlib import Path
from combined_source import d, allocation, proof, v

def main(args):
    root=args.input_root.resolve()
    destination=args.destination.resolve()
    root.relative_to(d.ROOT)
    destination.relative_to(d.ROOT)
    domain,_=d.load(root/"domain.json",args.candidate.resolve())
    groups={g["reply"]:g for g in domain["groups"]}
    tables={}
    pins={str(p.relative_to(d.ROOT)):d.meta(p) for p in
          (root/"domain.json",args.candidate.resolve(),args.repairs.resolve(),
           Path(__file__).resolve())}
    for q,g in groups.items():
        path=root/f"q{q:03d}.json"
        pins[str(path.relative_to(d.ROOT))]=d.meta(path)
        table=d.read(path)
        assert table["format"]=="BROAD-SMALL-H8-GROUP-CANDIDATE-V1"
        assert table["candidate_only"]is True and table["complete_source"]is False
        assert table["group"]==q and table["roots"]==g["roots"]
        assert table["before_o7"]==g["before"] and table["base_x"]==g["base"]
        assert table["degree"]==g["degree"] and table["required"]==len(g["roots"])
        assert len(table["coverage"])==len(g["roots"])
        assert all(type(t)is int and 0<=t<=len(table["supports"]) for t in table["coverage"])
        tables[q]=table
    repairs=d.read(args.repairs)
    assert repairs["candidate_only"]is True and repairs["complete_source"]is False
    targets=set()
    with proof.response_runtime():
        for record in repairs["records"]:
            q,i=record["target_group"],record["target_index"]
            assert type(q)is int and q in groups and type(i)is int
            assert 0<=i<len(groups[q]["roots"]) and (q,i)not in targets
            targets.add((q,i))
            g=groups[q]
            assert record["x"]==g["roots"][i]
            x=frozenset(record["x"])
            o,reply,cert=allocation(record["row"],frozenset(g["before"]))
            assert len(x)==len(o)==8 and not x&o
            assert reply in d.BOARD-x-frozenset(g["before"])
            assert not v.won(x)
            v.check_cert(set(x),set(o),cert)
            table=tables[q]
            assert table["coverage"][i]==0,"Repair target is not a frozen gap"
            row=record["row"]
            if row not in table["supports"]:
                table["supports"].append(row)
            table["coverage"][i]=table["supports"].index(row)+1
    missing=[]
    for q,table in sorted(tables.items()):
        count=sum(bool(t) for t in table["coverage"])
        table["candidate_covered"]=count
        table["candidate_complete"]=count==table["required"]
        table["targeted_repair_inputs"]=pins
        assert set(table["coverage"])-{0}==set(range(1,len(table["supports"])+1))
        missing.extend((q,i) for i,t in enumerate(table["coverage"]) if not t)
    assert not missing,("Incomplete candidate tables",missing)
    for path,pin in pins.items():
        assert d.meta(d.ROOT/path)==pin
    destination.mkdir(parents=True,exist_ok=True)
    for q,table in sorted(tables.items()):
        d.atomic(destination/f"q{q:03d}.json",table,immutable=True)
    print({"candidate_only":True,"complete_source":False,"fresh_targeted_repairs":len(targets),
           "H8_candidate_entries":sum(len(t["coverage"]) for t in tables.values())},flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    for name in ("input-root","candidate","repairs","destination"):
        p.add_argument("--"+name,type=Path,required=True)
    main(p.parse_args())
