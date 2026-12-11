"""Normalize a complete candidate selector; this is not a proof gate."""
if not __debug__:
    raise RuntimeError("Assertions are required.")
import argparse
from array import array
import hashlib
import json
import os
from pathlib import Path
import sys
import tempfile
sys.dont_write_bytecode = True
if __package__:
    from . import source as s
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import source as s
d = s.d

def encoded(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"),
                       allow_nan=False)+"\n").encode()

def immutable(path, raw):
    if path.exists():
        assert path.read_bytes() == raw, ("Existing output differs", str(path))
        return
    with tempfile.NamedTemporaryFile(dir=path.parent, prefix=".take31-export-",
                                     delete=False) as out:
        temporary = Path(out.name)
        out.write(raw)
        out.flush()
        os.fsync(out.fileno())
    try:
        try:
            os.link(temporary, path)
        except FileExistsError:
            assert path.read_bytes() == raw
    finally:
        temporary.unlink(missing_ok=True)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--candidate", type=Path, required=True,
                        help="Immutable propagation snapshot with table, coverage and manifest.")
    parser.add_argument("--late", type=Path,
                        help="Exact map of every nonwinning zero to {reply,node}; flat111 books only.")
    args = parser.parse_args()
    folder = args.candidate.resolve()
    folder.relative_to(s.ROOT)
    assert folder != s.HERE
    manifest_path = folder/"manifest.json"
    manifest = s.read(manifest_path)
    assert manifest["format"] == "TAKE31-PROPAGATION-SNAPSHOT-V1"
    assert manifest["candidate_only"] is True and manifest["complete_source_claim"] is False
    assert isinstance(manifest["files"], dict)
    assert {"table.json", "table.coverage"} <= set(manifest["files"])
    pins = {str(manifest_path.relative_to(s.ROOT)): s.meta(manifest_path)}
    for name, pin in manifest["files"].items():
        assert isinstance(name, str) and Path(name).name == name and name not in ("", ".", "..")
        path = folder/name
        assert s.meta(path) == pin
        pins[str(path.relative_to(s.ROOT))] = pin
    data = s.read(folder/"table.json")
    assert data["format"] == "TAKE31-PROPAGATION-CANDIDATES-V1"
    assert data["candidate_only"] is True and data["complete_source_claim"] is False
    assert data["frame"] == d.frame() and data["required_nonwinning"] == d.REQUIRED
    assert isinstance(data["supports"], list)
    original = [s.normalize_row(row) for row in data["supports"]]
    assert original == data["supports"]
    tokens = s.binary(folder/"table.coverage")
    assert all(token <= len(original) for token in tokens)
    assert all(not tokens[i] for i in d.EXCLUDED)
    late = {}
    if args.late is not None:
        path = args.late.resolve()
        path.relative_to(s.ROOT)
        pins[str(path.relative_to(s.ROOT))] = s.meta(path)
        late = s.indexed(s.read(path))
    zeros = {i for i, token in enumerate(tokens) if not token and i not in d.EXCLUDED}
    assert set(late) == zeros, ("Unbound or extraneous late roots", len(zeros), len(late))
    for index, record in late.items():
        s.validate_late(index, record)
    used = sorted(set(tokens)-{0})
    remap = {old: new for new, old in enumerate(used, 1)}
    rows = [original[old-1] for old in used]
    normalized = array("I", (remap[token] if token else 0 for token in tokens))
    if sys.byteorder != "little":
        normalized.byteswap()
    assert sum(bool(t) for t in tokens)+len(late) == d.REQUIRED
    table = {
        "format": s.FORMAT, "base_x": sorted(s.BASE), "before_o6": sorted(s.BEFORE),
        "variables": list(d.VARIABLES), "degree": 3, "total": d.TOTAL,
        "required": d.REQUIRED, "excluded": sorted(d.EXCLUDED), "supports": rows}
    outputs = {
        "source.json": encoded(table),
        "source.coverage": normalized.tobytes(),
        "source_late.json": encoded({str(i): record for i, record in sorted(late.items())})}
    for name, pin in pins.items():
        assert s.meta(s.ROOT/name) == pin, ("Changed candidate input", name)
    for name, raw in outputs.items():
        immutable(s.HERE/name, raw)
    # Re-read the exact final schema. It still establishes no game result.
    loaded, checked_tokens, checked_late = s.load()
    assert loaded == table and checked_late == late
    assert len(checked_tokens) == d.TOTAL
    report = {
        "format": "BROAD-TAKE31-CANDIDATE-EXPORT-V1",
        "candidate_only": True, "complete_source_claim": False,
        "required_nonwinning_positions": d.REQUIRED,
        "candidate_direct_positions": sum(bool(t) for t in tokens),
        "candidate_complete_H8_books": len(late),
        "retained_originals": len(rows), "excluded_X_win_index": d.EXCLUDED_INDEX,
        "certificate_values_unchanged": True,
        "only_unused_rows_removed_and_positive_ids_remapped": True,
        "fresh_local_games_replayed": False, "fresh_every_position_matching": False,
        "inputs": pins, "outputs": {name: s.meta(s.HERE/name) for name in outputs}}
    for name, pin in pins.items():
        assert s.meta(s.ROOT/name) == pin
    immutable(s.HERE/"candidate_export.json", encoded(report))
    print(json.dumps(report, sort_keys=True), flush=True)

if __name__ == "__main__":
    main()
