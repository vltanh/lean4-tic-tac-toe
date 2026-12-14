"""Reconstruct literal adaptive finite books from pinned candidate selectors."""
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
    oo=d.cells(raw[0]);assert raw[0]==sorted(oo) and len(oo)==9
    p.flat(raw[1:])
    return raw

def transformed(raw,motion):
    row(raw);assert motion in ("identity","XY")
    return raw if motion=="identity" else [sorted(map(xy,raw[0])),*xy_flat(raw[1:])]

def preparation(raw,x,o):
    row(raw);oo=d.cells(raw[0]);axis,masks=raw[1:]
    if not o<oo or len(oo-o)!=1 or x&oo or d.won(oo):return None
    layers={cell:(cell//25,cell//5%5,cell%5)[axis] for cell in d.BOARD}
    reserved=set()
    for cell in d.BOARD:
        coord=(cell//25,cell//5%5,cell%5);ij=[coord[j] for j in range(3) if j!=axis]
        if masks[layers[cell]]&(1<<(5*ij[0]+ij[1])):reserved.add(cell)
    if reserved&(x|oo):return None
    slots=[]
    for edge in d.LINES:
        if edge&oo or len({layers[cell] for cell in edge})==1:continue
        available=sorted(edge-x-oo-reserved)
        slots.extend((available,available))
    slots.sort(key=len)
    return next(iter(oo-o)),oo|reserved,slots

def matches(prepared,xp):
    if prepared is None:return False
    _,excluded,slots=prepared
    if xp in excluded:return False
    if any(len([cell for cell in slot if cell!=xp])<2 for slot in slots):return False
    owner={}
    def augment(i,seen):
        for cell in slots[i]:
            if cell==xp or cell in seen:continue
            seen.add(cell)
            if cell not in owner or augment(owner[cell],seen):
                owner[cell]=i;return True
        return False
    for i in range(len(slots)):
        if not augment(i,set()):return False
    assert len(owner)==len(slots)
    return True

def expected_records(spec):
    origins=b.load(b.safe(spec["origins_input"]["path"]),1<<20)
    assert origins["format"]=="REGULAR-H7-BOOK-ORIGINS-V1"
    assert origins["candidate_only"] is True and origins["complete_source"] is False
    expected_origins=[{"H7_index":i,"book":key,"motion":motion,"O8":q8}
        for i,key,motion,q8 in d.ROOT_BOOKS]
    assert origins["root_routes"]==expected_origins
    seed=b.load(b.safe(spec["book_inputs"]["seed"]["path"]),2<<20)
    library=b.load(b.safe(spec["book_inputs"]["library"]["path"]),2<<20)
    assert seed["format"]=="REGULAR-H7-CANDIDATE-SEED-V1"
    assert seed["candidate_only"] is True and seed["source_admission"] is False
    assert seed["native_source_execution"] is False
    assert seed["library_git_blob"]==spec["book_inputs"]["library"]["git_blob"]
    assert seed["library_row_count"]==89
    assert seed["current_residual_git_blob"]==spec["residual_input"]["git_blob"]
    assert seed["current_residual_count"]==141 and seed["accepted_primary_positions"]==60254
    assert seed["accepted001_exclusion"]==spec["accepted001_exclusion"]
    assert seed["accepted002_exclusion"]==spec["accepted002_exclusion"]
    assert seed["accepted_regular001_exclusion"]==spec["accepted_regular001_exclusion"]
    assert seed["H8"]==list(d.H8_INDICES)
    assert library["format"]=="REGULAR-H7-DISCOVERY-LIBRARY-V1"
    assert library["candidate_only"] is True and library["source_admission"] is False
    assert len(library["rows"])==library["row_count"]==89
    rows=[row(raw) for raw in library["rows"]]
    source_rows=[row(raw) for raw in seed["support_rows"]]
    assert len(source_rows)==seed["support_row_count"]==d.UNIQUE_FLAT_ROWS
    assert source_rows==sorted(source_rows)
    actual_tokens={b.encoded(raw):i+1 for i,raw in enumerate(source_rows)}
    assert len(actual_tokens)==len(source_rows)
    assert seed["H7"]==list(d.INDICES) and seed["O8"]==[d.ROOT_O8[i] for i in d.INDICES]
    assert seed["root_count"]==len(seed["roots"])==len(d.INDICES)
    assert [r["H7"] for r in seed["roots"]]==list(d.INDICES)
    records=[];used=set();observed_origins={};attempts=0
    for ordinal,((index,key,motion,q8),origin) in enumerate(zip(d.ROOT_BOOKS,seed["roots"],strict=True)):
        assert key=="shared" and motion in ("canonical","reflected")
        x=d.decode(index);o=d.BEFORE|{32};xx=x|{34};oo=o|{q8}
        assert d.entry_reply_valid(x,32) and p.legal_reply(xx,o,q8) and not d.won(oo)
        assert origin["root"]==ordinal and origin["O7"]==32 and origin["forced_X8"]==34 and origin["O8"]==q8
        assert origin["projection"]==motion and origin["X7"]==sorted(x) and origin["before_O7"]==sorted(d.BEFORE)
        assert origin["variables"]==list(d.ROOT_TRIPLES[index]) and x==d.BASE|set(origin["variables"])
        assert q8==2
        assert origin["frame"]=={"x":sorted(xx),"o":sorted(oo)}
        donor=rows if motion=="canonical" else [transformed(raw,"XY") for raw in rows]
        prepared=[preparation(raw,xx,oo) for raw in donor]
        nested={"x":sorted(xx),"o":sorted(oo),"book":{},"unknown":[]}
        expected_library=[];expected_selectors=[]
        for xp in sorted(d.BOARD-xx-oo):
            assert not d.won(xx|{xp})
            selected=None
            for token,entry in enumerate(prepared,1):
                attempts+=1
                if matches(entry,xp):
                    selected=token;break
            assert selected is not None
            raw=donor[selected-1];final_o=d.cells(raw[0]);answer=next(iter(final_o-oo))
            assert final_o==oo|{answer} and len(final_o)==9 and p.legal_reply(xx|{xp},oo,answer)
            assert not d.won(final_o)
            actual=actual_tokens[b.encoded(raw)];used.add(actual)
            observed_origins.setdefault(actual,set()).add(motion+":"+str(selected))
            expected_library.append([xp,selected,answer]);expected_selectors.append([xp,actual,answer])
            nested["book"][str(xp)]=[answer,raw[1:]]
        assert len(nested["book"])==109 and set(nested["book"])=={str(xp) for xp in d.BOARD-xx-oo}
        assert origin["library_selectors"]==expected_library and origin["selectors"]==expected_selectors
        assert origin["selected_support_tokens"]==sorted({r[1] for r in expected_selectors})
        book={}
        for xp in sorted(d.BOARD-x-o):
            if xp==34:book[str(xp)]=[q8,nested]
            else:
                assert p.legal_reply(x|{xp},o,34) and d.won(o|{34})
                book[str(xp)]=[34,"OWIN"]
        records.append({"index":index,"reply":32,"node":{"x":sorted(x),"o":sorted(o),"book":book,"unknown":[]}})
    assert used==set(range(1,len(source_rows)+1)) and attempts==d.FIRST_FIT_CHECKS
    generated_origins=[{"token":token,"origins":[{"projection":label.split(":")[0],
        "library_token":int(label.split(":")[1])} for label in sorted(observed_origins[token])]}
        for token in sorted(observed_origins)]
    assert seed["support_origins"]==generated_origins
    assert [r["index"] for r in records]==list(d.INDICES)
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
    output=["REGULAR_H7_FINITE_V1 "+str(len(roots))+" "+str(len(nodes))]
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
    assert candidate["format"]=="REGULAR-H7-FINITE-CANDIDATES-V1"
    assert candidate["candidate_only"] is True and candidate["complete_source"] is False
    assert candidate["current_residual_input"]=={**b.part(spec["residual_input"]),"git_blob":spec["residual_input"]["git_blob"]}
    assert candidate["disjoint_from_accepted001"]==spec["accepted001_exclusion"]
    assert candidate["disjoint_from_accepted002"]==spec["accepted002_exclusion"]
    assert candidate["disjoint_from_accepted_regular001"]==spec["accepted_regular001_exclusion"]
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
    index={"format":"REGULAR-H7-FINITE-INDEX-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"root_count":len(entries),"statistics":combined,
        "policies":b.meta(out/"finite.policies.jsonl"),"entries":entries}
    description={"format":"REGULAR-H7-FINITE-DATA-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":combined,
        "origins_input":b.part(spec["origins_input"]),
        "book_inputs":{key:b.part(pin) for key,pin in spec["book_inputs"].items()}}
    b.exact(out/"finite.index.json",b.encoded(index));b.exact(out/"source.json",b.encoded(description))
    b.exact(out/"source.txt",normalized(records));b.data(spec,out);b.recheck(initial)
    report={"format":"REGULAR-H7-FINITE-ASSEMBLY-V1","candidate_only":True,"complete_source":False,
        "scope":d.scope(),"proof_inputs":initial,"statistics":combined,"data":b.data_inputs(out),
        "all_adaptive_books_reconstructed":True,"all_selected_H9_rows_reconstructed":True,
        "all_donor_selectors_fresh":True,"fresh_donor_priority_match_attempts":d.FIRST_FIT_CHECKS,
        "candidate_validity_inherited":False}
    b.exact(out/"assembly.json",b.encoded(report));return report

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--authority-sha256",required=True);parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args();result=assemble(b.authority(args.authority_sha256),args.output.resolve())
    print(b.encoded({"statistics":result["statistics"],"complete_source":False}).decode(),end="",flush=True)
