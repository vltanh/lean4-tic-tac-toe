"""Normalize all 112 candidate books; this does not prove their certificates."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse,json
from pathlib import Path
import domains as d

def load_snapshot(folder,pins):
    pointer=d.read(folder/"latest.json")
    snap=(folder/pointer["snapshot"]).resolve();snap.relative_to(folder.resolve())
    assert d.meta(snap/"manifest.json")==pointer["manifest"]
    manifest=d.read(snap/"manifest.json")
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    for name,pin in manifest["files"].items():
        path=(snap/name).resolve();path.relative_to(snap)
        assert d.meta(path)==pin
        pins[str(path.relative_to(d.ROOT))]=pin
    pins[str((snap/"manifest.json").relative_to(d.ROOT))]=d.meta(snap/"manifest.json")
    return d.read(snap/"table.json"),d.read(snap/"coverage.json")

def main(a):
    work=a.work.resolve();work.relative_to(d.ROOT)
    output=a.output.resolve();output.relative_to(d.ROOT)
    source={"format":"LAST4-FORCED-H8-BOOKS-V1","books":{}}
    pins={};count=0
    for ghost in d.GHOSTS:
        f=d.frame(ghost);books={}
        for index in f["parents"]:
            folder=work/f"ghost{ghost}"/f"parent{index}"
            if not (folder/"latest.json").is_file():
                raise RuntimeError(f"Missing forced book {ghost}/{index}")
            table,tokens=load_snapshot(folder,pins)
            x7,o7,children=d.reserve(ghost,index)
            assert table["format"]=="LAST4-FORCED-ORIGINAL-CANDIDATE-V1"
            assert table["candidate_only"] is True and table["complete_source"] is False
            assert table["ghost"]==ghost and table["parent_index"]==index
            assert table["base_x"]==sorted(x7) and table["before_o7"]==sorted(o7)
            assert table["children"]==list(children)
            rows=table["supports"]
            if len(tokens)!=111 or any(type(t) is not int or not 1<=t<=len(rows) for t in tokens):
                raise RuntimeError(f"Incomplete forced book {ghost}/{index}")
            entries={}
            for xp,token in zip(children,tokens):
                row=rows[token-1]
                assert isinstance(row,list) and len(row)==3
                oo,axis,masks=row
                assert isinstance(oo,list) and all(type(p) is int and p in d.BOARD for p in oo)
                o8=frozenset(oo);assert oo==sorted(o8) and len(o8)==8 and o7<o8
                assert d.flat([axis,masks])
                q,=o8-o7;assert q in d.BOARD-x7-o7-{xp}
                entries[str(xp)]=[q,[axis,list(masks)]]
            books[str(index)]={"reply":f["forced"][index],
                "node":{"x":sorted(x7),"o":sorted(o7),"book":entries,"unknown":[]}}
            count+=111
        assert len(books)==56
        source["books"][str(ghost)]=books
    assert count==12432
    for path,pin in pins.items():assert d.meta(d.ROOT/path)==pin
    output.mkdir(parents=True,exist_ok=True)
    d.atomic(output/"source.json",source,immutable=True)
    d.atomic(output/"assembly.json",{
        "format":"LAST4-FORCED-CANDIDATE-ASSEMBLY-V1","candidate_only":True,
        "complete_source":False,"parents":112,"flat_candidate_H8_leaves":12432,
        "source":d.meta(output/"source.json"),"inputs":pins,
        "required_next_step":"Independent verify.py replay of every actual flat leaf."},immutable=True)
    print(json.dumps({"candidate_only":True,"complete_source":False,
                      "parents":112,"leaves":12432,"source":d.meta(output/"source.json")}),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--work",type=Path,required=True)
    p.add_argument("--output",type=Path,required=True)
    main(p.parse_args())
