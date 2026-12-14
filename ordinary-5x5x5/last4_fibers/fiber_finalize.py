"""Normalize candidate selectors plus complete forced H9 books.

This assembly step proves no local game and issues no source receipt.
"""
if not __debug__:
    raise RuntimeError("Assertions required.")
import argparse
import json
from pathlib import Path
if __package__:
    from . import fiber_domains as d
    from . import fiber_source as s
else:
    import fiber_domains as d
    import fiber_source as s

def run(frame,snapshot,output,late_path=None):
    domain = d.frame(frame)
    snapshot,output = Path(snapshot).resolve(),Path(output).resolve()
    snapshot.relative_to(d.ROOT)
    output.relative_to(d.ROOT)
    manifest_path = snapshot/"manifest.json"
    manifest = d.read(manifest_path)
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    pins = {str(manifest_path.relative_to(d.ROOT)):d.meta(manifest_path)}
    for name,pin in manifest["files"].items():
        path = (snapshot/name).resolve()
        path.relative_to(snapshot)
        assert d.meta(path) == pin
        pins[str(path.relative_to(d.ROOT))] = pin
    assert {"table.json","coverage.json","progress.json"} <= set(manifest["files"])
    table,coverage = d.read(snapshot/"table.json"),d.read(snapshot/"coverage.json")
    assert table["format"] == "LAST4-FIBER-H8-ORIGINAL-CANDIDATES-V1"
    assert table["candidate_only"] is True and table["complete_source"] is False
    assert table["frame"] == frame and table["required"] == 6216
    assert table["base_x"] == sorted(domain["base"])
    assert table["before_o7"] == sorted(domain["before"])
    assert isinstance(coverage,list) and len(coverage) == 6216
    assert all(type(t) is int and 0 <= t <= len(table["supports"]) for t in coverage)
    missing = {i for i,t in enumerate(coverage) if not t}
    assert missing <= set(domain["forced"]), "Quiet H8 selectors remain unresolved."
    late = {}
    if late_path is not None:
        late_path = Path(late_path).resolve()
        late_path.relative_to(d.ROOT)
        payload = d.read(late_path)
        assert set(payload) == {"format","frame","late"}
        assert payload["format"] == "LAST4-FIBER-H9-LATE-CANDIDATES-V1"
        assert payload["frame"] == frame
        late = s.indexed(payload["late"])
        pins[str(late_path.relative_to(d.ROOT))] = d.meta(late_path)
    assert set(late) == missing, "Every raw zero needs exactly one complete H9 book."
    rows,lookup,remap = [],{},{}
    for token in sorted(set(coverage)-{0}):
        row = table["supports"][token-1]
        key = d.encoded(row)
        if key not in lookup:
            rows.append(row)
            lookup[key] = len(rows)
        remap[token] = lookup[key]
    source = {"format":s.SOURCE_FORMAT,"candidate_only":True,"frame":frame,
              "base_x6":sorted(domain["base"]),"before_o7":sorted(domain["before"]),
              "variables":list(domain["variables"]),"supports":rows,
              "coverage":[remap[t] if t else 0 for t in coverage],
              "late":{str(i):late[i] for i in sorted(late)}}
    output.mkdir(parents=True,exist_ok=True)
    for name in ("source.json","assembly.json","verified.json"):
        assert not (output/name).exists()
        assert str((output/name).relative_to(d.ROOT)) not in pins
    d.atomic(output/"source.json",source,immutable=True)
    raw = s._RawFamily(frame,output)
    assert len(raw.rows) == len(rows) and set(raw.late) == missing
    assert all(d.meta(d.ROOT/name) == pin for name,pin in pins.items())
    assembly = {"format":"LAST4-FIBER-MIXED-ASSEMBLY-V2","candidate_only":True,
                "complete_source":False,"frame":frame,"H8_roots":6216,
                "H8_flat_candidates":6216-len(late),"H9_book_candidates":len(late),
                "H9_flat_candidates":109*len(late),"retained_originals":len(rows),
                "source":d.meta(output/"source.json"),"candidate_inputs":pins,
                "final_source_replay_required":True}
    d.atomic(output/"assembly.json",assembly,immutable=True)
    return assembly

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--frame",choices=sorted(d.FRAMES),required=True)
    parser.add_argument("--snapshot",type=Path,required=True)
    parser.add_argument("--late",type=Path)
    parser.add_argument("--output",type=Path)
    args = parser.parse_args()
    print(json.dumps(run(args.frame,args.snapshot,args.output or s.folder(args.frame),args.late),
                     sort_keys=True),flush=True)

