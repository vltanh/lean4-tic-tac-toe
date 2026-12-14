"""Exact physical fifth roots and the two finite seventh-move domains."""
if not __debug__:
    raise RuntimeError('This proof requires Python assertions.')

BOARD = frozenset(range(125))
K = frozenset({4, 33, 62, 91})
BEFORE = K | {60, 124}
BASES = {'star': frozenset({0, 1, 20, 24, 120}),
         'square': frozenset({0, 1, 20, 100, 120})}
EARLY_REPLY = {'star': 72, 'square': 112}
IDENTITY = tuple(range(125))
XY = tuple(25*(p//5 % 5) + 5*(p//25) + p % 5 for p in range(125))
MAPS = (IDENTITY, XY)
ROOTS = (BASES['star'], BASES['square'], frozenset(XY[p] for p in BASES['star']))
MAX_ROUND = 8


def image(points, mapping):
    return frozenset(mapping[p] for p in points)


def variables(label):
    return sorted(BOARD - BASES[label] - BEFORE)


def pairs(label):
    vv = variables(label)
    return [(vv[i], vv[j]) for j in range(1, len(vv)) for i in range(j)]


def root_choice(x):
    choices = [(label, motion) for label in BASES for motion in range(2)
               if image(BASES[label], MAPS[motion]) == x]
    assert choices
    return min(choices, key=lambda item: item[1])
