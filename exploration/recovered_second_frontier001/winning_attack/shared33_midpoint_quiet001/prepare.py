#!/usr/bin/env python3
"""Authenticate originals; freshly reconstruct the at-most15 quiet search targets."""
if not __debug__:
    raise RuntimeError("Assertions required")
import ast
import hashlib
from pathlib import Path
import sys
import boundary as b
import geometry as g

def main():
    auth=b.authority()
    for name,pin in auth["inputs"].items():
        path=b.HERE/name
        assert path.is_file() and not path.is_symlink()
        assert b.meta(path)=={k:pin[k] for k in ("bytes","sha256")}
    code=b.read(b.HERE/"candidate_code.json")
    assert code["candidate_only"] is True and code["complete_source"] is False
    for name,pin in auth["private_copies"].items():
        item=code["files"]["midpoint/"+name]
        assert item["encoding"]=="utf-8"
        raw=item["content"].encode()
        assert b.meta_bytes(raw)==pin=={k:item[k] for k in ("bytes","sha256")}
        if name.endswith(".py"):ast.parse(raw,filename=name)
        b.exact_write(b.HERE/"candidate"/name,raw)
    pool=b.read(b.HERE/"originals.json")
    assert pool["format"]=="SHARED33-MIDPOINT-ORIGINAL-HINTS-V1"
    assert pool["candidate_only"] is True and pool["complete_source"] is False
    assert pool["historical_public_checked_flags_adopted_as_proof"] is False
    assert pool["saved_selectors_or_attempt_history_imported"] is False
    rows=pool["supports"]
    assert len(rows)==auth["original_rows"]==12353
    seen=set()
    for row in rows:
        assert isinstance(row,list) and len(row)==3
        o=g.cells(row[0])
        assert row[0]==sorted(o) and len(o)==7 and g.BEFORE<o
        b.flat(row[1:])
        key=b.encoded(row);assert key not in seen;seen.add(key)
    inputs=b.pins([Path(__file__),b.HERE/"originals.json",b.HERE/"candidate_code.json",
                   b.HERE/"repair.py",b.HERE/"cold.py",b.HERE/"dependencies.json",
                   *(b.HERE/"candidate"/name for name in auth["private_copies"])])
    b.check_pins(inputs,loaded=False)
    sys.path.insert(0,str(b.HERE/"candidate"))
    import marking as m
    assert m.d.BASE==g.BASE and m.d.BEFORE==g.BEFORE and m.d.TOTAL==g.TOTAL
    assert set(m.d.LINES)==set(g.LINES)
    runtime,_,_=b.public()
    before=runtime.state()
    expected=g.full_flags()
    with runtime.bounded_runtime():
        with m.Coverage() as cover:
            assert bytes(cover.flags)==expected
            supports=cover.reconstruct(rows,fresh=False)
            assert cover.next_token==len(supports)+1
            targets=[];forced=[];covered=0
            for i,flag in enumerate(expected):
                token=cover.get(i)
                assert 0<=token<cover.next_token
                if token:
                    covered+=1
                elif flag==0:
                    targets.append({"index":i,"x7":sorted(g.decode(i)),"before_o6":sorted(g.BEFORE)})
                elif flag==2:
                    forced.append(i)
            assert len(targets)<=15
            runtime.collect_and_check()
    assert runtime.state()==before
    tasks={"format":"SHARED33-MIDPOINT-QUIET-TASKS-V1","candidate_only":True,
           "complete_source":False,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
           "originals":b.meta(b.HERE/"originals.json"),
           "classification_sha256":hashlib.sha256(expected).hexdigest(),
           "source_candidate_coverage":covered,"remaining_quiet_count":len(targets),
           "targets":targets,"uncovered_forcing_indices":forced,
           "source_validity_or_saved_selectors_adopted":False}
    g.validate_tasks(tasks)
    b.exact_write(b.HERE/"tasks.json",b.encoded(tasks))
    inputs.update(b.pins((b.HERE/"tasks.json",)))
    inputs=dict(sorted(inputs.items()))
    b.check_pins(inputs)
    report={"format":"SHARED33-MIDPOINT-QUIET-PREPARED-V1","candidate_only":True,
            "complete_source":False,"original_rows":12353,"inputs":inputs,
            "quiet_targets":len(targets),"uncovered_forcing_roots":len(forced),
            "covered_candidate_positions":covered,"runtime_restored":True,
            "native_game_queries":0,"old_local_validity_adopted":False}
    b.exact_write(b.HERE/"prepared.json",b.encoded(report))
    print(b.encoded({"phase":"quiet_prepared","targets":len(targets),
                    "candidate_coverage":covered,"forcing_excluded":len(forced)}).decode(),flush=True)

if __name__=="__main__":
    main()
