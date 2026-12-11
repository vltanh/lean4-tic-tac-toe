"""One exact, completed published collision entry outside the required domain."""
if not __debug__:
    raise RuntimeError('Assertions required')
from pathlib import Path
import json
import time
import common_v2 as r
from normal_owned124_fibers import strategy as old
d=r.d


def main():
    started=time.monotonic();family=old.Family()
    pins={**r.inputs(),**family.inputs}
    for p in (Path(__file__),Path(old.__file__),old.HERE/'verified.json',old.HERE/'__init__.py'):
        if p.is_file():pins[r.relative(p)]=r.meta(p)
    x5=frozenset((1,90,92,120,124));x7=d.decode(d.OPTIONAL_KNOWN)
    assert x7==x5|{104,94}
    before=r.runtime.state()
    with r.runtime.bounded_runtime():
        state=family.start(x5)
        assert state['reply']==20 and set(state['o'])==d.BEFORE-{4}
        state=family.advance(state,104)
        assert state['kind']=='collision' and state['reply']==4
        assert set(state['x'])==x5|{104} and set(state['o'])==d.BEFORE
        state=family.advance(state,94)
        assert state['kind']=='handoff' and set(state['x'])==x7
        q=state['reply'];assert q in d.BOARD-x7-d.BEFORE
        assert set(state['o'])==d.BEFORE|{q}
        # old.actual freshly checks this actual flat certificate on adoption.
        assert r.flat(state['certificate'])
    assert r.runtime.state()==before
    family.pin_check();assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
    report={'format':'OWNED124-EARLY104-KNOWN-COLLISION-ENTRY-V1',
        'complete_single_entry':True,'complete_broad_source':False,
        'index':d.OPTIONAL_KNOWN,'x7':sorted(x7),'before_o6':sorted(d.BEFORE),
        'reply7':q,'certificate':state['certificate'],
        'actual_source_starts':1,'actual_source_advances':2,
        'fresh_actual_flat_adoption_check':True,'proof_inputs':pins}
    target=Path(__file__).with_suffix('.json');r.atomic(target,report,immutable=True)
    print(json.dumps({'report':r.relative(target),**r.meta(target),'reply7':q,
                      'seconds':time.monotonic()-started},sort_keys=True),flush=True)


if __name__=='__main__':main()
