"""Complete ordinary continuation after the clean early blocks at 95 and 115."""
from functools import cache
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError('Run the independent checker with assertions enabled.')

from threat_closure_corner_family import TwoCornerController

DATA = Path(__file__).with_suffix('.json')


@cache
def _controller(contents):
    result = TwoCornerController.from_text(contents)
    assert result.holes == (95, 115) and result.corner == 0
    assert [len(s.slices) for s in result.sources] == [39, 39]
    assert [len(s.components) for s in result.sources] == [1, 1]
    assert result.special_reply == 31
    return result


def controller():
    return _controller(DATA.read_text())


def start(hole=95):
    return controller().start(hole)


def advance(state, xp, family=None):
    return controller().advance(state, xp, family)


def verify():
    result = controller().verify()
    result['certificate_file'] = DATA.name
    result['certificate_bytes'] = DATA.stat().st_size
    result['original_slice_allocations'] = 78
    result['literal_component_allocations'] = 2
    return result


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
