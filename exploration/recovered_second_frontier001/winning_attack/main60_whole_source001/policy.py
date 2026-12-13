"""Actual-board finite policy structure for the complete local main60 domain."""
if not __debug__:
    raise RuntimeError("Assertions required")
import hashlib
import json
if __package__:
    from . import domains as d
else:
    import domains as d

FINITE_EXPECTED={"roots":3125,"root_child_bindings":346875,"terminals":358755,
                 "callbacks":358865,"finite_nodes":3235,"max_remaining":2}
BASELINE_DIRECT=7153175
QUIET_FLATS=3934
DIRECT_ROOTS=7157109
FINITE_ROOTS=3125
assert DIRECT_ROOTS+FINITE_ROOTS==d.NONWINNING

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def flat(cert):
    assert isinstance(cert,list) and len(cert)==2
    axis,masks=cert
    assert type(axis) is int and axis in range(3)
    assert isinstance(masks,list) and len(masks)==5
    assert all(type(m) is int and 0<=m<1<<25 for m in masks)

def normalize(row):
    assert isinstance(row,list) and len(row)==3
    oo,axis,masks=row
    o=d.cells(oo)
    assert oo==sorted(o) and len(o)==7 and d.BEFORE<o and not o&d.BASE
    flat([axis,masks])
    return [list(oo),axis,list(masks)]

def safe_reply(x,o,q):
    x,o=d.cells(x),d.cells(o)
    if x&o or type(q) is not int or q not in d.BOARD-x-o:
        return False
    xb,ob,qb=d.bits(x),d.bits(o),1<<q
    tails=[]
    for m in d.MASKS:
        if m&ob:
            continue
        n=(m&xb).bit_count()
        if n==5:
            return False
        if n==4 and m&~xb!=qb:
            return False
        if n==3:
            tail=m&~xb
            if any(tail!=old and tail&old and not (tail|old)&qb for old in tails):
                return False
            tails.append(tail)
    return True

def empty_stats():
    return {"roots":0,"root_child_bindings":0,"terminals":0,
            "callbacks":0,"finite_nodes":0,"max_remaining":0}

def add_stats(total,part):
    assert set(total)==set(part)==set(FINITE_EXPECTED)
    for key in ("roots","root_child_bindings","terminals","callbacks","finite_nodes"):
        total[key]+=part[key]
    total["max_remaining"]=max(total["max_remaining"],part["max_remaining"])

def walk(node,x,o,leaf,stats,level=0,path=()):
    """Exhaust actual children; terminal validity is checked separately."""
    x,o=d.cells(x),d.cells(o)
    assert not x&o and len(x)==len(o) and not d.won(x)
    assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
    assert node["x"]==sorted(x) and node["o"]==sorted(o) and node["unknown"]==[]
    assert level<2 and len(x)==7+level
    legal=d.BOARD-x-o
    assert len(legal)==111-2*level
    assert isinstance(node["book"],dict) and set(node["book"])=={str(p) for p in legal}
    stats["finite_nodes"]+=1
    depth=1
    for xp in sorted(legal):
        pair=node["book"][str(xp)]
        assert isinstance(pair,list) and len(pair)==2
        q,child=pair;xx=x|{xp}
        assert safe_reply(xx,o,q)
        oo=o|{q}
        stats["callbacks"]+=1
        if level==0:
            stats["root_child_bindings"]+=1
        if isinstance(child,dict):
            depth=max(depth,1+walk(child,xx,oo,leaf,stats,level+1,path+(xp,)))
        else:
            flat(child);stats["terminals"]+=1
            leaf(xx,oo,child,path+(xp,))
    assert depth<=2-level
    return depth

def root_stats(index,entry,terminal=None):
    assert type(index) is int and 0<=index<d.TOTAL
    assert isinstance(entry,dict) and set(entry)=={"reply","node"}
    x=d.decode(index);q=entry["reply"]
    assert safe_reply(x,d.BEFORE,q)
    assert d.classify(x)[0] in (2,3)
    result=empty_stats();result["roots"]=1
    signature=hashlib.sha256()
    def consume(xx,oo,cert,path):
        signature.update(encoded([sorted(xx),sorted(oo),cert]))
        if terminal is not None:
            terminal(xx,oo,cert,path)
    result["max_remaining"]=walk(entry["node"],x,d.BEFORE|{q},consume,result)
    return result,signature.hexdigest()
