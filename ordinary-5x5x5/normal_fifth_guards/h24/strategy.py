"""Actual h24/h104 six-X guard, with a real counter and pure H8 books."""
if not __debug__:
    raise RuntimeError('Assertions required')

from copy import deepcopy
from functools import lru_cache
import hashlib
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
CASE=ROOT/'ordinary-5x5x5'
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from three_round import verify as v
import threat_closure_replay as replay

BOARD=frozenset(range(125))
LINES=tuple(map(frozenset,v.LINES))
BASE=frozenset({1,48,72,96,120,124})
BEFORE=frozenset({0,24,33,62,91})
O6=BEFORE|{100}
PAIR=frozenset({43,81})
LINE=frozenset({24,43,62,81,100})
XY=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in range(125))
FORMAT='normal-first-fifth-h24-guard-v1'


def points(raw,size=None):
    values=list(raw)
    assert all(type(p)is int and p in BOARD for p in values)
    assert len(values)==len(set(values)) and (size is None or len(values)==size)
    return frozenset(values)


def image(raw,swapped):
    return frozenset(XY[p] if swapped else p for p in raw)


def meta(path):
    raw=Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def reject(value):
    raise ValueError('Nonfinite JSON: '+value)


def read(path):
    raw=Path(path).read_bytes()
    assert len(raw)<=2<<20
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)


def proof_inputs():
    names=['strategy.py','verify.py','manifest.json','counter43.json','counter81.json']
    result={str((HERE/n).relative_to(ROOT)):meta(HERE/n) for n in names}
    primitive=['three_round/verify.py','four_round/verify.py','bulk_verify/verify.py',
        'strategy_extensions/threat_closure_replay.py',
        'strategy_extensions/threat_closure_geometry.py',
        'endpoint0_120/proof.py','endpoint0_120/domains.py']
    result.update({str((CASE/n).relative_to(ROOT)):meta(CASE/n) for n in primitive})
    return result


class Family:
    def __init__(self,require_complete=True):
        manifest=read(HERE/'manifest.json')
        assert set(manifest)=={'format','x6','before_o5','reply6','maximum_round','files'}
        assert manifest['format']==FORMAT and manifest['x6']==sorted(BASE)
        assert manifest['before_o5']==sorted(BEFORE) and manifest['reply6']==100
        assert manifest['maximum_round']==8 and set(manifest['files'])=={'counter43.json','counter81.json'}
        assert all(XY[XY[p]]==p for p in BOARD)
        assert {image(e,True) for e in LINES}==set(LINES)
        self.books={}
        for u in sorted(PAIR):
            mate,=PAIR-{u}
            name=f'counter{u}.json';path=HERE/name
            assert meta(path)==manifest['files'][name]
            data=read(path)
            assert set(data)=={'x','o','book','unknown'} and data['unknown']==[]
            x,o=BASE|{u},O6|{mate}
            assert data['x']==sorted(x) and data['o']==sorted(o)
            book=v.indexed_book(data['book'])
            assert set(book)==BOARD-x-o and len(book)==111
            for xp,entry in book.items():
                assert isinstance(entry,list) and len(entry)==2
                q,cert=entry
                assert type(q)is int and q in BOARD-x-o-{xp}
                assert isinstance(cert,list) and len(cert)==2
            self.books[u]=data
        self.inputs=proof_inputs()
        self.complete=bool(require_complete)
        if require_complete:
            report=read(HERE/'verified.json')
            assert report['complete'] is True and report['proof_inputs']==self.inputs
            assert report['source_positions']==222 and report['maximum_handoff_round']==8

    def terminal(self,u,x,o):
        data=self.books[u]
        base, before=points(data['x'],7),points(data['o'],7)
        assert before==o and base<=x and len(x)==8
        xp,=x-base
        q,cert=data['book'][str(xp)]
        assert q in BOARD-x-o
        policy=replay.policy_from_certificate(x,o|{q},cert)
        return dict(policy,reply=q)


@lru_cache(maxsize=1)
def family():
    return Family()


def canonical_start():
    return {'kind':'seventh','reply':100,'x':sorted(BASE),'o':sorted(O6)}


def canonical_advance(state,xp,source):
    x,o=points(state['x']),points(state['o'])
    assert type(xp)is int and xp in BOARD-x-o
    xx=x|{xp}
    assert not v.won(xx) and not v.won(o)
    if state['kind']=='seventh':
        assert state==canonical_start()
        q=81 if xp==43 else 43
        kind='source' if xp in PAIR else 'counter'
        return {'kind':kind,'reply':q,'x':sorted(xx),'o':sorted(o|{q}),
                'ghost':xp if xp in PAIR else 81}
    assert state['kind'] in ('source','counter') and len(x)==len(o)==7
    u=state['ghost'];mate,=PAIR-{u}
    assert o==O6|{mate}
    if state['kind']=='counter':
        assert not x&PAIR and u==81
        if xp!=u:
            assert u not in xx|o and LINE<=o|{u}
            return {'kind':'OWIN','reply':u,'x':sorted(xx),'o':sorted(o|{u})}
    return source.terminal(u,xx,o)


def actual(child,swapped):
    x,o=image(child['x'],swapped),image(child['o'],swapped)
    q=child['reply']
    q=XY[q] if swapped and q is not None else q
    assert not x&o and not v.won(x)
    if child['kind']=='permanent':
        result={'kind':'permanent','reply':q,'x':sorted(x),'o':sorted(o),
            'components':[[sorted(image(edge,swapped)) for edge in component]
                          for component in child['components']]}
        replay.check_policy(result)
        if v.won(o):result['kind']='OWIN'
        return result
    if child['kind'] in ('OWIN','DRAW'):
        assert child['kind']!='OWIN' or v.won(o)
        return {'kind':child['kind'],'reply':q,'x':sorted(x),'o':sorted(o)}
    return {'kind':'h24_guard','reply':q,'x':sorted(x),'o':sorted(o),
            'swapped':swapped,'source':deepcopy(child)}


def start(x6=BASE):
    x=points(x6,6)
    assert x in (BASE,image(BASE,True))
    swapped=x!=BASE
    return actual(canonical_start(),swapped)


def advance(state,xp,source=None):
    x,o=points(state['x']),points(state['o'])
    assert len(x)==len(o) and not x&o and not v.won(x) and not v.won(o)
    assert type(xp)is int and xp in BOARD-x-o
    if state['kind']=='permanent':
        q,child=replay.actual_policy_result(*replay.policy_reply(state,xp))
        return dict(child,reply=q)
    assert state['kind']=='h24_guard' and type(state['swapped'])is bool
    swapped=state['swapped'];canonical=state['source']
    assert image(canonical['x'],swapped)==x and image(canonical['o'],swapped)==o
    source=family() if source is None else source
    assert isinstance(source,Family)
    child=canonical_advance(canonical,XY[xp] if swapped else xp,source)
    result=actual(child,swapped);q=result['reply']
    assert type(q)is int and q in BOARD-x-o-{xp}
    assert result['x']==sorted(x|{xp}) and result['o']==sorted(o|{q})
    return result
