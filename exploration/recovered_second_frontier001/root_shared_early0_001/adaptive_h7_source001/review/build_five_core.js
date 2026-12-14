function buildFiveAdaptiveFiniteCore(u,base,model,baseBuilder){
"use strict";
u.ok(u.same(model.literal_indices,[123213,124583,124905,125507,219932])&&model.unique_flat_rows===101,"Frozen five-root scope");
const out=baseBuilder(u,base,model),files=out.files,edits=out.edits;
function rep(name,before,after,count=1,label="single-seed reconstruction"){
 const actual=files[name].split(before).length-1;u.ok(actual===count,"Exact final anchor "+name+" "+before.slice(0,90));
 edits.push({file:name,label,before,after,occurrences:count});files[name]=files[name].split(before).join(after);
}
rep("domains.py","BOOK_KEYS=tuple(sorted({row[1] for row in ROOT_BOOKS}))",'BOOK_KEYS=("seed","library")\nFIRST_FIT_CHECKS=9286');
const reconstruction=String.raw`def preparation(raw,x,o):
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
    assert origins["format"]=="ADAPTIVE-H7-BOOK-ORIGINS-V1"
    assert origins["candidate_only"] is True and origins["complete_source"] is False
    expected_origins=[{"H7_index":i,"book":key,"motion":motion,"O8":q8}
        for i,key,motion,q8 in d.ROOT_BOOKS]
    assert origins["root_routes"]==expected_origins
    seed=b.load(b.safe(spec["book_inputs"]["seed"]["path"]),2<<20)
    library=b.load(b.safe(spec["book_inputs"]["library"]["path"]),2<<20)
    assert seed["format"]=="BOUNDED-FIVE-H7-ADAPTIVE-CANDIDATE-SEED-V1"
    assert seed["candidate_only"] is True and seed["source_admission"] is False
    assert seed["native_source_execution"] is False
    assert library["format"]=="EXPANDED54-HARD-ADAPTIVE-CANDIDATE-LIBRARY-V1"
    assert library["candidate_only"] is True and library["source_admission"] is False
    assert len(library["rows"])==library["row_count"]==54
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

`;
const start=files["assemble.py"].indexOf("def expected_records(spec):"),end=files["assemble.py"].indexOf("def normalized(records):");
u.ok(start>0&&end>start,"Assembly reconstruction range");
rep("assemble.py",files["assemble.py"].slice(start,end),reconstruction);
rep("assemble.py",'"all_adaptive_books_reconstructed":True,"all_selected_H9_rows_reconstructed":True,','"all_adaptive_books_reconstructed":True,"all_selected_H9_rows_reconstructed":True,\n        "all_donor_selectors_fresh":True,"fresh_donor_priority_match_attempts":d.FIRST_FIT_CHECKS,');
rep("source.py",'"all_selected_H9_rows_reconstructed",','"all_selected_H9_rows_reconstructed","all_donor_selectors_fresh",');
rep("source.py",'                assert report["max_reply_remaining"]==2','                assert report["max_reply_remaining"]==2\n                assert report["fresh_donor_priority_match_attempts"]==d.FIRST_FIT_CHECKS');
rep("verify.py",'"all_selected_H9_rows_reconstructed":True,','"all_selected_H9_rows_reconstructed":True,\n            "all_donor_selectors_fresh":True,"fresh_donor_priority_match_attempts":d.FIRST_FIT_CHECKS,');
out.format="ADAPTIVE-FIVE-H7-CORE-PORT-V1";out.source_scope_frozen=true;
out.selection_policy="Fresh first-fit in54 donor rows per canonical/XY root, followed by exact101 actual-token mapping";
out.exact_first_fit_attempts=9286;
return out;
}