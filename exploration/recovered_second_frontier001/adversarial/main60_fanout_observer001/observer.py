"""Read-only fanout residual hints, with exact transport and every board alias."""
if not __debug__:raise RuntimeError("Assertions required")
import argparse
import base64
import fcntl
import gc
import gzip
import hashlib
from itertools import product
from math import comb
import os
from pathlib import Path
import signal
import sys
import time
import protocol as p
import transport as t
HERE=Path(__file__).resolve().parent
ROOT=next(q for q in HERE.parents if (q/"ordinary-5x5x5/FiveCube/Board.lean").is_file())
B=frozenset((0,1,120));D=frozenset((4,31,33,60,62,91));BOARD=frozenset(range(125))
VARIABLES=tuple(sorted(BOARD-B-D))
LINES=set()
for x,y,z in product(range(5),repeat=3):
    for dx,dy,dz in product((-1,0,1),repeat=3):
        if not (dx or dy or dz):continue
        if all(0<=a+4*d<5 for a,d in ((x,dx),(y,dy),(z,dz))):
            LINES.add(frozenset(25*(x+i*dx)+5*(y+i*dy)+z+i*dz for i in range(5)))
assert len(LINES)==109
def cells(raw,n):
    assert isinstance(raw,list) and all(type(x) is int and 0<=x<125 for x in raw)
    assert raw==sorted(set(raw)) and len(raw)==n
    return frozenset(raw)
def won(x):return any(line<=x for line in LINES)
def holes(x,o):return {next(iter(line-x)) for line in LINES if not line&o and len(line&x)==4}
def quiet(x,o):
    if won(x) or holes(x,o):return False
    tails={line-x for line in LINES if not line&o and len(line&x)==3}
    return not any(a!=b and a&b for a in tails for b in tails)
def key(x,o):return ",".join(map(str,sorted(x)))+"|"+",".join(map(str,sorted(o)))
def flat(cert):
    return isinstance(cert,list) and len(cert)==2 and type(cert[0]) is int and cert[0] in range(3) and (
        isinstance(cert[1],list) and len(cert[1])==5 and all(type(n) is int and 0<=n<1<<25 for n in cert[1]))
def meta(path):return p.meta(Path(path).read_bytes())
def exact(path,raw):
    path=Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    with path.open("xb") as f:assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
def atomic(path,value):
    path=Path(path);tmp=path.with_name(path.name+".next")
    with tmp.open("wb") as f:
        raw=p.encoded(value);assert f.write(raw)==len(raw);f.flush();os.fsync(f.fileno())
    os.replace(tmp,path)
def safe(name):
    q=Path(name);assert name and not q.is_absolute() and str(q)==name and ".." not in q.parts
    path=ROOT/q;assert path.resolve()==path and path.is_file() and not path.is_symlink()
    return path

def authenticate(expected):
    raw=(HERE/"authority.json").read_bytes();assert hashlib.sha256(raw).hexdigest()==expected
    spec=p.read(raw);assert spec["format"]=="MAIN60-FANOUT-OBSERVER-AUTHORITY-V1"
    assert spec["hints_only"] is True and spec["certificate_or_policy_validity_adopted"] is False
    assert spec["prefix"]==str(HERE.relative_to(ROOT)) and spec["source_run"]==p.RUN and spec["source_head"]==p.HEAD
    assert spec["limits"]=={"log_bytes":16<<20,"aggregate_log_bytes":192<<20,"raw_bundle_bytes":136<<20,
                            "seconds":1500,"request_seconds":30,"source_batches":24}
    for name,pin in spec["files"].items():
        data=safe(name).read_bytes();p.checked(data,pin,2<<20)
        if "git_blob" in pin:assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()==pin["git_blob"]
    source_raw=safe(spec["source_authority"]).read_bytes();source=p.read(source_raw)
    assert source["format"]=="MAIN60-FORCING-SEED-FANOUT-AUTHORITY-V1"
    assert source["selection"]["plan"]==spec["selection_plan"]
    assert p.pin(source["files"][spec["selection_plan"]])==meta(safe(spec["selection_plan"]))
    plan=p.read(safe(spec["selection_plan"]).read_bytes());jobs=p.read((HERE/"source_jobs.json").read_bytes())
    assert jobs["run"]==p.RUN and jobs["head"]==p.HEAD and jobs["attempt"]==1
    assert jobs["workflow"]==".github/workflows/main60_forcing_fanout001.yml"
    assert set(jobs["jobs"])=={str(i) for i in range(24)}
    assert len({v["id"] for v in jobs["jobs"].values()})==24
    targets=plan["targets"];assert len(targets)==2963 and plan["H8_bindings"]==328893
    assert plan["geometry_only"] is True and plan["complete_source"] is False
    assert plan["base_x"]==sorted(B) and plan["before_o6"]==sorted(D)
    ids=[]
    for row in targets:
        x=cells(row["x7"],7);assert B<=x and not x&D and not won(x)
        assert type(row["index"]) is int and row["index"]==sum(comb(VARIABLES.index(v),j+1) for j,v in enumerate(sorted(x-B)))
        assert row["before_o6"]==sorted(D) and type(row["reply"]) is int and holes(x,D)=={row["reply"]}
        ids.append(row["index"])
    assert ids==sorted(set(ids))
    assert plan["batches"]==[{"batch":i,"count":len(ids[128*i:128*(i+1)]),"indices":ids[128*i:128*(i+1)]} for i in range(24)]
    return spec,source_raw,plan,jobs

def fixed_inputs(spec):
    return dict(sorted({**{n:p.pin(v) for n,v in spec["files"].items()},
        str((HERE/"authority.json").relative_to(ROOT)):meta(HERE/"authority.json")}.items()))
def recheck(pins):
    for name,pin in pins.items():assert meta(safe(name))==pin,name
def outpath(path):
    path=path.resolve();assert path.parent==HERE/"runs" and path.name.startswith("actions-")
    parts=path.name.split("-");assert len(parts)==3 and all(s.isdigit() and int(s)>0 for s in parts[1:])
    return path

def missing_batch(batch,values,evidence,plan):
    selected=plan["targets"][128*batch:128*(batch+1)]
    ids=[r["index"] for r in selected]
    targets=values["targets.json"];cat=values["materialized/candidate.json"]
    missing=values["materialized/missing.json"];report=values["materialized/report.json"]
    lease=values["materialized/inputs.json"]
    assert targets["format"]=="MAIN60-FORCING-FANOUT-TARGETS-V1" and targets["batch"]==batch
    assert targets["targets"]==selected and targets["priority_order"]==ids
    assert cat["format"]=="MAIN60-FORCING-FANOUT-CANDIDATES-V1"
    assert cat["candidate_only"] is True and cat["complete_source"] is False
    assert cat["base_x"]==sorted(B) and cat["before_o6"]==sorted(D) and cat["target_indices"]==ids
    assert set(cat["entries"])=={str(i) for i in ids}
    groups={};complete=[];unknown_parents=[];unknown_aliases=[]
    for row in selected:
        index=row["index"];x=cells(row["x7"],7);o=D|{row["reply"]}
        e=cat["entries"][str(index)];assert set(e)=={"reply","node"} and e["reply"]==row["reply"]
        node=e["node"];assert isinstance(node,dict) and set(node)=={"x","o","book","unknown"}
        assert node["x"]==sorted(x) and node["o"]==sorted(o)
        free=BOARD-x-o;assert len(free)==111
        unknown=node["unknown"];assert isinstance(unknown,list) and all(type(z) is int for z in unknown)
        assert unknown==sorted(set(unknown)) and set(unknown)<=free
        assert isinstance(node["book"],dict) and set(node["book"])=={str(z) for z in free-set(unknown)}
        (unknown_parents if unknown else complete).append(index)
        for xp in sorted(free):
            xx=x|{xp};k=key(xx,o);is_missing=xp in unknown
            if k in groups:assert groups[k]["missing"]==is_missing,"Mixed aliases within a source batch"
            else:groups[k]={"x8":sorted(xx),"before_o7":sorted(o),"missing":is_missing,"aliases":[]}
            groups[k]["aliases"].append([batch,index,xp])
            if is_missing:
                assert quiet(xx,o),"Residual H8 must be quiet"
                unknown_aliases.append([batch,index,xp])
            else:
                value=node["book"][str(xp)]
                assert isinstance(value,list) and len(value)==2 and type(value[0]) is int
                assert value[0] in BOARD-xx-o and flat(value[1]),"Expected flat existing payload"
    keys=sorted(k for k,v in groups.items() if v["missing"])
    assert missing["format"]=="MAIN60-FORCING-FANOUT-UNKNOWN-V1"
    assert missing["candidate_only"] is True and missing["complete_source"] is False
    assert missing["unresolved_H8_groups"]==keys and missing["unknown_H9_groups"]==[]
    assert type(missing["unresolved_H8_bindings"]) is int and missing["unresolved_H8_bindings"]==len(unknown_aliases)
    assert missing["all_partial_nodes_retained"] is True
    assert cat["complete_candidate"]==(not unknown_parents)
    assert report["format"]=="MAIN60-FORCING-FANOUT-MATERIALIZER-REPORT-V1"
    assert report["candidate_only"] is True and report["complete_source"] is False
    assert report["whole_main60_complete"] is False and report["native_game_queries"]==0
    assert report["complete_indices"]==complete and report["complete_roots"]==len(complete)
    assert report["selected_parents"]==len(ids) and report["expected_H8_bindings"]==111*len(ids)
    assert report["unresolved_H8_bindings"]==len(unknown_aliases) and report["distinct_unresolved_H8"]==len(keys)
    assert report["complete_H8_bindings"]==111*len(ids)-len(unknown_aliases)
    assert report["flat_H9_groups"]==report["potential_H9_groups"]==report["distinct_active_unknown_H9"]==0
    assert report["journal_replay_complete"] is True and report["runtime_restored"] is True and report["error"] is None
    assert report["journal"]==evidence["members"]["materialized/positive.jsonl"]
    assert report["lease_sha256"]==evidence["members"]["materialized/inputs.json"]["sha256"]
    assert lease["format"]=="MAIN60-FORCING-FANOUT-MATERIALIZER-LEASE-V1" and lease["batch"]==batch
    assert lease["candidate_only"] is True and lease["complete_source"] is False
    assert lease["target_indices"]==ids and lease["inputs"]==report["inputs"] and len(lease["inputs"])==238
    result={"batch":batch,"parent_count":len(ids),"reported_complete_parent_indices":complete,
            "reported_unknown_parent_indices":unknown_parents,
            "missing_bindings":len(unknown_aliases),"distinct_missing_boards":len(keys),
            "missing_groups":[{"group_key":k,**groups[k]} for k in keys],
            "policy_validity_adopted":False,"coverage_adopted":False}
    return result

def combine(results,plan):
    """Enumerate every original alias, including reported-present and unseen ones."""
    by_batch={r["batch"]:r for r in results};boards={};missing=set()
    for r in results:
        for q in r["missing_groups"]:
            k=q["group_key"]
            if k in boards:assert boards[k]["x8"]==q["x8"] and boards[k]["before_o7"]==q["before_o7"]
            else:boards[k]={"group_key":k,"x8":q["x8"],"before_o7":q["before_o7"],
                            "missing_aliases":[],"reported_present_aliases":[],"unobserved_batch_aliases":[]}
            for alias in q["aliases"]:
                assert tuple(alias) not in missing
                missing.add(tuple(alias));boards[k]["missing_aliases"].append(alias)
    enumerated=0
    for offset,row in enumerate(plan["targets"]):
        batch=offset//128;x=frozenset(row["x7"]);o=D|{row["reply"]}
        for xp in sorted(BOARD-x-o):
            enumerated+=1;k=key(x|{xp},o)
            if k not in boards:continue
            alias=[batch,row["index"],xp]
            if tuple(alias) in missing:continue
            field="reported_present_aliases" if batch in by_batch else "unobserved_batch_aliases"
            boards[k][field].append(alias)
    assert enumerated==328893
    for board in boards.values():
        for field in ("missing_aliases","reported_present_aliases","unobserved_batch_aliases"):
            board[field].sort()
        assert board["missing_aliases"]
        all_aliases=board["missing_aliases"]+board["reported_present_aliases"]+board["unobserved_batch_aliases"]
        assert len({tuple(a) for a in all_aliases})==len(all_aliases)
    return [boards[k] for k in sorted(boards)]


class ObserverStop(RuntimeError):pass
def stop_signal(signum,frame):raise ObserverStop("Observer signal "+str(signum))
def check_api(run,jobs,expected):
    assert type(run["id"]) is int and run["id"]==p.RUN
    assert run["head_sha"]==p.HEAD and run["run_attempt"]==1 and run["event"]=="push"
    assert run["repository"]["full_name"]=="vltanh/lean4-tic-tac-toe"
    assert run["path"]==expected["workflow"]
    assert type(jobs["total_count"]) is int and jobs["total_count"]==24
    assert isinstance(jobs["jobs"],list) and len(jobs["jobs"])==24
    found={j["id"]:j for j in jobs["jobs"]};assert len(found)==24
    assert set(found)=={j["id"] for j in expected["jobs"].values()}
    for v in expected["jobs"].values():
        j=found[v["id"]]
        assert j["name"]==v["name"] and j["run_id"]==p.RUN and j["run_attempt"]==1
        assert j["head_sha"]==p.HEAD and j["status"]=="completed" and j["conclusion"]=="success"
    return {"run":p.RUN,"head":p.HEAD,"attempt":1,"event":"push",
        "run_status_observed":run["status"],"run_conclusion_observed":run["conclusion"],
        "all_24_selected_jobs_completed_success":True,
        "aggregate_run_status_not_used_as_child_evidence":True}

def load_results(out,spec,plan,jobs):
    results=[];statuses=[]
    pins=fixed_inputs(spec)
    for batch in range(24):
        folder=out/("batch-"+str(batch).zfill(2));path=folder/"status.json"
        if not path.exists():continue
        status=p.read(path.read_bytes())
        assert status["format"]=="MAIN60-FANOUT-OBSERVER-BATCH-STATUS-V1"
        assert status["batch"]==batch and status["job"]==jobs["jobs"][str(batch)]["id"]
        assert status["source_run"]==p.RUN and status["source_head"]==p.HEAD and status["inputs"]==pins
        assert status["certificate_or_policy_validity_adopted"] is False
        assert status["coverage_adopted"] is False and status["transport_and_shape_complete"] is True
        for name,pin in status["files"].items():
            assert name in {"source.log","source_bundle.json.gz","transport.json","hints.json"}
            assert meta(folder/name)==pin
        assert set(status["files"])=={"source.log","source_bundle.json.gz","transport.json","hints.json"}
        result=p.read((folder/"hints.json").read_bytes());assert result["batch"]==batch
        selected=plan["targets"][128*batch:128*(batch+1)];by_index={r["index"]:r for r in selected}
        assert result["parent_count"]==len(selected)
        assert result["policy_validity_adopted"] is False and result["coverage_adopted"] is False
        all_ids=result["reported_complete_parent_indices"]+result["reported_unknown_parent_indices"]
        assert len(all_ids)==len(set(all_ids))==len(selected) and set(all_ids)==set(by_index)
        seen=set();groups=set()
        for row in result["missing_groups"]:
            x=cells(row["x8"],8);o=cells(row["before_o7"],7)
            assert not x&o and row["group_key"]==key(x,o) and row["missing"] is True
            assert row["group_key"] not in groups and quiet(x,o);groups.add(row["group_key"])
            assert row["aliases"] and row["aliases"]==sorted(row["aliases"])
            for alias in row["aliases"]:
                assert isinstance(alias,list) and len(alias)==3 and all(type(v) is int for v in alias)
                bb,index,xp=alias;assert bb==batch and index in by_index
                root=by_index[index]
                assert x==frozenset(root["x7"])|{xp} and xp not in root["x7"]
                assert o==D|{root["reply"]} and xp not in o
                assert tuple(alias) not in seen;seen.add(tuple(alias))
        assert result["missing_bindings"]==len(seen) and result["distinct_missing_boards"]==len(groups)
        assert set(result["reported_unknown_parent_indices"])=={a[1] for a in seen}
        results.append(result);statuses.append({"batch":batch,"status":meta(path),
            "source_job":status["job"],"files":status["files"]})
    return results,statuses

def snapshot(out,spec,plan,jobs):
    results,statuses=load_results(out,spec,plan,jobs)
    boards=combine(results,plan);observed=sorted(r["batch"] for r in results)
    source_api={}
    for name in ("source_run_api.json","source_jobs_api.json","source_api_checked.json"):
        path=out/name
        if path.exists():source_api[name]=meta(path)
    failed=[]
    for batch in range(24):
        path=out/("batch-"+str(batch).zfill(2))/"error.json"
        if path.exists():failed.append({"batch":batch,"error":p.read(path.read_bytes()),"pin":meta(path)})
    value={"format":"MAIN60-FANOUT-MISSING-HINTS-V1","hints_only":True,
        "certificate_or_policy_validity_adopted":False,"coverage_adopted":False,
        "complete_source":False,"whole_main60_complete":False,
        "source_run":p.RUN,"source_head":p.HEAD,"source_attempt":1,
        "selection_plan":meta(safe(spec["selection_plan"])),"expected_parent_count":2963,
        "expected_all_H8_bindings":328893,"complete_observation":observed==list(range(24)),
        "observed_batches":observed,"unobserved_batches":sorted(set(range(24))-set(observed)),
        "distinct_missing_actual_boards":len(boards),
        "missing_aliases":sum(len(b["missing_aliases"]) for b in boards),
        "reported_present_aliases":sum(len(b["reported_present_aliases"]) for b in boards),
        "unobserved_batch_aliases":sum(len(b["unobserved_batch_aliases"]) for b in boards),
        "boards":boards,"batch_summaries":[{k:v for k,v in r.items() if k!="missing_groups"} for r in results],
        "source_api":source_api,"batch_evidence":statuses,"failed_batches":failed,
        "inputs":fixed_inputs(spec),
        "scope":"Exact missing-board proposals from authenticated producer bytes. All policies, coverage and cold claims remain unadopted."}
    atomic(out/"missing_hints.json",value)
    return value


def observe(out,spec,source_raw,plan,jobs):
    assert not out.exists();out.mkdir(parents=True)
    token=os.environ.get("GH_TOKEN");assert isinstance(token,str) and token
    pins=fixed_inputs(spec);exact(out/"inputs.json",p.encoded(pins))
    started=time.monotonic();deadline=started+1500
    # The final minute is reserved for bounded aggregation and lossless compact export.
    download_deadline=deadline-60
    budget={"downloaded_log_bytes":0};error=None
    prior={s:signal.getsignal(s) for s in (signal.SIGINT,signal.SIGTERM,signal.SIGALRM)}
    for s in prior:signal.signal(s,stop_signal)
    signal.setitimer(signal.ITIMER_REAL,1500)
    try:
        try:
            raw_run=t.metadata("run",token,download_deadline);exact(out/"source_run_api.json",raw_run)
            raw_jobs=t.metadata("jobs",token,download_deadline);exact(out/"source_jobs_api.json",raw_jobs)
            api=check_api(p.read(raw_run),p.read(raw_jobs),jobs)
            exact(out/"source_api_checked.json",p.encoded(api))
            del raw_run,raw_jobs
            for batch in range(24):
                t.remaining(download_deadline)
                folder=out/("batch-"+str(batch).zfill(2));folder.mkdir()
                job=jobs["jobs"][str(batch)]["id"]
                try:
                    fetched=t.job_log(job,token,folder/"source.log",download_deadline,budget)
                    raw=(folder/"source.log").read_bytes()
                    assert fetched["log"]==p.meta(raw)
                    values,evidence=p.decode(raw,batch,source_raw,folder)
                    evidence["source_job"]=job;evidence["download"]=fetched
                    result=missing_batch(batch,values,evidence,plan)
                    exact(folder/"transport.json",p.encoded(evidence))
                    exact(folder/"hints.json",p.encoded(result))
                    recheck(pins)
                    exact(folder/"status.json",p.encoded({
                        "format":"MAIN60-FANOUT-OBSERVER-BATCH-STATUS-V1","batch":batch,
                        "job":job,"source_run":p.RUN,"source_head":p.HEAD,"inputs":pins,
                        "transport_and_shape_complete":True,
                        "certificate_or_policy_validity_adopted":False,"coverage_adopted":False,
                        "files":{name:meta(folder/name) for name in (
                            "source.log","source_bundle.json.gz","transport.json","hints.json")}}))
                    print(p.encoded({"batch":batch,"missing_bindings":result["missing_bindings"],
                        "distinct_missing_boards":result["distinct_missing_boards"],
                        "hints_only":True}).decode(),end="",flush=True)
                    del raw,values,evidence,result
                except (Exception,KeyboardInterrupt) as exc:
                    # Transport errors are sanitized in transport.py before reaching this record.
                    atomic(folder/"error.json",{"type":type(exc).__name__,"message":str(exc)[:2048],
                        "batch":batch,"job":job,"hints_accepted":False,
                        "original_files_retained":True})
                    if isinstance(exc,(ObserverStop,TimeoutError,KeyboardInterrupt)):
                        raise
                finally:gc.collect()
        except (Exception,KeyboardInterrupt) as exc:
            error={"type":type(exc).__name__,"message":str(exc)[:2048]}
        finally:
            recheck(pins)
            summary=snapshot(out,spec,plan,jobs)
            elapsed=time.monotonic()-started
            assert elapsed<=1500,"Observer computation exceeded deadline"
            atomic(out/"run_result.json",{
                "format":"MAIN60-FANOUT-OBSERVER-RUN-V1","hints_only":True,
                "source_run":p.RUN,"source_head":p.HEAD,
                "observer_run":os.environ.get("GITHUB_RUN_ID"),
                "observer_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
                "observer_head":os.environ.get("GITHUB_SHA"),
                "complete_observation":summary["complete_observation"],
                "observed_batches":summary["observed_batches"],"error":error,
                "seconds":elapsed,"downloaded_log_bytes":budget["downloaded_log_bytes"],
                "missing_hints":meta(out/"missing_hints.json"),
                "certificate_or_policy_validity_adopted":False,"coverage_adopted":False,
                "whole_main60_complete":False,"inputs":pins})
        export(out,spec,plan,jobs)
        assert summary["complete_observation"] and error is None,"Partial observer output; see preserved evidence"
    finally:
        signal.setitimer(signal.ITIMER_REAL,0)
        for s,h in prior.items():signal.signal(s,h)

def export(out,spec,plan,jobs):
    assert out.is_dir() and not out.is_symlink()
    pins=fixed_inputs(spec);recheck(pins)
    if (out/"inputs.json").exists():assert p.read((out/"inputs.json").read_bytes())==pins
    summary=snapshot(out,spec,plan,jobs)
    files={}
    for name in ("inputs.json","missing_hints.json","run_result.json",
                 "source_run_api.json","source_jobs_api.json","source_api_checked.json"):
        path=out/name
        if path.exists():
            raw=path.read_bytes();assert len(raw)<=16<<20
            files[name]={**p.meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
    for batch in range(24):
        folder=out/("batch-"+str(batch).zfill(2))
        for name in ("status.json","transport.json","hints.json","error.json"):
            path=folder/name
            if path.exists():
                raw=path.read_bytes();assert len(raw)<=2<<20
                files[str(path.relative_to(out))]={**p.meta(raw),"encoding":"base64","content":base64.b64encode(raw).decode()}
    run=None
    if "run_result.json" in files:run=p.read((out/"run_result.json").read_bytes())
    if run is not None:
        assert run["inputs"]==pins and run["missing_hints"]==meta(out/"missing_hints.json")
        assert run["complete_observation"]==summary["complete_observation"]
    value={"format":"MAIN60-FANOUT-OBSERVER-EXPORT-V1","hints_only":True,
        "certificate_or_policy_validity_adopted":False,"coverage_adopted":False,
        "complete_source":False,"whole_main60_complete":False,
        "source_run":p.RUN,"source_head":p.HEAD,"source_attempt":1,
        "observer_run":os.environ.get("GITHUB_RUN_ID"),"observer_attempt":os.environ.get("GITHUB_RUN_ATTEMPT"),
        "observer_head":os.environ.get("GITHUB_SHA"),"output":str(out.relative_to(ROOT)),
        "complete_observation":summary["complete_observation"],
        "distinct_missing_actual_boards":summary["distinct_missing_actual_boards"],
        "missing_aliases":summary["missing_aliases"],"inputs":pins,"files":files,
        "original_logs_and_source_gzips_artifact_only":True,
        "partial_observation_does_not_infer_unobserved_boards_or_aliases":True}
    raw=p.encoded(value);assert len(raw)<=16<<20
    packed=gzip.compress(raw,compresslevel=9,mtime=0);assert len(packed)<=2<<20
    folder=out/"exports";folder.mkdir(exist_ok=True)
    for name,data in (("bundle.json.gz",packed),("bundle.json",raw)):
        path=folder/name
        with path.open("wb") as f:assert f.write(data)==len(data);f.flush();os.fsync(f.fileno())
    text=base64.b64encode(packed).decode();chunks=(len(text)+4095)//4096
    header={"format":"MAIN60-FANOUT-OBSERVER-LOG-V1","gzip":p.meta(packed),"json":p.meta(raw),
        "members":len(files),"chunks":chunks,"hints_only":True,
        "complete_observation":summary["complete_observation"],
        "source_run":p.RUN,"source_head":p.HEAD}
    atomic(folder/"manifest.json",header);tag="MAIN60_FANOUT_OBSERVER"
    print(tag+"_BEGIN "+p.encoded(header).decode().strip(),flush=True)
    for i in range(chunks):print(tag+"_CHUNK "+str(i)+" "+text[4096*i:4096*(i+1)],flush=True)
    print(tag+"_END "+header["gzip"]["sha256"],flush=True)
    atomic(folder/"log_complete.json",header)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("mode",choices=("authenticate","observe","export"))
    parser.add_argument("--authority-sha256",required=True)
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    spec,source_raw,plan,jobs=authenticate(args.authority_sha256)
    out=outpath(args.output)
    if args.mode=="authenticate":
        assert not out.exists()
        print("Pinned read-only observer: 24 jobs, 2,963 parents, hints only.",flush=True)
        return
    (HERE/"runs").mkdir(exist_ok=True)
    lock=(HERE/"runs"/(out.name+".lock")).open("a")
    try:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if args.mode=="observe":observe(out,spec,source_raw,plan,jobs)
        else:
            previous=signal.getsignal(signal.SIGALRM)
            signal.signal(signal.SIGALRM,stop_signal);signal.setitimer(signal.ITIMER_REAL,180)
            try:export(out,spec,plan,jobs)
            finally:
                signal.setitimer(signal.ITIMER_REAL,0);signal.signal(signal.SIGALRM,previous)
    finally:fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
if __name__=="__main__":main()
