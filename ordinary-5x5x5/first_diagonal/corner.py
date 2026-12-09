"""Check the ordinary continuation to three independently verified O9 tables."""
from itertools import product
from math import comb
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent
BOARD = set(range(125))
S = {1, 31, 57, 83, 120, 124}
O7 = {0, 4, 5, 33, 62, 91, 122}
CHOICES = (24, 100, 104)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def lines():
    result = set()
    for d in product((-1, 0, 1), repeat=3):
        if not any(d) or next(v for v in d if v) != 1:
            continue
        for start in product(range(5), repeat=3):
            points = [tuple(start[k] + t * d[k] for k in range(3))
                      for t in range(5)]
            if all(0 <= v < 5 for p in points for v in p):
                result.add(frozenset(25*x + 5*y + z for x, y, z in points))
    require(len(result) == 109, "Incorrect line geometry")
    return result


def verify(table_directory):
    geometry = lines()
    require(not S & O7, "Overlapping fixed occupied sets")
    # X8 adds two arbitrary cells to S and X9 adds three. These bounds
    # establish that X8 has no four and X9 cannot win before O's reply.
    require(all(len(l & S) <= 1 for l in geometry if not l & O7),
            "The fixed X base is not independent on live lines")
    require(all(not l <= O7 for l in geometry), "Earlier O win")
    tables, counts, ranks = {}, {}, {}
    for i, reply in enumerate(CHOICES):
        name = f"collision9-122-5-{reply}"
        data = json.loads((Path(table_directory) / (name + '.json')).read_text())
        fixed_x = S | set(CHOICES[:i])
        fixed_o = O7 | {reply}
        degree = 3 - i
        variables = sorted(BOARD - fixed_x - fixed_o)
        require(data['base_x'] == sorted(fixed_x) and
                data['base_o'] == sorted(fixed_o) and
                data['degree'] == degree and data['variables'] == variables,
                "Incorrect final-table domain")
        total = comb(len(variables), degree)
        require(data['covered'] == data['total'] == total,
                "The referenced table is not complete")
        tables[reply] = (fixed_x, fixed_o, degree)
        ranks[reply] = {v: j for j, v in enumerate(variables)}
        counts[reply] = bytearray(total)
    histories = 0
    for p in sorted(BOARD - S - O7):
        x7 = S | {p}
        for q in sorted(BOARD - x7 - O7):
            x8 = x7 | {q}
            reply = next(c for c in CHOICES if c not in x8)
            fixed_x, fixed_o, degree = tables[reply]
            require(fixed_x <= x8 and not x8 & fixed_o,
                    "Invalid corner reply or unavailable pinned cell")
            for r in sorted(BOARD - x8 - fixed_o):
                x9 = x8 | {r}
                extra = sorted(x9 - fixed_x)
                require(len(extra) == degree, "Incorrect final X count")
                index = sum(comb(ranks[reply][v], j + 1)
                            for j, v in enumerate(extra))
                counts[reply][index] += 1
                histories += 1
    expected = (221815, 5995, 109)
    for i, reply in enumerate(CHOICES):
        multiplicity = 6 - 2*i
        require(len(counts[reply]) == expected[i] and
                all(n == multiplicity for n in counts[reply]),
                "Incomplete or incorrectly routed ordinary histories")
    require(histories == 112*111*109 == 1355088, "Incorrect history count")
    print("Verified corner routing: 1,355,088 ordered X7/X8/X9 histories; "
          "227,919 distinct positions in three complete O9 tables.")
    print("The fixed live-line bounds rule out an earlier X win. "
          "The three final tables require separate bulk verification.")


if __name__ == '__main__':
    raise SystemExit('Run verify.py to check the tables and ordinary composition together.')
