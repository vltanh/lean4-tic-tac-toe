"""Bounded original-allocation catalog for the exact H8 groups; hints only."""
if not __debug__: raise RuntimeError("Assertions are required.")
from pathlib import Path
import argparse, gzip, hashlib, json, tarfile
import domains as d
from marking import flat

LIMIT=8<<20
def points(x):
    return isinstance(x,list) and all(type(p)is int and p in d.BOARD for p in x) and len(x)==len(set(x))

def collect(domain,main,paths):
    allowed={tuple(g["before"]) for g in domain["groups"]}
    h7,h8,masks=set(),set(),set()
    def retain(o,cert):
        if not flat(cert):return
        masks.update(cert[1])
        if not points(o):return
        oo=frozenset(o)
        if len(oo) not in (7,8) or not d.BEFORE<=oo or oo&d.BASE:return
        key=(tuple(sorted(oo)),cert[0],tuple(cert[1]))
        if len(oo)==7 and key[0] in allowed:h7.add(key)
        if len(oo)==8 and any(frozenset(before)<oo for before in allowed):h8.add(key)
    def walk(obj,context=None):
        if flat(obj):retain(context,obj);return
        if isinstance(obj,list):
            if len(obj)==3 and points(obj[0]) and flat(obj[1:]):
                retain(obj[0],obj[1:]);return
            if len(obj)==3 and type(obj[0])is int and flat(obj[1:]) and points(context):
                retain(context+[obj[0]],obj[1:]);return
            for item in obj:walk(item,context)
        elif isinstance(obj,dict):
            o=next((obj[k] for k in ("fixed_o","o","base_o","before_o7","before_o6")
                    if k in obj and points(obj[k])),context)
            if isinstance(obj.get("masks"),list):
                masks.update(m for m in obj["masks"] if type(m)is int and 0<=m<1<<25)
            if "certificate" in obj:retain(o,obj["certificate"])
            for key,value in obj.items():
                if key in ("coverage","roots","certificate","masks"):continue
                if key=="book" and isinstance(value,dict) and points(o):
                    for entry in value.values():
                        if isinstance(entry,list) and len(entry)==2 and type(entry[0])is int:
                            if flat(entry[1]):retain(o+[entry[0]],entry[1])
                            else:walk(entry[1],o+[entry[0]])
                        else:walk(entry,o)
                else:walk(value,o)
    for row in main["supports"]:walk(row)
    pins={};members={};total=0
    def scan(raw):
        if len(raw)>LIMIT:return
        def reject(_):raise ValueError("Nonfinite JSON")
        walk(json.loads(raw,object_pairs_hook=d.unique,parse_constant=reject))
    for path in sorted(set(Path(p).resolve() for p in paths)):
        path.relative_to(d.ROOT)
        if not path.is_file():continue
        size=path.stat().st_size
        assert size<=32<<20,("Catalog file too large",str(path))
        total+=size;assert total<=256<<20
        rel=str(path.relative_to(d.ROOT));pins[rel]=d.meta(path)
        if path.name.endswith(".tar.gz"):
            selected=[]
            with tarfile.open(path,"r|gz") as archive:
                for item in archive:
                    if item.isfile() and item.name.endswith(".json") and item.size<=LIMIT:
                        raw=archive.extractfile(item).read(LIMIT+1);assert len(raw)==item.size
                        scan(raw);selected.append({"name":item.name,"bytes":len(raw),
                                                  "sha256":hashlib.sha256(raw).hexdigest()})
            members[rel]=selected
        elif path.name.endswith(".json.gz"):
            with gzip.open(path,"rb") as f:scan(f.read(LIMIT+1))
        elif path.name.endswith(".json") and size<=LIMIT:scan(path.read_bytes())
    render=lambda rows:[[list(o),axis,list(ms)] for o,axis,ms in sorted(rows)]
    return {"format":"BROAD-SMALL-H8-ORIGINAL-HINTS-V1","candidate_only":True,
            "complete_source":False,"h7_rows":render(h7),"h8_rows":render(h8),
            "masks":sorted(masks),"inputs":pins,"archive_members":members}

def default_paths():
    result=[]
    for name in ("early81_guard","marker114_guard","general43_guard"):
        folder=d.CASE/name
        for p in folder.rglob("*"):
            if p.is_file() and p.name.endswith((".json",".json.gz",".tar.gz")):
                result.append(p)
    folder=d.ROOT/"exploration/recovered_opening_global/owns31"
    if folder.exists():
        for p in folder.rglob("*.json"):
            if "snapshots" not in p.parts and "build" not in p.parts:result.append(p)
    return result

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--domain",type=Path,required=True)
    p.add_argument("--candidate",type=Path,required=True)
    p.add_argument("--output",type=Path,required=True)
    p.add_argument("--source",type=Path,action="append",default=[])
    args=p.parse_args()
    domain,main=d.load(args.domain,args.candidate)
    from engine import limits
    with limits():
        out=collect(domain,main,default_paths()+args.source)
    out["domain"]=d.meta(args.domain);out["candidate"]=d.SOURCE
    out["collector"]=d.meta(Path(__file__))
    d.atomic(args.output,out,immutable=True)
    print(json.dumps({"catalog":d.meta(args.output),"h7_rows":len(out["h7_rows"]),
                      "h8_rows":len(out["h8_rows"]),"masks":len(out["masks"]),
                      "source_complete":False},sort_keys=True),flush=True)
