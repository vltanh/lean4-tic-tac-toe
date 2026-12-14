function buildRegularH7Core(u,git,base,seed,residual){
"use strict";const ok=u.ok,files={},edits=[],names=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","verify.py","driver.py","delivery.py"];
for(const n of names)files[n]=base[n];files["workflow.template.yml"]=base["adaptive_h7_source002.yml"];
function replace(file,before,after,count){const n=files[file].split(before).length-1;ok(n>0&&(count===undefined||n===count),"Exact port anchor "+file+" "+before.slice(0,70));files[file]=files[file].split(before).join(after);edits.push({file,before,after,count:n});}
for(const n of Object.keys(files))for(const[a,b]of [["ADAPTIVE-H7","REGULAR-H7"],["ADAPTIVE_H7","REGULAR_H7"],["adaptive_h7","regular_h7"],["adaptive-h7","regular-h7"]])if(files[n].includes(a))replace(n,a,b);
if(files["__init__.py"].includes("adaptive"))replace("__init__.py","adaptive","regular");
for(const n of ["domains.py","common.py","verify.py","delivery.py"])if(files[n].includes("adaptive-H7"))replace(n,"adaptive-H7","regular-H7");
replace("verify.py","literal adaptive H7 roots","literal regular H7 roots",1);
replace("common.py","Adaptive-H7 RSS cap","Regular-H7 RSS cap",1);
replace("domains.py","INDICES=(121692,121998,122168,122828,122987,123272,124277,124662,124988,138156,)","INDICES=(2251,142514,)",1);
replace("domains.py",'ROOT_BOOKS=((121692,"shared","canonical",24),(121998,"shared","canonical",24),(122168,"shared","canonical",24),(122828,"shared","reflected",104),(122987,"shared","canonical",24),(123272,"shared","reflected",104),(124277,"shared","reflected",104),(124662,"shared","canonical",24),(124988,"shared","canonical",24),(138156,"shared","reflected",104),)','ROOT_BOOKS=((2251,"shared","canonical",2),(142514,"shared","reflected",2),)\nROOT_TRIPLES={2251:(20,24,27),142514:(7,100,104)}',1);
replace("domains.py","H8_INDICES=(113771,114016,114176,114806,114959,115234,116209,116584,116902,129513,)","H8_INDICES=(2251,133686,)",1);
replace("domains.py","FIRST_FIT_CHECKS=45120","FIRST_FIT_CHECKS=2914",1);
replace("domains.py","UNIQUE_FLAT_ROWS=142","UNIQUE_FLAT_ROWS=82",1);
replace("domains.py","len(INDICES)==10","len(INDICES)==2",1);
replace("domains.py",'{"roots":10,"root_child_bindings":1110,"finite_nodes":20,"callbacks":2200,"terminals":2190,"pure_terminals":1090,"OWIN_terminals":1100,"max_remaining":2}','{"roots":2,"root_child_bindings":222,"finite_nodes":4,"callbacks":440,"terminals":438,"pure_terminals":218,"OWIN_terminals":220,"max_remaining":2}',1);
replace("domains.py",'"positions":10','"positions":2',1);
replace("domains.py","x=decode(index);assert index_of(x)==index and not won(x) and not won(BEFORE)","x=decode(index);assert index_of(x)==index and not won(x) and not won(BEFORE)\n        assert tuple(sorted(x-BASE))==ROOT_TRIPLES[index]",1);
replace("common.py","residual153.json","residual143.json",1);
replace("common.py","d37c202e23f98265d33a03f8ec3209ee925c57c0","83cceddbc196fb2011e089e7805337f0cb4b7068",1);
replace("common.py",'    value=load(safe(pin["path"]))\n    assert value["format"]=="PRIMARY-H7-RESIDUAL153-V1"',`    exclusion2=spec["accepted002_exclusion"]
    assert exclusion2=={"accepted_source_git_blob":"f0036d222462a575467b2fbc37b5a2c6ccdcf13b",
        "H7":[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],
        "H8":[113771,114016,114176,114806,114959,115234,116209,116584,116902,129513],"source_validity_inherited":False}
    value=load(safe(pin["path"]))
    assert value["format"]=="PRIMARY-H7-RESIDUAL143-V1"`,1);
replace("common.py","==(153,70,83,60242,60395)","==(143,70,73,60252,60395)",1);
replace("common.py",'    assert value["accepted_sources"][-1]["git_blob"]==exclusion["accepted_source_git_blob"]','    assert [p["git_blob"] for p in value["accepted_sources"][-2:]]==[\n        exclusion["accepted_source_git_blob"],exclusion2["accepted_source_git_blob"]]',1);
replace("common.py","8441af027d90a0c147216f0ca60533cb576f44d0973e03a8122be19030be9769","9ab82a5ecad41ab017fe3410fde7397bf6e33b0147f4ab5e0d9210acb586e48d",1);
replace("common.py","len(indices)==153","len(indices)==143",1);
replace("common.py","hard==83","hard==73",1);
replace("common.py",'    assert not set(exclusion["H7"])&set(d.INDICES)\n    assert not set(exclusion["H8"])&set(indices)','    for excluded in (exclusion,exclusion2):\n        assert not set(excluded["H7"])&set(d.INDICES)\n        assert not set(excluded["H8"])&set(indices)',1);
replace("common.py",'        assert h8==expected and h8 in indices and h8 not in exclusion["H8"]','        assert h8==expected and h8 in indices\n        assert h8 not in exclusion["H8"] and h8 not in exclusion2["H8"]\n        assert tuple(sorted(d.decode(index)-d.BASE))==d.ROOT_TRIPLES[index]\n        assert not {20,100}<=set(d.ROOT_TRIPLES[index])',1);
replace("assemble.py",'assert seed["format"]=="BOUNDED-TEN-H7-ADAPTIVE-CANDIDATE-SEED-V1"','assert seed["format"]=="REGULAR-H7-CANDIDATE-SEED-V1"',1);
replace("assemble.py",'seed["library_row_count"]==170','seed["library_row_count"]==41',1);
replace("assemble.py",'seed["current_residual_count"]==153 and seed["accepted_primary_positions"]==60242','seed["current_residual_count"]==143 and seed["accepted_primary_positions"]==60252',1);
replace("assemble.py",'    assert seed["accepted001_exclusion"]==spec["accepted001_exclusion"]','    assert seed["accepted001_exclusion"]==spec["accepted001_exclusion"]\n    assert seed["accepted002_exclusion"]==spec["accepted002_exclusion"]',1);
replace("assemble.py",'assert library["format"]=="EXPANDED-HARD-ADAPTIVE-RESEARCH-LIBRARY-V1"','assert library["format"]=="REGULAR-H7-DISCOVERY-LIBRARY-V1"',1);
replace("assemble.py",'len(library["rows"])==library["row_count"]==170','len(library["rows"])==library["row_count"]==41',1);
replace("assemble.py",'        assert origin["projection"]==motion and origin["X7"]==sorted(x) and origin["before_O7"]==sorted(d.BEFORE)','        assert origin["projection"]==motion and origin["X7"]==sorted(x) and origin["before_O7"]==sorted(d.BEFORE)\n        assert origin["variables"]==list(d.ROOT_TRIPLES[index]) and x==d.BASE|set(origin["variables"])\n        assert q8==2',1);
replace("assemble.py",'    assert candidate["disjoint_from_accepted001"]==spec["accepted001_exclusion"]','    assert candidate["disjoint_from_accepted001"]==spec["accepted001_exclusion"]\n    assert candidate["disjoint_from_accepted002"]==spec["accepted002_exclusion"]',1);
replace("source_check.cpp","std::array<int,10> IDS={121692,121998,122168,122828,122987,123272,124277,124662,124988,138156}","std::array<int,2> IDS={2251,142514}",1);
replace("source_check.cpp","int nr=read_int(input,10,10),nn=read_int(input,20,20);","int nr=read_int(input,2,2),nn=read_int(input,4,4);",1);
replace("source_check.cpp","total.nodes==20&&total.callbacks==2200&&total.pure==1090&&total.owin==1100","total.nodes==4&&total.callbacks==440&&total.pure==218&&total.owin==220",1);
replace("source_check.cpp",'\\"root_count\\":10,','\\"root_count\\":2,',1);
replace("workflow.template.yml","Ten additional literal ordinary adaptive-H7 source gate","Two literal ordinary regular-H7 source gate",1);
replace("workflow.template.yml","regular_h7_source002","regular_h7_source001");
replace("workflow.template.yml","regular-h7-source002","regular-h7-source001");
replace("workflow.template.yml","927eb82b7641cad14d761673f009083263624771","f604a26a87c16a152aad9d24de93f8b14440c13a",1);
replace("workflow.template.yml","10ee68fd0f701c5980cf6aae69098f6e401b6231001f15882a2d95c3b1c702f2","__REGULAR_AUTHORITY_SHA256__",1);
replace("workflow.template.yml",'"H7_roots":10','"H7_roots":2',1);
replace("workflow.template.yml",'"finite_callbacks":2200','"finite_callbacks":440',1);
replace("workflow.template.yml","native,10 public batches","native,2 public batches",1);
const pin=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)}),baseline_pins=Object.fromEntries(names.map(n=>[n,pin(base[n])]));
baseline_pins["workflow.template.yml"]=pin(base["adaptive_h7_source002.yml"]);
const ledger={format:"REGULAR-H7-EXACT-CORE-PORT-V1",baseline:"accepted_adaptive_h7_source002_revision2",baseline_production_freeze:"dbbe4fa70289eef7849a7e564c40ba547f61c27c",namespace:"regular_h7_source001",baseline_pins,result_pins:Object.fromEntries(Object.entries(files).map(([n,v])=>[n,pin(v)])),edits,edit_groups:edits.length,literal_replacements:edits.reduce((a,e)=>a+e.count,0),resource_caps_unchanged:true,rss_cap_kib:245760,source_admission:false,source_execution_claimed:false};
return{files,ledger};
}