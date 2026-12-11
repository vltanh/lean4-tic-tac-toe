"""Normalize one complete owned91 candidate table into a flat111-child book.

This is candidate assembly only. The independent guard gate supplies the proof.
"""
if not __debug__:raise RuntimeError("Assertions required")
from pathlib import Path
import argparse
if __package__:
    from . import source as s
else:
    import source as s
d=s.d

def run(ghost,snapshot,output):
    snapshot,output=Path(snapshot).resolve(),Path(output).resolve()
    snapshot.relative_to(d.ROOT);output.relative_to(d.ROOT)
    manifest=d.read(snapshot/"manifest.json")
    assert manifest["candidate_only"]is True and manifest["complete_source"]is False
    for name,pin in manifest["files"].items():
        path=(snapshot/name).resolve();path.relative_to(snapshot)
        assert d.meta(path)==pin
    table=d.read(snapshot/"table.json")
    coverage=d.read(snapshot/"coverage.json")
    assert table["candidate_only"]is True and table["complete_source"]is False
    assert table["frame"]=="owned91_"+str(ghost) and table["required"]==111
    x,o,variables=d.owned91(ghost)
    assert table["base_x"]==sorted(x) and table["before_o7"]==sorted(o)
    rows=table["supports"]
    assert len(coverage)==111 and all(type(t)is int and 1<=t<=len(rows)for t in coverage)
    entries={}
    for xp,token in zip(variables,coverage):
        raw,axis,masks=rows[token-1]
        final=s.pair.cells(raw)
        assert len(final)==8 and o<final and not final&(x|{xp})
        q,=final-o
        cert=[axis,list(masks)]
        assert s.pair.flat(cert)
        entries[str(xp)]=[q,cert]
    node={"x":sorted(x),"o":sorted(o),"book":entries,"unknown":[]}
    raw=d.encoded(node)
    if output.exists():assert output.read_bytes()==raw
    else:d.atomic(output,node,immutable=True)
    return {"candidate_only":True,"complete_source":False,"ghost":ghost,
            "flat_H8_children":111,"output":str(output.relative_to(d.ROOT)),
            "output_pin":d.meta(output)}

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--ghost",type=int,choices=(63,123),required=True)
    parser.add_argument("--snapshot",type=Path,required=True)
    parser.add_argument("--output",type=Path,required=True)
    a=parser.parse_args()
    print(d.encoded(run(a.ghost,a.snapshot,a.output)).decode(),end="")
