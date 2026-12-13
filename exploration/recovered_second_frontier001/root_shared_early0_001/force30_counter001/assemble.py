"""Select225 policies from untrusted discovery rows by fresh public checks."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
from pathlib import Path
import signal
if __package__:
    from . import common as b
else:
    import common as b
d=b.d

def run(spec,out):
    assert out.resolve()==out and out.is_relative_to(b.HERE/"runs") and not out.exists()
    assert not (b.HERE/"complete.json").exists()
    out.mkdir(parents=True)
    pins=b.initial_inputs(spec);api=b.public(spec,pins);b.check_census(spec)
    pools={}
    for name,pin in spec["candidate_inputs"].items():
        value=b.load(b.safe(pin["path"]))
        assert value["format"]=="COMPANION-PURE-CANDIDATES-V1"
        assert value["candidate_only"] is True and value["complete_source"] is False
        assert value["frame"]==d.candidate_frame(name)
        assert value["fixed_reply"]==({"endpoint32":34,"endpoint34":32,"collision":None}[name])
        assert isinstance(value["supports"],list)
        rows=[b.normalized_row(row,api) for row in value["supports"]]
        pools[name]=list({b.encoded(row):row for row in rows}.values())
    for pin in spec["additional_collision_proposals"]:
        value=b.load(b.safe(pin["path"]))
        assert value["format"]=="FORCE30-COLLISION-PURE-PROPOSAL-V1"
        assert value["candidate_only"] is True and value["complete_source"] is False
        assert value["x7"]==sorted(d.BASE|d.ENDPOINTS) and value["before_o6"]==sorted(d.AFTER)
        row=b.normalized_row(value["row"],api)
        assert row[0]==sorted(d.AFTER|{value["reply"]})
        assert type(value["reply"]) is int and value["reply"] in d.BOARD-d.BASE-d.ENDPOINTS-d.AFTER
        pools["collision"].append(row)
    selected={};missing=[];attempts=0;runtime=api.runtime;saved=runtime.state()
    with runtime.bounded_runtime():
        for ordinal,(key,target) in enumerate(d.TARGETS.items(),1):
            x=d.cells(target["x"]);stage="collision" if key=="collision" else key.split("-")[0]
            chosen=None
            for row in pools[stage]:
                oo,axis,masks=row;o=d.cells(oo);q=next(iter(o-d.AFTER))
                if o&x or (target["reply"] is not None and q!=target["reply"]):continue
                attempts+=1
                try:api.v.check_cert(set(x),set(o),[axis,list(masks)])
                except AssertionError:continue
                chosen=row;break
            if chosen is None:missing.append(key)
            else:selected[key]=chosen
            if ordinal%32==0:runtime.collect_and_check()
        runtime.collect_and_check()
    assert runtime.state()==saved
    b.recheck(pins);loaded=b.loaded_bound(pins)
    report={"format":"FORCE30-H6-POLICY-SELECTION-V1","candidate_only":True,
        "complete_controller":False,"expected_targets":225,"selected_targets":len(selected),
        "missing_targets":missing,"actual_public_check_attempts":attempts,
        "candidate_diagnostics_used_for_validity":False,"loaded_repository_python":loaded,
        "proof_inputs":pins}
    b.exact(out/"selection.json",b.encoded(report))
    assert not missing,("Unresolved freshly checked target policies",missing)
    rows=[];tokens={};targets={}
    for key,target in d.TARGETS.items():
        row=selected[key];encoded=b.encoded(row)
        if encoded not in tokens:rows.append(row);tokens[encoded]=len(rows)
        oo,axis,masks=row;q=next(iter(d.cells(oo)-d.AFTER))
        targets[key]={"x":target["x"],"before":target["before"],"reply":q,"o":oo,"token":tokens[encoded]}
    source={"format":"FORCE30-H6-COUNTER-CANDIDATE-V1","candidate_only":True,
        "complete_controller":False,"frame":d.frame(),"supports":rows,"targets":targets,
        "collision":{"kind":"pure","target":"collision"},"proof_inputs":pins}
    b.exact(out/"source.json",b.encoded(source))
    assert b.load_source(spec,out,api)==source
    print(b.encoded({"phase":"225 pure policies selected","supports":len(rows),
        "fresh_actual_targets":225,"complete_controller":False}).decode(),end="",flush=True)

def main():
    parser=argparse.ArgumentParser();parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True);args=parser.parse_args()
    spec=b.authority(args.authority_sha256)
    def expired(*_):raise TimeoutError("Force30 selection budget")
    old=signal.signal(signal.SIGALRM,expired);signal.setitimer(signal.ITIMER_REAL,1800)
    try:run(spec,args.output.resolve())
    finally:signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,old)

if __name__=="__main__":main()
