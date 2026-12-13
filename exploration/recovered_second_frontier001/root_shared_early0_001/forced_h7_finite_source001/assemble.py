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
PRESERVED=(494,897,55798,108053,127881,203837)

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
    preserved=b.load(b.safe(spec["preserved_input"]["path"]),1<<20)
    for value in (candidate,preserved):
        assert value["format"]=="ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"
        assert value["candidate_only"] is True and value["complete_source"] is False
        assert value["frame"]==d.frame() and isinstance(value["entries"],list)
    records=candidate["entries"]
    assert [row["index"] for row in records]==list(d.INDICES)
    assert [row["index"] for row in preserved["entries"]]==list(PRESERVED)
    saved={row["index"]:row for row in preserved["entries"]}
    assert all(saved[i]==row for row in records if (i:=row["index"]) in saved)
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
        "preserved_input":b.part(spec["preserved_input"])}
    b.exact(out/"finite.index.json",b.encoded(index));b.exact(out/"source.json",b.encoded(description))
    b.exact(out/"source.txt",normalized(records));b.data(spec,out);b.recheck(initial)
    report={"format":"FORCED-H7-FINITE-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":combined,"data":b.data_inputs(out),
        "preserved_six_values_unchanged":True,"candidate_validity_inherited":False}
    b.exact(out/"assembly.json",b.encoded(report));return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();result=assemble(b.authority(args.authority_sha256),args.output.resolve())
    print(b.encoded({"statistics":result["statistics"],"complete_source":False}).decode(),end="",flush=True)
