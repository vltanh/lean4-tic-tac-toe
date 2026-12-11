"""Fresh isolated owned91 flat-book replay; no whole guard claim."""
if not __debug__:
    raise RuntimeError("Assertions required.")
import argparse
import hashlib
import json
from pathlib import Path
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE = ROOT/"ordinary-5x5x5"
sys.path[:0] = [str(CASE), str(CASE/"strategy_extensions")]
from early81_guard import proof


def meta(path):
    raw = Path(path).read_bytes()
    return {"bytes":len(raw), "sha256":hashlib.sha256(raw).hexdigest()}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--ghost", type=int, choices=(63,123), required=True)
    parser.add_argument("--book", type=Path, required=True)
    parser.add_argument("--report", type=Path, required=True)
    args = parser.parse_args()
    paths = [Path(__file__).resolve(), args.book.resolve(), CASE/"early81_guard/proof.py"]
    paths += [CASE/name for name in proof.SHARED]
    for path in tuple(paths):
        for parent in path.parents:
            if parent == ROOT:
                break
            init = parent/"__init__.py"
            if init.is_file():
                paths.append(init)
    pins = {str(p.relative_to(ROOT)):meta(p) for p in sorted(set(paths))}
    assert args.report.resolve() not in set(paths)
    node = json.loads(args.book.read_text(), object_pairs_hook=proof.v.unique_object)
    x = frozenset((0,1,4,91,100,104,args.ghost))
    o = frozenset((3,20,31,33,62,93,186-args.ghost))
    board = frozenset(range(125))
    assert set(node) == {"x","o","book","unknown"}
    assert node["x"] == sorted(x) and node["o"] == sorted(o) and node["unknown"] == []
    assert not x&o and len(x) == len(o) == 7 and not proof.v.won(set(x))
    assert set(node["book"]) == {str(p) for p in board-x-o}
    assert len(node["book"]) == 111
    started = time.monotonic()
    digest = hashlib.sha256()
    with proof.source_runtime():
        for xp in sorted(board-x-o):
            q,cert = node["book"][str(xp)]
            assert type(q) is int and q in board-x-o-{xp}
            assert isinstance(cert,list) and len(cert) == 2
            assert type(cert[0]) is int and cert[0] in (0,1,2)
            assert isinstance(cert[1],list) and len(cert[1]) == 5
            xx,oo = x|{xp},o|{q}
            assert not proof.v.won(set(xx))
            proof.v.check_cert(set(xx),set(oo),cert)
            digest.update(json.dumps([xp,q,cert],separators=(",",":")).encode())
    assert {name:meta(ROOT/name) for name in pins} == pins
    result = {"format":"EARLY104-OWNED91-FLAT-BOOK-VERIFIED-V1",
              "complete_flat_book":True,"complete_guard":False,"ghost":args.ghost,
              "x7":sorted(x),"o7":sorted(o),"actual_X8_replies":111,
              "fresh_public_certificate_checks":111,"all_children_permanently_pure":True,
              "no_virtual_O_win_shortcuts":True,"discovery_modules_imported":False,
              "lean_kernel_checked":False,"binding_sha256":digest.hexdigest(),
              "proof_inputs":pins}
    raw = (json.dumps(result,sort_keys=True,indent=2)+"\n").encode()
    args.report.parent.mkdir(parents=True,exist_ok=True)
    if args.report.exists():
        assert args.report.read_bytes() == raw
    else:
        args.report.write_bytes(raw)
    print(json.dumps({"ghost":args.ghost,"complete_flat_book":True,"complete_guard":False,
                      "receipt_sha256":hashlib.sha256(raw).hexdigest(),
                      "seconds":time.monotonic()-started}),flush=True)


if __name__ == "__main__":
    main()
