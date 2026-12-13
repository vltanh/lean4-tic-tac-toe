"""Flat certificate shape and actual-board legal replies; validity is checked by the cold gate."""
if not __debug__:raise RuntimeError("Assertions required")
if __package__:from . import domains as d
else:import domains as d

def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    axis,masks=cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(mask) is int and 0<=mask<1<<25 for mask in masks)

def normalize(row):
    assert isinstance(row,list) and len(row)==3
    raw,axis,masks=row;o=d.cells(raw)
    assert raw==sorted(o) and len(o)==7 and d.BEFORE<o and not o&d.BASE
    flat([axis,masks]);return [list(raw),axis,list(masks)]

def legal_reply(x,o,q):
    x,o=d.cells(x),d.cells(o)
    return not x&o and not d.won(x) and type(q) is int and q in d.BOARD-x-o

