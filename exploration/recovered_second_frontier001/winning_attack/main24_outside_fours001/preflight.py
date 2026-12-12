"""Fresh domain, native admission, and opaque-carrier API checks before the pilot."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse
import ast
from pathlib import Path
import time
import boundary as b
import geometry as g

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--report",type=Path,required=True)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256,generated=True)
    report_path=a.report.resolve()
    assert report_path.is_relative_to(b.HERE/"runs")
    pins=b.inputs(spec,generated=True)
    for name in pins:
        if name.endswith(".py") and str(b.HERE.relative_to(b.ROOT)) in name:
            ast.parse(b.safe(name).read_text(),filename=name)
    required=g.four_tasks();independent=b.load(b.safe(spec["independent_geometry_report"]))
    assert [[t["index"],t["reply"]] for t in required]==independent["required_indices_and_forced_replies"]
    r,m=b.import_runtime(spec);saved=r.runtime.state();started=time.monotonic()
    native_checks=[];carrier_checks=[]
    with m.Coverage() as cover:
        assert tuple(cover.flags.count(k) for k in range(5))==g.COUNTS
        assert [i for i,k in enumerate(cover.flags) if k==2]==[t["index"] for t in required]
        for index in (0,1,34,1929905,7160244):
            assert r.d.decode(index)==g.decode(index)
            assert r.d.index_of(g.decode(index))==index
        with r.runtime.bounded_runtime(),b.deadline(240):
            first=b.load(b.safe(spec["baseline"]["table_path"]))["supports"][:3]
            for row in first:
                ticket=cover.probe(row)
                assert ticket["gain"]>0
                cover.check(ticket);cover.discard(ticket)
                native_checks.append({"witness":ticket["witness"],"reply":next(iter(set(row[0])-g.BEFORE)),
                                      "fresh_public_check":True})
            families=b.import_carriers(spec,r,pins)
            for task in spec["carrier_finite_fixtures"]:
                h=int(task["name"][5:]);family=families[h];x=g.cells(task["actual_X8"])
                assert family.frame.index_of(x)==task["index"]
                q,policy=family.reply(x)
                assert q==task["virtual_reply"] and policy["remaining"]==1 and policy["mode"]=="book"
                actual_before=g.BEFORE|{q};actual_o=actual_before|{h}
                assert policy["x"]==sorted(x) and policy["o"]==sorted(actual_o)
                assert g.holes(x,actual_before)=={h}
                xp=min(g.BOARD-x-actual_o);reply,nxt=family.step(policy,xp)
                assert nxt["mode"]=="pure" and nxt["remaining"]==0
                assert nxt["x"]==sorted(x|{xp}) and nxt["o"]==sorted(actual_o|{reply})
                assert r.flat(nxt["certificate"])
                r.v.check_cert(set(x|{xp}),set(actual_o|{reply}),nxt["certificate"])
                carrier_checks.append({"frame":task["name"],"index":task["index"],"actual_O8":h,
                                       "virtual_reply":q,"continued_X":xp,"continued_O":reply,
                                       "fresh_actual_terminal":True})
            assert len(carrier_checks)==8
            for family in families.values():
                family.pin_check()
            performance=b.collect(r)
    assert r.runtime.state()==saved
    loaded=b.loaded_bound(pins);b.recheck(pins)
    report={"format":"MAIN24-FOUR-PREFLIGHT-V1","candidate_only":True,"complete_source":False,
            "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"raw":g.TOTAL,"counts":list(g.COUNTS),
            "independent_four_count":4770,"all_native_python_flags_match":True,
            "native_public_smoke":native_checks,"carrier_finite_smoke":carrier_checks,
            "runtime_restored":True,"loaded_repository_python_inputs_bound":True,
            "loaded_repository_python":loaded,"inputs":pins,
            "seconds":time.monotonic()-started,"performance":performance}
    b.exact(report_path,b.encoded(report))
    print(b.encoded(report).decode(),end="",flush=True)

if __name__=="__main__":
    main()
