"""The exact 7,877-root small source, with pure one-response H8 continuations.

A source policy never stops at a virtual O win. The caller may separately stop
on an actual O win. Public construction requires a hash-matching full receipt.
"""
if not __debug__: raise RuntimeError("Assertions are required.")
import importlib.util,json,sys
from pathlib import Path
HERE=Path(__file__).resolve().parent
_spec=importlib.util.spec_from_file_location("broad_small_mixed_domains",HERE/"domains.py")
d=importlib.util.module_from_spec(_spec);sys.modules[_spec.name]=d;_spec.loader.exec_module(d)
sys.path[:0]=[str(d.CASE),str(d.CASE/"strategy_extensions")]
from early81_guard import proof
from three_round import verify as v
from delayed_counter import response

def flat(cert):
    return (isinstance(cert,list) and len(cert)==2 and type(cert[0])is int
            and cert[0]in range(3) and isinstance(cert[1],list) and len(cert[1])==5
            and all(type(m)is int and 0<=m<1<<25 for m in cert[1]))

def allocation(row,before):
    assert isinstance(row,list) and len(row)==3 and flat(row[1:])
    o,axis,masks=row
    assert isinstance(o,list) and o==sorted(set(o))
    assert all(type(p)is int and p in d.BOARD for p in o)
    oo=frozenset(o);assert len(oo)==len(before)+1 and before<oo
    q,=oo-before
    return oo,q,[axis,list(masks)]

def cells(values):
    assert isinstance(values,list) and values==sorted(set(values))
    assert all(type(p)is int and p in d.BOARD for p in values)
    return frozenset(values)

def pure_node(x,o,certificate,reply):
    x,o=frozenset(x),frozenset(o)
    assert len(x)==len(o) and not x&o and x<=d.BOARD and o<=d.BOARD
    assert not v.won(x) and flat(certificate)
    assert type(reply)is int and reply in o
    return {"mode":"pure","remaining":0,"x":sorted(x),"o":sorted(o),
            "reply":reply,"certificate":[certificate[0],list(certificate[1])]}

class Family:
    def __init__(self,root=None,*,require_receipt=True):
        self.root=(Path(root) if root is not None else HERE/"complete").resolve()
        self.root.relative_to(d.ROOT)
        manifest=d.read(self.root/"manifest.json")
        assert manifest["format"]=="BROAD-SMALL-MIXED-MANIFEST-V1"
        assert manifest["complete_candidate"]is True
        files=manifest["files"]
        assert isinstance(files,dict) and "main.json"in files and "domain.json"in files
        for name,pin in files.items():
            assert "/"not in name and "\\"not in name and name.endswith(".json")
            path=self.root/name;assert path.resolve().parent==self.root
            assert d.meta(path)==pin,("Changed source input",name)
        domain,main=d.load(self.root/"domain.json",self.root/"main.json")
        expected={"main.json","domain.json"}|{f"group_{g['reply']:03d}.json" for g in domain["groups"]}
        assert set(files)==expected
        assert set(p.name for p in self.root.glob("*.json"))<=expected|{"manifest.json","verified.json"}
        assert manifest["h7_positions"]==7877 and manifest["direct_h7"]==7239
        assert manifest["deferred_h7"]==638 and manifest["h8_positions"]==47147
        assert manifest["ordered_h8_bindings"]==70818
        self.domain,self.main,self.manifest=domain,main,manifest
        self.roots=tuple(map(frozenset,main["roots"]))
        self.index={x:i for i,x in enumerate(self.roots)}
        assert len(self.index)==7877
        self.direct=[allocation(row,d.BEFORE) for row in main["supports"]]
        assert set(main["coverage"])-{0}==set(range(1,len(self.direct)+1))
        self.groups={};self.parents={}
        for g in domain["groups"]:
            q=g["reply"];before=frozenset(g["before"])
            table=d.read(self.root/f"group_{q:03d}.json")
            assert table["format"]=="BROAD-SMALL-H8-TABLE-V1"
            assert table["reply"]==q and table["before_o7"]==g["before"]
            assert table["base_x"]==g["base"] and table["degree"]==g["degree"]
            tokens,rows=table["coverage"],table["supports"]
            assert len(tokens)==len(g["roots"]) and rows
            assert all(type(t)is int and 1<=t<=len(rows) for t in tokens)
            assert set(tokens)==set(range(1,len(rows)+1))
            compiled=[allocation(row,before) for row in rows]
            # Canonical tuples keep all47,147 lookup keys within the replay memory bound.
            lookup={tuple(x):i for i,x in enumerate(g["roots"])}
            assert len(lookup)==len(g["roots"])
            self.groups[q]={"geometry":g,"table":table,"rows":compiled,"lookup":lookup}
            for parent in g["parents"]:
                i=parent["index"]
                assert i not in self.parents and not main["coverage"][i]
                assert self.roots[i]==frozenset(parent["x"])
                self.parents[i]=q
        zeros={i for i,t in enumerate(main["coverage"]) if not t}
        assert set(self.parents)==zeros and len(zeros)==638
        self.pins=self.proof_inputs()
        if require_receipt:
            receipt=d.read(self.root/"verified.json")
            assert receipt["format"]=="BROAD-SMALL-MIXED-VERIFIED-V1"
            assert receipt["complete_source"]is True
            assert receipt["pure_semantics"]is True and receipt["maximum_handoff_round"]==8
            assert receipt["fresh_source_replay"]is True and receipt["actual_parent_binding_gate"]is True
            assert receipt["h7_positions"]==7877 and receipt["h8_positions"]==47147
            assert receipt["ordered_h8_bindings"]==70818
            assert receipt["proof_inputs"]==self.pins
        self.require_receipt=require_receipt

    def proof_inputs(self):
        paths=[HERE/n for n in ("domains.py","combined_source.py","combined_contract.py","verify_combined.py")]
        paths += [self.root/"manifest.json"]+[self.root/n for n in self.manifest["files"]]
        paths += [d.CASE/"early81_guard/proof.py",d.CASE/"early81_guard/__init__.py"]
        paths += [d.CASE/n for n in proof.SHARED]
        # Importing the runtime may execute package initializers as well.
        for path in tuple(paths):
            for parent in path.parents:
                if parent==d.ROOT:break
                init=parent/"__init__.py"
                if init.is_file():paths.append(init)
        return {str(p.resolve().relative_to(d.ROOT)):d.meta(p) for p in sorted(set(paths))}

    def _book(self,index):
        q=self.parents[index];x=self.roots[index];o=d.BEFORE|{q}
        assert q in d.BOARD-x-d.BEFORE and len(x)==len(o)==7
        return {"mode":"book","remaining":1,"parent":index,"group":q,
                "x":sorted(x),"o":sorted(o),"reply":q}

    def start(self,x7):
        x=frozenset(x7)
        assert all(type(p)is int for p in x)
        assert len(x)==7 and x in self.index and not x&d.BEFORE and not v.won(x)
        index=self.index[x];token=self.main["coverage"][index]
        if not token:return self._book(index)
        o,q,cert=self.direct[token-1]
        assert q in d.BOARD-x-d.BEFORE and not x&o
        return pure_node(x,o,cert,q)

    def advance(self,node,xp):
        assert isinstance(node,dict) and type(xp)is int
        mode=node["mode"]
        if mode=="book":
            index=node["parent"]
            assert type(index)is int and index in self.parents
            assert node==self._book(index),"Book is not the exact post-O7 node."
            x,o=cells(node["x"]),cells(node["o"])
            assert xp in d.BOARD-x-o
            xx=x|{xp};assert len(xx)==8 and not v.won(xx)
            group=self.groups[node["group"]]
            assert o==frozenset(group["geometry"]["before"])
            i=group["lookup"][tuple(sorted(xx))];token=group["table"]["coverage"][i]
            oo,q,cert=group["rows"][token-1]
            assert o<oo and oo-o=={q} and q in d.BOARD-xx-o
            return pure_node(xx,oo,cert,q)
        if mode=="pure":
            assert node["remaining"]==0
            x,o=cells(node["x"]),cells(node["o"])
            assert len(x)==len(o) and not x&o and not v.won(x)
            assert flat(node["certificate"])
            assert type(node["reply"])is int and node["reply"]in o
            assert xp in d.BOARD-x-o
            xx=x|{xp};assert not v.won(xx)
            q,cert=response.defensive_response(xx,o,xp,node["certificate"])
            if q is None:
                assert cert=="DRAW" and xx|o==d.BOARD
                assert len(xx)==63 and len(o)==62 and not v.won(xx)
                return {"mode":"DRAW","remaining":0,"x":sorted(xx),
                        "o":sorted(o),"reply":None}
            assert type(q)is int and q in d.BOARD-xx-o
            return pure_node(xx,o|{q},cert,q)
        raise AssertionError("A terminal or unknown source policy cannot advance.")

def start(x7,family):
    return family.start(x7)

def advance(node,xp,family):
    return family.advance(node,xp)
