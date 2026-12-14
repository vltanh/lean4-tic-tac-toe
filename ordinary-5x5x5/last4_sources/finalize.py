"""Normalize complete quiet selectors and all 56 forced books; does not prove them."""
if not __debug__:
    raise RuntimeError("Assertions required.")
from array import array
import argparse
import hashlib
import json
import os
from pathlib import Path
import sys
import tempfile
if __package__:
    from . import source as s
else:
    sys.path.insert(0,str(Path(__file__).resolve().parent))
    import source as s

def encoded(value):
    return (json.dumps(value,sort_keys=True,indent=2,allow_nan=False)+"\n").encode()

def install(path,raw):
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.exists():
        assert path.read_bytes() == raw,("Existing artifact differs; left unchanged.",str(path))
        return
    with tempfile.NamedTemporaryFile(dir=path.parent,prefix=".source-export-",delete=False) as out:
        temporary = Path(out.name)
        out.write(raw)
        out.flush()
        os.fsync(out.fileno())
    try:
        try:
            os.link(temporary,path)
        except FileExistsError:
            assert path.read_bytes() == raw
    finally:
        temporary.unlink(missing_ok=True)

def run(ghost,snapshot,books):
    f = s.d.Frame(ghost)
    snapshot,books = Path(snapshot).resolve(),Path(books).resolve()
    manifest = s.read(snapshot/"manifest.json")
    assert manifest["candidate_only"] is True and manifest["complete_source"] is False
    assert {"table.json","table.coverage"} <= set(manifest["files"])
    for name,pin in manifest["files"].items():
        assert Path(name).name == name and name not in (".","..")
        assert s.meta(snapshot/name) == pin,("Changed candidate snapshot",name)
    raw = s.read(snapshot/"table.json")
    assert raw["format"] == "LAST4-QUIET-CANDIDATE-ORIGINALS-V1"
    assert raw["candidate_only"] is True and raw["complete_source"] is False
    assert raw["ghost"] == ghost and raw["degree"] == 3
    assert raw["base_x"] == sorted(f.base) and raw["before_o6"] == sorted(f.before)
    assert isinstance(raw["supports"],list) and len(raw["supports"]) <= 200000
    rows = [s.normalize_row(f,row) for row in raw["supports"]]
    assert rows == raw["supports"]
    tokens = s.binary(snapshot/"table.coverage")
    assert all(token <= len(rows) for token in tokens)
    flags = f.classify()
    missing = [i for i,t in enumerate(tokens) if not t]
    expected = [i for i,t in enumerate(flags) if t == 2]
    assert missing == expected and len(missing) == s.d.FORCED,(
        "Quiet discovery is incomplete",sum(not t and flags[i]==0 for i,t in enumerate(tokens)))
    assert all(flags[i] == 0 for i,t in enumerate(tokens) if t)
    used = sorted(set(tokens)-{0})
    remap = {old:new for new,old in enumerate(used,1)}
    selected = [rows[i-1] for i in used]
    selectors = array("I",(remap.get(t,0) for t in tokens))
    assert selectors.itemsize == 4 and len(selectors) == s.d.TOTAL
    book_data = s.read(books)
    assert book_data["format"] == "LAST4-FORCED-H8-BOOKS-V1"
    assert isinstance(book_data["books"],dict) and str(ghost) in book_data["books"]
    late = s.indexed(book_data["books"][str(ghost)])
    assert set(late) == set(expected) and len(late) == s.d.FORCED
    for index,record in late.items():
        s.validate_late(f,index,record)
    data = {"format":s.FORMAT,"ghost":ghost,"base_x":sorted(f.base),
            "before_o6":sorted(f.before),"variables":list(f.variables),
            "degree":3,"total":s.d.TOTAL,"supports":selected}
    if sys.byteorder != "little":
        selectors.byteswap()
    artifacts = {"source.json":encoded(data),
                 "source.coverage":selectors.tobytes(),
                 "source_late.json":encoded({str(i):late[i] for i in sorted(late)})}
    output = s.folder(ghost)
    for name,content in artifacts.items():
        install(output/name,content)
    provenance = {
        "format":"LAST4-PRIMARY-NORMALIZED-EXPORT-V1","ghost":ghost,
        "complete_source":False,"candidate_only":True,
        "quiet_positions":s.d.QUIET,"forced_books":s.d.FORCED,
        "retained_originals":len(selected),
        "snapshot_manifest":s.meta(snapshot/"manifest.json"),
        "forced_book_input":s.meta(books),
        "files":{name:{"bytes":len(content),"sha256":hashlib.sha256(content).hexdigest()}
                 for name,content in artifacts.items()},
        "note":"Only the separate complete verifier can produce verified.json."}
    install(output/"export.json",encoded(provenance))
    s.load(ghost)
    return provenance

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost",type=int,choices=(41,83),required=True)
    parser.add_argument("--quiet",type=Path,required=True)
    parser.add_argument("--books",type=Path,required=True)
    a = parser.parse_args()
    print(json.dumps(run(a.ghost,a.quiet,a.books),sort_keys=True),flush=True)
