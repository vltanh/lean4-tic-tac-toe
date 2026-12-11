"""Restore only pinned candidate data; never a source-completeness receipt."""
import argparse, base64, gzip, hashlib, json, os, re
from pathlib import Path

def unique(pairs):
    out = {}
    for key, value in pairs:
        if key in out:
            raise ValueError("Duplicate JSON key")
        out[key] = value
    return out

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--bundle", type=Path, required=True)
    parser.add_argument("--sha256", required=True)
    parser.add_argument("--root", type=Path, required=True)
    parser.add_argument("--groups-json", default=None,
                        help="Select owned run002 groups from a small-source checkpoint")
    args = parser.parse_args()
    repo = next(p for p in Path(__file__).resolve().parents
                if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
    dest = args.root.resolve()
    relative = dest.relative_to(repo).as_posix()
    if relative not in ("exploration/recovered_broad/take31",
                        "exploration/recovered_opening_global/small_h8"):
        raise ValueError("Unexpected candidate destination")
    groups = None
    if args.groups_json is not None:
        supplied = json.loads(args.groups_json)
        if (relative != "exploration/recovered_opening_global/small_h8"
                or not isinstance(supplied, list) or not supplied
                or any(type(q) is not int or not 0 <= q < 125 for q in supplied)
                or len(supplied) != len(set(supplied))):
            raise ValueError("Invalid small-source group selection")
        groups = set(supplied)
    raw = args.bundle.read_bytes()
    if hashlib.sha256(raw).hexdigest() != args.sha256:
        raise ValueError("Candidate bundle hash mismatch")
    with gzip.open(args.bundle, "rb") as stream:
        decoded = stream.read((64 << 20)+1)
    if len(decoded) > 64 << 20:
        raise ValueError("Candidate bundle too large")
    data = json.loads(decoded, object_pairs_hook=unique)
    if data.get("candidate_only") is not True or data.get("complete_source", data.get("complete_source_claim")) is not False:
        raise ValueError("Candidate-only scope required")
    rows = data["files"]
    if not isinstance(rows, dict) or len(rows) > 1024:
        raise ValueError("Candidate file limit")
    prepared = []
    total = 0
    for name, encoded in sorted(rows.items()):
        owner = re.match(r"^(?:run002/q(\d{3})/|verified003/q(\d{3})\.json$)", name)
        if groups is not None and owner and int(next(x for x in owner.groups() if x is not None)) not in groups:
            continue
        rel = Path(name)
        if rel.is_absolute() or ".." in rel.parts or any(p.startswith(".") for p in rel.parts):
            raise ValueError("Unsafe candidate path")
        path = (dest/rel).resolve()
        path.relative_to(dest)
        if path.suffix not in (".json", ".jsonl", ".coverage", ".bin"):
            raise ValueError("Candidate data files only")
        body = base64.b64decode(encoded, validate=True)
        total += len(body)
        if len(body) > 16 << 20 or total > 48 << 20:
            raise ValueError("Candidate byte limit")
        if path.exists() and path.read_bytes() != body and path.name not in (
                "latest.json", "inputs.json", "positive.jsonl", "attempts.jsonl", "last_run.json"):
            raise ValueError("Immutable candidate changed: "+name)
        prepared.append((path, body))
    for path, body in prepared:
        path.parent.mkdir(parents=True, exist_ok=True)
        temporary = path.with_name(path.name+".restore-tmp")
        with temporary.open("wb") as stream:
            stream.write(body)
            stream.flush()
            os.fsync(stream.fileno())
        temporary.replace(path)
    print(json.dumps({"candidate_only": True, "complete_source": False,
                      "restored_files": len(prepared), "bytes": total,
                      "bundle_sha256": args.sha256}, sort_keys=True))

if __name__ == "__main__":
    main()
