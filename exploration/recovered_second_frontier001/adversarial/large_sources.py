"""Thin actual-checked consumers of the two completed public degree-five sources.

The named public source theorems are explicit premises.  This adapter does
not replay their153-million-position coverage archives or claim a new source
theorem. Every concrete returned certificate is checked on its actual board.
"""
if not __debug__:raise RuntimeError('Assertions required')
from copy import deepcopy
from functools import lru_cache
from pathlib import Path
import contextlib,gc,hashlib,io,json,sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5'
sys.dont_write_bytecode=True
sys.path[:0]=[str(CASE),str(CASE/'strategy_extensions')]
from last4_early104_guards import runtime
from normal_universal import strategy as universal,proof as up
from normal_companion import strategy as companion,proof as cp
proof,v,response=runtime.proof,runtime.proof.v,runtime.proof.response
BOARD=frozenset(range(125));Q=frozenset((0,4,31,33,62,91,124))
LINES=tuple(map(frozenset,v.LINES))
PREMISE=CASE/'strategy_extensions/inner_counter_extension_replay.json'


def meta(path):
    p=Path(path);h=hashlib.sha256()
    with p.open('rb')as f:
        for part in iter(lambda:f.read(1<<20),b''):h.update(part)
    return {'bytes':p.stat().st_size,'sha256':h.hexdigest()}


def cells(raw,size=None):
    assert isinstance(raw,(list,tuple,set,frozenset))and all(type(p)is int and p in BOARD for p in raw)
    x=frozenset(raw);assert len(x)==len(raw)and(size is None or len(x)==size);return x


def source_contracts():
    record=json.loads(PREMISE.read_text())
    assert record['format']=='five-cube-inner-counter-extension-v1'
    assert record['complete_ordinary_composition']is True
    assert {'normal_universal','normal_companion'}<=set(record['complete_source_theorem_dependencies'])
    assert record['large_source_coverage_replayed_here']is False
    for name,digest in record['proof_inputs'].items():
        assert meta(CASE/name)['sha256']==digest,('Changed completed public premise',name)
    assert up.B=={1,93,120}and up.O==Q and cp.B=={3,93,120}and cp.O==Q
    wins,doubles=cp.exact_exclusions()
    assert len(wins)==1164 and len(doubles)==18
    return {'format':'SECOND123-PUBLIC-DEGREE5-PREMISES-V1',
        'boundary':'Previously completed public Python/C++ source theorems; not concrete Lean source theorems.',
        'source_archives_replayed_here':False,
        'named_completed_premise_record':str(PREMISE.relative_to(ROOT)),
        'universal':{'fixed_X':[1,93,120],'before_O7':sorted(Q),'raw':153476148,
                     'X_win_exclusions':1164,'covered':153474984,'other_exclusions':0},
        'companion':{'fixed_X':[3,93,120],'before_O7':sorted(Q),'raw':153476148,
                     'X_win_exclusions':1164,'double_four_exclusions':18,'covered':153474966},
        'future_pure_response_uses_public_permanent_certificate_theorem':True}


def proof_inputs():
    source_contracts();record=json.loads(PREMISE.read_text())
    paths={Path(__file__).resolve(),PREMISE,Path(runtime.__file__),CASE/'last4_early104_guards/domains.py',Path(proof.__file__)}
    paths|={CASE/name for name in record['proof_inputs']}
    paths|={CASE/name for name in proof.SHARED}
    paths|={CASE/name/'README.md' for name in ('normal_universal','normal_companion')}
    for path in tuple(paths):
        for parent in path.parents:
            if parent==ROOT:break
            init=parent/'__init__.py'
            if init.is_file():paths.add(init)
    return {str(p.relative_to(ROOT)):meta(p)for p in sorted(paths)}


def pure(x,o,certificate):
    return {'mode':'pure','remaining':0,'x':sorted(x),'o':sorted(o),'certificate':deepcopy(certificate)}


def step(policy,xp):
    assert set(policy)=={'mode','remaining','x','o','certificate'}
    assert policy['mode']=='pure'and policy['remaining']==0
    x,o=cells(policy['x']),cells(policy['o'])
    assert len(x)==len(o)and not x&o and not v.won(x)
    assert type(xp)is int and xp in BOARD-x-o
    xx=x|{xp};assert not v.won(xx)
    q,certificate=response.defensive_response(xx,o,xp,policy['certificate'])
    if q is None:
        assert certificate=='DRAW'and xx|o==BOARD and len(xx)==63 and len(o)==62
        return None,{'mode':'DRAW','remaining':0,'x':sorted(xx),'o':sorted(o)}
    assert type(q)is int and q in BOARD-xx-o
    return q,pure(xx,o|{q},certificate)


@lru_cache(maxsize=192)
def checked_motion(raw):
    m=tuple(raw);assert len(m)==125 and all(type(p)is int for p in m)and set(m)==BOARD
    assert {frozenset(m[p]for p in e)for e in LINES}==set(LINES)
    inverse=[0]*125
    for p,q in enumerate(m):inverse[q]=p
    return m,tuple(inverse)


def transport_certificate(certificate,motion):
    m,_=checked_motion(tuple(motion));axis,masks=certificate
    support=[p for p in BOARD if masks[v.ORIENTED[axis][p]%5]>>(v.ORIENTED[axis][p]//5)&1]
    first=[p for p in BOARD if v.ORIENTED[axis][p]%5==0]
    choices=[a for a in range(3)if len({v.ORIENTED[a][m[p]]%5 for p in first})==1]
    assert len(choices)==1;other=choices[0];result=[0]*5
    for z in range(5):
        old=[p for p in BOARD if v.ORIENTED[axis][p]%5==z]
        assert len({v.ORIENTED[other][m[p]]%5 for p in old})==1
    for p in support:
        q=v.ORIENTED[other][m[p]];result[q%5]|=1<<(q//5)
    return [other,result]


class Family:
    """Lazily hold at most the two public lookup tables; payloads stay pure."""
    def __init__(self):
        self.contracts=source_contracts();self.inputs=proof_inputs();self.families={}
    def pin_check(self):assert self.inputs==proof_inputs()
    def proof_inputs(self):self.pin_check();return self.inputs.copy()
    def close(self):self.families.clear();gc.collect()
    def __enter__(self):return self
    def __exit__(self,*args):self.close()
    def _family(self,name):
        assert name in('universal','companion')
        if name not in self.families:
            # The public constructor rebuilds lookup hints from exact original
            # masks. Its own stdout says "verified" even when validate=False;
            # suppress that discovery message rather than misstate a replay.
            with contextlib.redirect_stdout(io.StringIO()):
                self.families[name]=universal.NormalFamily()if name=='universal'else companion.CompanionFamily()
            assert self.families[name].count==(553008 if name=='universal'else 266608)
            self.pin_check()
        return self.families[name]
    def find(self,name,x8,required=None):
        x=cells(x8,8);base=up.B if name=='universal'else cp.B
        assert name in('universal','companion')and base<=x and not x&Q and not v.won(x)
        hs={next(iter(e-x))for e in LINES if not e&Q and len(e&x)==4}
        assert len(hs)<=1
        if required is not None:
            assert type(required)is int and required in BOARD-x-Q
            # Completeness is guaranteed for a forced reply, not an arbitrary
            # requested quiet reply. Reject the latter at this contract boundary.
            assert hs=={required}
        q,certificate=self._family(name).find(x,required=required)
        assert type(q)is int and q in BOARD-x-Q and(not hs or hs=={q})
        v.check_cert(set(x),set(Q|{q}),certificate)
        return q,pure(x,Q|{q},certificate)
    def find_universal(self,x8,required=None):return self.find('universal',x8,required)
    def find_companion(self,x8,required=None):return self.find('companion',x8,required)
    def find_transported(self,name,x8,before,canonical_to_actual,required=None):
        m,inverse=checked_motion(tuple(canonical_to_actual));x,o=cells(x8,8),cells(before,7)
        assert not x&o and o==frozenset(m[p]for p in Q)
        assert required is None or (type(required)is int and required in BOARD-x-o)
        canonical=frozenset(inverse[p]for p in x)
        q,policy=self.find(name,canonical,None if required is None else inverse[required])
        actual=m[q];certificate=transport_certificate(policy['certificate'],m)
        assert actual in BOARD-x-o
        v.check_cert(set(x),set(o|{actual}),certificate)
        return actual,pure(x,o|{actual},certificate)
    def step(self,policy,xp):return step(policy,xp)
