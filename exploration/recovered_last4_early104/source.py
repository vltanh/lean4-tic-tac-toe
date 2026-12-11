"""Exact pure LocalBooks for the two early104 companion frames.

Default construction requires a complete hash-matching fresh source receipt.
No discovery module is imported. Virtual O wins never terminate a pure source.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from copy import deepcopy
from math import comb
from pathlib import Path
import sys
if __package__:
    from . import domains as d
else:
    import domains as d
sys.path[:0]=[str(d.CASE),str(d.CASE/"strategy_extensions")]
from early81_guard import proof
HERE=d.HERE

def flat(cert):
    return (isinstance(cert,list)and len(cert)==2 and type(cert[0])is int
            and cert[0]in range(3)and isinstance(cert[1],list)and len(cert[1])==5
            and all(type(m)is int and 0<=m<1<<25 for m in cert[1]))

def proof_inputs(root):
    root=Path(root).resolve()
    paths=[HERE/"__init__.py",HERE/"domains.py",HERE/"source.py",HERE/"verify.py",root/"source.json",
           d.CASE/"early81_guard/proof.py"]+[d.CASE/name for name in proof.SHARED]
    return {str(p.relative_to(d.ROOT)):d.meta(p)for p in sorted(set(paths))}

def completed_receipt(ghost,root):
    path=Path(root)/"verified.json"
    if not path.is_file():raise RuntimeError("The complete early104 source receipt is missing.")
    report=d.read(path)
    assert report["format"]=="LAST4-EARLY104-SOURCE-VERIFIED-V1"
    assert report["complete_source"]is True and report["ghost"]==ghost
    assert report["positions"]==6441 and report["quiet"]==6435 and report["fours"]==6
    assert report["H6_roots"]==114 and report["H6_H7_bindings"]==12882
    assert report["maximum_source_handoff_round"]==8
    assert report["pins"]==proof_inputs(root)
    return report

class _Family:
    """Internal raw-data loader used only by the independent fresh verifier."""
    def __init__(self,ghost,root):
        assert type(ghost)is int and ghost in d.GHOSTS
        self.ghost=ghost;self.root=Path(root).resolve()
        path=self.root/"source.json";assert path.stat().st_size<=16*1024*1024
        data=d.read(path)
        assert set(data)=={"format","candidate_only","ghost","base_x","before_o6",
                           "supports","coverage","late"}
        assert data["format"]=="LAST4-EARLY104-ORIGINALS-AND-BOOKS-V1"
        assert data["candidate_only"]is True and data["ghost"]==ghost
        self.frame=d.frame(ghost);self.base=self.frame["base"];self.before=self.frame["before"]
        self.variables=self.frame["variables"];self.roots=self.frame["roots"]
        assert data["base_x"]==sorted(self.base)and data["before_o6"]==sorted(self.before)
        self.rows=data["supports"];self.coverage=data["coverage"]
        assert len(self.coverage)==6441
        assert all(type(t)is int and 0<=t<=len(self.rows)for t in self.coverage)
        assert set(self.coverage)-{0}==set(range(1,len(self.rows)+1))
        self.late={int(k):v for k,v in data["late"].items()}
        assert {str(k)for k in self.late}==set(data["late"])
        assert set(self.late)=={i for i,t in enumerate(self.coverage)if not t}
        assert 1056 in self.late
        for row in self.rows:
            assert isinstance(row,list)and len(row)==3
            oo,axis,masks=row;o=frozenset(oo)
            assert all(type(p)is int and p in d.BOARD for p in oo)
            assert oo==sorted(o)and len(o)==7 and self.before<o and not o&self.base
            assert flat([axis,masks])
        for index,item in self.late.items():
            assert set(item)=={"reply","node"}
            assert type(index)is int and 0<=index<6441
            x=self.roots[index];q=item["reply"];node=item["node"]
            assert type(q)is int and q in d.BOARD-x-self.before
            holes=d.status(x,self.before)["holes"];assert not holes or holes==[q]
            assert set(node)=={"x","o","book","unknown"}
            assert node["x"]==sorted(x)and node["o"]==sorted(self.before|{q})
            assert node["unknown"]==[]
            children=d.BOARD-x-self.before-{q}
            assert set(node["book"])==set(map(str,children))and len(children)==111
            for p in children:
                entry=node["book"][str(p)]
                assert isinstance(entry,list)and len(entry)==2
                r,cert=entry
                assert type(r)is int and r in children-{p}and flat(cert)

    def index(self,x7):
        x=frozenset(x7)
        assert len(x)==7 and self.base<=x and not x&self.before
        i,j=sorted(self.variables.index(p)for p in x-self.base)
        index=i+comb(j,2);assert self.roots[index]==x
        return index

    def start(self,x6):
        x=frozenset(x6)
        assert len(x)==6 and self.base<=x and not x&self.before
        assert not proof.v.won(x)
        return {"mode":"dispatch","ghost":self.ghost,"remaining":2,
                "x":sorted(x),"o":sorted(self.before)}

    def reply(self,x7):
        index=self.index(x7);x=self.roots[index];token=self.coverage[index]
        if token:
            oo,axis,masks=self.rows[token-1];o=frozenset(oo);q,=o-self.before
            assert q in d.BOARD-x-self.before
            holes=d.status(x,self.before)["holes"];assert not holes or holes==[q]
            return q,{"mode":"pure","x":sorted(x),"o":sorted(o),"remaining":0,
                      "certificate":[axis,list(masks)]}
        item=self.late[index];q=item["reply"];node=deepcopy(item["node"])
        return q,{"mode":"book","x":sorted(x),"o":node["o"],"remaining":1,"node":node}

    def step(self,policy,xp):
        x,o=frozenset(policy["x"]),frozenset(policy["o"])
        assert len(x)==len(o)and not x&o
        assert type(xp)is int and xp in d.BOARD-x-o
        xx=x|{xp};assert not proof.v.won(xx)
        mode=policy["mode"]
        if mode=="dispatch":
            assert policy==self.start(x)
            return self.reply(xx)
        if mode=="book":
            _,expected=self.reply(x)
            assert policy==expected and policy["remaining"]==1
            q,cert=deepcopy(policy["node"]["book"][str(xp)])
            assert q in d.BOARD-xx-o
            proof.v.check_cert(set(xx),set(o|{q}),cert)
        else:
            assert mode=="pure"and policy["remaining"]==0 and flat(policy["certificate"])
            q,cert=proof.response.defensive_response(xx,o,xp,policy["certificate"])
            if q is None:
                assert cert=="DRAW"and xx|o==d.BOARD and len(xx)==63 and len(o)==62
                return None,{"mode":"DRAW","remaining":0,"x":sorted(xx),"o":sorted(o)}
        assert type(q)is int and q in d.BOARD-xx-o and flat(cert)
        return q,{"mode":"pure","remaining":0,"x":sorted(xx),"o":sorted(o|{q}),
                  "certificate":cert}

class Family(_Family):
    def __init__(self,ghost,root=None):
        root=Path(root)if root is not None else HERE/f"ghost{ghost}"/"complete"
        self.receipt=completed_receipt(ghost,root)
        super().__init__(ghost,root)
    def proof_inputs(self):
        pins=proof_inputs(self.root)
        pins[str((self.root/"verified.json").relative_to(d.ROOT))]=d.meta(self.root/"verified.json")
        return pins
