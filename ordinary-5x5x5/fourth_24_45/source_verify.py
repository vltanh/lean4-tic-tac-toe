"""Rebuild every local game and every main-position matching independently."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

from array import array
from pathlib import Path
import subprocess
import sys
import tempfile
from fourth_24_45 import data, domains as d
from three_round import verify as v
from bulk_verify import verify as bulk


def verify(proof):
    assert isinstance(proof, data.Proof)
    assert set(d.LINES) == set(map(frozenset, v.LINES))
    results = {}
    with tempfile.TemporaryDirectory(prefix="fourth-2445-") as name:
        directory = Path(name)
        proof.extract(directory)
        executable = directory / "check"
        subprocess.run(["c++", "-O3", "-std=c++20", "-DFIVECUBE_BULK_ALLOW_DEFERRED",
                        str(data.CASE / "bulk_verify/check.cpp"), "-o", str(executable)], check=True)
        for ghost in sorted(data.LATE):
            folder = directory / f"main{ghost}"
            base, before = d.X4 | {ghost}, d.D | (d.PAIR - {ghost})
            variables = tuple(sorted(d.BOARD - base - before))
            pairs = [(variables[i], variables[j]) for j in range(1, len(variables)) for i in range(j)]
            fours = {}
            for index, pair in enumerate(pairs):
                x = base | set(pair)
                assert not d.won(x) and not d.forks(x, before)
                holes = d.holes(x, before)
                assert len(holes) <= 1
                if holes:
                    fours[index] = next(iter(holes))
            assert len(pairs) == 6441 and len(fours) == 6
            children = 0
            for index, h in data.LATE[ghost].items():
                assert fours[index] == h
                x7, o7 = base | set(pairs[index]), before | {h}
                book = proof.records[f"main{ghost}/late_{index}.json"]
                data.flat_book(book, x7, o7)
                assert len(book["book"]) == 111
                for p in d.BOARD - x7 - o7:
                    assert not d.won(x7 | {p})
                v.cache.clear(); v.verified_nodes.clear(); v.max_round = 0
                v.verify_node(book, (set(x7), set(o7)))
                assert v.max_round == 8
                children += len(book["book"])
            checked, total = bulk.load_table(folder / "source.json")
            assert total == 6441 and children == 333
            tokens = array("I", proof.tokens[ghost])
            # These are the only deferred indices, already bound above to
            # complete actual books. The original supplied bitmap is untouched.
            for index in data.LATE[ghost]:
                assert tokens[index] == 0
                tokens[index] = 0xfffffffe
            if sys.byteorder != "little":
                tokens.byteswap()
            bulk.write_normalized(checked, directory / "table.txt")
            (directory / "coverage.bin").write_bytes(tokens.tobytes())
            subprocess.run([str(executable), str(directory / "table.txt"),
                            str(directory / "coverage.bin"), "--audit-hall"], check=True)
            results[str(ghost)] = {"positions": 6441, "direct": 6438,
                                   "original_allocations": len(checked["supports"]),
                                   "late_books": 3, "actual_H8_responses": children,
                                   "winning_exclusions": 0, "current_fours": 6,
                                   "quiet_forks": 0, "maximum_round": 8,
                                   "fresh_local_games": True, "fresh_position_matchings": 6438,
                                   "hall_matching_agreement": True}
    return results
