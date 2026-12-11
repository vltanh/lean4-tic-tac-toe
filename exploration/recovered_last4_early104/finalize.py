"""Normalize complete candidate sources; only verify.py can prove them."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse,json
from pathlib import Path
import domains as d

def snapshot(path,pins):
    path=Path(path).resolve()
    manifest=d.read(path/"manifest.json")
    assert manifest["candidate_only"]is True and manifest["complete_source"]is False
    for name,pin in manifest["files"].items():
        q=(path/name).resolve();q.relative_to(path)
        assert d.meta(q)==pin
        pins[str(q.relative_to(d.ROOT))]=pin
    pins[str((path/"manifest.json").relative_to(d.ROOT))]=d.meta(path/"manifest.json")
    table=d.read(path/"table.json");coverage=d.read(path/"coverage.json")
    assert table["candidate_only"]is True and table["complete_source"]is False
    assert table["format"]=="EARLY104-ORIGINAL-CANDIDATE-TABLE-V1"
    assert all(type(t)is int and 0<=t<=len(table["supports"])for t in coverage)
    return table,coverage

def main(a):
    f=d.frame(a.ghost);pins={}
    table,coverage=snapshot(a.main,pins)
    assert table["ghost"]==a.ghost and table["reserve"]is None
    assert table["base_x"]==sorted(f["base"])and table["before_o"]==sorted(f["before"])
    assert len(coverage)==table["required"]==6441
    supplies={}
    for argument in a.reserve:
        index,path=argument.split("=",1);index=int(index)
        assert index not in supplies
        supplies[index]=Path(path)
    late={}
    for index,token in enumerate(coverage):
        if token:continue
        if index not in supplies:raise RuntimeError(f"Incomplete H7 root {index}")
        parent,o7,children=d.reserve(a.ghost,index)
        booktable,bookcoverage=snapshot(supplies[index],pins)
        assert booktable["ghost"]==a.ghost and booktable["reserve"]==index
        assert booktable["base_x"]==sorted(parent)and booktable["before_o"]==sorted(o7)
        assert len(bookcoverage)==booktable["required"]==111 and all(bookcoverage)
        entries={}
        for xp,t in zip(children,bookcoverage):
            oo,axis,masks=booktable["supports"][t-1];o8=frozenset(oo)
            assert len(o8)==8 and o7<o8
            q,=o8-o7;assert q in d.BOARD-parent-o7-{xp}
            entries[str(xp)]=[q,[axis,list(masks)]]
        q7,=o7-f["before"]
        late[str(index)]={"reply":q7,"node":{"x":sorted(parent),"o":sorted(o7),
                                             "book":entries,"unknown":[]}}
    used=sorted(set(coverage)-{0});remap={old:i+1 for i,old in enumerate(used)}
    source={"format":"LAST4-EARLY104-ORIGINALS-AND-BOOKS-V1","candidate_only":True,
            "ghost":a.ghost,"base_x":sorted(f["base"]),"before_o6":sorted(f["before"]),
            "supports":[table["supports"][i-1]for i in used],
            "coverage":[remap[t]if t else 0 for t in coverage],"late":late}
    assert 1056 in map(int,late)
    a.output.mkdir(parents=True,exist_ok=True)
    d.atomic(a.output/"source.json",source,immutable=True)
    d.atomic(a.output/"assembly.json",{"candidate_only":True,"complete_source":False,
        "source":d.meta(a.output/"source.json"),"inputs":pins},immutable=True)
    print(json.dumps({"candidate_only":True,"complete_source":False,"ghost":a.ghost,
                      "direct":sum(bool(t)for t in coverage),"books":len(late),
                      "source":d.meta(a.output/"source.json")}),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--ghost",type=int,choices=d.GHOSTS,required=True)
    p.add_argument("--main",type=Path,required=True)
    p.add_argument("--reserve",action="append",default=[])
    p.add_argument("--output",type=Path,required=True)
    main(p.parse_args())
