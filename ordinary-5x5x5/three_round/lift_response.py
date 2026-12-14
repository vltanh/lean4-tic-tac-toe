"""Construct an ordinary O response from a virtual earlier slice handoff.

This module uses only the independent Python game and geometry checker.  It
does not import any search oracle, native library, learned catalogue, or SAT
solver.  A returned nonterminal response includes a normal handoff certificate.
"""
from functools import lru_cache
from pathlib import Path
import json
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from four_round.verify import BOARD,LINES,transform,defender
from three_round.verify import check_cert

if not __debug__:
    raise RuntimeError('The independent checker requires Python assertions.')

TARGETS=tuple(frozenset(l) for l in LINES)

def won(s):
    return any(l<=s for l in TARGETS)

def matching_pairs(edges,spare):
    """Return two disjoint free cells for every transverse target."""
    slots=[set(e)&spare for e in edges for _ in range(2)]
    owner={}
    def augment(i,seen):
        for p in sorted(slots[i]-seen):
            if p in seen:continue
            seen.add(p)
            if p not in owner or augment(owner[p],seen):
                owner[p]=i
                return True
        return False
    for i in sorted(range(len(slots)),key=lambda j:len(slots[j])):
        if not augment(i,set()):
            raise ValueError('The virtual crossing targets have no disjoint pairs.')
    ends=[None]*len(slots)
    for p,i in owner.items():ends[i]=p
    return tuple((ends[i],ends[i+1]) for i in range(0,len(ends),2))

@lru_cache(maxsize=4096)
def setup(x,o,axis,masks):
    check_cert(set(x),set(o),[axis,list(masks)])
    mapped={p:transform(p,axis) for p in BOARD}
    support=frozenset(p for p in BOARD if masks[mapped[p]%5]>>(mapped[p]//5)&1)
    local=[[] for _ in range(5)];cross=[]
    for line in TARGETS:
        if line&o:continue
        zs={mapped[p]%5 for p in line}
        if len(zs)>1:cross.append(line)
        else:
            z=next(iter(zs))
            local[z].append(masks[z]&sum(1<<(mapped[p]//5) for p in line))
    pairs=matching_pairs(cross,BOARD-x-o-support)
    return support,tuple(tuple(es) for es in local),pairs

def lift_response(actual_x,o,deleted_x,certificate):
    """Return (O reply, certificate) for the actual state with O to move.

    Removing deleted_x from actual_x must produce a certified X-to-move
    position with the same O marks.  The removed mark can be any actual X mark;
    it need not be the last mark played in the real game.

    Terminal returns are (None,'OWIN') if O has already won, or (None,'DRAW')
    if the actual board is full and neither side has a line.  The caller must
    stop on such a return instead of appending a move.  An actual X win is
    always rejected, including when the supplied virtual certificate is bad.
    """
    x=frozenset(actual_x);o=frozenset(o)
    if not x<=BOARD or not o<=BOARD or x&o:
        raise ValueError('Occupied sets must be disjoint subsets of the board.')
    if len(x)!=len(o)+1 or deleted_x not in x:
        raise ValueError('Expected O to move and an actual X mark to delete.')
    if won(x):raise ValueError('X has already won in the actual position.')
    if won(o):return None,'OWIN'
    if certificate=='OWIN':raise ValueError('The virtual O-win claim is false.')
    axis,masks=certificate;masks=tuple(masks)
    virtual=x-{deleted_x}
    support,local,pairs=setup(virtual,o,axis,masks)
    empty=BOARD-x-o
    if not empty:return None,'DRAW'

    # Ordinary play permits an immediate O win, regardless of which component
    # contains the added X mark.
    for line in TARGETS:
        if len(line&o)==4 and len(line&empty)==1:
            return next(iter(line&empty)),'OWIN'

    mapped=transform(deleted_x,axis);z=mapped%5;xb=1<<(mapped//5)
    active=0
    for e in local[z]:active|=e
    reply=None
    if deleted_x in support and active&xb:
        shortened=tuple(e&~xb for e in local[z])
        choices=0
        for e in shortened:choices|=e
        while choices:
            yb=choices&-choices;choices-=yb
            remaining=tuple(sorted(set(e for e in shortened if not(e&yb))))
            if defender(remaining):
                bit=yb.bit_length()-1
                reply=next(p for p in support if transform(p,axis)==5*bit+z)
                break
        if reply is None:
            raise ValueError('A purported winning local game has no response.')
    else:
        for a,b in pairs:
            if deleted_x==a:reply=b;break
            if deleted_x==b:reply=a;break
        if reply is None:
            # The added X mark is outside every active resource.  An extra O
            # mark can only delete target obligations; prefer an outside cell.
            outside=empty-support
            reply=min(outside if outside else empty)

    if reply not in empty:raise ValueError('Constructed O response is occupied.')
    updated=list(masks)
    for p in (deleted_x,reply):
        q=transform(p,axis);updated[q%5]&=~(1<<(q//5))
    result=[axis,updated]
    # This final independent check verifies the actual, not virtual, position.
    check_cert(set(x),set(o)|{reply},result)
    return reply,result

def verify_record(d):
    """Verify both a virtual defense and its recorded ordinary response."""
    x=set(d['x']);o=set(d['o']);p=d['deleted_x']
    reply,cert=lift_response(x,o,p,d['virtual_certificate'])
    if 'reply' in d:
        assert d['reply']==reply and d['certificate']==json.loads(json.dumps(cert))
    return reply,cert

if __name__=='__main__':
    if not __debug__:raise SystemExit('Run this checker with assertions enabled.')
    for filename in sys.argv[1:]:
        d=json.loads(Path(filename).read_text())
        print(filename,verify_record(d))
