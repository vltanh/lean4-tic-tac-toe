"""Three actual fifth-move roots, using small books and initial0_normal.

This extension does not change the published quiet_setup
dispatcher nor assumes any lost initial0_prefix discovery data.
"""
if not __debug__:
    raise RuntimeError('Assertions are required.')
from pathlib import Path
import json,sys
HERE=Path(__file__).resolve().parent
CASE=HERE.parent
sys.path.insert(0,str(CASE))
from three_round import verify as v
from initial0_normal import strategy as normal
from seven_fifth_roots import data

BOARD=frozenset(range(125));K=frozenset((4,33,62,91))
G=tuple(25*(p//25)+5*(4-p%5)+(4-p//5%5) for p in range(125))
ROOTS={
    '121_122':frozenset((0,1,120,121,122)),
    '121_123':frozenset((0,1,120,121,123)),
    '122_123':frozenset((0,1,120,122,123)),
}
L=frozenset((100,105,110,115,120))

def image(points):return frozenset(G[p] for p in points)
def holes(x,o):return {next(iter(set(line)-x)) for line in v.LINES if not set(line)&o and len(set(line)-x)==1}
def checked_cells(value):return frozenset(v.cells(list(value)))

class Family:
    def __init__(self,normal_family=None,labels=None):
        self.normal=normal_family
        self.books={};self.collisions={}
        for label,root in ROOTS.items():
            if labels is not None and label not in labels:continue
            self.books[label]=data.book('row_'+label)
            self.collisions[label]=data.book('row_collision_book_'+label)
            f=image(root);h,=L-f-{100}
            assert set(self.books[label]['x'])==f|{124}
            assert set(self.books[label]['o'])==K|{0,100}
            assert set(self.collisions[label]['x'])==f|{100,124}
            assert set(self.collisions[label]['o'])==K|{0,h,112}
            for book in (self.books[label],self.collisions[label]):
                assert book.get('unknown',[])==[]
                assert set(map(int,book['book']))==BOARD-set(book['x'])-set(book['o'])
    def source(self):
        if self.normal is None:self.normal=normal.Family()
        return self.normal

def fifth(x5):
    x=checked_cells(x5)
    labels=[label for label,root in ROOTS.items() if root==x]
    assert len(labels)==1 and not v.won(set(x)) and not holes(set(x),set(K))
    label=labels[0];canonical=image(x)
    assert G[24]==0 and not canonical&(K|{0})
    return 24,{'mode':'sixth','label':label,'x':sorted(canonical),'o':sorted(K|{0})}

def actual_state(node):return image(node['x']),image(node['o'])

def terminal(x,o,cert):
    x,o=frozenset(x),frozenset(o)
    assert len(x)==len(o) and not x&o and not v.won(set(x))
    actual_x,actual_o=image(x),image(o)
    if cert=='OWIN':
        assert v.won(set(o))
        return {'mode':'OWIN','x':sorted(x),'o':sorted(o)}
    v.check_cert(set(x),set(o),cert)
    actual_certificate=normal.image_certificate(cert,G)
    v.check_cert(set(actual_x),set(actual_o),actual_certificate)
    return {'mode':'handoff','x':sorted(x),'o':sorted(o),'certificate':cert,'actual_certificate':actual_certificate}

def take_book(book,xp):
    x,o=frozenset(book['x']),frozenset(book['o'])
    assert xp in BOARD-x-o
    q,cert=book['book'][str(xp)]
    assert type(q) is int and q in BOARD-x-o-{xp} and not isinstance(cert,dict)
    return q,terminal(x|{xp},o|{q},cert)

def normal_node(node):
    if node['mode']=='handoff':return terminal(node['x'],node['o'],node['certificate'])
    if node['mode']=='OWIN':return terminal(node['x'],node['o'],'OWIN')
    assert node['mode']!='DRAW'
    return {'mode':'normal','x':node['x'],'o':node['o'],'source':node}

def advance(node,physical_x,family):
    assert type(physical_x) is int and physical_x in BOARD
    xp=G[physical_x];x,o=frozenset(node['x']),frozenset(node['o'])
    assert len(x)==len(o) and xp in BOARD-x-o and not v.won(set(x)) and not v.won(set(o))
    xx=x|{xp};assert not v.won(set(xx))
    mode=node['mode']
    if mode=='normal':
        q,child=normal.advance(node['source'],xp,family.source())
        return G[q],normal_node(child)
    label=node['label'];f=image(ROOTS[label]);h,=L-f-{100}
    if mode=='sixth':
        assert x==f and o==K|{0}
        if xp==100:q=h;nextmode='blocked100'
        elif xp==h:q=100;nextmode='blockedh'
        elif xp==124:q=100;nextmode='outer'
        else:q=124;nextmode='normal_start'
        assert q in BOARD-xx-o
        return G[q],{'mode':nextmode,'label':label,'x':sorted(xx),'o':sorted(o|{q})}
    if mode=='outer':
        assert x==f|{124} and o==K|{0,100}
        q,child=take_book(family.books[label],xp)
    elif mode=='collision':
        q,child=take_book(family.collisions[label],xp)
    elif mode in ('blocked100','blockedh') and xp==124:
        if mode=='blockedh':
            # The two X moves commute; the equal-turn book state is exact.
            q,child=take_book(family.books[label],h)
            assert set(child['x'])==xx and set(child['o'])==o|{q}
        else:
            q=112;book=family.collisions[label]
            assert set(book['x'])==xx and set(book['o'])==o|{q}
            child={'mode':'collision','label':label,'x':sorted(xx),'o':sorted(o|{q})}
    else:
        assert mode in ('normal_start','blocked100','blockedh')
        assert 124 not in xx and normal.B<=xx and not xx&normal.C
        source_q,source_child=normal.start(xx,family.source())
        if mode=='normal_start':
            assert o==normal.C;q=source_q
        else:
            previous_hole=next(iter(o-(K|{0})))
            assert holes(set(xx),set(normal.C))=={previous_hole}
            assert source_q==previous_hole;q=124
        assert set(source_child['x'])==xx and set(source_child['o'])==o|{q}
        child=normal_node(source_child)
    assert q in BOARD-xx-o and set(child['x'])==xx and set(child['o'])==o|{q}
    assert len(child['o'])<=10
    return G[q],child

def status(node):
    if node['mode']=='normal':return node['source']['mode']
    return node['mode']
