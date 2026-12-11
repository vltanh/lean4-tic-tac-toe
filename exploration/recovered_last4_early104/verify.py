"""Fresh complete early104 source replay; no discovery/cache/bitmap premise."""
if not __debug__:
    raise RuntimeError("Assertions required")
import argparse,json,resource,time
from pathlib import Path
if __package__:
    from . import source as s
else:
    import source as s
d,proof=s.d,s.proof

def run(ghost,root):
    root=Path(root).resolve()
    pins=s.proof_inputs(root);started=time.monotonic()
    direct=late=leaves=bindings=0
    with proof.source_runtime():
        family=s._Family(ghost,root)
        assert set(d.LINES)==set(map(frozenset,proof.v.LINES))
        for index,x in enumerate(family.roots):
            q,policy=family.reply(x)
            o=family.before|{q}
            assert policy["x"]==sorted(x)and policy["o"]==sorted(o)
            assert q in d.BOARD-x-family.before
            holes=d.status(x,family.before)["holes"]
            assert not holes or holes==[q]
            if policy["mode"]=="pure":
                assert policy["remaining"]==0
                proof.v.check_cert(set(x),set(o),policy["certificate"])
                direct+=1;leaves+=1
            else:
                assert policy["mode"]=="book"and policy["remaining"]==1
                proof.v.verify_node(policy["node"],(set(x),set(o)))
                late+=1;leaves+=111
                # Every actual branch is checked again through the consumer
                # API, retaining only within-run completed local-game reuse.
                for xp in sorted(d.BOARD-x-o):
                    r,child=family.step(policy,xp)
                    assert r in d.BOARD-x-o-{xp}
                    assert child["mode"]=="pure"and child["remaining"]==0
                    assert child["x"]==sorted(x|{xp})and child["o"]==sorted(o|{r})
            if index%128==0:
                assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
                print(json.dumps({"ghost":ghost,"fresh_positions":index+1}),flush=True)
        for p in family.variables:
            x6=family.base|{p};policy=family.start(x6)
            assert policy["remaining"]==2 and policy["mode"]=="dispatch"
            for xp in sorted(d.BOARD-x6-family.before):
                q,child=family.step(policy,xp)
                assert child["x"]==sorted(x6|{xp})and child["o"]==sorted(family.before|{q})
                assert child["remaining"]in(0,1)and child["mode"]in("pure","book")
                bindings+=1
        assert bindings==12882 and direct+late==6441
        assert proof.v.nodes==late and proof.v.terminals==111*late and proof.v.max_round==8
        pure_calls=draws=0
        for index in (0,1056):
            target=family.roots[index];a,b=sorted(target-family.base)
            policy=family.start(family.base|{a})
            _,policy=family.step(policy,b);pure_calls+=1
            while policy["mode"]!="DRAW":
                x,o=frozenset(policy["x"]),frozenset(policy["o"])
                xp=min(d.BOARD-x-o)
                _,policy=family.step(policy,xp);pure_calls+=1
            assert policy["remaining"]==0 and len(policy["x"])==63 and len(policy["o"])==62
            assert set(policy["x"])|set(policy["o"])==d.BOARD
            assert not proof.v.won(set(policy["x"]))
            draws+=1
        assert draws==2
        assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=240*1024
    assert pins==s.proof_inputs(root)
    report={"format":"LAST4-EARLY104-SOURCE-VERIFIED-V1","complete_source":True,
            "complete_third":False,"ghost":ghost,"positions":6441,"quiet":6435,"fours":6,
            "direct":direct,"books":late,"flat_H8_leaves":111*late,
            "fresh_terminal_positions":leaves,"H6_roots":114,"H6_H7_bindings":bindings,
            "maximum_source_handoff_round":8,"pure_continuation_calls":pure_calls,
            "full_board_draws":draws,"pins":pins}
    return report,{"seconds":time.monotonic()-started,
                   "peak_rss_kib":resource.getrusage(resource.RUSAGE_SELF).ru_maxrss}

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--ghost",type=int,choices=d.GHOSTS,required=True)
    p.add_argument("--root",type=Path,required=True)
    p.add_argument("--report",type=Path)
    a=p.parse_args();report,performance=run(a.ghost,a.root)
    if a.report:d.atomic(a.report,report,immutable=True)
    print(json.dumps({"receipt":report,"performance":performance}),flush=True)
