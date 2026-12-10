"""Exact public minimax, with reversible bounded memo retention."""
if not __debug__:
    raise RuntimeError('Assertions required.')

from contextlib import contextmanager
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
CASE=next((p if (p/'FiveCube/Board.lean').is_file() else p/'ordinary-5x5x5')
          for p in HERE.parents if (p/'FiveCube/Board.lean').is_file()
          or (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
ROOT=CASE.parent
sys.path.insert(0,str(CASE))
from endpoint0_120.proof import bounded_runtime as public_runtime
from three_round import verify as v
from three_round import lift_response as lift
from delayed_counter import response


@contextmanager
def bounded_runtime():
    saved=(lift.defender,response.defender)
    with public_runtime() as exact:
        lift.defender=response.defender=exact
        lift.setup.cache_clear()
        try:yield exact
        finally:
            lift.setup.cache_clear()
            lift.defender,response.defender=saved
