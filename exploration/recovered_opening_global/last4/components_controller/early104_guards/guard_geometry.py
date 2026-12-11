"""Exact early104 own100 and forced-reply guard bindings.

This file proves finite geometry only. Both completed H8 source contracts are
explicit hypotheses; no candidate coverage or UNKNOWN is a proof premise.
"""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from itertools import combinations
from pathlib import Path
import hashlib,json,sys
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
PARENT=HERE.parent
sys.path.insert(0,str(PARENT))
import fiber_domains as d
BOARD=frozenset(range(125))
E=frozenset({0,1,4,104})
EXPECTED_FORCED={1056:78,1152:79,2436:52,2461:26,2509:54,2533:29}

def encoded(value):
    return (json.dumps(value,sort_keys=True,separators=(",",":"))+"\n").encode()

def independent_lines():
    coordinates=[(p//25,p//5%5,p%5)for p in range(125)]
    result=set()
    for a,b in combinations(range(125),2):
        delta=tuple(coordinates[b][j]-coordinates[a][j]for j in range(3))
        if not all(v in (-4,0,4)for v in delta):
            continue
        result.add(frozenset(sum((coordinates[a][j]+k*delta[j]//4)*(25,5,1)[j]
                                for j in range(3))for k in range(5)))
    assert len(result)==109 and result==set(d.LINES)
    return result

LINES=independent_lines()

def status(x,o):
    live=[line for line in LINES if not line&o]
    holes={next(iter(line-x))for line in live if len(line&x)==4}
    tails=[line-x for line in live if len(line&x)==3]
    fork_neighborhoods=[a|b for i,a in enumerate(tails)for b in tails[:i]
                        if a!=b and a&b]
    safe=(set.intersection(*(set(t)for t in fork_neighborhoods))
          if fork_neighborhoods else set(BOARD-x-o))
    return {"win":any(line<=x for line in live),"holes":sorted(holes),
            "quiet_fork":bool(fork_neighborhoods),
            "fork_safe_O":sorted(safe- x-o),
            "max_live":max((len(line&x)for line in live),default=0)}

def frame(ghost):
    assert ghost in(63,123)
    return E|{ghost},frozenset({3,20,33,62,93,186-ghost})

def pair_roots(base,before):
    variables=tuple(sorted(BOARD-base-before))
    return variables,tuple(base|{variables[i],variables[j]}
                           for j in range(1,len(variables))for i in range(j))

def meta(path):
    b=Path(path).read_bytes()
    return {"bytes":len(b),"sha256":hashlib.sha256(b).hexdigest()}

def run():
    result={}
    for ghost in(63,123):
        base,before=frame(ghost)
        v,parents=pair_roots(base,before)
        assert len(v)==114 and len(parents)==6441
        forced={}
        for index,x7 in enumerate(parents):
            s=status(x7,before)
            assert not s["win"] and len(s["holes"])<=1 and not s["quiet_fork"]
            if s["holes"]:
                forced[index]=s["holes"][0]
        assert forced==EXPECTED_FORCED
        ownbase=base|{100}
        own_before=before|{91}
        ownvars,ownroots=pair_roots(ownbase,own_before)
        assert len(ownvars)==112 and len(ownroots)==6216
        counts=Counter(); ownforced={}; forks=[]
        for index,x8 in enumerate(ownroots):
            s=status(x8,own_before)
            assert not s["win"] and len(s["holes"])<=1
            kind="four"if s["holes"]else"fork"if s["quiet_fork"]else"quiet"
            counts[kind]+=1
            if s["holes"]:
                ownforced[index]=s["holes"][0]
            elif s["quiet_fork"]:
                assert 52 in s["fork_safe_O"]
                forks.append({"index":index,"x":sorted(x8),"safe_replies":s["fork_safe_O"]})
        assert dict(counts)=={"quiet":6197,"fork":4,"four":15}
        # Own100 contains 113 legal original H7 roots: 112 use O7=91,
        # while the single already-owned91 root uses O7=31.
        ownparents={x for x in parents if 100 in x}
        assert len(ownparents)==113
        special=base|{91,100}; special_o=before|{31}
        assert special in ownparents
        assert ownparents-{special}=={ownbase|{p}for p in ownvars}
        special_children=sorted(BOARD-special-special_o)
        assert len(special_children)==111
        for p in special_children:
            s=status(special|{p},special_o)
            assert not s["win"] and not s["holes"] and not s["quiet_fork"]
        # Every original forced parent is handled by an exchange with one
        # completed H8 provider. The provider MUST defend the unique current
        # hole; virtual O wins do not substitute for that pure-defense reply.
        exchanges=[]
        for index,hole in sorted(forced.items()):
            x7=parents[index]; actual_o7=before|{hole}
            assert 100 not in x7 and hole not in(91,100)
            arrivals=sorted(BOARD-x7-actual_o7)
            assert len(arrivals)==111
            extras=sorted(x7-base)
            for arrival in arrivals:
                x8=x7|{arrival}
                s=status(x8,actual_o7)
                assert not s["win"] and not s["holes"] and not s["quiet_fork"]
                if arrival!=100:
                    virtual_o7=before|{100}
                    candidates=[]
                    for erased in extras:
                        predecessor=x8-{erased}
                        z=status(predecessor,before)
                        if not z["win"] and not z["holes"] and not z["quiet_fork"]:
                            candidates.append((erased,predecessor))
                    assert candidates
                    erased,predecessor=candidates[0]
                    assert len(predecessor)==7 and base<=predecessor
                    assert 100 not in predecessor and not predecessor&virtual_o7
                    z=status(x8,virtual_o7)
                    assert not z["win"] and z["holes"]==[hole]
                    actual_q=100;source="main100"
                    # Exact virtual H7 start after O7=100, followed by the
                    # erased original variable, lies in the completed domain.
                    assert erased in BOARD-predecessor-virtual_o7
                else:
                    virtual_o7=own_before
                    assert x8 in ownroots
                    z=status(x8,virtual_o7)
                    assert not z["win"] and z["holes"]==[hole]
                    predecessor=None;erased=None
                    actual_q=91;source="own100_91"
                assert actual_q in BOARD-x8-actual_o7
                assert actual_o7|{actual_q}==virtual_o7|{hole}
                exchanges.append([index,arrival,hole,actual_q,source,
                                  None if predecessor is None else sorted(predecessor),erased,
                                  sorted(x8),sorted(actual_o7|{actual_q})])
        assert len(exchanges)==666
        route_counts=Counter(row[4]for row in exchanges)
        assert route_counts=={"main100":660,"own100_91":6}
        result[str(ghost)]={
            "base_x5":sorted(base),"before_o6":sorted(before),
            "original_H7_parents":6441,"original_forced":forced,
            "own100_H7_parents":113,
            "own100_frame":{"base_x6":sorted(ownbase),"before_o7":sorted(own_before),
                "H7_parents":112,"H8_states":6216,"counts":dict(counts),
                "forced":ownforced,"quiet_forks":forks},
            "owned91_exception":{"x7":sorted(special),"reply":31,"o7":sorted(special_o),
                                 "children":special_children,"all_children_quiet":True},
            "forced_exchange_bindings":len(exchanges),
            "forced_exchange_routes":dict(route_counts),
            "forced_exchange_sha256":hashlib.sha256(encoded(exchanges)).hexdigest(),
            "forced_exchange_bindings_literal":exchanges,
        }
    paths=[Path(__file__),PARENT/"fiber_domains.py"]
    return {"format":"LAST4-EARLY104-GUARD-CONDITIONAL-GEOMETRY-V1",
            "complete_sources":False,"complete_third":False,
            "source_hypotheses":["main100 pure or finite pure H8 response",
                                 "own100_91 pure or finite pure H8 response"],
            "virtual_OWIN_never_accepted":True,
            "forced_reply_premise":"The source must defend the unique current X hole before adopting its child.",
            "frames":result,
            "totals":{"own100_H7_parents":226,"own100_grouped_H8":12432,
                      "owned91_literal_H8":222,"forced_H7_parents":12,
                      "forced_actual_H8_bindings":1332,"new_forced_search_positions":0},
            "proof_inputs":{str(p.relative_to(ROOT)):meta(p)for p in paths}}

if __name__=="__main__":
    report=run()
    output=HERE/"guard_geometry.json"
    output.write_bytes(encoded(report))
    print(json.dumps({"totals":report["totals"],"frames":{
        k:{"own100":v["own100_frame"]["counts"],
           "exchanges":v["forced_exchange_routes"]}for k,v in report["frames"].items()},
        "complete_sources":False,"report":meta(output)},sort_keys=True))
