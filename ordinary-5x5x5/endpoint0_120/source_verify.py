"""Fresh local-game, full matching, and literal-book replay from original data."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from array import array
from itertools import combinations
from pathlib import Path
import subprocess
import sys
import tempfile
from time import monotonic

from . import proof, domains as d


def read_tokens(raw, total, rows):
    assert len(raw) == 4 * total
    tokens = array("I")
    tokens.frombytes(raw)
    if sys.byteorder != "little":
        tokens.byteswap()
    assert all(t in (0, d.WIN) or 1 <= t <= rows for t in tokens)
    return tokens


def pure_book(book, x, o, maximum):
    assert set(book) == {"x", "o", "book", "unknown"} and book["unknown"] == []
    assert book["x"] == sorted(x) and book["o"] == sorted(o)
    assert len(x) == len(o) == maximum - 1 and not x & o
    entries = proof.v.indexed_book(book["book"])
    assert set(entries) == d.BOARD - x - o
    for xp, entry in entries.items():
        assert isinstance(entry, list) and len(entry) == 2
        q, certificate = entry
        assert type(q) is int and q in d.BOARD - x - o - {xp}
        assert isinstance(certificate, list) and len(certificate) == 2
        assert type(certificate[0]) is int and certificate[0] in (0, 1, 2)
        assert isinstance(certificate[1], list) and len(certificate[1]) == 5
        assert not d.won(x | {xp})
    proof.v.cache.clear(); proof.v.verified_nodes.clear(); proof.v.max_round = 0
    proof.v.verify_node(book, (set(x), set(o)))
    assert proof.v.max_round == maximum
    return len(entries)


def verify_sources(data):
    begun = monotonic()
    reports = {}
    with proof.bounded_runtime(), tempfile.TemporaryDirectory(prefix="endpoint-zero-source-") as name:
        temp = Path(name)
        executable = temp / "check"
        subprocess.run(["c++", "-O3", "-std=c++20", "-DFIVECUBE_BULK_ALLOW_DEFERRED",
                        str(proof.CASE / "bulk_verify/check.cpp"), "-o", str(executable)], check=True)
        for name in ("main43", "main81", "early100"):
            base, before, degree, variables, total = d.source_configuration(name)
            table = data.table(name)
            assert set(table) == {"base_x", "base_o", "degree", "variables", "supports", "total"}
            assert table["base_x"] == sorted(base) and table["base_o"] == sorted(before)
            assert type(table["degree"]) is int and table["degree"] == degree
            assert table["variables"] == list(variables) and table["total"] == total
            tokens = read_tokens(data.coverage(name), total, len(table["supports"]))
            rank = {p: i for i, p in enumerate(variables)}
            needed = {frozenset(line - base) for line in d.LINES
                      if not line & before and len(line - base) <= degree}
            assert needed == (set() if name == "early100" else {frozenset({30, 60, 90})})
            winning = {d.index_of(extra, rank) for extra in needed}
            assert {i for i, t in enumerate(tokens) if t == d.WIN} == winning
            missing = {i for i, t in enumerate(tokens) if not t}
            books = data.books(name)
            if name == "early100":
                forced = {i for i in range(total) if d.holes(base | d.decode(i, variables, degree), before)}
                assert len(forced) == 12 and set(books) == forced and missing <= forced
            else:
                assert set(books) == missing
            children = 0
            for i, book in sorted(books.items()):
                assert type(i) is int and 0 <= i < total and i not in winning
                x = base | d.decode(i, variables, degree)
                assert d.index_of(x - base, rank) == i
                h, = d.holes(x, before)
                assert h in d.BOARD - x - before and not d.won(x)
                children += pure_book(book, x, before | {h}, len(before) + 2)
            source_path = data.path(data.manifest["sources"][name]["table"])
            checked, checked_total = proof.bulk.load_table(source_path)
            assert checked == table and checked_total == total
            temporary = array("I", tokens)
            for i in missing:
                assert i in books
                temporary[i] = d.DEFERRED
            if sys.byteorder != "little":
                temporary.byteswap()
            proof.bulk.write_normalized(checked, temp / "table.txt")
            (temp / "coverage.bin").write_bytes(temporary.tobytes())
            subprocess.run([str(executable), str(temp / "table.txt"),
                            str(temp / "coverage.bin"), "--audit-hall"], check=True)
            reports[name] = {"total": total, "winning_exclusions": len(winning),
                             "direct_positions": total - len(winning) - len(missing),
                             "deferred_positions": len(missing), "complete_books": len(books),
                             "actual_later_replies": children, "original_allocations": len(table["supports"]),
                             "fresh_local_games": True, "hall_matching_agreement": True,
                             "fresh_position_matchings": total - len(winning) - len(missing)}
        inner = data.literal("both_inner")
        inner_children = pure_book(inner, d.BASE | d.PAIR, d.BEFORE, 7)
        assert inner_children == 113
        owned = data.literal("owned_collisions")
        assert owned["complete"] is True and owned["maximum_round"] == 8
        expected = {frozenset(d.BASE | d.PAIR | set(pair)) for pair in combinations((30, 60, 90), 2)}
        assert len(owned["positions"]) == 3
        assert {frozenset(row["x"]) for row in owned["positions"]} == expected
        for row in owned["positions"]:
            x, before, o = map(frozenset, (row["x"], row["before"], row["o"]))
            h, = {30, 60, 90} - x
            assert before == d.BEFORE | {h} and o == before | {row["reply"]}
            assert row["reply"] in d.BOARD - x - before
            proof.v.check_cert(set(x), set(o), row["certificate"])
        collision = data.literal("collision")
        cx, co = d.BASE | {100, 104}, d.O5 | {124}
        assert set(collision) == {"x", "o", "book", "unknown"}
        assert collision["x"] == sorted(cx) and collision["o"] == sorted(co)
        assert collision["unknown"] == []
        assert set(map(int, collision["book"])) == d.BOARD - cx - co
        assert len(collision["book"]) == 113
        proof.v.cache.clear(); proof.v.verified_nodes.clear()
        proof.v.nodes = proof.v.terminals = proof.v.max_round = 0
        proof.v.verify_node(collision, (set(cx), set(co)))
        assert proof.v.max_round <= 9
        reports["collision"] = {"x7_replies": 113, "maximum_round": proof.v.max_round,
                                "visited_book_nodes": proof.v.nodes, "terminal_certificates_or_wins": proof.v.terminals}
    result = {"complete": True, "sources": reports, "both_inner_h7_replies": inner_children,
              "owned_endpoint_h8_collisions": 3, "seconds": round(monotonic() - begun, 3)}
    print("VERIFIED ALL ORIGINAL SOURCE INPUTS", result, flush=True)
    return result
