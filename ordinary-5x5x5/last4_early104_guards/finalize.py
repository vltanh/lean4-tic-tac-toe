"""Normalize an owned91 table plus optional exact finite pure-book trees.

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

def run(ghost,snapshot,output,late_path=None):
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
    assert len(coverage)==111 and all(type(t)is int and 0<=t<=len(rows)for t in coverage)
    missing={xp for xp,token in zip(variables,coverage)if not token}
    late={}
    if late_path is not None:
        payload=d.read(Path(late_path).resolve())
        assert set(payload)=={"x","o","book","unknown"}
        assert payload["x"]==sorted(x)and payload["o"]==sorted(o)and payload["unknown"]==[]
        late=s.pair.indexed(payload["book"])
    assert set(late)==missing,"Every zero needs one exact finite book."
    entries={}
    for xp,token in zip(variables,coverage):
        if not token:
            q,child=late[xp]
            assert type(q)is int and q in d.BOARD-x-o-{xp}
            catalog=s.pair.NodeCatalog()
            catalog.register(child,x|{xp},o|{q})
            entries[str(xp)]=[q,child]
            continue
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
    catalog=s.pair.NodeCatalog()
    depth=catalog.register(node,x,o)
    s.pair.validate_tree_counts(catalog.node_counts,catalog.terminal_counts,7,1)
    return {"candidate_only":True,"complete_source":False,"ghost":ghost,
            "finite_nodes_by_round":s.pair.count_map(catalog.node_counts),
            "pure_terminals_by_round":s.pair.count_map(catalog.terminal_counts),
            "remaining":depth,"output":str(output.relative_to(d.ROOT)),
            "output_pin":d.meta(output)}


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--ghost",type=int,choices=(63,123),required=True)
    parser.add_argument("--snapshot",type=Path,required=True)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--late",type=Path)
    a=parser.parse_args()
    print(d.encoded(run(a.ghost,a.snapshot,a.output,a.late)).decode(),end="")
