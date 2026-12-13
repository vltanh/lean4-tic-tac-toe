"""Shape and actual-board checks for pure leaves of the fixed counter."""
if not __debug__:raise RuntimeError("Assertions required")
if __package__:from . import domains as d
else:import domains as d
def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    axis,masks=cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(m) is int and 0<=m<1<<25 for m in masks)
def normalize(row):
    assert isinstance(row,list) and len(row)==3
    o,axis,masks=row;oo=d.cells(o)
    assert o==sorted(oo) and len(oo)==8 and d.H8_BEFORE<oo and not oo&d.H8_BASE
    flat([axis,masks]);assert not d.won(oo)
    return [list(o),axis,list(masks)]
def legal_reply(x,o,q):
    x,o=d.cells(x),d.cells(o)
    return not x&o and not d.won(x) and type(q) is int and q in d.BOARD-x-o
