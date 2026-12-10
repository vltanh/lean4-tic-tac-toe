"""Verify the ten incidences needed by the separated-star guard."""
from pathlib import Path
from itertools import combinations
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from four_round.verify import LINES

O={0,4,31,33,62,91,124}
B={1,93,120}
expected={
    (1,6,11,16,21),(1,26,51,76,101),
    (78,83,88,93,98),(75,81,87,93,99),(18,43,68,93,118),(15,41,67,93,119),
    (104,108,112,116,120),(100,105,110,115,120),(24,48,72,96,120),(20,45,70,95,120),
}
live=[set(l) for l in LINES if not set(l)&O]
stars=[l for l in live if l&B]
assert {tuple(sorted(l)) for l in stars}==expected
assert all(len(l&B)<=1 for l in live)
assert all(not (a&b)-B for a,b in combinations(stars,2))
assert all(len(a&b)<=1 for a,b in combinations(live,2))
print('Verified ten separated live base lines; the guard covers every five-mark extension.')
