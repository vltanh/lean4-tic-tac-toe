"""Fresh original-only main60 reconstruction and exact fork/shadow export."""
if not __debug__:
    raise RuntimeError("Assertions required")
from collections import Counter
from contextlib import contextmanager
import argparse
import gc
import hashlib
import json
import os
from pathlib import Path
import signal
import sys
import time
import geometry as g

HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
MAIN=ROOT/"exploration/recovered_second_frontier001/root_shared_early0_001/main60"

def encoded(v):
    return (json.dumps(v,sort_keys=True,separators=(",",":"),allow_nan=False)+"\n").encode()

def read(raw):
    def unique(pairs):
        out=dict(pairs);assert len(out)==len(pairs),"Duplicate JSON keys"
        return out
    def bad(value):
        raise ValueError(value)
    return json.loads(raw,object_pairs_hook=unique,parse_constant=bad)

def meta(path):
    path=Path(path);assert path.is_file() and not path.is_symlink()
    h=hashlib.sha256();size=0
    with path.open("rb") as f:
        for block in iter(lambda:f.read(1<<20),b""):
            h.update(block);size+=len(block)
    return {"bytes":size,"sha256":h.hexdigest()}

def safe(name):
    assert isinstance(name,str) and name and not Path(name).is_absolute()
    path=ROOT/name
    assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def pinpart(pin):
    return {k:pin[k] for k in ("bytes","sha256")}

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest()==expected
    spec=read(raw)
    assert spec["format"]=="MAIN60-FORK-SHADOW-AUTHORITY-V1"
    assert spec["candidate_only"] is True and spec["complete_source"] is False
    for name,pin in spec["files"].items():
        assert meta(safe(name))==pinpart(pin),name
    assert spec["positive_union"]=={
        "bytes":9508126,"sha256":"52dec1dfcebf9817718d52637fcb29ca0206357d8aec52265718b03bf0981e61","records":29709}
    assert spec["expected_reconstruction"]=={
        "covered":7062174,"retained_originals":29539,
        "remaining_by_flag":{"0":94719,"1":11,"2":3331,"3":10}}
    assert len(spec["positive_pieces"])==8
    assert all(name in spec["files"] for name in spec["positive_pieces"])
    return spec

def inputs(spec):
    return {**{n:pinpart(p) for n,p in spec["files"].items()},
            str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}

def recheck(pins):
    for name,pin in pins.items():
        assert meta(safe(name))==pin,name

def exact(path,raw):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:
        assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())

def import_runtime(spec):
    assert all(name not in sys.modules for name in ("domains","common","marking_v2","snapshot_stream001"))
    sys.path.insert(0,str(MAIN))
    import common as r
    import marking_v2 as marking
    import snapshot_stream001 as streaming
    assert Path(r.__file__).resolve()==MAIN/"common.py"
    assert Path(r.d.__file__).resolve()==MAIN/"domains.py"
    assert Path(marking.__file__).resolve()==MAIN/"marking_v2.py"
    assert Path(streaming.__file__).resolve()==MAIN/"snapshot_stream001.py"
    assert set(r.d.LINES)==set(g.LINES)
    assert r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE and r.d.TOTAL==g.TOTAL
    assert r.d.counts()==(7154957,11,5223,54)
    expected=inputs(spec)
    for name,pin in {**r.inputs(),**marking.native_inputs()}.items():
        assert expected.get(name)==pin,("Unbound actual runtime input",name)
    return r,marking,streaming

@contextmanager
def deadline(seconds):
    handler=signal.getsignal(signal.SIGALRM)
    assert signal.getitimer(signal.ITIMER_REAL)==(0.0,0.0)
    def stop(*_):
        raise TimeoutError("Bounded candidate phase")
    signal.signal(signal.SIGALRM,stop);signal.setitimer(signal.ITIMER_REAL,seconds)
    try:
        yield
    finally:
        signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,handler)

def original_rows(spec,r):
    rows=[];seen=set();h=hashlib.sha256();size=0
    frame=r.digest(r.encoded(r.d.frame()))
    assert frame=="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31"
    for name in spec["positive_pieces"]:
        with safe(name).open("rb") as f:
            for line in f:
                assert line.endswith(b"\n") and len(line)<=65536
                h.update(line);size+=len(line)
                item=read(line)
                assert item["candidate_only"] is True and item["public_checked"] is True
                assert item["frame_sha256"]==frame
                x=g.decode(item["witness"])
                assert item["witness_x"]==sorted(x)
                row=r.normalize(item["row"])
                assert not x&frozenset(row[0]) and not g.won(x)
                q,=frozenset(row[0])-g.BEFORE
                forced=g.holes(x,g.BEFORE)
                assert not forced or forced=={q}
                key=encoded(row);assert key not in seen,"Duplicate original allocation"
                seen.add(key);rows.append(row)
    assert len(rows)==29709
    assert {"bytes":size,"sha256":h.hexdigest(),"records":len(rows)}==spec["positive_union"]
    del seen;gc.collect()
    return rows

def prepare(spec,out):
    assert out.is_relative_to(HERE/"runs") and out!=HERE/"runs" and not out.exists()
    pins=inputs(spec)
    r,m,streaming=import_runtime(spec)
    geometric=g.geometry()
    assert all(r.d.index_of(g.cells(t["x7"]))==t["index"] for t in geometric["tasks"])
    rows=original_rows(spec,r)
    out.mkdir(parents=True,exist_ok=False)
    exact(out/"geometry.json",encoded(geometric))
    before=r.runtime.state();started=time.monotonic()
    with m.Coverage() as cover:
        with r.runtime.bounded_runtime():
            with deadline(600):
                retained=cover.reconstruct(rows,fresh=False)
            assert cover.statistics["probes"]==29709 and len(retained)==29539
            rows.clear();gc.collect()
            count,gaps,stream_info=streaming.write_selector(
                out/"fresh.coverage",cover,7062174,r.runtime.collect_and_check,excluded_flags=(1,))
            assert count==7062174 and {str(k):v for k,v in gaps.items()}==spec["expected_reconstruction"]["remaining_by_flag"]
            assert len(cover.flags)==g.TOTAL and tuple(cover.flags.count(k) for k in range(4))==(7154957,11,5223,54)
            targets=[t for t in g.fork_tasks() if cover.get(t["index"])==0]
            assert len(targets)==10
            used={};shadow_states={};zero_shadows=set()
            for task in targets:
                x=g.cells(task["x7"]);q=task["reply"];o=g.BEFORE|{q}
                for xp in sorted(g.BOARD-x-o):
                    xx=x|{xp}
                    assert not g.won(xx) and not g.holes(xx,o) and not g.tail_pairs(xx,o)
                    for erased in sorted(xx-g.BASE):
                        shadow=xx-{erased};index=g.index_of(shadow);token=cover.get(index)
                        if not token:
                            zero_shadows.add(index);continue
                        row=retained[token-1];oldq,=set(row[0])-g.BEFORE
                        if oldq in xx:
                            continue
                        used[token]=row
                        shadow_states[index]=token
            remap={token:i+1 for i,token in enumerate(sorted(used))}
            compact={"format":"MAIN60-FORK-SHADOW-HINTS-V1","candidate_only":True,"complete_source":False,
                     "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
                     "supports":[used[token] for token in sorted(used)],
                     "states":{str(i):remap[t] for i,t in sorted(shadow_states.items())},
                     "uncovered_shadow_indices":sorted(zero_shadows),
                     "old_local_games_replayed":False,"saved_selectors_adopted":False}
            task_data={"format":"MAIN60-FORK-TARGETS-V1","candidate_only":True,"complete_source":False,
                       "base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),"targets":targets,
                       "source_candidate_coverage":count,"selected_from_all_54_forks":True}
            report={"format":"MAIN60-FORK-RECONSTRUCTION-V1","candidate_only":True,"complete_source":False,
                    "originals_consumed":29709,"retained_originals":len(retained),"covered":count,
                    "remaining_by_flag":dict(gaps),"target_forks":len(targets),
                    "shadow_hint_states":len(shadow_states),"shadow_hint_originals":len(used),
                    "finder_queries":0,"local_games_replayed":False,
                    "fresh_original_only_native_reconstruction":True,"saved_selector_input":False,
                    "native_statistics":dict(cover.statistics),"streaming":stream_info,
                    "classification":r.digest(cover.flags),"inputs":pins,
                    "seconds":time.monotonic()-started}
            del retained;gc.collect()
            report["performance"]=r.runtime.collect_and_check()
    assert r.runtime.state()==before
    report["runtime_restored"]=True
    recheck(pins)
    exact(out/"targets.json",encoded(task_data));exact(out/"shadow_hints.json",encoded(compact))
    exact(out/"reconstruction.json",encoded(report))
    manifest={"format":"MAIN60-FORK-PREPARATION-V1","candidate_only":True,"complete_source":False,
              "inputs":pins,"files":{n:meta(out/n) for n in ("geometry.json","targets.json","shadow_hints.json","reconstruction.json")}}
    exact(out/"preparation_manifest.json",encoded(manifest))
    print(encoded(report).decode(),end="",flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args();spec=authenticate(a.authority_sha256)
    out=a.output.resolve();assert out==a.output.absolute()
    prepare(spec,out)  # The outer workflow supplies the full-process TERM/KILL bound.

if __name__=="__main__":
    main()
