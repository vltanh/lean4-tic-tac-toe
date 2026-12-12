"""Exhaust the actual O5/O6 replies; later source gates remain separate."""
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

from collections import Counter
import hashlib
from itertools import combinations
import json
from pathlib import Path
from time import monotonic

from alternate_corner_prefix import strategy as s

HERE=Path(__file__).resolve().parent


def verify():
    started=monotonic();initial=Counter();sixth=Counter();roots=histories=0
    for pair in combinations(sorted(s.d.BOARD-s.d.A-s.d.K-{0,124}),2):
        x=s.d.A|{124}|frozenset(pair)
        if s.d.holes(x,s.d.K):
            continue
        q,node=s.start(x);initial[node['canonical']['mode']]+=1;roots+=1
        assert not s.d.won(x) and not s.d.won(s.d.K|{q})
        for p in s.d.BOARD-x-s.d.K-{q}:
            reply,child=s.advance(node,p,None)
            sixth[child['canonical']['mode']]+=1;histories+=1
            assert len(child['x'])==len(child['o'])==6
        if roots%1000==0:
            print('ROOTS',roots,'histories',histories,'seconds',round(monotonic()-started,3),flush=True)
    assert roots==6783 and histories==780045
    assert initial=={'sixth':6779,'startup_reuse_sixth':3,'startup_sixth':1}
    assert sixth=={'normal_seventh':772020,'outer_seventh':7115,'forced_sixth':792,
                   'early124_seventh':3,'startup_seventh':115}
    source=HERE/'strategy.py'
    report={'complete_setup_only':True,'complete_strategy_claimed':False,
            'initial_roots':roots,'x5_x6_histories':histories,
            'initial_modes':dict(initial),'post_o6_modes':dict(sixth),
            'source_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),
            'seconds':monotonic()-started}
    print(json.dumps(report),flush=True)
    print('SETUP ONLY: the subsequent ordinary source and composition gates remain explicit.',flush=True)
    return report


if __name__=='__main__':
    verify()
