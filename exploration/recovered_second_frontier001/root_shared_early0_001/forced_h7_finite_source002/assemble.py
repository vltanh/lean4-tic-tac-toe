"""Assemble a literal candidate domain; validation is performed by separate cold gates."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import hashlib
from pathlib import Path
import subprocess
if __package__:
    from . import common as b
    from . import policy as p
else:
    import common as b
    import policy as p
d=b.d
PRESERVED=(748,1369,1438,246903)
ORIGINAL013=(1444,38578,42546,103098,104248,140876,171301,181797,197571,198061,246791,246904)
ORIGINAL015=(106877,108032,123740,203431,203833)

def xy(cell):
    assert type(cell) is int and cell in d.BOARD
    return 25*(cell//5%5)+5*(cell//25)+cell%5

def xy_flat(cert):
    p.flat(cert);axis,masks=cert;new_axis=(1,0,2)[axis];result=[0]*5
    for cell in d.BOARD:
        coord=(cell//25,cell//5%5,cell%5)
        local=[coord[j] for j in range(3) if j!=axis]
        if masks[coord[axis]]&(1<<(5*local[0]+local[1])):
            target=xy(cell);xyz=(target//25,target//5%5,target%5)
            planar=[xyz[j] for j in range(3) if j!=new_axis]
            result[xyz[new_axis]]|=1<<(5*planar[0]+planar[1])
    return [new_axis,result]

def xy_node(node):
    assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
    assert node["unknown"]==[] and isinstance(node["book"],dict)
    x,o=d.cells(node["x"]),d.cells(node["o"]);book={}
    assert node["x"]==sorted(x) and node["o"]==sorted(o)
    for key,pair in node["book"].items():
        xp=int(key);assert str(xp)==key and xp in d.BOARD
        assert isinstance(pair,list) and len(pair)==2
        q,child=pair
        mapped=xy_node(child) if isinstance(child,dict) else "OWIN" if child=="OWIN" else xy_flat(child)
        book[str(xy(xp))]=[xy(q),mapped]
    return {"x":sorted(map(xy,x)),"o":sorted(map(xy,o)),"book":book,"unknown":[]}

def expected_records(spec):
    originals={"preserved4":spec["preserved_input"],**spec["origin_inputs"]}
    rosters={"preserved4":PRESERVED,"original013":ORIGINAL013,"original015":ORIGINAL015}
    result={}
    for name,pin in originals.items():
        value=b.load(b.safe(pin["path"]),1<<20)
        assert value["format"]=="ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"
        assert value["candidate_only"] is True and value["complete_source"] is False
        assert value["frame"]==d.frame() and isinstance(value["entries"],list)
        assert [row["index"] for row in value["entries"]]==list(rosters[name])
        for row in value["entries"]:
            assert set(row)=={"index","reply","node"} and row["index"] not in result
            result[row["index"]]=row
    assert len(result)==21 and 753 not in result
    assert frozenset(map(xy,d.BASE))==d.BASE and frozenset(map(xy,d.BEFORE))==d.BEFORE
    assert {frozenset(map(xy,line)) for line in d.LINES}==set(d.LINES)
    donor=result[123740]
    mapped={"index":753,"reply":xy(donor["reply"]),"node":xy_node(donor["node"])}
    assert xy_node(mapped["node"])==donor["node"] and xy(mapped["reply"])==donor["reply"]
    assert d.index_of(mapped["node"]["x"])==753
    result[753]=mapped
    assert tuple(sorted(result))==d.INDICES
    return [result[i] for i in d.INDICES]

def normalized(records):
    roots=[];nodes=[]
    def add(node):
        identifier=len(nodes);nodes.append(None);edges=[]
        for xp in sorted(map(int,node["book"])):
            q,child=node["book"][str(xp)]
            if isinstance(child,dict):edge=[xp,q,0,add(child)]
            elif child=="OWIN":edge=[xp,q,2]
            else:
                axis,masks=child;edge=[xp,q,1,axis,*masks]
            edges.append(edge)
        nodes[identifier]=(node,edges);return identifier
    for row in records:roots.append((row["index"],row["reply"],add(row["node"])))
    output=["FORCED_H7_FINITE_V1 "+str(len(roots))+" "+str(len(nodes))]
    for root in roots:output.append("R "+" ".join(map(str,root)))
    for identifier,(node,edges) in enumerate(nodes):
        x,o=node["x"],node["o"]
        output.append("N "+" ".join(map(str,(identifier,len(x),*x,len(o),*o,len(edges)))))
        output.extend("E "+" ".join(map(str,edge)) for edge in edges)
    return ("\n".join(output)+"\n").encode()

def build_native(folder):
    path=Path(folder)/"source_check"
    subprocess.run(["g++","-O3","-std=c++20",str(b.HERE/"source_check.cpp"),"-o",str(path)],
        check=True,timeout=120)
    return path

def assemble(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs")
    out.mkdir(parents=True,exist_ok=True)
    assert not any((out/name).exists() for name in (*b.DATA,"verified.json"))
    initial=b.initial_inputs(spec);candidate=b.load(b.safe(spec["candidate_input"]["path"]),2<<20)
    assert candidate["format"]=="ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"
    assert candidate["candidate_only"] is True and candidate["complete_source"] is False
    assert candidate["frame"]==d.frame() and isinstance(candidate["entries"],list)
    assert candidate["target_indices"]==list(d.INDICES) and candidate["unknown"]==[]
    records=candidate["entries"]
    assert records==expected_records(spec)
    entries=[];combined=p.empty_stats();chunks=[];offset=0
    for row in records:
        assert set(row)=={"index","reply","node"}
        i=row["index"];stats,signature=p.root_stats(i,{"reply":row["reply"],"node":row["node"]})
        raw=b.encoded(row);assert 0<len(raw)<=b.MAX_POLICY_BYTES
        entries.append({"index":i,"reply":row["reply"],"remaining":stats["max_remaining"],
            "offset":offset,"bytes":len(raw),"sha256":hashlib.sha256(raw).hexdigest(),
            "statistics":stats,"terminal_sha256":signature,"input":spec["candidate_input"]["path"]})
        offset+=len(raw);assert offset<=b.MAX_POLICIES_BYTES
        chunks.append(raw);p.add_stats(combined,stats)
    assert combined==d.statistics()
    policy_bytes=b"".join(chunks);b.exact(out/"finite.policies.jsonl",policy_bytes)
    index={"format":"FORCED-H7-FINITE-INDEX-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"root_count":len(entries),"statistics":combined,
        "policies":b.meta(out/"finite.policies.jsonl"),"entries":entries}
    description={"format":"FORCED-H7-FINITE-DATA-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":combined,
        "preserved_input":b.part(spec["preserved_input"]),
        "origin_inputs":{key:b.part(pin) for key,pin in spec["origin_inputs"].items()}}
    b.exact(out/"finite.index.json",b.encoded(index));b.exact(out/"source.json",b.encoded(description))
    b.exact(out/"source.txt",normalized(records));b.data(spec,out);b.recheck(initial)
    report={"format":"FORCED-H7-FINITE-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":combined,"data":b.data_inputs(out),
        "original21_values_unchanged":True,"whole_tree_XY_123740_to753":True,
        "candidate_validity_inherited":False}
    b.exact(out/"assembly.json",b.encoded(report));return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();result=assemble(b.authority(args.authority_sha256),args.output.resolve())
    print(b.encoded({"statistics":result["statistics"],"complete_source":False}).decode(),end="",flush=True)
