"""Find an actual O8 reply from the complete original-mask family.

The complete theorem is checked by verify.py. Each lookup independently
checks its returned local games and crossing matching at the actual position.
"""
from array import array
from pathlib import Path
import struct
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from normal_universal.proof import (
    B, BOARD, HERE, MAGIC, O, RECORD, prepare_pool, require, v,
)


class NormalFamily:
    def __init__(self, pool=None):
        require(__debug__, 'Run Python with assertions enabled')
        if pool is None:
            with tempfile.TemporaryDirectory(prefix='five-cube-degree5-lookup-') as directory:
                path = Path(directory) / 'supports.bin'
                # This reconstructs candidates only. A candidate is accepted
                # below only after a fresh actual-position certificate check.
                prepare_pool(HERE / 'repairs.json.gz', path, validate=False)
                raw = path.read_bytes()
        else:
            raw = Path(pool).read_bytes()
        require(len(raw) >= 16 and raw[:8] == MAGIC, 'Invalid support pool')
        self.count, = struct.unpack('<Q', raw[8:16])
        require(0 < self.count <= 5000000 and len(raw) == 16 + self.count * RECORD.size,
                'Incorrect support pool size')
        self.records = raw[16:]
        self.local = []
        self.by_reply = {}
        self.crossings = {}
        inverse = [{value: p for p, value in oriented.items()} for oriented in v.ORIENTED]
        local_bits = [[[1 << inverse[axis][5 * i + layer] for i in range(25)]
                       for layer in range(5)] for axis in range(3)]
        for i, (q, axis, *masks) in enumerate(RECORD.iter_unpack(self.records)):
            require(q in BOARD - B - O and axis in range(3)
                    and all(m < 1 << 25 for m in masks), 'Invalid support record')
            local = 0
            for layer, value in enumerate(masks):
                while value:
                    low = value & -value
                    value -= low
                    local |= local_bits[axis][layer][low.bit_length() - 1]
            require(not local & sum(1 << p for p in B | O | {q}), 'Occupied support')
            self.local.append(local)
            self.by_reply.setdefault(q, array('I')).append(i)

    def find(self, x, required=None):
        x = frozenset(x)
        require(len(x) == 8 and all(type(p) is int for p in x)
                and B <= x <= BOARD and not x & O and not v.won(x),
                'Expected a nonwinning member of the complete X8 family')
        if required is not None:
            require(type(required) is int and required in BOARD - x - O,
                    'The requested reply is occupied')
            choices = [required]
        else:
            choices = sorted(self.by_reply.keys() - x)
        xmask = sum(1 << p for p in x)
        for q in choices:
            final = O | {q}
            occupied = xmask | sum(1 << p for p in final)
            for i in self.by_reply.get(q, ()):
                local = self.local[i]
                if local & xmask:
                    continue
                reply, axis, *masks = RECORD.unpack_from(self.records, i * RECORD.size)
                require(reply == q, 'Reply index disagreement')
                key = q, axis
                if key not in self.crossings:
                    mapped = v.ORIENTED[axis]
                    self.crossings[key] = tuple(
                        line for line in v.LINES if final.isdisjoint(line)
                        and len({mapped[p] % 5 for p in line}) > 1)
                spare = {p for p in BOARD if not ((occupied | local) >> p & 1)}
                if not v.covers_twice(self.crossings[key], spare):
                    continue
                certificate = [axis, masks]
                v.check_cert(set(x), set(final), certificate)
                return q, certificate
        raise ValueError('No checked support covers this position and requested reply')
