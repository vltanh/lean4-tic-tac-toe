"""Independent replay of all 32 endpoint early-four ordinary roots.

Uses only Python's standard library and the public exact handoff checker.
The optional expanded output is a dictionary of ordinary response books.
"""
from argparse import ArgumentParser
from pathlib import Path
import gzip
import json
import sys

HERE = Path(__file__).resolve().parent
PUBLIC = next(path for path in (HERE.parent, HERE.parents[1] / "ordinary-5x5x5") if (path / "three_round/verify.py").is_file())
sys.path.insert(0, str(PUBLIC))
import three_round.verify as v
from bulk_verify.verify import unique_object, reject_constant

BASE_X = {1, 4, 57}
BASE_O = {0, 33, 62, 91, 124}


def domain():
    roots = {}
    lines = []
    for raw in v.LINES:
        line = set(raw)
        if line & (BASE_O | {31}) or len(line & BASE_X) != 1:
            continue
        lines.append(line)
        for q in line - BASE_X:
            triple = line - BASE_X - {q}
            x, o = BASE_X | triple, BASE_O | {q}
            assert len(triple) == 3 and len(x) == len(o) == 6
            assert not (x | o) & {31, 93}
            assert not x & o and not v.won(x) and not v.won(o)
            threats = set().union(*(set(t) - x for t in v.LINES
                                    if not BASE_O.intersection(t) and len(x.intersection(t)) == 4))
            assert threats == {q}
            name = "_".join(map(str, sorted(triple)))
            assert name not in roots
            roots[name] = (triple, q, x, o)
    assert len(lines) == 8 and len(roots) == 32
    return roots


def verify(path, write_books=None):
    with gzip.open(path, "rt") as incoming:
        archive = json.load(incoming, object_pairs_hook=unique_object, parse_constant=reject_constant)
    assert isinstance(archive, dict) and set(archive) == {"format", "manifest", "nodes"}
    assert archive["format"] == "fivecube-endpoint-early-v1"
    manifest, nodes = archive["manifest"], archive["nodes"]
    expected = domain()
    expected_files = {"endpoint_early_" + name + "_" + label + ".json" for name in expected for label in ("normal", "swapped")}
    assert isinstance(nodes, dict) and set(nodes) == expected_files
    assert isinstance(manifest, dict) and set(manifest) == set(expected)
    expanded = {}
    x7_count = x8_count = immediate_wins = handoffs = 0
    for name in sorted(expected):
        triple, forced, x6, o6 = expected[name]
        row = manifest[name]
        assert set(row) == {"triple", "forced_reply", "normal", "swapped", "complete"}
        assert row["triple"] == sorted(triple)
        assert type(row["forced_reply"]) is int and row["forced_reply"] == forced
        assert row["complete"] is True
        frontiers = {}
        for label, extra_x, extra_o in (("normal", 93, 31), ("swapped", 31, 93)):
            filename = "endpoint_early_" + name + "_" + label + ".json"
            assert row[label] == filename
            node = nodes[filename]
            assert node.get("unknown", []) == []
            v.verify_node(node, (x6 | {extra_x}, o6 | {extra_o}))
            frontiers[label] = node
        normal, swapped = frontiers["normal"], frontiers["swapped"]
        root = {"x": sorted(x6), "o": sorted(o6), "book": {}, "unknown": []}
        for a in sorted(v.BOARD - x6 - o6):
            x7_count += 1
            x7 = x6 | {a}
            assert not v.won(x7)
            if a in {31, 93}:
                q7 = 93 if a == 31 else 31
                node = swapped if a == 31 else normal
                assert q7 in v.BOARD - x7 - o6
                assert set(node["x"]) == x7 and set(node["o"]) == o6 | {q7}
                root["book"][str(a)] = [q7, node]
                x8_count += 111
                handoffs += 111
                continue
            q7, o7 = 31, o6 | {31}
            assert q7 in v.BOARD - x7 - o6 and not v.won(o7)
            child = {"x": sorted(x7), "o": sorted(o7), "book": {}, "unknown": []}
            for b in sorted(v.BOARD - x7 - o7):
                x8_count += 1
                x8 = x7 | {b}
                assert not v.won(x8), (name, a, b, "X wins before O responds")
                if b != 93:
                    assert 93 in v.BOARD - x8 - o7 and v.won(o7 | {93})
                    child["book"][str(b)] = [93, "OWIN"]
                    immediate_wins += 1
                else:
                    # The already replayed normal frontier's a-branch is
                    # exactly this state, with X7 and X8 in the other order.
                    assert x8 == set(normal["x"]) | {a}
                    assert o7 == set(normal["o"])
                    child["book"][str(b)] = normal["book"][str(a)]
                    handoffs += 1
            assert len(child["book"]) == 111
            root["book"][str(a)] = [q7, child]
        assert len(root["book"]) == 113
        expanded[",".join(map(str, sorted(x6)))] = root
        print("Verified endpoint early-four root", name, "forced O6", forced, flush=True)
    assert x7_count == 32 * 113 and x8_count == 32 * 113 * 111
    assert len(expanded) == 32
    assert v.max_round <= 8
    assert immediate_wins + handoffs == x8_count
    if write_books is not None:
        tmp = write_books.with_suffix(".tmp")
        tmp.write_text(json.dumps(expanded, separators=(",", ":")))
        tmp.replace(write_books)
        # Independently traverse the expanded ordinary representation too;
        # this checks that serialization did not omit a controller branch.
        replay = v.load_json(write_books)
        assert set(replay) == set(expanded)
        for key, node in replay.items():
            before = expanded[key]
            v.verify_node(node, (set(before["x"]), set(before["o"])))
        assert v.max_round <= 8
    print("Independently verified all32 endpoint early-four roots:",
          x7_count, "X7 choices,", x8_count, "X7/X8 continuations,",
          immediate_wins, "immediate O wins and", handoffs,
          "certified continuation entries; maximum round8.", flush=True)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions required")
    p = ArgumentParser()
    p.add_argument("path", type=Path, nargs="?", default=HERE / "early.json.gz")
    p.add_argument("--write-books", type=Path)
    a = p.parse_args()
    verify(a.path, a.write_books)
