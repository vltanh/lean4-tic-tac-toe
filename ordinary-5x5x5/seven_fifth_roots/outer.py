"""Four quiet fifth roots with only one early-corner interception each."""
if not __debug__:raise RuntimeError('Assertions are required.')
from pathlib import Path
import sys
HERE=Path(__file__).resolve().parent;CASE=HERE.parent
sys.path.insert(0,str(CASE))
from three_round import verify as v
from normal_six import strategy as normal
from initial0_normal.strategy import image_certificate
from seven_fifth_roots import data
BOARD=frozenset(range(125));K=frozenset((4,33,62,91));C=K|{0,124}
BASES={9:frozenset((1,9,20,104,120)),19:frozenset((1,19,20,104,120))}
XY=tuple(25*(p//5%5)+5*(p//25)+p%5 for p in BOARD)
MAPS=(tuple(range(125)),XY)

def image(points,mapping):return frozenset(mapping[p] for p in points)
def actual_state(node):return image(node['x'],MAPS[node['motion']]),image(node['o'],MAPS[node['motion']])

class Family:
    def __init__(self):
        self.normal=normal.Family();self.books={}
        for m,f in BASES.items():
            book=data.book('outer'+str(m))
            assert set(book['x'])==f|{124} and set(book['o'])==K|{0,24}
            assert book.get('unknown',[])==[] and set(map(int,book['book']))==BOARD-set(book['x'])-set(book['o'])
            self.books[m]=book

def fifth(x5):
    x=frozenset(v.cells(list(x5)))
    choices=[(m,i) for m,f in BASES.items() for i,g in enumerate(MAPS) if image(f,g)==x]
    assert len(choices)==1
    m,i=choices[0];assert not v.won(set(x)) and not x&(K|{0,124})
    return 0,{'mode':'sixth','marker':m,'motion':i,'x':sorted(BASES[m]),'o':sorted(K|{0})}

def wrap(child,motion):
    x,o=frozenset(child['x']),frozenset(child['o'])
    assert len(x)==len(o)<=10 and not x&o and not v.won(set(x))
    if child['mode'] in ('handoff','OWIN'):
        if child['mode']=='handoff':
            cert=child['certificate'];v.check_cert(set(x),set(o),cert)
            actual=image_certificate(cert,MAPS[motion]);v.check_cert(set(image(x,MAPS[motion])),set(image(o,MAPS[motion])),actual)
            child={**child,'actual_certificate':actual}
        else:assert v.won(set(o))
        return {**child,'motion':motion}
    assert child['mode']!='DRAW'
    return {'mode':'normal','motion':motion,'x':child['x'],'o':child['o'],'source':child}

def advance(node,physical_x,family):
    assert type(physical_x) is int and physical_x in BOARD
    i=node['motion'];g=MAPS[i];p=g[physical_x]
    x,o=frozenset(node['x']),frozenset(node['o'])
    assert len(x)==len(o) and p in BOARD-x-o and not v.won(set(x)) and not v.won(set(o))
    xx=x|{p};assert not v.won(set(xx))
    if node['mode']=='sixth':
        m=node['marker'];assert x==BASES[m] and o==K|{0}
        q=24 if p==124 else 124
        child={'mode':'book' if p==124 else 'normal_wait','marker':m,'motion':i,'x':sorted(xx),'o':sorted(o|{q})}
    elif node['mode']=='book':
        book=family.books[node['marker']];assert set(book['x'])==x and set(book['o'])==o
        q,cert=book['book'][str(p)];assert not isinstance(cert,dict)
        child=wrap({'mode':'OWIN' if cert=='OWIN' else 'handoff','x':sorted(xx),'o':sorted(o|{q}),'certificate':cert},i)
    elif node['mode']=='normal_wait':
        assert o==C
        q,child=normal.start(xx,family.normal);child=wrap(child,i)
    else:
        assert node['mode']=='normal'
        q,child=normal.advance(node['source'],p,family.normal);child=wrap(child,i)
    assert q in BOARD-xx-o and set(child['x'])==xx and set(child['o'])==o|{q}
    return g[q],child
