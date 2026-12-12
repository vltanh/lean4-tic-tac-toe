#!/usr/bin/env python3
"""Independent full-domain/actual-admission preflight, never a source receipt."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import hashlib
import importlib
import json
from pathlib import Path
import sys
import tempfile
import time

HERE=Path(__file__).resolve().parent

def run(frame,report):
    assert not report.exists()
    target=HERE/"candidate"/frame
    sys.path.insert(0,str(target))
    import common as r
    import worker as w
    from marking import Coverage,native_inputs
    d=r.d
    expected={"main":(7160245,(7154975,11,5223,36)),
              "midpoint":(246905,(246849,0,56,0))}[frame]
    assert d.TOTAL==expected[0]and d.COUNTS==expected[1]
    catalog=r.read(target/"catalog001.json")
    assert catalog["frame"]==d.frame()and catalog["candidate_only"]is True
    assert catalog["source_claim"]is catalog["complete_source"]is False
    pins=r.inputs();pins.update(native_inputs())
    paths=[Path(__file__),HERE/"prepare.py",HERE/"candidate_code.json",HERE/"seed_inventory.json",
           target/"worker.py",target/"marking.py",target/"copied_inputs.json",
           target/"catalog001.json",target/"engine/engine.py",target/"engine/native_finder.cpp"]
    for p in paths:pins[r.relative(p)]=r.meta(p)
    started=time.monotonic();saved=r.runtime.state()
    w.engine.build()
    with Coverage()as cover:
        assert tuple(cover.flags.count(k)for k in range(4))==expected[1]
        assert {i for i,k in enumerate(cover.flags)if k==1}==d.WINS
        with r.runtime.bounded_runtime():
            values,count=cover.copy()
            assert count==0 and not any(values)
            del values
            # All critical states and deterministic quiet samples round-trip
            # independently through the source's actual/colex definitions.
            probes=set(i for i,k in enumerate(cover.flags)if k)
            probes.update((i*7919+17)%d.TOTAL for i in range(256))
            for index in sorted(probes):
                x=d.decode(index)
                assert d.index_of(x)==index and d.classify(x)[0]==cover.flags[index]
            samples=[]
            for row in catalog["supports"][:128]:
                ticket=cover.probe(row)
                if not ticket["gain"]:
                    cover.discard(ticket);continue
                try:
                    cover.check(ticket)
                except AssertionError:
                    cover.discard(ticket);continue
                token=cover.commit(ticket)
                assert token==len(samples)+1
                samples.append({"index":ticket["witness"],"x":sorted(d.decode(ticket["witness"])),
                                "row":ticket["row"],"fresh_public_checked":True,
                                "candidate_gain":ticket["gain"]})
                if len(samples)==3:break
            assert len(samples)==3,"No sufficient actual public-admission smoke"
            performance=r.runtime.collect_and_check()
    assert r.runtime.state()==saved
    # Meaningful resume regression: an interrupted suffix cannot change the
    # authenticated processed-row cursor, and changed inputs/prefixes fail.
    with tempfile.TemporaryDirectory(prefix="quiet33-resume-",dir=HERE)as temporary:
        folder=Path(temporary);journal=folder/"positive.jsonl";state=folder/"restart.json"
        identity={"frame":d.frame(),"fixed_input":"regression"}
        prefix=r.encoded({"candidate_only":True,"public_checked":True,"row":samples[0]["row"]})
        journal.write_bytes(prefix+b'{"unfinished":')
        valid={"format":"QUIET33-CANDIDATE-RESTART-V1","candidate_only":True,"complete_source":False,
               "inputs_sha256":r.digest(r.encoded(identity)),"import_cursor":3,
               "positive_prefix":{"bytes":len(prefix),"sha256":r.digest(prefix)}}
        def check(value,ident=identity):
            state.write_bytes(r.encoded(value))
            return w.checked_restart(state,ident,5,journal)
        assert check(valid)==3
        rejected=0
        for field,value in (("inputs_sha256","0"*64),("import_cursor",6),("import_cursor",-1)):
            bad=dict(valid);bad[field]=value
            try:check(bad)
            except AssertionError:rejected+=1
            else:raise AssertionError("Invalid restart accepted")
        bad=dict(valid);bad["positive_prefix"]={"bytes":len(prefix)+1,"sha256":r.digest(prefix+b"{")}
        try:check(bad)
        except AssertionError:rejected+=1
        else:raise AssertionError("Interrupted suffix was promoted")
        journal.write_bytes(b" "+prefix[1:])
        try:check(valid)
        except AssertionError:rejected+=1
        else:raise AssertionError("Changed prefix accepted")
        assert rejected==5
    assert all(r.meta(d.ROOT/name)==pin for name,pin in pins.items())
    record={"format":"QUIET33-CANDIDATE-PREFLIGHT-V1","candidate_only":True,"complete_source":False,
            "frame":frame,"domain":d.frame(),"native_python_flags_identical":True,
            "actual_colex_samples":len(probes),"fresh_actual_admission_samples":samples,
            "saved_selectors_read":False,"historical_candidate_coverage_recovered":False,
            "resume_regression":{"partial_suffix_preserves_cursor":True,"invalid_cases_rejected":5},
            "runtime_restored":True,"inputs":dict(sorted(pins.items()))}
    r.atomic(report,record,immutable=True)
    print(json.dumps({"report":str(report.relative_to(d.ROOT)),"meta":r.meta(report),
                      "frame":frame,"candidate_only":True,"complete_source":False,
                      "seconds":time.monotonic()-started,**performance},sort_keys=True),flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--frame",choices=("main","midpoint"),required=True)
    p.add_argument("--report",type=Path,required=True)
    a=p.parse_args();run(a.frame,a.report.resolve())
