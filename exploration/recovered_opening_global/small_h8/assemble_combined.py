"""Assemble complete H8 candidate tables; only the independent gate proves them."""
if not __debug__: raise RuntimeError("Assertions are required.")
import argparse,fcntl,json,os
from pathlib import Path
from combined_source import d,allocation

def write_bytes(path,raw):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert path.read_bytes()==raw,("Refusing to replace immutable file",str(path))
        return
    tmp=path.with_name(path.name+".next")
    with tmp.open("wb") as f:f.write(raw);f.flush();os.fsync(f.fileno())
    tmp.replace(path)

def snapshot(folder):
    latest=folder/"latest.json"
    if not latest.is_file():return None
    pointer=d.read(latest)
    sub=Path(pointer["snapshot"])
    assert not sub.is_absolute() and ".."not in sub.parts
    snap=(folder/sub).resolve();snap.relative_to(folder.resolve())
    manifest=snap/"manifest.json"
    assert d.meta(manifest)==pointer["manifest"]
    data=d.read(manifest)
    assert data["format"]=="BROAD-SMALL-H8-CANDIDATE-SNAPSHOT-V1"
    assert data["candidate_only"]is True and data["complete_source"]is False
    assert set(data["files"])=={"candidates.json","pass.json"}
    for name,pin in data["files"].items():assert d.meta(snap/name)==pin
    return snap/"candidates.json"

def normalize(path,g):
    path=path.resolve();path.relative_to(d.ROOT)
    pin=d.meta(path);t=d.read(path)
    assert t["format"]=="BROAD-SMALL-H8-GROUP-CANDIDATE-V1"
    assert t["candidate_only"]is True and t["complete_source"]is False
    assert t["group"]==g["reply"] and t["roots"]==g["roots"]
    assert t["before_o7"]==g["before"] and t["base_x"]==g["base"]
    assert t["degree"]==g["degree"] and t["required"]==len(g["roots"])
    rows,tokens=t["supports"],t["coverage"]
    assert len(tokens)==len(g["roots"])
    assert all(type(z)is int and 0<=z<=len(rows) for z in tokens)
    if not rows or any(z==0 for z in tokens):return None
    assert set(tokens)==set(range(1,len(rows)+1))
    before=frozenset(g["before"])
    for row in rows:allocation(row,before)
    assert d.meta(path)==pin
    out={"format":"BROAD-SMALL-H8-TABLE-V1","reply":g["reply"],
         "before_o7":g["before"],"base_x":g["base"],"degree":g["degree"],
         "supports":rows,"coverage":tokens}
    origin={"path":str(path.relative_to(d.ROOT)),"pin":pin}
    return out,origin

def main(a):
    a.candidate=a.candidate.resolve();a.domain=a.domain.resolve()
    a.destination=a.destination.resolve();a.destination.relative_to(d.ROOT)
    a.destination.mkdir(parents=True,exist_ok=True)
    with (a.destination/"assembly.lock").open("a+") as lock:
        fcntl.flock(lock.fileno(),fcntl.LOCK_EX|fcntl.LOCK_NB)
        pins={str(p.relative_to(d.ROOT)):d.meta(p) for p in (a.candidate,a.domain)}
        domain,main_data=d.load(a.domain,a.candidate)
        explicit={}
        for entry in a.table:
            q,path=entry.split("=",1);q=int(q)
            assert q not in explicit
            explicit[q]=Path(path).resolve()
        expected={g["reply"] for g in domain["groups"]}
        assert set(explicit)<=expected
        chosen={};origins={}
        for g in domain["groups"]:
            q=g["reply"];paths=[]
            if q in explicit:paths.append(explicit[q])
            for run in a.run:
                p=snapshot(run.resolve()/f"q{q:03d}")
                if p is not None:paths.append(p)
            for path in paths:
                result=normalize(path,g)
                if result is not None:
                    chosen[q],origins[str(q)]=result
                    break
        missing=sorted(expected-set(chosen))
        assert not missing,("Incomplete H8 groups; no complete manifest written",missing)
        assert len(chosen)==45
        for path,pin in pins.items():assert d.meta(d.ROOT/path)==pin
        for item in origins.values():assert d.meta(d.ROOT/item["path"])==item["pin"]
        # Install immutable bytes only after every required group is present.
        write_bytes(a.destination/"main.json",a.candidate.read_bytes())
        write_bytes(a.destination/"domain.json",a.domain.read_bytes())
        for q,table in sorted(chosen.items()):
            d.atomic(a.destination/f"group_{q:03d}.json",table,immutable=True)
        names=["main.json","domain.json"]+[f"group_{q:03d}.json" for q in sorted(chosen)]
        manifest={"format":"BROAD-SMALL-MIXED-MANIFEST-V1",
                  "complete_candidate":True,"complete_source":False,
                  "complete_initial_guard":False,"h7_positions":7877,
                  "direct_h7":7239,"deferred_h7":638,"h8_positions":47147,
                  "ordered_h8_bindings":70818,
                  "files":{name:d.meta(a.destination/name) for name in names},
                  "assembly_provenance":{"fixed_inputs":pins,"groups":origins}}
        d.atomic(a.destination/"manifest.json",manifest,immutable=True)
        print(json.dumps({"candidate_only":True,"complete_source":False,
              "manifest":d.meta(a.destination/"manifest.json"),
              "h7_positions":7877,"h8_positions":47147},sort_keys=True),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    for name in ("candidate","domain","destination"):
        p.add_argument("--"+name,type=Path,required=True)
    p.add_argument("--run",type=Path,action="append",default=[])
    p.add_argument("--table",action="append",default=[],metavar="Q=PATH")
    main(p.parse_args())
