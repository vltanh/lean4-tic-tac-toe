"""Independent six mate and 113 both-endpoint source domains."""
if not __debug__:raise RuntimeError('Assertions required')
from itertools import combinations,product
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'ordinary-5x5x5/FiveCube/Board.lean').is_file())
CASE=ROOT/'ordinary-5x5x5';BOARD=frozenset(range(125))
BASE=frozenset((0,1,43,81,91,120))
BEFORE=frozenset((24,31,33,62,100,124))

def lines():
    out=set()
    for start in product(range(5),repeat=3):
        for direction in product((-1,0,1),repeat=3):
            if direction==(0,0,0):continue
            points=[tuple(start[k]+t*direction[k] for k in range(3)) for t in range(5)]
            if all(all(0<=c<5 for c in p) for p in points):
                out.add(frozenset(25*a+5*b+c for a,b,c in points))
    assert len(out)==109
    return tuple(sorted(out,key=lambda line:tuple(sorted(line))))

LINES=lines()
def cells(raw):
    value=tuple(raw);assert all(type(p) is int and p in BOARD for p in value)
    assert len(value)==len(set(value));return frozenset(value)
def won(x):return any(line<=x for line in LINES)
def holes(x,o):return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
def specs():
    result={}
    for p in sorted(BOARD-BASE-BEFORE):
        result['both'+str(p)]=(BASE|{p},BEFORE,'both')
    number=0
    for triple in ((19,67,115),(76,86,96)):
        for pair in combinations(triple,2):
            h=next(iter(set(triple)-set(pair)))
            result['mate'+str(number)]=(BASE|set(pair),BEFORE|{h},'mate');number+=1
    assert len(result)==119 and number==6
    assert all(len(x)==len(o)+1 and not x&o and not won(x) and not holes(x,o) for x,o,_ in result.values())
    assert len({tuple(sorted(x)) for x,_,_ in result.values()})==119
    return result
