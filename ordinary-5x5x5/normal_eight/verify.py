"""Check the stated universal eighth-round family with the independent verifier."""
import gzip
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from bulk_verify.verify import verify
from three_round.verify import LINES


def main():
    assert __debug__, "Run Python with assertions enabled"
    path = HERE / "table.json.gz"
    with gzip.open(path, "rt") as source:
        data = json.load(source)
    x, o = {1, 57, 93, 120}, {0, 4, 31, 33, 62, 91, 124}
    assert data["base_x"] == sorted(x) and data["base_o"] == sorted(o)
    assert data["degree"] == 4 and data["total"] == 6672876
    assert len(data["supports"]) == 39966
    live = [set(line) for line in LINES if not set(line) & o]
    assert all(len(line & x) <= 1 for line in live)
    winning_extras = {frozenset(line - x) for line in live if len(line - x) == 4}
    assert len(winning_extras) == 12
    verify(path)
    print("Verified the stated eighth-round family: 6,672,864 defenses and 12 X-win exclusions.")


if __name__ == "__main__":
    main()
