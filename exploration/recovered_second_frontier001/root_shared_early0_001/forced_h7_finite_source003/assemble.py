"""Reconstruct four candidate books from exact original rows and bounded mask repairs."""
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

def row(raw):
    assert isinstance(raw,list) and len(raw)==3
    oo=d.cells(raw[0]);assert raw[0]==sorted(oo) and len(oo)==8
    p.flat(raw[1:])
    return raw

def transformed(raw,motion):
    row(raw);assert motion in ("identity","XY")
    if motion=="identity":return raw
    return [sorted(map(xy,raw[0])),*xy_flat(raw[1:])]

def expected_records(spec):
    retained=b.load(b.safe(spec["retained_input"]["path"]),1<<20)
    origins=b.load(b.safe(spec["origins_input"]["path"]),1<<20)
    assert retained["format"]=="ALTERNATE30-REMAINING-FOUR-H8-CANDIDATES-V1"
    assert origins["format"]=="FORCED-H7-FOUR-CANDIDATE-ORIGINS-V1"
    for value in (retained,origins):
        assert value["candidate_only"] is True and value["complete_source"] is False
    assert [f["H7_index"] for f in retained["entries"]]==list(d.INDICES)
    assert origins["H8_retained_origins"]==[
        {"H7_index":f["H7_index"],"origins":f["origins"]} for f in retained["entries"]]
    raw_sources={key:b.load(b.safe(pin["path"]),1<<20) for key,pin in spec["origin_inputs"].items()}
    for key,value in raw_sources.items():
        assert value["candidate_only"] is True and value["complete_source"] is False
        expected="PRIMARY012014-COMPACT-PROPOSALS-V1" if key=="pool016" else "COMPANION-PURE-COMPACT-CANDIDATES-V1"
        assert value["format"]==expected and isinstance(value["supports"],list)
    assert len(raw_sources["pool012"]["supports"])==3540
    assert len(raw_sources["pool016"]["supports"])==3388
    retained_by={f["H7_index"]:f for f in retained["entries"]}
    checked_h8=0
    for f in retained["entries"]:
        index=f["H7_index"];x=d.decode(index);forced=next(iter(d.holes(x,d.BEFORE)));o=d.BEFORE|{forced}
        assert f["forced_O7"]==forced
        frame=f["frame"]
        assert frame["base_x"]==sorted(x) and frame["before_o"]==sorted(o)
        assert frame["degree"]==1 and frame["raw"]==111 and frame["variables"]==sorted(d.BOARD-x-o)
        assert len(f["supports"])==len(f["origins"])
        for actual,origin in zip(f["supports"],f["origins"]):
            assert set(origin)=={"H7_index","kind","motion","row_index"}
            assert origin["kind"]=="current011" and origin["H7_index"] in d.INDICES
            donor=raw_sources["original"+str(origin["H7_index"])]["supports"]
            k=origin["row_index"];assert type(k) is int and 0<=k<len(donor)
            assert actual==transformed(donor[k],origin["motion"])
            row(actual);checked_h8+=1
    assert checked_h8==116
    records=[];continuations={}
    for e in origins["H9_continuations"]:
        assert set(e)=={"H7_index","historical_X8","O8","forced_X9","x9","before_o8","row","origin"}
        assert e["H7_index"] in d.INDICES and type(e["historical_X8"]) is int
        key=(e["H7_index"],e["historical_X8"]);assert key not in continuations
        continuations[key]=e
    assert len(continuations)==32
    checked_h9=0;used=set()
    for f in retained["entries"]:
        index=f["H7_index"];x=d.decode(index);q=f["forced_O7"];o=d.BEFORE|{q};book={}
        variables=f["frame"]["variables"];selector=f["proposal_selector"]
        assert len(selector)==111
        assert f["unknown_X8"]==[xp for xp,token in zip(variables,selector) if token==0]
        for xp,token in zip(variables,selector):
            assert type(token) is int and 0<=token<=len(f["supports"])
            xx=x|{xp}
            if token:
                selected=row(f["supports"][token-1]);oo=d.cells(selected[0])
                assert o<oo and len(oo-o)==1
                answer=next(iter(oo-o));assert p.legal_reply(xx,o,answer)
                book[str(xp)]=[answer,selected[1:]]
                continue
            key=(index,xp);e=continuations[key];assert key not in used;used.add(key)
            endpoint,forced=e["O8"],e["forced_X9"]
            assert type(endpoint) is int and type(forced) is int
            assert {endpoint,forced}=={32,34}
            oo=o|{endpoint};xxx=xx|{forced}
            assert p.legal_reply(xx,o,endpoint) and forced in d.BOARD-xx-oo
            assert e["x9"]==sorted(xxx) and e["before_o8"]==sorted(oo)
            origin=e["origin"]
            assert origin["source"] in ("pool012","pool016","retained_H8")
            allowed={"source","source_row","motion","added_support_cells"}
            if origin["source"]=="retained_H8":allowed.add("source_parent")
            assert set(origin)==allowed
            if origin["source"]=="retained_H8":
                assert origin["source_parent"] in d.INDICES
                donor=retained_by[origin["source_parent"]]["supports"]
            else:donor=raw_sources[origin["source"]]["supports"]
            k=origin["source_row"];assert type(k) is int and 0<=k<len(donor)
            proposed=transformed(donor[k],origin["motion"])
            final_o=d.cells(proposed[0])|oo;assert len(final_o)==9
            axis,masks=proposed[1],list(proposed[2])
            for cell in xxx|final_o:
                coord=(cell//25,cell//5%5,cell%5);local=[coord[j] for j in range(3) if j!=axis]
                masks[coord[axis]]&=~(1<<(5*local[0]+local[1]))
            additions=origin["added_support_cells"]
            assert isinstance(additions,list) and additions==sorted(d.cells(additions)) and len(additions)<=2
            for cell in additions:
                assert cell in d.BOARD-xxx-final_o
                coord=(cell//25,cell//5%5,cell%5);local=[coord[j] for j in range(3) if j!=axis]
                masks[coord[axis]]|=1<<(5*local[0]+local[1])
            assert e["row"]==[sorted(final_o),axis,masks]
            assert len(final_o-oo)==1
            answer=next(iter(final_o-oo));assert p.legal_reply(xxx,oo,answer)
            nested={"x":sorted(xx),"o":sorted(oo),"book":{},"unknown":[]}
            for next_x in sorted(d.BOARD-xx-oo):
                nested["book"][str(next_x)]=[answer,[axis,masks]] if next_x==forced else [forced,"OWIN"]
            book[str(xp)]=[endpoint,nested];checked_h9+=1
        records.append({"index":index,"reply":q,"node":{"x":sorted(x),"o":sorted(o),"book":book,"unknown":[]}})
    assert checked_h9==32 and used==set(continuations)
    assert origins["all_H8_rows_original011_or_XY"] is True
    assert origins["all_H9_rows_exact_donor_crops_and_repairs"] is True
    return records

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
    assert candidate["format"]=="FORCED-H7-FOUR-FINITE-CANDIDATES-V1"
    assert candidate["candidate_only"] is True and candidate["complete_source"] is False
    assert candidate["base_x"]==sorted(d.BASE) and candidate["before_o6"]==sorted(d.BEFORE)
    assert isinstance(candidate["entries"],list)
    assert candidate["literal_indices"]==list(d.INDICES) and candidate["unknown_indices"]==[]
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
        "retained_input":b.part(spec["retained_input"]),
        "origins_input":b.part(spec["origins_input"]),
        "origin_inputs":{key:b.part(pin) for key,pin in spec["origin_inputs"].items()}}
    b.exact(out/"finite.index.json",b.encoded(index));b.exact(out/"source.json",b.encoded(description))
    b.exact(out/"source.txt",normalized(records));b.data(spec,out);b.recheck(initial)
    report={"format":"FORCED-H7-FINITE-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":combined,"data":b.data_inputs(out),
        "all_original_H8_rows_reconstructed":True,"all_H9_rows_reconstructed":True,
        "candidate_validity_inherited":False}
    b.exact(out/"assembly.json",b.encoded(report));return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();result=assemble(b.authority(args.authority_sha256),args.output.resolve())
    print(b.encoded({"statistics":result["statistics"],"complete_source":False}).decode(),end="",flush=True)
