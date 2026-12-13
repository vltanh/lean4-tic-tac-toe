"""Actual-board finite books, pure leaves and ordinary OWIN leaves."""
if not __debug__:raise RuntimeError("Assertions required")
import hashlib
import json
if __package__:from . import domains as d
else:import domains as d

MAX_REMAINING=2

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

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

def empty_stats():
    return {"roots":0,"root_child_bindings":0,"finite_nodes":0,"callbacks":0,
        "terminals":0,"pure_terminals":0,"OWIN_terminals":0,"max_remaining":0}

def add_stats(total,part):
    assert set(total)==set(part)==set(empty_stats())
    for key in total:
        if key=="max_remaining":total[key]=max(total[key],part[key])
        else:total[key]+=part[key]

def walk(node,x,o,leaf,stats,level=0,path=()):
    x,o=d.cells(x),d.cells(o)
    assert not x&o and len(x)==len(o)==7+level and not d.won(x) and not d.won(o)
    assert level<MAX_REMAINING
    assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
    assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
    legal=d.BOARD-x-o;assert len(legal)==111-2*level
    assert isinstance(node["book"],dict) and set(node["book"])=={str(v) for v in legal}
    stats["finite_nodes"]+=1;depth=1
    for xp in sorted(legal):
        pair=node["book"][str(xp)];assert isinstance(pair,list) and len(pair)==2
        q,child=pair;xx=x|{xp}
        # X moves first. An O win cannot excuse a preceding actual X win.
        assert legal_reply(xx,o,q)
        oo=o|{q};stats["callbacks"]+=1
        if level==0:stats["root_child_bindings"]+=1
        if isinstance(child,dict):
            depth=max(depth,1+walk(child,xx,oo,leaf,stats,level+1,path+(xp,)))
        else:
            if child=="OWIN":
                assert d.won(oo);stats["OWIN_terminals"]+=1
            else:
                flat(child);stats["pure_terminals"]+=1
            stats["terminals"]+=1
            leaf(xx,oo,child,path+(xp,))
    assert depth<=MAX_REMAINING-level
    return depth

def root_stats(index,entry,terminal=None):
    assert type(index) is int and 0<=index<d.TOTAL
    assert isinstance(entry,dict) and set(entry)=={"reply","node"}
    x=d.decode(index);q=entry["reply"]
    assert legal_reply(x,d.BEFORE,q)
    stats=empty_stats();stats["roots"]=1;digest=hashlib.sha256()
    def consume(xx,oo,cert,path):
        digest.update(encoded([sorted(xx),sorted(oo),cert]))
        if terminal is not None:terminal(xx,oo,cert,path)
    stats["max_remaining"]=walk(entry["node"],x,d.BEFORE|{q},consume,stats)
    assert stats["terminals"]==stats["pure_terminals"]+stats["OWIN_terminals"]
    return stats,digest.hexdigest()
