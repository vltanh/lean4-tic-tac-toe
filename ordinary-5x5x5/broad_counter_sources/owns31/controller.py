"""Ordinary replies from all112 quiet X6 roots using actual O6=78."""
if not __debug__:raise RuntimeError('Assertions required')
from . import source as s
BOARD,BASE,O6=s.BOARD,s.BASE,s.BEFORE;O5=O6-{78}
STARTS=BOARD-BASE-O6-{61,121}
assert len(STARTS)==112
class _Engine:
    def __init__(self,sources):self.sources=sources
    def adopt(self,q,policy):
        x,o=frozenset(policy['x']),frozenset(policy['o'])
        assert len(x)==len(o) and not x&o and not s.proof.v.won(x)
        if s.proof.v.won(o):return {'kind':'OWIN','reply':q,'x':sorted(x),'o':sorted(o)}
        if policy['mode']=='pure':
            s.proof.v.check_cert(x,o,policy['certificate'])
            return {'kind':'handoff','reply':q,'x':sorted(x),'o':sorted(o),'certificate':policy['certificate']}
        assert policy['mode']=='book'
        return {'kind':'book','reply':q,'x':sorted(x),'o':sorted(o),'node':policy['node']}
    def start(self,raw):
        x=frozenset(s.proof.v.cells(list(raw)));assert len(x)==6 and BASE<=x and not x&O5
        a,=x-BASE;assert a in STARTS and not s.proof.v.won(x) and not s.holes(x,O5)
        return {'kind':'seventh','reply':78,'x':sorted(x),'o':sorted(O6)}
    def advance(self,node,xp):
        x,o=frozenset(node['x']),frozenset(node['o'])
        assert len(x)==len(o) and not x&o and not s.proof.v.won(x) and not s.proof.v.won(o)
        assert type(xp)is int and xp in BOARD-x-o
        xx=x|{xp};assert not s.proof.v.won(xx)
        if node['kind']=='seventh':
            assert node==self.start(x);q,policy=self.sources.reply(xx)
            assert policy['x']==sorted(xx) and policy['o']==sorted(o|{q})
            return self.adopt(q,policy)
        if node['kind']=='book':
            book=node['node'];assert book['x']==sorted(x) and book['o']==sorted(o) and not book['unknown']
            entries=s.proof.v.indexed_book(book['book']);assert set(entries)==BOARD-x-o
            q,cert=entries[xp];s.flat(cert);assert q in BOARD-xx-o
        else:
            assert node['kind']=='handoff'
            q,cert=s.proof.response.defensive_response(xx,o,xp,node['certificate'])
            if q is None:
                assert cert=='DRAW' and xx|o==BOARD
                return {'kind':'DRAW','reply':None,'x':sorted(xx),'o':sorted(o)}
        return self.adopt(q,{'mode':'pure','x':sorted(xx),'o':sorted(o|{q}),'certificate':cert})
class Family(_Engine):
    def __init__(self):super().__init__(s.Family())
