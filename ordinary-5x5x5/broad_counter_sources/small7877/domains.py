"""Exact H8 obligations below a pinned, explicitly partial H7 candidate.
This file imports no discovery code and never promotes a saved token to proof.
"""
if not __debug__:
    raise RuntimeError("Assertions are required.")
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import argparse, hashlib, json, os

ROOT=next(p for p in Path(__file__).resolve().parents
          if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
CASE=ROOT/"ordinary-5x5x5"
BOARD=frozenset(range(125))
BASE=frozenset((0,1,91))
BEFORE=frozenset((4,20,33,43,62,104))
SOURCE={"bytes":235162,"sha256":"c2a195006ffb18eb5bedb1bdf975c5aa6a1278230beb3bb7d2535a78410c6b01"}
SOURCE_BLOB="cf6849c894c7291d6b6fda63f3e551377d709d30"
SPECIAL=frozenset((0,1,21,31,41,81,91))
FORMAT="BROAD-SMALL-H8-DOMAINS-V1"

def unique(pairs):
    out={}
    for k,v in pairs:
        if k in out: raise ValueError("Duplicate JSON key")
        out[k]=v
    return out

def read(path, limit=16<<20):
    raw=Path(path).read_bytes()
    assert len(raw)<=limit
    def reject(_): raise ValueError("Nonfinite JSON")
    return json.loads(raw,object_pairs_hook=unique,parse_constant=reject)

def encoded(obj):
    return (json.dumps(obj,sort_keys=True,separators=(",",":"))+"\n").encode()

def meta(path):
    raw=Path(path).read_bytes()
    return {"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest()}

def atomic(path,obj,immutable=False):
    path=Path(path);raw=encoded(obj);path.parent.mkdir(parents=True,exist_ok=True)
    if immutable and path.exists():
        assert path.read_bytes()==raw,("Immutable file changed",str(path))
        return
    tmp=path.with_name(path.name+".next")
    with tmp.open("wb") as f:
        f.write(raw);f.flush();os.fsync(f.fileno())
    tmp.replace(path)

def make_lines():
    answer=set()
    for direction in product((-1,0,1),repeat=3):
        if next((v for v in direction if v),0)!=1: continue
        for start in product(range(5),repeat=3):
            if all(0<=a+4*b<5 for a,b in zip(start,direction)):
                answer.add(tuple(sorted(sum((start[k]+t*direction[k])*(25,5,1)[k]
                                            for k in range(3)) for t in range(5))))
    assert len(answer)==109
    return tuple(sorted(answer))
LINES=tuple(map(frozenset,make_lines()))
LINE_BITS=tuple(sum(1<<p for p in e) for e in LINES)

def bits(cells): return sum(1<<p for p in cells)

def classify_bits(x,o):
    holes=set();tails=[]
    for e in LINE_BITS:
        if e&o: continue
        n=(e&x).bit_count()
        if n==5:return "X_win",()
        if n==4:holes.add((e&~x).bit_length()-1)
        elif n==3:tails.append(e&~x)
    if holes:return "four",tuple(sorted(holes))
    if any(a!=b and a&b for i,a in enumerate(tails) for b in tails[:i]):
        return "fork",()
    return "quiet",()

def classify(x,o=BEFORE): return classify_bits(bits(x),bits(o))

def expected_h7():
    shared=BASE|{41,83}
    roots={tuple(sorted(shared|set(pair)))
           for pair in combinations(sorted(BOARD-shared-BEFORE),2)}
    assert len(roots)==6441
    for ghost,mate,expected in ((41,83,724),(83,41,712)):
        fixed=BASE|{ghost};o=BEFORE|{mate}
        xb,ob=bits(fixed),bits(o)
        variables=sorted(BOARD-fixed-o);literal=[]
        for triple in combinations(variables,3):
            kind,_=classify_bits(xb|bits(triple),ob)
            if kind in ("four","fork"):
                literal.append(tuple(sorted(fixed|set(triple))))
        assert len(literal)==expected,(ghost,len(literal))
        roots.update(literal)
    assert len(roots)==7877
    return [list(x) for x in sorted(roots)]

def candidate(path):
    assert meta(path)==SOURCE,("Wrong frozen H7 input",meta(path))
    obj=read(path)
    assert obj["candidate_only"] is True and obj["complete_source"] is False
    assert obj["base_x"]==sorted(BASE) and obj["before_o6"]==sorted(BEFORE)
    roots,tokens,rows=obj["roots"],obj["coverage"],obj["supports"]
    assert len(roots)==len(tokens)==7877 and len(rows)==580
    assert roots==sorted(roots) and len({tuple(x) for x in roots})==7877
    assert all(type(t)is int and 0<=t<=len(rows) for t in tokens)
    assert sum(bool(t) for t in tokens)==7239
    for x in roots:
        assert len(x)==7 and x==sorted(set(x)) and set(x)<=BOARD
        assert BASE<=set(x) and not set(x)&BEFORE and classify(x)[0]!="X_win"
    return obj

def build(obj, full_h7=False):
    if full_h7:assert obj["roots"]==expected_h7()
    grouped={};parent_counts=Counter()
    for index,(values,token) in enumerate(zip(obj["roots"],obj["coverage"])):
        if token:continue
        x=frozenset(values);kind,holes=classify(x)
        parent_counts[kind]+=1
        if kind=="four":
            assert len(holes)==1
            reply=holes[0]
        else:
            assert kind=="fork"
            reply=61 if x==SPECIAL else 16
        assert reply in BOARD-x-BEFORE
        group=grouped.setdefault(reply,{"reply":reply,"before":sorted(BEFORE|{reply}),
                                       "parents":[],"roots":set()})
        group["parents"].append({"index":index,"x":values,"kind":kind})
        legal=BOARD-x-frozenset(group["before"])
        assert len(legal)==111
        group["roots"].update(tuple(sorted(x|{p})) for p in legal)
    assert dict(parent_counts)=={"four":631,"fork":7}
    groups=[];all_counts=Counter()
    for reply,group in sorted(grouped.items()):
        roots=sorted(group["roots"])
        base=set(roots[0]).intersection(*(set(x) for x in roots[1:]))
        degree=8-len(base)
        assert 1<=degree<=5
        counts=Counter()
        for x in roots:
            kind,holes=classify(x,group["before"])
            assert kind in ("quiet","four") and len(holes)<=1
            counts[kind]+=1
        all_counts.update(counts)
        groups.append({**group,"roots":[list(x) for x in roots],"base":sorted(base),
                       "degree":degree,"counts":dict(sorted(counts.items()))})
    assert len(groups)==45 and sum(len(g["parents"]) for g in groups)==638
    assert sum(len(g["roots"]) for g in groups)==47147
    assert dict(all_counts)=={"quiet":47088,"four":59}
    return {"format":FORMAT,"candidate_only":True,"complete_source":False,
            "candidate":SOURCE,"candidate_git_blob":SOURCE_BLOB,
            "base_x":sorted(BASE),"before_o6":sorted(BEFORE),
            "required_parents":638,"ordered_child_bindings":638*111,
            "distinct_h8":47147,"counts":dict(sorted(all_counts.items())),
            "groups":groups}

def load(domain_path,candidate_path):
    obj=candidate(candidate_path);data=read(domain_path)
    assert data==build(obj), "H8 domain differs from actual frozen parents."
    return data,obj

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--candidate",type=Path,required=True)
    p.add_argument("--output",type=Path,required=True)
    args=p.parse_args()
    data=build(candidate(args.candidate),full_h7=True)
    atomic(args.output,data,immutable=True)
    print(json.dumps({"domain":meta(args.output),"parents":638,"groups":45,
                      "distinct_h8":47147,"counts":data["counts"],
                      "source_complete":False},sort_keys=True),flush=True)
