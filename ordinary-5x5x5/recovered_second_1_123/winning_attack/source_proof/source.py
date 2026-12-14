"""Default-name compatibility for the exact completed double123 source.

All data, certificates, runtime and completed receipts remain in the frozen
recovery package. This adapter adds its own code pins to the delegated pins.
"""
if not __debug__:
    raise RuntimeError('Assertions required.')
from pathlib import Path
from ..offline_recovery001.proof_small import source as _source

HERE = Path(__file__).resolve().parent
ROOT, BOARD = _source.ROOT, _source.BOARD
FRAME = 'double123'
BASE = frozenset((1, 4, 93, 120, 123))
BEFORE = frozenset((0, 31, 33, 62, 91, 124))
MissingSourceContract = _source.MissingSourceContract


def _adapter_pins():
    return {str(p.relative_to(ROOT)): _source.meta(p)
            for p in (HERE / '__init__.py', HERE / 'source.py')}


def completed_receipt():
    return _source.completed_receipt(FRAME)


def proof_inputs():
    return {**_source.proof_inputs(FRAME), **_adapter_pins()}


class Family(_source.Family):
    def __init__(self):
        super().__init__(FRAME)
        assert (self.BASE, self.BEFORE) == (BASE, BEFORE)
        self.adapter_pins = _adapter_pins()

    def pin_check(self):
        super().pin_check()
        if hasattr(self, 'adapter_pins'):
            assert self.adapter_pins == _adapter_pins()

    def proof_inputs(self):
        self.pin_check()
        return {**super().proof_inputs(), **self.adapter_pins}
