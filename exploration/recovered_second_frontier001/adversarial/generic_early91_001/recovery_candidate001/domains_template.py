"""Exact main24 candidate domain, backed by the frozen independent proof domain.

No historical coverage or complete-source theorem is imported here.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from pathlib import Path
from functools import lru_cache
from itertools import combinations
import importlib.util
import sys

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
SOURCE_DOMAINS=ROOT/"exploration/recovered_second_frontier001/adversarial/generic_early91_001/source_proof/domains.py"
spec=importlib.util.spec_from_file_location("_main24_recovery_proof_domains",SOURCE_DOMAINS)
proof_domains=importlib.util.module_from_spec(spec)
sys.modules[spec.name]=proof_domains
spec.loader.exec_module(proof_domains)
FRAME=proof_domains.Frame("main24")
BOARD=proof_domains.BOARD
BASE=FRAME.base
BEFORE=FRAME.before
VARIABLES=FRAME.variables
RANK=FRAME.order
DEGREE=FRAME.degree
TOTAL=FRAME.total
H=proof_domains.H
LINES=proof_domains.LINES
LIVE=tuple(e for e in LINES if not e&BEFORE)
cells=proof_domains.cells
encoded=proof_domains.encoded
bits=proof_domains.bits
won=proof_domains.won
assert BASE=={1,91,93} and BEFORE=={0,24,31,33,62,124}
assert DEGREE==4 and TOTAL==7160245 and FRAME.required==7141138

def frame():return FRAME.record()
def flags():return FRAME.flags()
def counts():return proof_domains.COUNTS["main24"]
def decode(i):return FRAME.decode(i)
def index_of(x):return FRAME.index_of(x)
def positions():return FRAME.positions()
def holes(x,o=BEFORE):return proof_domains.holes(x,o)

def classify(x,o=BEFORE):
    x,o=cells(x),cells(o)
    kind,hs=proof_domains.classify(x,o)
    if o==BEFORE and kind==2 and len(x&H)==2:
        assert H-x==set(hs)
        kind=4
    return kind,hs

def status(x,o=BEFORE):
    kind,hs=classify(x,o)
    return {"kind":("quiet","X_win","four","fork","carrier")[kind],"holes":list(hs)}

@lru_cache(maxsize=256)
def safe_fork_replies(x):
    x=cells(x)
    assert classify(x)[0]==3
    tails=[e-x for e in LIVE if len(e&x)==3]
    allowed=set(BOARD-x-BEFORE)
    for a,b in combinations(tails,2):
        if a!=b and a&b:
            allowed&=a|b
    assert allowed
    return frozenset(allowed)

def replies(x,preferred=(41,81,83,43,87,119,90,92)):
    x=cells(x)
    kind,hs=classify(x)
    assert kind in (0,2,3)
    if hs:
        assert len(hs)==1
        return list(hs)
    choices=BOARD-x-BEFORE
    if kind==3:
        choices&=safe_fork_replies(x)
    rank={p:i for i,p in enumerate(dict.fromkeys(preferred))}
    return sorted(choices,key=lambda p:(rank.get(p,len(rank)),
        -sum((len(e&x)+1)**3 for e in LIVE if p in e),p))
