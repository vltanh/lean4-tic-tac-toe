"""Original-only H7 proposal reconstruction and exact H8 shadow hints."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import gc
import importlib.util
from itertools import combinations
from pathlib import Path
import subprocess
import sys
import tempfile
import time
import boundary as b
import geometry as g

def normalize_originals(spec,r):
    baseline=b.safe(spec["baseline"]["table_path"])
    assert b.meta(baseline)==b.part(spec["baseline"]["table_pin"])
    data=b.load(baseline)
    assert data["frame"]==r.d.frame() and data["candidate_only"] is True
    assert data["complete_source"] is False and data["covered"]==6555318
    rows=[r.normalize(row) for row in data["supports"]]
    assert len(rows)==17283
    seen={b.encoded(row) for row in rows};assert len(seen)==len(rows)
    del data;gc.collect()
    frame=r.digest(r.encoded(r.d.frame()))
    assert frame=="e278f73476f432d708c948d1b33772a37ff96e585672c65baaadc56df8b9fb2c"
    counts=[];duplicates=0
    for pin in spec["journals"]:
        name=pin["path"];assert b.meta(b.safe(name))==b.part(pin)
        count=0
        with b.safe(name).open("rb") as stream:
            for line in stream:
                assert line.endswith(b"\n") and len(line)<=65536
                item=b.read(line);count+=1
                assert item["frame_sha256"]==frame
                assert item["candidate_only"] is True and item["public_checked"] is True
                x=g.decode(item["witness"]);assert item["witness_x"]==sorted(x)
                row=r.normalize(item["row"]);q,=set(row[0])-g.BEFORE
                assert q in g.BOARD-x-g.BEFORE and not g.won(x)
                hs=g.holes(x,g.BEFORE);assert len(hs)<=1 and (not hs or hs=={q})
                key=b.encoded(row)
                if key in seen:
                    duplicates+=1
                else:
                    seen.add(key);rows.append(row)
        assert count==pin["records"];counts.append(count)
    assert counts==[16005,3051]
    assert len(rows)+duplicates==17283+sum(counts)
    consumed=len(rows);seen.clear();gc.collect()
    return rows,{"baseline_records":17283,"journal_records":counts,
                 "unique_original_rows":consumed,"identical_rows_deduplicated":duplicates}

def native_runtime(spec):
    folder=b.ROOT/spec["candidate_folder"]
    assert all(n not in sys.modules for n in ("domains","common","marking"))
    sys.dont_write_bytecode=True;sys.path.insert(0,str(folder))
    import common as r
    import marking as m
    assert Path(r.__file__).resolve()==folder/"common.py"
    assert Path(r.d.__file__).resolve()==folder/"domains.py"
    assert Path(m.__file__).resolve()==folder/"marking.py"
    assert r.d.BASE==g.BASE and r.d.BEFORE==g.BEFORE and r.d.TOTAL==g.TOTAL
    assert tuple(r.d.counts())==g.COUNTS and set(r.d.LINES)==set(g.LINES)
    pins=b.inputs(spec,generated=True)
    for name,pin in {**r.inputs(),**m.native_inputs()}.items():
        assert pins.get(name)==pin,("Unbound generated input",name)
    path=b.safe(spec["stream_helper"])
    ms=importlib.util.spec_from_file_location("_main24_h9_stream",path)
    stream=importlib.util.module_from_spec(ms);sys.modules[ms.name]=stream;ms.loader.exec_module(stream)
    b.loaded_bound(pins)
    return r,m,stream,pins

def prepare(spec,out):
    assert out.is_relative_to(b.HERE/"runs") and out!=b.HERE/"runs"
    assert out.is_dir() and (out/"preflight.json").is_file()
    assert not (out/"preparation_manifest.json").exists()
    seed,structure=b.seed(spec)
    assert (out/"seed.json").read_bytes()==b.safe(spec["seed_path"]).read_bytes()
    assert b.load(out/"obligations.json")==structure
    r,m,stream,pins=native_runtime(spec)
    pins[str((out/"preflight.json").relative_to(b.ROOT))]=b.meta(out/"preflight.json")
    pins[str((out/"seed.json").relative_to(b.ROOT))]=b.meta(out/"seed.json")
    pins[str((out/"obligations.json").relative_to(b.ROOT))]=b.meta(out/"obligations.json")
    rows,original_report=normalize_originals(spec["originals"],r)
    selected_h7=set();needed_h8=set()
    for child in structure["children"].values():
        x=g.cells(child["x9"])
        for erased in combinations(sorted(x-g.BASE),2):
            selected_h7.add(g.index_of(x-frozenset(erased)))
        for erased in sorted(x-g.BASE):
            needed_h8.add(tuple(sorted(x-{erased})))
    saved=r.runtime.state();started=time.monotonic();used={};states={};misses=[]
    with m.Coverage() as cover:
        with r.runtime.bounded_runtime():
            with b.deadline(900):
                retained=cover.reconstruct(rows,fresh=False)
            assert cover.statistics["probes"]==len(rows)
            assert len(retained)==36207 and cover.next_token==36208
            rows.clear();gc.collect()
            with tempfile.TemporaryDirectory(prefix="main24_h9_selector_") as td:
                path=Path(td)/"selector.bin"
                count,gaps,stream_report=stream.write_selector(
                    path,cover,7075726,r.runtime.collect_and_check,excluded_flags=(1,4))
                selector=b.meta(path)
            assert count==7075726
            assert {str(k):v for k,v in gaps.items()}=={"0":62486,"1":123,"2":2867,"3":59,"4":18984}
            assert tuple(cover.flags.count(k) for k in range(5))==g.COUNTS
            required={t["index"] for t in g.four_tasks()}
            assert {i for i,flag in enumerate(cover.flags) if flag==2}==required
            zeros=sorted(i for i in required if cover.get(i)==0)
            assert len(zeros)==2867 and set(seed["target_indices"])<=set(zeros)
            for index in sorted(selected_h7):
                token=cover.get(index)
                if not token:
                    misses.append(index);continue
                assert 1<=token<=len(retained)
                row=retained[token-1];shadow=g.decode(index)
                assert not shadow&frozenset(row[0])
                used[token]=row;states[index]=token
            remap={token:i+1 for i,token in enumerate(sorted(used))}
            h7={"supports":[used[t] for t in sorted(used)],
                "states":{str(i):remap[t] for i,t in sorted(states.items())},
                "uncovered_shadow_indices":misses}
            retained.clear();gc.collect();r.runtime.collect_and_check()
            measured={"covered":count,"retained_originals":36207,"originals":original_report,
                      "remaining_by_flag":{str(k):v for k,v in gaps.items()},
                      "selector_hash_only":selector,"classification_sha256":r.digest(cover.flags),
                      "native_statistics":dict(cover.statistics),"streaming":stream_report}
    assert r.runtime.state()==saved
    offers={};candidate_records=0
    for item in spec["candidate_pools"]:
        cat=b.load(b.safe(item["path"]))
        assert cat["base_x"]==sorted(g.BASE) and cat["before_o6"]==sorted(g.BEFORE)
        assert cat["candidate_only"] is True and cat["complete_source"] is False
        for index,entry in cat["entries"].items():
            node=entry["node"];x,o=g.cells(node["x"]),g.cells(node["o"])
            assert len(x)==len(o)==7 and not x&o and g.BASE<=x and g.BEFORE<=o
            for xp_text,value in node["book"].items():
                xp=int(xp_text);q,cert=value;xx=x|{xp}
                if tuple(sorted(xx)) not in needed_h8 or not b.flat(cert):
                    continue
                assert type(q) is int and q in g.BOARD-xx-o
                oo=o|{q};assert len(xx)==len(oo)==8 and not xx&oo
                signature=b.encoded([sorted(xx),sorted(oo),cert])
                offers.setdefault(signature,{"x":sorted(xx),"o":sorted(oo),
                    "certificate":cert,"source":{"path":item["path"],"parent":int(index),"arrival":xp}})
                candidate_records+=1
        del cat;gc.collect()
    hints={"format":"MAIN24-H9-COMPLEMENT-SHADOW-HINTS-V1","candidate_only":True,
           "complete_source":False,"base_x":sorted(g.BASE),"before_o6":sorted(g.BEFORE),
           "h7":h7,"h8":[offers[k] for k in sorted(offers)],
           "all_hints_require_fresh_actual_checks":True}
    report={"format":"MAIN24-H9-COMPLEMENT-RECONSTRUCTION-V1","candidate_only":True,
            "complete_source":False,"inputs":pins,**measured,
            "needed_H7_shadows":len(selected_h7),"H7_shadow_hits":len(states),
            "H7_hint_originals":len(h7["supports"]),"H8_hint_occurrences":candidate_records,
            "H8_hint_boards_and_certificates":len(offers),
            "native_game_queries":0,"saved_selectors_used":False,
            "fresh_original_only_reconstruction":True,
            "old_local_games_replayed":False,"runtime_restored":True,
            "temporary_selector_intentionally_discarded":True,
            "seconds":time.monotonic()-started,"performance":r.runtime.collect_and_check()}
    b.loaded_bound(pins);b.recheck(pins)
    b.exact(out/"shadow_hints.json",b.encoded(hints))
    b.exact(out/"reconstruction.json",b.encoded(report))
    manifest={"format":"MAIN24-H9-COMPLEMENT-PREPARATION-V1","candidate_only":True,
              "complete_source":False,"inputs":pins,
              "files":{n:b.meta(out/n) for n in ("shadow_hints.json","reconstruction.json")}}
    b.exact(out/"preparation_manifest.json",b.encoded(manifest))
    print(b.encoded(report).decode(),end="",flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--authority-sha256",required=True)
    p.add_argument("--bootstrap",action="store_true")
    p.add_argument("--output",type=Path)
    a=p.parse_args();spec=b.authenticate(a.authority_sha256,generated=not a.bootstrap)
    if a.bootstrap:
        assert a.output is None
        subprocess.run([sys.executable,"-B",str(b.safe(spec["bootstrap"]["entry"]))],check=True)
        b.authenticate(a.authority_sha256,generated=True)
        print(b.encoded({"bootstrap_generated_pins_match":True,"candidate_only":True,
                         "complete_source":False}).decode(),end="",flush=True)
        return
    assert a.output is not None
    prepare(spec,a.output.resolve())

if __name__=="__main__":main()
